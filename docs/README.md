# Documentación de Arquitectura - PluriOne

## 📋 Índice de Documentación

Bienvenido a la documentación arquitectónica completa de PluriOne. Esta documentación ha sido creada para facilitar el despliegue de la plataforma en nuevos servidores y proporcionar una comprensión profunda de todos los aspectos del sistema.

---

## 🏗️ Documentos de Arquitectura

### 1. [Arquitectura General](./arquitectura.md)
**Descripción:** Visión general del sistema, capas, componentes principales y diagramas de contexto.

**Contenido clave:**
- Resumen ejecutivo
- Capas y responsabilidades
- Integraciones y dependencias externas
- Flujos funcionales clave
- Diagramas de contexto y despliegue

**Audiencia:** Arquitectos, líderes técnicos, gerentes de proyecto

---

### 2. [Arquitectura de Componentes](./arquitectura-componentes.md)
**Descripción:** Detalle exhaustivo de todos los componentes del sistema, su organización y responsabilidades.

**Contenido clave:**
- Estructura de paquetes y módulos
- Capa de presentación (JSP, controladores, servlets)
- Capa de negocio (EJBs, servicios)
- Capa de persistencia (DAOs, objetos de dominio)
- Patrones de diseño utilizados
- Convenciones de nomenclatura

**Audiencia:** Desarrolladores, arquitectos de software

**Componentes principales:**
- 📦 [`ModuloWARPluriOne.war`](../ModuloWARPluriOne) - Capa web
- 📦 [`ModuloEJBPluriOne.jar`](../ModuloEJBPluriOne) - Capa de negocio
- 📚 Librerías compartidas en [`jars/`](../jars)

---

### 3. [Arquitectura de Datos](./arquitectura-datos.md)
**Descripción:** Modelo de datos, estrategias de persistencia, configuración de base de datos y optimización.

**Contenido clave:**
- DataSources JNDI (pluriOnePool, dcorp.DSDCorpTransaccional)
- Modelo de datos conceptual y entidades
- Estrategia de persistencia JDBC
- Stored procedures y funciones
- Índices y optimización
- Backup y recuperación

**Audiencia:** DBAs, desarrolladores backend, arquitectos de datos

**Tecnologías:**
- Oracle Database 10g+
- JDBC puro (sin ORM)
- Connection pooling en WebLogic

---

### 4. [Diagramas de Secuencia](./arquitectura-secuencias.md)
**Descripción:** Flujos de interacción detallados para los procesos críticos del sistema.

**Contenido clave:**
- Autenticación y generación de JWT
- Alta de grupos y participantes
- Procesamiento de aportaciones batch
- Cálculo de intereses
- Generación de reportes
- Procesamiento de retiros y préstamos

**Audiencia:** Desarrolladores, analistas de negocio, QA

**Flujos documentados:**
- 🔐 Autenticación y acceso
- 👥 Gestión de entidades
- 💰 Operaciones financieras
- 📊 Generación de reportes

---

### 5. [Arquitectura de Integración](./arquitectura-integracion.md)
**Descripción:** APIs, servicios expuestos, contratos de integración y patrones de comunicación.

**Contenido clave:**
- Catálogo completo de servicios EJB
- Generación y validación de JWT
- Integración con base de datos externa (Monex)
- Servicio de correo electrónico
- Gestión de archivos
- Objetos de transferencia de datos (DTOs)

**Audiencia:** Integradores, desarrolladores de APIs, arquitectos de integración

**Servicios principales:**
- 🔌 40+ EJBs remotos expuestos vía JNDI
- 🔑 Autenticación JWT para APIs
- 📧 Notificaciones por correo
- 📁 Procesamiento de archivos

---

### 6. [Arquitectura de Despliegue](./arquitectura-despliegue.md)
**Descripción:** Guía completa para el despliegue en Oracle WebLogic Server 8.x.

