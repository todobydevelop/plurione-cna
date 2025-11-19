# Arquitectura de Infraestructura - PluriOne

## 1. Visión General

Este documento describe los requisitos de infraestructura, topología de red, dimensionamiento de recursos y consideraciones de alta disponibilidad para el despliegue de PluriOne en ambientes productivos.

## 2. Topología de Red

### 2.1 Arquitectura de Tres Capas

```mermaid
graph TB
    subgraph "DMZ - Capa de Presentación"
        LB[Load Balancer]
        FW1[Firewall DMZ]
    end
    
    subgraph "Red Interna - Capa de Aplicación"
        WL1[WebLogic Server 1]
        WL2[WebLogic Server 2]
        FW2[Firewall Interno]
    end
    
    subgraph "Red de Datos - Capa de Datos"
        DB1[(Oracle Primary)]
        DB2[(Oracle Standby)]
        BACKUP[(Backup Server)]
    end
    
    subgraph "Servicios Externos"
        SMTP[Servidor SMTP]
        LDAP[Servidor LDAP]
        MONEX[(BD Monex)]
    end
    
    Internet -->|HTTPS| LB
    LB -->|HTTP/HTTPS| FW1
    FW1 --> WL1
    FW1 --> WL2
    WL1 -->|JDBC| FW2
    WL2 -->|JDBC| FW2
    FW2 --> DB1
    DB1 -.Data Guard.-> DB2
    DB1 --> BACKUP
    WL1 -->|SMTP| SMTP
    WL2 -->|SMTP| SMTP
    WL1 -.LDAP.-> LDAP
    WL2 -.LDAP.-> LDAP
    WL1 -->|JDBC| MONEX
    WL2 -->|JDBC| MONEX
```

### 2.2 Segmentación de Red

| Segmento | VLAN | Rango IP | Propósito |
|----------|------|----------|-----------|
| **DMZ** | VLAN 10 | 10.10.10.0/24 | Load balancers, proxies |
| **Aplicación** | VLAN 20 | 10.20.20.0/24 | Servidores WebLogic |
| **Base de Datos** | VLAN 30 | 10.30.30.0/24 | Servidores Oracle |
| **Administración** | VLAN 40 | 10.40.40.0/24 | Gestión y monitoreo |
| **Backup** | VLAN 50 | 10.50.50.0/24 | Servidores de respaldo |

### 2.3 Reglas de Firewall

#### Firewall DMZ (Entrada)

| Origen | Destino | Puerto | Protocolo | Acción |
|--------|---------|--------|-----------|--------|
| Internet | Load Balancer | 443 | HTTPS | PERMITIR |
| Internet | Load Balancer | 80 | HTTP | REDIRIGIR a 443 |
| Cualquiera | Cualquiera | * | * | DENEGAR |

#### Firewall Interno (Aplicación → Datos)

| Origen | Destino | Puerto | Protocolo | Acción |
|--------|---------|--------|-----------|--------|
| WebLogic Servers | Oracle DB | 1521 | TCP | PERMITIR |
| WebLogic Servers | BD Monex | 1521 | TCP | PERMITIR |
| WebLogic Servers | SMTP Server | 25, 587 | TCP | PERMITIR |
| WebLogic Servers | LDAP Server | 389, 636 | TCP | PERMITIR |
| Admin Network | WebLogic Servers | 7001, 7002 | TCP | PERMITIR |
| Cualquiera | Cualquiera | * | * | DENEGAR |

## 3. Dimensionamiento de Servidores

### 3.1 Servidor de Aplicaciones (WebLogic)

#### Ambiente de Desarrollo

| Recurso | Especificación |
|---------|----------------|
| **CPU** | 4 vCPUs |
| **RAM** | 8 GB |
| **Disco** | 100 GB SSD |
| **Red** | 1 Gbps |
| **OS** | Linux RHEL 7.x / Windows Server 2012 R2+ |

#### Ambiente de QA

| Recurso | Especificación |
|---------|----------------|
| **CPU** | 8 vCPUs |
| **RAM** | 16 GB |
| **Disco** | 200 GB SSD |
| **Red** | 1 Gbps |
| **OS** | Linux RHEL 7.x / Windows Server 2012 R2+ |

#### Ambiente de Producción (por servidor)

| Recurso | Especificación |
|---------|----------------|
| **CPU** | 16 vCPUs (mínimo 8) |
| **RAM** | 32 GB (mínimo 16 GB) |
| **Disco Sistema** | 100 GB SSD |
| **Disco Aplicación** | 500 GB SSD |
| **Disco Logs** | 200 GB SSD |
| **Red** | 10 Gbps (mínimo 1 Gbps) |
| **OS** | Linux RHEL 7.x / Windows Server 2016+ |

