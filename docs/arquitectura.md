# Arquitectura de PluriOne

## 1. Resumen ejecutivo

PluriOne es una aplicación empresarial J2EE empaquetada como `PluriOne.ear`. El despliegue se realiza en Oracle WebLogic 8.x y está compuesto por:

- `ModuloWARPluriOne.war`: capa web con JSP, servlets ligeros y clases `sis.neg.*` que orquestan la interacción con los EJB.
- `ModuloEJBPluriOne.jar`: capa de negocio con EJBs stateless, objetos de dominio (`sis.obj.*`), DTOs (`sis.dat.*`) y capas de persistencia JDBC (`sis.mbd.*`).
- Librerías compartidas (`activation.jar`, `cos.jar`, `mail.jar`, `log4j`, `Quartz`, `PD4ML`, `JXL`) ubicadas en `jars/` y referenciadas por ambos módulos.

## 2. Capas y responsabilidades

### 2.1 Presentación (`ModuloWARPluriOne`)

- Views: JSP distribuidas en submódulos funcionales (`clientes`, `operacion`, `participantes`, etc.).
- Controladores: clases en `sis.neg.*` encapsulan la lógica de orquestación y validaciones previas a invocar los EJB remotos.
- Servlets especializados (`sis.ser.*`) para descarga de archivos, recuperación de imágenes y procesamiento batch en segundo plano.
- Seguridad: autenticación gestionada por `NegEntrar` y emisión/validación de JWT (`NegJWT`) para integraciones. Las sesiones HTTP expiran a los 40 minutos (`web.xml`).
- Generación de reportes: uso de PD4ML para PDF, JXL para Excel y recursos estáticos en `web/resources`.

### 2.2 Negocio (`ModuloEJBPluriOne`)

- EJBs stateless definidos en `sis.ejb.*` (p. ej. `EjbAportacion`, `EjbGrupos`, `EjbMovimientos`) expuestos vía JNDI y descritos en `src/conf/ejb-jar.xml`.
- Servicios de dominio (`sis.neg.*`) con reglas de negocio comunes (generación de claves, validaciones, cifrado con `Cripto`, utilidades de fechas/formateo).
- Objetos de transferencia y dominio en `sis.dat.*` y `sis.obj.*` utilizados como payloads entre capas.
- Acceso a datos JDBC puro en `sis.mbd.*`, con conexiones administradas por WebLogic (`pluriOnePool`, `dcorp.DSDCorpTransaccional`). Estos componentes ejecutan consultas SQL, stored procedures y procedimientos batch.
- Procesamiento batch: listeners (`AportacionBatchListener*`) y clases timer (`TimerServlet`, Quartz jobs) coordinan cargas masivas de aportaciones, dispersiones y cálculos de intereses.

### 2.3 Servicios transversales

- **Logging**: Log4j 1.x configurado en `log4j.properties`.
- **Correo**: JavaMail (`mail.jar`) para notificaciones (`NegEnvioMail`).
- **Scheduler**: Quartz 2.2 para tareas programadas (revisión de aportaciones, dispersiones).
- **Seguridad criptográfica**: cifrado simétrico y digitos verificadores en `sis.neg.Cripto` y `sis.neg.DigitoVerificador`.

## 3. Integraciones y dependencias externas

- **Base de datos principal**: DataSource JNDI `pluriOnePool` (Oracle). Persistencia gestionada manualmente vía JDBC.
- **Base de datos transaccional Monex**: DataSource `dcorp.DSDCorpTransaccional` para consultas cruzadas.
- **Servidor SMTP**: definido vía JavaMail para envío de correos automáticos.
- **Filesystem compartido**: repositorio de plantillas, imágenes y archivos cargados por usuarios (`web/llave`, `web/imagenes`, etc.).
- **Servicios internos**: módulos batch consumen servicios EJB para actualizar estados de archivos, generar reportes y ejecutar conciliaciones.

## 4. Flujos funcionales clave

| Flujo | Descripción | Componentes involucrados |
|-------|-------------|--------------------------|
| Autenticación y acceso | Usuario ingresa a través de JSP, `NegEntrar` valida credenciales contra `EjbUsuarios`; se inicializa sesión y, si aplica, se emite JWT para consumo externo. | JSP `index.jsp`, `NegEntrar`, `EjbUsuarios`, `sis.obj.ObjUsuario`, Log4j |
| Administración de grupos y participantes | Operadores gestionan empresas, participantes y clasificaciones. La capa `sis.neg` invoca EJBs (`EjbGrupos`, `EjbParticipantes`) que a su vez persisten vía `sis.mbd`. | JSP en `clientes/`, `NegGrupos`, `EjbGrupos`, `MbdGrupos`, DataSource `pluriOnePool` |
| Procesamiento de aportaciones batch | Archivos cargados se validan (`NegVerificadorAportacion*`), listeners Quartz corren validaciones y ejecutan `EjbAportacion` para aplicar aportaciones y actualizar estados. | `AportacionBatchListener*`, `NegVerificadorAportacion`, `EjbAportacion`, `MbdAportacion` |
| Cálculo de intereses y reportes | Jobs programados consultan saldos, calculan intereses (`NegIntereses`, `EjbIntereses`) y generan reportes PDF/Excel mediante PD4ML y JXL. | `NegIntereses`, `EjbIntereses`, `NegPDF`, `PD4ML`, `JXL` |
| Notificaciones automáticas | Eventos relevantes disparan `NegEnvioMail` que usa JavaMail para enviar correos a clientes. | `NegEnvioMail`, JavaMail, Servidor SMTP |

