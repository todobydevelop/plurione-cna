# Guía de Despliegue - PluriOne

## 1. Visión General

Este documento proporciona instrucciones detalladas para el despliegue de PluriOne en Oracle WebLogic Server 8.x, incluyendo configuración de recursos, parámetros de ambiente y procedimientos de instalación.

## 2. Requisitos Previos

### 2.1 Software Requerido

| Componente | Versión | Propósito |
|------------|---------|-----------|
| **Oracle WebLogic Server** | 8.x | Servidor de aplicaciones J2EE |
| **Java Development Kit (JDK)** | 1.6 | Runtime de Java |
| **Oracle Database** | 10g o superior | Base de datos principal |
| **Apache Ant** | 1.7+ | Herramienta de build |
| **NetBeans IDE** | 6.x+ (opcional) | Desarrollo y empaquetado |

### 2.2 Requisitos de Hardware

**Servidor de Aplicaciones:**
- CPU: 4 cores mínimo (8 cores recomendado)
- RAM: 8 GB mínimo (16 GB recomendado)
- Disco: 50 GB disponibles
- Red: 1 Gbps

**Servidor de Base de Datos:**
- CPU: 8 cores mínimo
- RAM: 16 GB mínimo (32 GB recomendado)
- Disco: 200 GB disponibles (SSD recomendado)
- Red: 1 Gbps

### 2.3 Requisitos de Red

**Puertos requeridos:**
- `7001`: WebLogic Admin Server (HTTP)
- `7002`: WebLogic Admin Server (HTTPS)
- `7003-7010`: Managed Servers
- `1521`: Oracle Database
- `25/587`: SMTP Server

**Conectividad:**
- Servidor de aplicaciones → Base de datos Oracle
- Servidor de aplicaciones → Servidor SMTP
- Clientes → Servidor de aplicaciones (HTTP/HTTPS)

## 3. Estructura del Proyecto

### 3.1 Estructura de Directorios

```
pluriOneMx8/
├── ModuloEJBPluriOne/          # Módulo EJB
│   ├── src/
│   │   ├── conf/               # Configuración EJB
│   │   │   └── ejb-jar.xml
│   │   └── java/               # Código fuente EJB
│   │       └── sis/
│   │           ├── ejb/        # Enterprise JavaBeans
│   │           ├── mbd/        # Capa de persistencia
│   │           ├── neg/        # Servicios de negocio
│   │           ├── obj/        # Objetos de dominio
│   │           └── dat/        # DTOs
│   └── dist/
│       └── ModuloEJBPluriOne.jar
│
├── ModuloWARPluriOne/          # Módulo Web
│   ├── src/
│   │   ├── conf/
│   │   │   └── WEB-INF/
│   │   │       └── weblogic.xml
│   │   └── java/               # Código fuente Web
│   │       └── sis/
│   │           ├── neg/        # Controladores
│   │           └── ser/        # Servlets
│   ├── web/                    # Recursos web
│   │   ├── clientes/           # JSPs de clientes
│   │   ├── operacion/          # JSPs de operación
│   │   ├── participantes/      # JSPs de participantes
│   │   ├── css/                # Hojas de estilo
│   │   ├── js/                 # JavaScript
│   │   ├── lib/                # Librerías frontend
│   │   └── resources/          # Recursos estáticos
│   └── dist/
│       └── ModuloWARPluriOne.war
│
├── jars/                       # Librerías compartidas
│   ├── activation.jar
│   ├── cos.jar
│   ├── mail.jar
│   ├── log4j-*.jar
│   ├── quartz-*.jar
│   ├── pd4ml.jar
│   └── jxl.jar
│
├── src/
│   └── conf/
│       └── application.xml     # Descriptor del EAR
│
├── nbproject/                  # Configuración NetBeans
│   └── project.properties
│
├── build.xml                   # Script de build Ant
│
└── dist/                       # Artefactos generados
    └── PluriOne.ear
```

### 3.2 Archivos de Configuración Clave

| Archivo | Ubicación | Propósito |
|---------|-----------|-----------|
| [`application.xml`](../src/conf/application.xml) | `src/conf/` | Descriptor del EAR |
| [`ejb-jar.xml`](../ModuloEJBPluriOne/src/conf/ejb-jar.xml) | `ModuloEJBPluriOne/src/conf/` | Descriptor de EJBs |
| [`weblogic.xml`](../ModuloWARPluriOne/src/conf/WEB-INF/weblogic.xml) | `ModuloWARPluriOne/src/conf/WEB-INF/` | Configuración WebLogic |
| [`build.xml`](../build.xml) | Raíz del proyecto | Script de construcción |
| [`project.properties`](../nbproject/project.properties) | `nbproject/` | Propiedades del proyecto |