**Configuración recomendada:**
- 2 servidores en cluster (activo-activo)
- CPU: Intel Xeon o AMD EPYC
- RAM: ECC memory
- Disco: RAID 10 para mejor performance

### 3.2 Servidor de Base de Datos (Oracle)

#### Ambiente de Desarrollo

| Recurso | Especificación |
|---------|----------------|
| **CPU** | 8 vCPUs |
| **RAM** | 16 GB |
| **Disco Datos** | 500 GB SSD |
| **Disco Logs** | 100 GB SSD |
| **Red** | 1 Gbps |

#### Ambiente de Producción

| Recurso | Especificación |
|---------|----------------|
| **CPU** | 32 vCPUs (mínimo 16) |
| **RAM** | 128 GB (mínimo 64 GB) |
| **Disco Sistema** | 200 GB SSD |
| **Disco Datos** | 2 TB SSD (RAID 10) |
| **Disco Logs** | 500 GB SSD (RAID 1) |
| **Disco Temp** | 500 GB SSD |
| **Disco Backup** | 4 TB (RAID 6) |
| **Red** | 10 Gbps bonded |

**Configuración recomendada:**
- Oracle RAC (2 nodos) o Data Guard
- Storage compartido (SAN/NAS)
- Backup automático diario
- Archive logs habilitados

### 3.3 Load Balancer

| Recurso | Especificación |
|---------|----------------|
| **Tipo** | Hardware (F5, Citrix) o Software (HAProxy, Nginx) |
| **CPU** | 8 vCPUs |
| **RAM** | 16 GB |
| **Red** | 10 Gbps |
| **Throughput** | 10 Gbps mínimo |
| **Conexiones concurrentes** | 100,000+ |

**Características requeridas:**
- SSL offloading
- Health checks
- Session persistence (sticky sessions)
- Compresión HTTP
- Rate limiting
- DDoS protection

## 4. Estimación de Capacidad

### 4.1 Usuarios Concurrentes

**Cálculo base:**
```
Usuarios totales: 10,000
Factor de concurrencia: 10%
Usuarios concurrentes: 1,000

Transacciones por usuario/hora: 20
TPS (Transactions Per Second): (1,000 × 20) / 3,600 = 5.5 TPS
TPS con margen (3x): 16.5 TPS
```

### 4.2 Dimensionamiento de JVM

**Fórmula para heap size:**
```
Heap Size = (Usuarios Concurrentes × Memoria por Sesión) + Overhead

Ejemplo:
- Usuarios concurrentes: 1,000
- Memoria por sesión: 2 MB
- Overhead (objetos, cache): 2 GB

Heap Size = (1,000 × 2 MB) + 2 GB = 4 GB
Heap Size recomendado (con margen): 8 GB
```

**Configuración JVM:**
```bash
-Xms8g                    # Heap inicial
-Xmx8g                    # Heap máximo
-XX:PermSize=512m         # PermGen inicial
-XX:MaxPermSize=1g        # PermGen máximo
-XX:+UseG1GC              # Garbage Collector
-XX:MaxGCPauseMillis=200  # Pausa máxima GC
-XX:+HeapDumpOnOutOfMemoryError
-XX:HeapDumpPath=/logs/heapdump.hprof
```

### 4.3 Pool de Conexiones

**Cálculo de conexiones:**
```
Conexiones por servidor = Usuarios Concurrentes / Servidores

Ejemplo:
- Usuarios concurrentes: 1,000
- Servidores WebLogic: 2
- Conexiones por servidor: 500

Pool size recomendado:
- Initial: 50
- Maximum: 500
- Increment: 10
```

### 4.4 Almacenamiento

**Base de datos:**
```
Datos actuales: 100 GB
Crecimiento anual: 30%
Años de retención: 5

Almacenamiento requerido:
Año 1: 100 GB
Año 2: 130 GB
Año 3: 169 GB
Año 4: 220 GB
Año 5: 286 GB

Total con margen (50%): 430 GB × 1.5 = 645 GB
Recomendado: 1 TB
```

**Logs de aplicación:**
```
Logs por día: 5 GB
Retención: 30 días
Almacenamiento: 5 GB × 30 = 150 GB
Recomendado: 200 GB
```

**Archivos de usuario:**
```
Archivos por mes: 10 GB
Retención: 12 meses
Almacenamiento: 10 GB × 12 = 120 GB
Recomendado: 200 GB
```