**Contenido clave:**
- Requisitos previos (hardware, software, red)
- Proceso de build con Ant
- Configuración de WebLogic Server
- Configuración de DataSources y JavaMail
- Procedimientos de despliegue
- Configuración post-despliegue
- Troubleshooting común

**Audiencia:** DevOps, administradores de sistemas, ingenieros de despliegue

**Pasos clave:**
1. ✅ Verificar requisitos
2. 🔨 Build del EAR
3. ⚙️ Configurar WebLogic
4. 🚀 Desplegar aplicación
5. ✔️ Verificar funcionamiento

---

### 7. [Arquitectura de Seguridad](./arquitectura-seguridad.md)
**Descripción:** Mecanismos de seguridad, autenticación, autorización y mejores prácticas.

**Contenido clave:**
- Autenticación de usuarios (hash + salt)
- Autorización basada en roles y permisos
- Gestión de sesiones HTTP
- Tokens JWT para APIs
- Cifrado de datos sensibles
- Protección contra vulnerabilidades (SQL Injection, XSS, CSRF)
- Auditoría y logging de seguridad

**Audiencia:** Arquitectos de seguridad, desarrolladores, auditores

**Características de seguridad:**
- 🔒 Contraseñas con PBKDF2
- 🛡️ Bloqueo por intentos fallidos
- 🔐 Cifrado AES-256
- 📝 Auditoría completa de eventos

---

### 8. [Arquitectura de Infraestructura](./arquitectura-infraestructura.md)
**Descripción:** Requisitos de infraestructura, topología de red, dimensionamiento y alta disponibilidad.

**Contenido clave:**
- Topología de red de tres capas
- Dimensionamiento de servidores
- Estimación de capacidad
- Arquitectura de alta disponibilidad
- Disaster recovery
- Monitoreo y observabilidad
- Costos estimados (cloud vs on-premise)

**Audiencia:** Arquitectos de infraestructura, ingenieros de sistemas, gerentes de TI

**Componentes de infraestructura:**
- ⚖️ Load Balancer (activo-pasivo)
- 🖥️ WebLogic Cluster (activo-activo)
- 🗄️ Oracle Data Guard (primary-standby)
- 💾 Backup automático

---

### 9. [Arquitectura Batch](./arquitectura-batch.md)
**Descripción:** Procesamiento batch, tareas programadas, manejo de archivos masivos y optimización.

**Contenido clave:**
- Catálogo de jobs programados (Quartz)
- Procesamiento de archivos (aportaciones, dispersiones)
- Cálculo de intereses mensual
- Generación de estados de cuenta
- Manejo de errores y recuperación
- Monitoreo de jobs
- Optimización y performance

**Audiencia:** Desarrolladores batch, administradores de sistemas, analistas de operaciones

**Jobs principales:**
- ⏰ Aportaciones (cada 5 minutos)
- 💵 Intereses (mensual)
- 📤 Dispersiones (diaria)
- 📄 Estados de cuenta (mensual)
- 🧹 Limpieza (diaria)

---

## 🗂️ Estructura del Proyecto