## 4. Proceso de Build

### 4.1 Compilación con Ant

**Comando básico:**
```bash
cd /ruta/al/proyecto/pluriOneMx8
ant clean dist
```

**Targets disponibles:**
```bash
ant clean          # Limpia artefactos previos
ant compile        # Compila el código fuente
ant dist           # Genera el EAR completo
ant deploy         # Despliega en WebLogic (si está configurado)
```

**Salida esperada:**
```
dist/
└── PluriOne.ear
    ├── ModuloEJBPluriOne.jar
    ├── ModuloWARPluriOne.war
    ├── activation.jar
    ├── cos.jar
    └── mail.jar
```

### 4.2 Verificación del EAR

**Estructura del EAR generado:**
```bash
jar -tf dist/PluriOne.ear
```

**Contenido esperado:**
```
META-INF/
META-INF/MANIFEST.MF
META-INF/application.xml
ModuloEJBPluriOne.jar
ModuloWARPluriOne.war
activation.jar
cos.jar
mail.jar
```

### 4.3 Validación de Descriptores

**Validar application.xml:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE application PUBLIC "-//Sun Microsystems, Inc.//DTD J2EE Application 1.3//EN" 
    "http://java.sun.com/dtd/application_1_3.dtd">
<application>
  <display-name>PluriOne</display-name>
  <module>
    <ejb>ModuloEJBPluriOne.jar</ejb>
  </module>
</application>
```

## 5. Configuración de WebLogic Server

### 5.1 Creación de Domain

**Usando Configuration Wizard:**
```bash
cd $WL_HOME/common/bin
./config.sh  # Linux/Unix
config.cmd   # Windows
```

**Parámetros del domain:**
- **Domain Name:** `plurione_domain`
- **Admin Server Name:** `AdminServer`
- **Admin Port:** `7001`
- **Production Mode:** Sí (para producción)
- **JDK:** Java 1.6

### 5.2 Configuración de DataSources

#### 5.2.1 DataSource Principal (pluriOnePool)

**Archivo de configuración:** `config.xml` del domain

```xml
<JDBCConnectionPool
    Name="pluriOnePool"
    Targets="AdminServer"
    DriverName="oracle.jdbc.driver.OracleDriver"
    URL="jdbc:oracle:thin:@hostname:1521:ORCL"
    Properties="user=plurione_user"
    Password="encrypted_password"
    InitialCapacity="10"
    MaxCapacity="50"
    CapacityIncrement="5"
    TestConnectionsOnReserve="true"
    TestTableName="SQL SELECT 1 FROM DUAL"
    ConnectionCreationRetryFrequencySeconds="10"
    InactiveConnectionTimeoutSeconds="300"
    StatementCacheSize="50"/>

<JDBCDataSource
    Name="pluriOnePool"
    JNDIName="pluriOnePool"
    PoolName="pluriOnePool"
    Targets="AdminServer"/>
```

**Configuración mediante consola:**
1. Acceder a WebLogic Console: `http://localhost:7001/console`
2. Navegar a: Services → JDBC → Connection Pools
3. Click en "Configure a new JDBC Connection Pool"
4. Configurar parámetros:
   - **Name:** `pluriOnePool`
   - **JNDI Name:** `pluriOnePool`
   - **Database Type:** Oracle
   - **Database Driver:** `oracle.jdbc.driver.OracleDriver`
   - **URL:** `jdbc:oracle:thin:@[HOST]:[PORT]:[SID]`
   - **Properties:** `user=[USERNAME]`
   - **Password:** `[PASSWORD]`

**Parámetros del pool:**
```
Initial Capacity: 10
Maximum Capacity: 50
Capacity Increment: 5
Statement Cache Size: 50
Test Connections On Reserve: true
Test Table Name: SQL SELECT 1 FROM DUAL
Inactive Connection Timeout: 300 seconds
Connection Creation Retry Frequency: 10 seconds
```

#### 5.2.2 DataSource Monex (dcorp.DSDCorpTransaccional)