## 5. Alta Disponibilidad

### 5.1 Arquitectura HA

```mermaid
graph TB
    subgraph "Zona A"
        LB1[Load Balancer 1]
        WL1[WebLogic 1]
        DB1[(Oracle Primary)]
    end
    
    subgraph "Zona B"
        LB2[Load Balancer 2]
        WL2[WebLogic 2]
        DB2[(Oracle Standby)]
    end
    
    Internet --> LB1
    Internet --> LB2
    LB1 -.Heartbeat.-> LB2
    LB1 --> WL1
    LB1 --> WL2
    LB2 --> WL1
    LB2 --> WL2
    WL1 --> DB1
    WL2 --> DB1
    DB1 -.Data Guard.-> DB2
    
    style LB1 fill:#90EE90
    style LB2 fill:#FFB6C1
    style WL1 fill:#90EE90
    style WL2 fill:#90EE90
    style DB1 fill:#90EE90
    style DB2 fill:#FFB6C1
```

### 5.2 Componentes HA

#### Load Balancer

**Configuración activo-pasivo:**
- 2 load balancers con VRRP (Virtual Router Redundancy Protocol)
- IP virtual compartida
- Heartbeat cada 1 segundo
- Failover automático en < 3 segundos

**Health checks:**
```
Intervalo: 5 segundos
Timeout: 2 segundos
Reintentos: 3
URL: /health/check.jsp
Código esperado: 200
```

#### WebLogic Cluster

**Configuración activo-activo:**
- 2+ servidores managed en cluster
- Session replication habilitada
- Distribución de carga round-robin
- Failover automático de sesiones

**Configuración cluster:**
```xml
<Cluster>
    <Name>PluriOneCluster</Name>
    <ClusterMessagingMode>unicast</ClusterMessagingMode>
    <WeblogicPluginEnabled>true</WeblogicPluginEnabled>
    <ClusterAddress>wl1:7003,wl2:7003</ClusterAddress>
</Cluster>
```

#### Base de Datos

**Oracle Data Guard:**
- Primary database en Zona A
- Standby database en Zona B
- Sincronización asíncrona
- Switchover manual o automático
- RPO (Recovery Point Objective): < 5 minutos
- RTO (Recovery Time Objective): < 15 minutos

### 5.3 Niveles de Servicio (SLA)

| Métrica | Objetivo | Medición |
|---------|----------|----------|
| **Disponibilidad** | 99.9% | Uptime mensual |
| **Tiempo de respuesta** | < 2 segundos | Percentil 95 |
| **Throughput** | 20 TPS | Promedio |
| **Error rate** | < 0.1% | Transacciones fallidas |
| **RTO** | < 4 horas | Tiempo de recuperación |
| **RPO** | < 1 hora | Pérdida de datos |

**Cálculo de disponibilidad:**
```
99.9% = 43.2 minutos de downtime por mes
99.95% = 21.6 minutos de downtime por mes
99.99% = 4.32 minutos de downtime por mes
```

## 6. Disaster Recovery

### 6.1 Estrategia de DR

**Sitio primario (Producción):**
- Ciudad de México
- Operación normal

**Sitio secundario (DR):**
- Guadalajara / Monterrey
- Standby pasivo
- Activación manual

### 6.2 Componentes DR

```mermaid
graph LR
    subgraph "Sitio Primario - CDMX"
        P_LB[Load Balancer]
        P_WL1[WebLogic 1]
        P_WL2[WebLogic 2]
        P_DB[(Oracle Primary)]
    end
    
    subgraph "Sitio DR - GDL"
        DR_LB[Load Balancer]
        DR_WL[WebLogic]
        DR_DB[(Oracle Standby)]
    end
    
    P_DB -.Data Guard.-> DR_DB
    P_DB -.Backup.-> Backup[(Backup Storage)]
    
    style P_LB fill:#90EE90
    style P_WL1 fill:#90EE90
    style P_WL2 fill:#90EE90
    style P_DB fill:#90EE90
    style DR_LB fill:#FFB6C1
    style DR_WL fill:#FFB6C1
    style DR_DB fill:#FFB6C1
```

### 6.3 Procedimiento de Failover

**Paso 1: Evaluación (5 minutos)**
- Confirmar falla del sitio primario
- Notificar al equipo de DR
- Activar plan de contingencia

**Paso 2: Activación de BD (15 minutos)**
```sql
-- En sitio DR
ALTER DATABASE RECOVER MANAGED STANDBY DATABASE FINISH;
ALTER DATABASE ACTIVATE STANDBY DATABASE;
ALTER DATABASE OPEN;
```