```
pluriOneMx8/
├── docs/                           # 📚 Documentación (este directorio)
│   ├── README.md                   # Índice maestro
│   ├── arquitectura.md             # Arquitectura general
│   ├── arquitectura-componentes.md # Componentes detallados
│   ├── arquitectura-datos.md       # Base de datos
│   ├── arquitectura-secuencias.md  # Diagramas de flujo
│   ├── arquitectura-integracion.md # APIs e integraciones
│   ├── arquitectura-despliegue.md  # Guía de despliegue
│   ├── arquitectura-seguridad.md   # Seguridad
│   ├── arquitectura-infraestructura.md # Infraestructura
│   └── arquitectura-batch.md       # Procesamiento batch
│
├── ModuloEJBPluriOne/             # 🔧 Módulo EJB
│   ├── src/conf/                   # Configuración EJB
│   └── src/java/sis/               # Código fuente
│       ├── ejb/                    # Enterprise JavaBeans
│       ├── mbd/                    # Capa de persistencia
│       ├── neg/                    # Servicios de negocio
│       ├── obj/                    # Objetos de dominio
│       └── dat/                    # DTOs
│
├── ModuloWARPluriOne/             # 🌐 Módulo Web
│   ├── src/java/sis/               # Código fuente web
│   │   ├── neg/                    # Controladores
│   │   └── ser/                    # Servlets
│   └── web/                        # Recursos web
│       ├── clientes/               # JSPs de clientes
│       ├── operacion/              # JSPs de operación
│       ├── participantes/          # JSPs de participantes
│       ├── css/                    # Estilos
│       ├── js/                     # JavaScript
│       └── lib/                    # Librerías frontend
│
├── jars/                          # 📦 Librerías compartidas
│   ├── activation.jar
│   ├── mail.jar
│   ├── log4j-*.jar
│   ├── quartz-*.jar
│   ├── pd4ml.jar
│   └── jxl.jar
│
├── src/conf/                      # ⚙️ Configuración del EAR
│   └── application.xml
│
├── build.xml                      # 🔨 Script de build Ant
└── dist/                          # 📦 Artefactos generados
    └── PluriOne.ear
```

---

## 🚀 Guía de Inicio Rápido

### Para Desarrolladores

1. **Entender la arquitectura:**
   - Leer [`arquitectura.md`](./arquitectura.md) para visión general
   - Revisar [`arquitectura-componentes.md`](./arquitectura-componentes.md) para estructura de código

2. **Configurar ambiente de desarrollo:**
   - Seguir [`arquitectura-despliegue.md`](./arquitectura-despliegue.md) sección de desarrollo
   - Configurar DataSources locales

3. **Explorar el código:**
   - Iniciar con [`ModuloWARPluriOne/src/java/sis/neg`](../ModuloWARPluriOne/src/java/sis/neg) para controladores
   - Revisar [`ModuloEJBPluriOne/src/java/sis/ejb`](../ModuloEJBPluriOne/src/java/sis/ejb) para lógica de negocio

### Para Administradores de Sistemas

1. **Preparar infraestructura:**
   - Revisar [`arquitectura-infraestructura.md`](./arquitectura-infraestructura.md) para requisitos
   - Dimensionar servidores según carga esperada

2. **Configurar WebLogic:**
   - Seguir [`arquitectura-despliegue.md`](./arquitectura-despliegue.md) paso a paso
   - Configurar DataSources y recursos JNDI

3. **Implementar seguridad:**
   - Aplicar configuraciones de [`arquitectura-seguridad.md`](./arquitectura-seguridad.md)
   - Configurar firewall y SSL

### Para Arquitectos

1. **Revisar arquitectura completa:**
   - Leer todos los documentos en orden
   - Identificar áreas de mejora o modernización

2. **Evaluar integraciones:**
   - Revisar [`arquitectura-integracion.md`](./arquitectura-integracion.md)
   - Planificar nuevas integraciones si es necesario

3. **Planificar evolución:**
   - Considerar migración a tecnologías más modernas
   - Evaluar arquitectura de microservicios

---

## 📊 Diagramas Principales

### Diagrama de Contexto

```mermaid
graph TD
    Browser[Usuarios / Operadores] -->|HTTP + JSP| WAR[ModuloWARPluriOne.war]
    WAR -->|RMI/IIOP| EJB[ModuloEJBPluriOne.jar]
    EJB -->|JDBC pluriOnePool| DB[(Base de datos PluriOne)]
    EJB -->|JDBC dcorp.DSDCorpTransaccional| DBMonex[(BD Transaccional Monex)]
    WAR -->|JavaMail| SMTP[(Servidor SMTP)]
    WAR -->|Quartz| Batch[Procesos Batch]
    WAR -->|PD4ML/JXL| Reportes[Motor de reportes]
    WAR -->|Log4j| Logs[(Repositorio de logs)]
```