```xml
<JDBCConnectionPool
    Name="DSDCorpTransaccional"
    Targets="AdminServer"
    DriverName="oracle.jdbc.driver.OracleDriver"
    URL="jdbc:oracle:thin:@monex_host:1521:MONEX"
    Properties="user=monex_readonly"
    Password="encrypted_password"
    InitialCapacity="5"
    MaxCapacity="20"
    CapacityIncrement="2"
    TestConnectionsOnReserve="true"
    TestTableName="SQL SELECT 1 FROM DUAL"/>

<JDBCDataSource
    Name="DSDCorpTransaccional"
    JNDIName="dcorp.DSDCorpTransaccional"
    PoolName="DSDCorpTransaccional"
    Targets="AdminServer"/>
```

### 5.3 Configuración de JavaMail

**Archivo:** `config.xml`

```xml
<MailSession
    Name="PluriOneMailSession"
    JNDIName="mail/PluriOneSession"
    Targets="AdminServer">
    <Properties>
        mail.smtp.host=smtp.example.com
        mail.smtp.port=587
        mail.smtp.auth=true
        mail.smtp.starttls.enable=true
        mail.smtp.user=plurione@example.com
        mail.from=plurione@example.com
    </Properties>
</MailSession>
```

**Configuración mediante consola:**
1. Services → Mail
2. Configure a new Mail Session
3. Parámetros:
   - **Name:** `PluriOneMailSession`
   - **JNDI Name:** `mail/PluriOneSession`
   - **Properties:**
     ```
     mail.smtp.host=smtp.example.com
     mail.smtp.port=587
     mail.smtp.auth=true
     mail.smtp.starttls.enable=true
     mail.smtp.user=plurione@example.com
     mail.from=plurione@example.com
     ```

### 5.4 Configuración de JVM

**Archivo:** `setDomainEnv.sh` (Linux) o `setDomainEnv.cmd` (Windows)

```bash
# Memoria JVM
USER_MEM_ARGS="-Xms2048m -Xmx4096m -XX:PermSize=256m -XX:MaxPermSize=512m"

# Garbage Collector
JAVA_OPTIONS="${JAVA_OPTIONS} -XX:+UseParallelGC -XX:+UseParallelOldGC"

# Logging
JAVA_OPTIONS="${JAVA_OPTIONS} -Dlog4j.configuration=file:///path/to/log4j.properties"

# Timezone
JAVA_OPTIONS="${JAVA_OPTIONS} -Duser.timezone=America/Mexico_City"

# File encoding
JAVA_OPTIONS="${JAVA_OPTIONS} -Dfile.encoding=UTF-8"

# Networking
JAVA_OPTIONS="${JAVA_OPTIONS} -Djava.net.preferIPv4Stack=true"
```

**Parámetros recomendados por ambiente:**

| Parámetro | Desarrollo | QA | Producción |
|-----------|------------|-----|------------|
| `-Xms` | 1024m | 2048m | 2048m |
| `-Xmx` | 2048m | 4096m | 8192m |
| `-XX:PermSize` | 128m | 256m | 256m |
| `-XX:MaxPermSize` | 256m | 512m | 1024m |

## 6. Despliegue de la Aplicación

### 6.1 Despliegue mediante Consola

**Pasos:**
1. Acceder a WebLogic Console: `http://localhost:7001/console`
2. Navegar a: Deployments → Applications
3. Click en "Deploy a new Application"
4. Seleccionar el archivo `PluriOne.ear`
5. Configurar:
   - **Name:** `PluriOne`
   - **Target:** `AdminServer` (o cluster)
   - **Deployment Order:** `100`
   - **Security Model:** `DD Only`
6. Click en "Deploy"
7. Activar la aplicación

### 6.2 Despliegue mediante WLST

**Script de despliegue (`deploy.py`):**
```python
# Conectar al servidor
connect('weblogic', 'password', 't3://localhost:7001')

# Desplegar aplicación
deploy('PluriOne', '/path/to/PluriOne.ear', 
       targets='AdminServer', 
       upload='true')

# Iniciar aplicación
startApplication('PluriOne')

# Desconectar
disconnect()
exit()
```

**Ejecutar script:**
```bash
cd $WL_HOME/common/bin
./wlst.sh /path/to/deploy.py
```

### 6.3 Despliegue mediante weblogic.Deployer