**Paso 3: Activación de Aplicación (30 minutos)**
```bash
# Iniciar WebLogic en sitio DR
cd $DOMAIN_HOME/bin
./startWebLogic.sh

# Desplegar aplicación
java weblogic.Deployer -adminurl t3://dr-server:7001 \
  -username weblogic -password password \
  -deploy -name PluriOne -source /apps/PluriOne.ear
```

**Paso 4: Redirección de Tráfico (10 minutos)**
- Actualizar DNS para apuntar a sitio DR
- Verificar conectividad
- Monitorear logs

**Paso 5: Verificación (10 minutos)**
- Pruebas funcionales básicas
- Verificar integridad de datos
- Notificar a usuarios

**Tiempo total de failover: < 70 minutos**

### 6.4 Backup y Restore

**Estrategia de backup:**

| Tipo | Frecuencia | Retención | Método |
|------|------------|-----------|--------|
| **Completo** | Semanal (Domingo) | 4 semanas | RMAN |
| **Incremental** | Diario | 7 días | RMAN |
| **Archive Logs** | Continuo | 7 días | RMAN |
| **Aplicación** | Diario | 30 días | Filesystem |
| **Configuración** | Cambios | 90 días | Git/SVN |

**Script de backup:**
```bash
#!/bin/bash
# backup_database.sh

ORACLE_SID=ORCL
BACKUP_DIR=/backup/oracle
DATE=$(date +%Y%m%d_%H%M%S)

# Backup completo
rman target / <<EOF
RUN {
    ALLOCATE CHANNEL ch1 DEVICE TYPE DISK FORMAT '$BACKUP_DIR/full_%U';
    BACKUP DATABASE PLUS ARCHIVELOG;
    DELETE NOPROMPT OBSOLETE;
    CROSSCHECK BACKUP;
}
EXIT;
EOF

# Verificar backup
if [ $? -eq 0 ]; then
    echo "Backup exitoso: $DATE" >> $BACKUP_DIR/backup.log
else
    echo "Error en backup: $DATE" >> $BACKUP_DIR/backup.log
    # Enviar alerta
    mail -s "Error en backup Oracle" admin@example.com < $BACKUP_DIR/backup.log
fi
```

## 7. Monitoreo y Observabilidad

### 7.1 Herramientas de Monitoreo

| Componente | Herramienta | Métricas |
|------------|-------------|----------|
| **Infraestructura** | Nagios / Zabbix | CPU, RAM, Disco, Red |
| **Aplicación** | WebLogic Console / WLDF | JVM, Threads, Conexiones |
| **Base de Datos** | Oracle Enterprise Manager | Queries, Locks, Tablespaces |
| **Logs** | ELK Stack | Errores, Warnings, Eventos |
| **APM** | New Relic / AppDynamics | Transacciones, Performance |

### 7.2 Métricas Clave

#### Servidor de Aplicaciones

```
# CPU
- Utilización promedio: < 70%
- Picos: < 90%

# Memoria
- Heap usage: < 80%
- GC frequency: < 10/min
- GC pause time: < 200ms

# Threads
- Active threads: < 80% del pool
- Stuck threads: 0
- Pending requests: < 100

# Conexiones
- Pool usage: < 80%
- Wait time: < 100ms
- Timeouts: < 1%
```

#### Base de Datos

```
# Performance
- Query response time: < 100ms (95th percentile)
- Transactions/sec: > 10 TPS
- Buffer cache hit ratio: > 95%

# Recursos
- CPU usage: < 80%
- Memory usage: < 85%
- Tablespace usage: < 80%

# Disponibilidad
- Uptime: 99.9%
- Failed connections: < 0.1%
- Deadlocks: < 5/day
```

### 7.3 Alertas

**Niveles de severidad:**

| Nivel | Descripción | Tiempo de respuesta |
|-------|-------------|---------------------|
| **Critical** | Servicio caído | Inmediato (< 5 min) |
| **High** | Degradación severa | 15 minutos |
| **Medium** | Degradación moderada | 1 hora |
| **Low** | Advertencia | 4 horas |
| **Info** | Informativo | No requiere acción |

**Configuración de alertas:**
```yaml
alerts:
  - name: "WebLogic Down"
    condition: "http_status != 200"
    severity: critical
    notification: ["sms", "email", "slack"]
    
  - name: "High CPU Usage"
    condition: "cpu_usage > 90% for 5 minutes"
    severity: high
    notification: ["email", "slack"]
    
  - name: "Database Slow Queries"
    condition: "query_time > 5s"
    severity: medium
    notification: ["email"]
    
  - name: "Disk Space Low"
    condition: "disk_usage > 85%"
    severity: medium
    notification: ["email"]
```