## 5. Diagrama de contexto (Mermaid)

```mermaid
graph TB
    %% Diagrama de contexto simplificado y compatible
    subgraph Usuarios_Externos
        Browser[Usuarios / Operadores\nNavegador Web]
    end

    subgraph Aplicacion_Empresarial_WebLogic_8x
        subgraph Capa_Web
            WAR[ModuloWARPluriOne.war\nCapa Web]
        end
        subgraph Capa_de_Negocio
            EJB[ModuloEJBPluriOne.jar\nEJB Stateless]
        end
    end

    subgraph Sistemas_Externos
        DB[(Base de datos PluriOne)]
        DBMonex[(BD Transaccional Monex)]
        SMTP[(Servidor SMTP)]
        Batch[Procesos Batch\nListeners y Quartz]
        Reportes[Motor de reportes\nPDF y Excel]
        Logs[(Repositorio de logs)]
    end

    Browser -->|HTTP + JSP| WAR
    WAR -->|RMI/IIOP Remote| EJB
    EJB -->|JDBC via JNDI pluriOnePool| DB
    EJB -->|JDBC via JNDI dcorp.DSDCorpTransaccional| DBMonex
    WAR -->|JavaMail| SMTP
    WAR -->|Quartz Jobs / Threads| Batch
    WAR -->|PD4ML / JXL| Reportes
    WAR -->|Log4j| Logs
```

### 5.1 Diagrama de contexto (Mermaid - compatibilidad)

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

## 6. Diagrama de despliegue (PlantUML)

```plantuml
@startuml
skinparam componentStyle rectangle
skinparam shadowing false
skinparam defaultTextAlignment center

actor "Usuarios Web\n(Administradores / Clientes)" as Usuario

node "WebLogic Server 8.x" as WebLogic {
  artifact "ModuloWARPluriOne.war" as WAR {
    component "JSP / Recursos web" as JSP
    component "Controladores\nsis.neg.*" as Neg
    component "Servlets y Listeners\nsis.ser.*" as Ser
    component "Tareas programadas\nQuartz" as Quartz
  }

  artifact "ModuloEJBPluriOne.jar" as EJB {
    component "EJB Statless\nsis.ejb.*" as EjbLayer
    component "Servicios de negocio\nsis.neg.*" as NegEJB
    component "Persistencia JDBC\nsis.mbd.*" as Mbd
    component "Objetos de dominio\nsis.obj.*, sis.dat.*" as Obj
  }

  Usuario --> JSP : HTTP/HTTPS
  JSP --> Neg : Invocación directa
  Neg --> Ser : Delegación opcional
  Neg --> EjbLayer : RMI/IIOP (Remote Interfaces)
  Ser --> EjbLayer : RMI/IIOP
  Quartz --> EjbLayer : Ejecución programada
  EjbLayer --> NegEJB : Lógica de negocio
  NegEJB --> Mbd : Llamadas JDBC
  Mbd --> Obj : Mapear resultados
}

database "Oracle DB\n(pluriOnePool)" as Oracle
database "Oracle DB\n(dcorp.DSDCorpTransaccional)" as OracleMonex
cloud "Servidor SMTP" as SMTP
folder "Repositorio de archivos\n(plantillas, imágenes)" as FS

EjbLayer --> Oracle : JDBC
EjbLayer --> OracleMonex : JDBC
Neg --> SMTP : JavaMail
Ser --> FS : Lectura/Escritura

@enduml
```

## 7. Consideraciones operativas

- **Despliegue**: Ant (`build.xml`) empaqueta el WAR y el JAR dentro del EAR; los artefactos generados se encuentran en `dist/`.
- **Configuración**: Referencias a EJB y librerías manejadas vía NetBeans (`nbproject/project.properties`). Las definiciones de módulos se describen en `src/conf/application.xml`.
- **Escalamiento**: El uso de EJB stateless permite balanceo de carga en WebLogic. Las tareas batch deben monitorearse para evitar bloqueos de hilos.
- **Seguridad**: Revisar la protección de la clave JWT hardcodeada (`NegJWT`) y migrar a un almacén seguro. Considerar HTTPS en WebLogic y endurecimiento de roles EJB.
- **Observabilidad**: Configurar appenders Log4j para enviar logs a archivos rotados u observabilidad centralizada.

## 8. Próximos pasos sugeridos

1. Documentar contratos JNDI y parámetros externos (datasources, mail, rutas de archivos) en un manual de despliegue complementario.
2. Revisar tareas Quartz y listeners activos para definir ventanas de ejecución y monitoreo.
3. Evaluar modernización progresiva (migrar a servlets modernos/Spring o Jakarta EE) si se planea evolución tecnológica.
4. Incorporar diagramas de secuencia para flujos críticos (aportaciones, dispersión) según necesidades del equipo.