**Comando:**
```bash
java weblogic.Deployer \
  -adminurl t3://localhost:7001 \
  -username weblogic \
  -password password \
  -deploy \
  -name PluriOne \
  -source /path/to/PluriOne.ear \
  -targets AdminServer \
  -upload
```

**Actualización (redeploy):**
```bash
java weblogic.Deployer \
  -adminurl t3://localhost:7001 \
  -username weblogic \
  -password password \
  -redeploy \
  -name PluriOne \
  -source /path/to/PluriOne.ear
```

### 6.4 Verificación del Despliegue

**Verificar estado:**
```bash
java weblogic.Deployer \
  -adminurl t3://localhost:7001 \
  -username weblogic \
  -password password \
  -list
```

**Verificar logs:**
```bash
tail -f $DOMAIN_HOME/servers/AdminServer/logs/AdminServer.log
```

**Mensajes esperados:**
```
<BEA-149059> <Module ModuloEJBPluriOne.jar of application PluriOne successfully deployed>
<BEA-149059> <Module ModuloWARPluriOne.war of application PluriOne successfully deployed>
<BEA-149078> <Application PluriOne is now ACTIVE>
```

## 7. Configuración Post-Despliegue

### 7.1 Verificación de JNDI

**Listar recursos JNDI:**
```bash
cd $WL_HOME/common/bin
./wlst.sh
```

```python
connect('weblogic', 'password', 't3://localhost:7001')
ls('/JNDIBindings')
disconnect()
exit()
```

**Verificar EJBs:**
```
ejb/EjbGrupos
ejb/EjbParticipantes
ejb/EjbAportacion
ejb/EjbMovimientos
...
```

**Verificar DataSources:**
```
pluriOnePool
dcorp.DSDCorpTransaccional
```

### 7.2 Configuración de Log4j

**Archivo:** `log4j.properties` (ubicar en classpath)

```properties
# Root logger
log4j.rootLogger=INFO, FILE, CONSOLE

# Console appender
log4j.appender.CONSOLE=org.apache.log4j.ConsoleAppender
log4j.appender.CONSOLE.layout=org.apache.log4j.PatternLayout
log4j.appender.CONSOLE.layout.ConversionPattern=%d{yyyy-MM-dd HH:mm:ss} %-5p %c{1}:%L - %m%n

# File appender
log4j.appender.FILE=org.apache.log4j.RollingFileAppender
log4j.appender.FILE.File=/logs/plurione/application.log
log4j.appender.FILE.MaxFileSize=10MB
log4j.appender.FILE.MaxBackupIndex=10
log4j.appender.FILE.layout=org.apache.log4j.PatternLayout
log4j.appender.FILE.layout.ConversionPattern=%d{yyyy-MM-dd HH:mm:ss} %-5p %c{1}:%L - %m%n

# Package-specific loggers
log4j.logger.sis.ejb=DEBUG, FILE
log4j.logger.sis.mbd=DEBUG, FILE
log4j.logger.sis.neg=INFO, FILE
log4j.logger.sis.ser=INFO, FILE

# Third-party loggers
log4j.logger.org.quartz=INFO, FILE
log4j.logger.com.mchange=WARN, FILE
```

### 7.3 Configuración de Directorios

**Crear estructura de directorios:**
```bash
# Logs
mkdir -p /logs/plurione

# Archivos temporales
mkdir -p /data/plurione/temp/uploads
mkdir -p /data/plurione/procesamiento
mkdir -p /data/plurione/procesados
mkdir -p /data/plurione/errores

# Plantillas y recursos
mkdir -p /data/plurione/plantillas
mkdir -p /data/plurione/imagenes
mkdir -p /data/plurione/reportes

# Permisos
chown -R weblogic:weblogic /logs/plurione
chown -R weblogic:weblogic /data/plurione
chmod -R 755 /logs/plurione
chmod -R 755 /data/plurione
```

### 7.4 Variables de Ambiente

**Archivo:** `setUserOverrides.sh` en `$DOMAIN_HOME/bin`