## 8. Seguridad de Infraestructura

### 8.1 Hardening de Servidores

**Sistema Operativo:**
```bash
# Deshabilitar servicios innecesarios
systemctl disable bluetooth
systemctl disable cups

# Configurar firewall
firewall-cmd --permanent --add-service=https
firewall-cmd --permanent --add-port=7001/tcp
firewall-cmd --reload

# Actualizar sistema
yum update -y

# Configurar SELinux
setenforce 1
```

**WebLogic:**
```bash
# Cambiar puerto de administración
# Deshabilitar consola en producción
# Configurar SSL obligatorio
# Limitar acceso a consola por IP
```

### 8.2 Actualizaciones y Parches

**Calendario de mantenimiento:**
- **Parches de seguridad críticos:** Inmediato
- **Parches de seguridad normales:** Mensual
- **Actualizaciones menores:** Trimestral
- **Actualizaciones mayores:** Anual

**Proceso de parcheo:**
1. Revisar notas de release
2. Probar en ambiente de desarrollo
3. Probar en ambiente de QA
4. Backup completo
5. Aplicar en producción (ventana de mantenimiento)
6. Verificar funcionalidad
7. Monitorear por 24 horas

## 9. Costos Estimados

### 9.1 Infraestructura Cloud (AWS/Azure)

**Ambiente de Producción (mensual):**

| Componente | Especificación | Cantidad | Costo Unitario | Costo Total |
|------------|----------------|----------|----------------|-------------|
| **Compute (App)** | 16 vCPU, 32 GB RAM | 2 | $500 | $1,000 |
| **Compute (DB)** | 32 vCPU, 128 GB RAM | 1 | $1,500 | $1,500 |
| **Storage (SSD)** | 3 TB | 1 | $300 | $300 |
| **Backup Storage** | 5 TB | 1 | $100 | $100 |
| **Load Balancer** | Application LB | 1 | $50 | $50 |
| **Data Transfer** | 1 TB/mes | 1 | $90 | $90 |
| **Monitoring** | CloudWatch/Monitor | 1 | $50 | $50 |
| | | | **Total** | **$3,090/mes** |

**Costo anual estimado: $37,080**

### 9.2 Infraestructura On-Premise

**Inversión inicial:**

| Componente | Especificación | Cantidad | Costo Unitario | Costo Total |
|------------|----------------|----------|----------------|-------------|
| **Servidores App** | 16 cores, 32 GB RAM | 2 | $5,000 | $10,000 |
| **Servidor DB** | 32 cores, 128 GB RAM | 1 | $15,000 | $15,000 |
| **Storage SAN** | 10 TB usable | 1 | $20,000 | $20,000 |
| **Load Balancer** | Hardware LB | 1 | $10,000 | $10,000 |
| **Switches** | 10 Gbps | 2 | $3,000 | $6,000 |
| **Firewall** | Enterprise | 2 | $5,000 | $10,000 |
| **UPS** | 10 KVA | 2 | $3,000 | $6,000 |
| **Rack** | 42U | 1 | $2,000 | $2,000 |
| | | | **Total** | **$79,000** |

**Costos operativos anuales:**
- Electricidad: $3,600
- Enfriamiento: $2,400
- Mantenimiento: $8,000
- Licencias: $15,000
- **Total anual: $29,000**

## 10. Checklist de Infraestructura

### 10.1 Pre-Implementación

- [ ] Servidores provisionados
- [ ] Red configurada y segmentada
- [ ] Firewall configurado
- [ ] Load balancer configurado
- [ ] Storage asignado
- [ ] Backup configurado
- [ ] Monitoreo instalado
- [ ] DNS configurado
- [ ] Certificados SSL instalados

### 10.2 Post-Implementación

- [ ] Pruebas de conectividad
- [ ] Pruebas de failover
- [ ] Pruebas de performance
- [ ] Verificación de backups
- [ ] Verificación de monitoreo
- [ ] Documentación actualizada
- [ ] Runbooks creados
- [ ] Equipo capacitado

## 11. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Despliegue](./arquitectura-despliegue.md) - Configuración de servidores
- [Arquitectura de Seguridad](./arquitectura-seguridad.md) - Seguridad de infraestructura
- [Arquitectura Batch](./arquitectura-batch.md) - Procesamiento y recursos
- [README](./README.md) - Índice de documentación