### Arquitectura de Capas

```
┌─────────────────────────────────────────────────────────┐
│         Capa de Presentación (ModuloWARPluriOne)        │
│  JSP │ Controladores (sis.neg) │ Servlets (sis.ser)    │
└─────────────────────────────────────────────────────────┘
                          ↓ RMI/IIOP
┌─────────────────────────────────────────────────────────┐
│         Capa de Negocio (ModuloEJBPluriOne)             │
│  EJBs (sis.ejb) │ Servicios (sis.neg) │ DTOs (sis.dat) │
└─────────────────────────────────────────────────────────┘
                          ↓ JDBC
┌─────────────────────────────────────────────────────────┐
│              Capa de Persistencia                        │
│  DAOs (sis.mbd) │ Objetos de Dominio (sis.obj)         │
└─────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────┐
│                  Base de Datos Oracle                    │
└─────────────────────────────────────────────────────────┘
```

---

## 🔧 Tecnologías y Versiones

| Tecnología | Versión | Propósito |
|------------|---------|-----------|
| **Java** | JDK 1.6 | Lenguaje de programación |
| **J2EE** | 1.4 | Plataforma empresarial |
| **WebLogic Server** | 8.x | Servidor de aplicaciones |
| **Oracle Database** | 10g+ | Base de datos |
| **Quartz** | 2.2.x | Scheduler de tareas |
| **Log4j** | 1.x | Logging |
| **JavaMail** | 1.4 | Envío de correos |
| **PD4ML** | - | Generación de PDF |
| **JXL** | - | Generación de Excel |
| **Apache Ant** | 1.7+ | Build tool |

---

## 📞 Contacto y Soporte

Para preguntas o aclaraciones sobre la arquitectura:

- **Equipo de Arquitectura:** arquitectura@plurione.com
- **Soporte Técnico:** soporte@plurione.com
- **Documentación:** Este repositorio

---

## 📝 Historial de Cambios

| Versión | Fecha | Descripción |
|---------|-------|-------------|
| 1.0 | 2024-01-15 | Documentación inicial completa |

---

## 📄 Licencia

© 2024 PluriOne. Todos los derechos reservados.

Esta documentación es confidencial y propiedad de PluriOne. No debe ser distribuida sin autorización.

---

## ✅ Checklist de Documentación

### Para Nuevo Despliegue

- [ ] Leer arquitectura general
- [ ] Revisar requisitos de infraestructura
- [ ] Preparar servidores según especificaciones
- [ ] Configurar red y firewall
- [ ] Instalar y configurar WebLogic
- [ ] Configurar base de datos
- [ ] Desplegar aplicación
- [ ] Configurar jobs batch
- [ ] Implementar monitoreo
- [ ] Realizar pruebas funcionales
- [ ] Documentar configuración específica del ambiente

### Para Desarrollo

- [ ] Entender arquitectura de componentes
- [ ] Configurar ambiente local
- [ ] Revisar convenciones de código
- [ ] Estudiar diagramas de secuencia
- [ ] Comprender modelo de datos
- [ ] Familiarizarse con APIs
- [ ] Seguir mejores prácticas de seguridad

---

## 🎯 Próximos Pasos Recomendados

1. **Modernización Tecnológica:**
   - Evaluar migración a Java 8+
   - Considerar Spring Framework
   - Actualizar a WebLogic 12c o superior

2. **Mejoras de Arquitectura:**
   - Implementar caché distribuido (Redis)
   - Considerar arquitectura de microservicios
   - Mejorar observabilidad (APM, métricas)

3. **Seguridad:**
   - Implementar OAuth 2.0
   - Mejorar gestión de secretos (Vault)
   - Auditoría de seguridad completa

4. **DevOps:**
   - Implementar CI/CD
   - Containerización (Docker)
   - Orquestación (Kubernetes)

---

**Última actualización:** 2024-01-15  
**Mantenido por:** Equipo de Arquitectura PluriOne