```bash
# Directorios de la aplicación
export PLURIONE_HOME=/data/plurione
export PLURIONE_LOGS=/logs/plurione
export PLURIONE_TEMP=$PLURIONE_HOME/temp
export PLURIONE_PLANTILLAS=$PLURIONE_HOME/plantillas

# Configuración de base de datos
export PLURIONE_DB_HOST=dbserver.example.com
export PLURIONE_DB_PORT=1521
export PLURIONE_DB_SID=ORCL

# Configuración de correo
export PLURIONE_SMTP_HOST=smtp.example.com
export PLURIONE_SMTP_PORT=587
export PLURIONE_SMTP_USER=plurione@example.com

# Timezone
export TZ=America/Mexico_City
```

## 8. Configuración de Base de Datos

### 8.1 Creación de Usuario

```sql
-- Crear usuario
CREATE USER plurione_user IDENTIFIED BY "secure_password"
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA UNLIMITED ON USERS;

-- Otorgar privilegios
GRANT CONNECT, RESOURCE TO plurione_user;
GRANT CREATE SESSION TO plurione_user;
GRANT CREATE TABLE TO plurione_user;
GRANT CREATE SEQUENCE TO plurione_user;
GRANT CREATE VIEW TO plurione_user;
GRANT CREATE PROCEDURE TO plurione_user;
GRANT CREATE TRIGGER TO plurione_user;
```

### 8.2 Ejecución de Scripts

**Orden de ejecución:**
```bash
# 1. Estructura
sqlplus plurione_user/password@ORCL @01_create_tables.sql
sqlplus plurione_user/password@ORCL @02_create_sequences.sql
sqlplus plurione_user/password@ORCL @03_create_indexes.sql
sqlplus plurione_user/password@ORCL @04_create_constraints.sql

# 2. Objetos programables
sqlplus plurione_user/password@ORCL @05_create_procedures.sql
sqlplus plurione_user/password@ORCL @06_create_functions.sql
sqlplus plurione_user/password@ORCL @07_create_triggers.sql
sqlplus plurione_user/password@ORCL @08_create_views.sql

# 3. Datos iniciales
sqlplus plurione_user/password@ORCL @09_insert_catalogs.sql
sqlplus plurione_user/password@ORCL @10_insert_parameters.sql
sqlplus plurione_user/password@ORCL @11_insert_admin_user.sql
```

### 8.3 Verificación de Base de Datos

```sql
-- Verificar tablas
SELECT table_name FROM user_tables ORDER BY table_name;

-- Verificar secuencias
SELECT sequence_name FROM user_sequences ORDER BY sequence_name;

-- Verificar índices
SELECT index_name, table_name FROM user_indexes ORDER BY table_name;

-- Verificar procedimientos
SELECT object_name, object_type FROM user_objects 
WHERE object_type IN ('PROCEDURE', 'FUNCTION', 'PACKAGE')
ORDER BY object_name;
```

## 9. Pruebas Post-Despliegue

### 9.1 Pruebas de Conectividad

**Test de DataSource:**
```java
Context ctx = new InitialContext();
DataSource ds = (DataSource) ctx.lookup("pluriOnePool");
Connection conn = ds.getConnection();
System.out.println("Conexión exitosa: " + conn);
conn.close();
```

**Test de EJB:**
```java
Context ctx = new InitialContext();
EjbGruposHome home = (EjbGruposHome) ctx.lookup("ejb/EjbGrupos");
EjbGruposRemote ejb = home.create();
Vector grupos = ejb.obtenGrupos();
System.out.println("EJB funcional. Grupos: " + grupos.size());
```

### 9.2 Pruebas Funcionales

**Checklist de pruebas:**
- [ ] Login de usuario administrador
- [ ] Creación de grupo
- [ ] Alta de participante
- [ ] Carga de archivo de aportaciones
- [ ] Consulta de saldos
- [ ] Generación de reporte PDF
- [ ] Envío de correo electrónico
- [ ] Procesamiento batch

### 9.3 Pruebas de Performance

**Herramientas:**
- JMeter para pruebas de carga
- WebLogic Diagnostic Framework (WLDF)
- Oracle Enterprise Manager

**Métricas a monitorear:**
- Tiempo de respuesta de páginas
- Throughput de transacciones
- Uso de memoria JVM
- Pool de conexiones
- Threads activos

## 10. Troubleshooting

### 10.1 Problemas Comunes

#### Error: ClassNotFoundException

**Causa:** Librerías faltantes en el classpath

**Solución:**
```bash
# Verificar que las librerías estén en el EAR
jar -tf PluriOne.ear | grep .jar

# Agregar librerías al classpath de WebLogic
export CLASSPATH=$CLASSPATH:/path/to/missing.jar
```

#### Error: JNDI Name not found

**Causa:** DataSource o EJB no configurado correctamente

**Solución:**
```bash
# Verificar JNDI tree
cd $WL_HOME/common/bin
./wlst.sh
connect('weblogic', 'password', 't3://localhost:7001')
ls('/JNDIBindings')
```

#### Error: OutOfMemoryError

**Causa:** Memoria JVM insuficiente

**Solución:**
```bash
# Aumentar memoria en setDomainEnv.sh
USER_MEM_ARGS="-Xms4096m -Xmx8192m -XX:MaxPermSize=1024m"
```

#### Error: Connection pool exhausted

**Causa:** Pool de conexiones mal dimensionado

**Solución:**
```xml
<!-- Aumentar capacidad del pool -->
<MaxCapacity>100</MaxCapacity>
<CapacityIncrement>10</CapacityIncrement>
```

### 10.2 Logs Importantes

**Ubicaciones de logs:**
```
$DOMAIN_HOME/servers/AdminServer/logs/AdminServer.log
$DOMAIN_HOME/servers/AdminServer/logs/access.log
/logs/plurione/application.log
/logs/plurione/ejb.log
```

**Comandos útiles:**
```bash
# Seguir log en tiempo real
tail -f $DOMAIN_HOME/servers/AdminServer/logs/AdminServer.log

# Buscar errores
grep -i error $DOMAIN_HOME/servers/AdminServer/logs/AdminServer.log

# Buscar excepciones
grep -i exception $DOMAIN_HOME/servers/AdminServer/logs/AdminServer.log
```

## 11. Backup y Rollback

### 11.1 Backup Pre-Despliegue

```bash
# Backup del EAR actual
cp $DOMAIN_HOME/applications/PluriOne.ear \
   $DOMAIN_HOME/applications/PluriOne.ear.backup.$(date +%Y%m%d_%H%M%S)

# Backup de configuración
cp $DOMAIN_HOME/config/config.xml \
   $DOMAIN_HOME/config/config.xml.backup.$(date +%Y%m%d_%H%M%S)

# Backup de base de datos
expdp plurione_user/password \
  directory=DATA_PUMP_DIR \
  dumpfile=plurione_backup_$(date +%Y%m%d).dmp \
  logfile=plurione_backup_$(date +%Y%m%d).log
```

### 11.2 Procedimiento de Rollback

```bash
# 1. Detener aplicación
java weblogic.Deployer \
  -adminurl t3://localhost:7001 \
  -username weblogic \
  -password password \
  -stop \
  -name PluriOne

# 2. Desplegar versión anterior
java weblogic.Deployer \
  -adminurl t3://localhost:7001 \
  -username weblogic \
  -password password \
  -redeploy \
  -name PluriOne \
  -source $DOMAIN_HOME/applications/PluriOne.ear.backup.YYYYMMDD_HHMMSS

# 3. Iniciar aplicación
java weblogic.Deployer \
  -adminurl t3://localhost:7001 \
  -username weblogic \
  -password password \
  -start \
  -name PluriOne
```

## 12. Checklist de Despliegue

### 12.1 Pre-Despliegue

- [ ] Backup de aplicación actual
- [ ] Backup de base de datos
- [ ] Backup de configuración WebLogic
- [ ] Verificar requisitos de hardware
- [ ] Verificar versiones de software
- [ ] Notificar a usuarios del mantenimiento

### 12.2 Durante el Despliegue

- [ ] Detener aplicación actual
- [ ] Desplegar nuevo EAR
- [ ] Verificar logs de despliegue
- [ ] Ejecutar scripts de BD (si aplica)
- [ ] Iniciar aplicación
- [ ] Verificar estado en consola

### 12.3 Post-Despliegue

- [ ] Pruebas de conectividad
- [ ] Pruebas funcionales básicas
- [ ] Verificar logs de aplicación
- [ ] Monitorear performance
- [ ] Notificar a usuarios
- [ ] Documentar cambios

## 13. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Componentes](./arquitectura-componentes.md) - Estructura de módulos
- [Arquitectura de Datos](./arquitectura-datos.md) - Configuración de base de datos
- [Arquitectura de Infraestructura](./arquitectura-infraestructura.md) - Requisitos de hardware
- [Arquitectura de Seguridad](./arquitectura-seguridad.md) - Configuración de seguridad