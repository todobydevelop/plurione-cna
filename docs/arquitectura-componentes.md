# Arquitectura de Componentes - PluriOne

## 1. Visión General

PluriOne está construido sobre una arquitectura J2EE clásica de tres capas, empaquetada como un Enterprise Archive (EAR) que contiene dos módulos principales:

- **ModuloWARPluriOne.war**: Capa de presentación y controladores web
- **ModuloEJBPluriOne.jar**: Capa de negocio y persistencia

## 2. Estructura de Paquetes

```
PluriOne.ear
├── ModuloWARPluriOne.war
│   ├── JSP (vistas organizadas por módulo funcional)
│   ├── sis.neg.* (controladores y orquestadores)
│   └── sis.ser.* (servlets especializados)
├── ModuloEJBPluriOne.jar
│   ├── sis.ejb.* (Enterprise JavaBeans)
│   ├── sis.neg.* (servicios de negocio)
│   ├── sis.mbd.* (capa de persistencia JDBC)
│   ├── sis.obj.* (objetos de dominio)
│   ├── sis.dat.* (objetos de transferencia de datos)
│   └── sis.pro.* (procesadores y utilidades)
└── jars/ (librerías compartidas)
    ├── activation.jar
    ├── cos.jar
    ├── mail.jar
    ├── log4j-*.jar
    ├── quartz-*.jar
    ├── pd4ml.jar
    └── jxl.jar
```

## 3. Capa de Presentación (ModuloWARPluriOne)

### 3.1 Organización de JSPs por Módulo Funcional

| Módulo | Ruta | Responsabilidad |
|--------|------|-----------------|
| Clientes | [`/web/clientes/`](../ModuloWARPluriOne/web/clientes) | Gestión de empresas y grupos |
| Operación | [`/web/operacion/`](../ModuloWARPluriOne/web/operacion) | Operaciones administrativas |
| Participantes | [`/web/participantes/`](../ModuloWARPluriOne/web/participantes) | Gestión de participantes individuales |
| Aportaciones | [`/web/operacionAportaciones/`](../ModuloWARPluriOne/web/operacionAportaciones) | Procesamiento de aportaciones |
| Dispersiones | [`/web/operacionDispersiones/`](../ModuloWARPluriOne/web/operacionDispersiones) | Gestión de dispersiones |
| Préstamos | [`/web/operacionPrestamos/`](../ModuloWARPluriOne/web/operacionPrestamos) | Administración de préstamos |
| Retiros | [`/web/operacionRetiros/`](../ModuloWARPluriOne/web/operacionRetiros) | Procesamiento de retiros |
| Reportes | [`/web/operacionReportes/`](../ModuloWARPluriOne/web/operacionReportes) | Generación de reportes |

### 3.2 Controladores Web (sis.neg.*)

Los controladores en el paquete [`sis.neg`](../ModuloWARPluriOne/src/java/sis/neg) actúan como orquestadores entre la capa de presentación y los EJBs:

**Controladores Principales:**

- [`NegEntrar`](../ModuloWARPluriOne/src/java/sis/neg/NegEntrar.java) - Autenticación y gestión de sesiones
- [`NegJWT`](../ModuloWARPluriOne/src/java/sis/neg/NegJWT.java) - Generación y validación de tokens JWT
- [`NegGrupos`](../ModuloWARPluriOne/src/java/sis/neg/NegGrupos.java) - Orquestación de operaciones de grupos
- [`NegParticipantes`](../ModuloWARPluriOne/src/java/sis/neg/NegParticipantes.java) - Gestión de participantes
- [`NegAportacion`](../ModuloWARPluriOne/src/java/sis/neg/NegAportacion.java) - Coordinación de aportaciones
- [`NegMovimientos`](../ModuloWARPluriOne/src/java/sis/neg/NegMovimientos.java) - Gestión de movimientos
- [`NegEnvioMail`](../ModuloWARPluriOne/src/java/sis/neg/NegEnvioMail.java) - Envío de notificaciones por correo

**Responsabilidades:**
- Validación de entrada de usuario
- Orquestación de llamadas a múltiples EJBs
- Transformación de datos entre formatos de presentación y negocio
- Manejo de excepciones y mensajes de error
- Logging de operaciones

### 3.3 Servlets Especializados (sis.ser.*)

| Servlet | Propósito |
|---------|-----------|
| [`SerDescargaArchivo`](../ModuloWARPluriOne/src/java/sis/ser/SerDescargaArchivo.java) | Descarga de archivos generados |
| [`SerRecuperaImagen`](../ModuloWARPluriOne/src/java/sis/ser/SerRecuperaImagen.java) | Recuperación de imágenes del filesystem |
| [`TimerServlet`](../ModuloWARPluriOne/src/java/sis/ser/TimerServlet.java) | Inicialización de tareas programadas |
| Listeners Batch | Procesamiento de archivos en segundo plano |

## 4. Capa de Negocio (ModuloEJBPluriOne)

### 4.1 Enterprise JavaBeans (sis.ejb.*)

Todos los EJBs son **Stateless Session Beans** con transacciones gestionadas por contenedor (CMT).

#### 4.1.1 EJBs de Gestión de Entidades

| EJB | Home Interface | Remote Interface | Responsabilidad |
|-----|----------------|------------------|-----------------|
| [`EjbGrupos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbGrupos.java) | [`EjbGruposHome`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbGruposHome.java) | [`EjbGruposRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbGruposRemote.java) | CRUD de grupos/empresas |
| [`EjbParticipantes`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbParticipantes.java) | [`EjbParticipantesHome`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbParticipantesHome.java) | [`EjbParticipantesRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbParticipantesRemote.java) | Gestión de participantes |
| [`EjbCuentas`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCuentas.java) | [`EjbCuentasHome`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCuentasHome.java) | [`EjbCuentasRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCuentasRemote.java) | Administración de cuentas |
| [`EjbUsuarios`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbUsuarios.java) | [`EjbUsuariosHome`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbUsuariosHome.java) | [`EjbUsuariosRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbUsuariosRemote.java) | Gestión de usuarios y autenticación |
| [`EjbCorporativos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCorporativos.java) | [`EjbCorporativosHome`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCorporativosHome.java) | [`EjbCorporativosRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCorporativosRemote.java) | Gestión de corporativos |

#### 4.1.2 EJBs de Operaciones Financieras

| EJB | Responsabilidad |
|-----|-----------------|
| [`EjbAportacion`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbAportacion.java) | Procesamiento de aportaciones normales y extraordinarias |
| [`EjbMovimientos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbMovimientos.java) | Registro y consulta de movimientos |
| [`EjbRetiros`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbRetiros.java) | Procesamiento de retiros |
| [`EjbPrestamos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPrestamos.java) | Gestión de préstamos |
| [`EjbIntereses`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbIntereses.java) | Cálculo y aplicación de intereses |
| [`EjbLiquidaciones`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbLiquidaciones.java) | Procesamiento de liquidaciones |
| [`EjbPrepagos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPrepagos.java) | Gestión de prepagos |
| [`EjbDeshacerMovimientos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbDeshacerMovimientos.java) | Reversión de movimientos |

#### 4.1.3 EJBs de Reportes

| EJB | Responsabilidad |
|-----|-----------------|
| [`EjbEstadoDeCuentaCliente`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbEstadoDeCuentaCliente.java) | Estados de cuenta de empresas |
| [`EjbEstadoDeCuentaParticipante`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbEstadoDeCuentaParticipante.java) | Estados de cuenta de participantes |
| [`EjbReporteMovimientosCliente`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbReporteMovimientosCliente.java) | Reporte de movimientos por cliente |
| [`EjbReporteMovimientosParticipante`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbReporteMovimientosParticipante.java) | Reporte de movimientos por participante |
| [`EjbReporteFiniquito`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbReporteFiniquito.java) | Generación de finiquitos |
| [`EjbResumenDeEmpresas`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbResumenDeEmpresas.java) | Resumen consolidado de empresas |
| [`EjbResumenComercialEmpresas`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbResumenComercialEmpresas.java) | Resumen comercial |
| [`EjbResumenDeControlEmpresas`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbResumenDeControlEmpresas.java) | Resumen de control |

#### 4.1.4 EJBs de Soporte

| EJB | Responsabilidad |
|-----|-----------------|
| [`EjbParametros`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbParametros.java) | Gestión de parámetros del sistema |
| [`EjbPermisos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPermisos.java) | Control de permisos de usuario |
| [`EjbPermisosGrupo`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPermisosGrupo.java) | Permisos por grupo |
| [`EjbBitacora`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbBitacora.java) | Registro de auditoría |
| [`EjbBitacoraArchivos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbBitacoraArchivos.java) | Auditoría de archivos |
| [`EjbDocumentos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbDocumentos.java) | Gestión de documentos |
| [`EjbArchivos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbArchivos.java) | Procesamiento de archivos |
| [`EjbDigitoVerificador`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbDigitoVerificador.java) | Validación de dígitos verificadores |

### 4.2 Servicios de Negocio (sis.neg.*)

Clases de utilidad y servicios transversales en el módulo EJB:

| Servicio | Responsabilidad |
|----------|-----------------|
| [`Cripto`](../ModuloEJBPluriOne/src/java/sis/neg/Cripto.java) | Cifrado y descifrado simétrico |
| [`DigitoVerificador`](../ModuloEJBPluriOne/src/java/sis/neg/DigitoVerificador.java) | Cálculo de dígitos verificadores |
| [`NegFechas`](../ModuloEJBPluriOne/src/java/sis/neg/NegFechas.java) | Utilidades de manejo de fechas |
| [`NegFormato`](../ModuloEJBPluriOne/src/java/sis/neg/NegFormato.java) | Formateo de datos |
| [`NegGeneraClave`](../ModuloEJBPluriOne/src/java/sis/neg/NegGeneraClave.java) | Generación de claves únicas |
| [`NegIntereses`](../ModuloEJBPluriOne/src/java/sis/neg/NegIntereses.java) | Lógica de cálculo de intereses |
| [`NegPDF`](../ModuloEJBPluriOne/src/java/sis/neg/NegPDF.java) | Generación de documentos PDF |

### 4.3 Capa de Persistencia (sis.mbd.*)

Componentes de acceso a datos usando JDBC puro:

**Patrón de Diseño:** Cada clase MBD (Mapeo de Base de Datos) encapsula las operaciones CRUD y consultas SQL para una entidad o conjunto de entidades relacionadas.

| Clase MBD | Entidad/Dominio |
|-----------|-----------------|
| [`MbdGrupos`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdGrupos.java) | Grupos y empresas |
| [`MbdParticipantes`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdParticipantes.java) | Participantes |
| [`MbdCuentas`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdCuentas.java) | Cuentas |
| [`MbdAportacion`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdAportacion.java) | Aportaciones |
| [`MbdMovimientos`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdMovimientos.java) | Movimientos financieros |
| [`MbdUsuarios`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdUsuarios.java) | Usuarios del sistema |
| [`MbdBitacora`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdBitacora.java) | Registros de auditoría |

**Características:**
- Uso de `PreparedStatement` para prevenir SQL injection
- Gestión manual de transacciones JDBC
- Conexiones obtenidas vía JNDI DataSource
- Mapeo manual de ResultSet a objetos de dominio
- Ejecución de stored procedures cuando es necesario

### 4.4 Objetos de Dominio (sis.obj.*)

JavaBeans que representan entidades del negocio:

| Clase | Representa |
|-------|------------|
| [`ObjGrupo`](../ModuloEJBPluriOne/src/java/sis/obj/ObjGrupo.java) | Grupo/Empresa |
| [`ObjParticipante`](../ModuloEJBPluriOne/src/java/sis/obj/ObjParticipante.java) | Participante |
| [`ObjCuenta`](../ModuloEJBPluriOne/src/java/sis/obj/ObjCuenta.java) | Cuenta |
| [`ObjMovimiento`](../ModuloEJBPluriOne/src/java/sis/obj/ObjMovimiento.java) | Movimiento financiero |
| [`ObjUsuario`](../ModuloEJBPluriOne/src/java/sis/obj/ObjUsuario.java) | Usuario del sistema |
| [`ObjAportacion`](../ModuloEJBPluriOne/src/java/sis/obj/ObjAportacion.java) | Aportación |

### 4.5 Objetos de Transferencia (sis.dat.*)

DTOs para transferencia de datos entre capas:

| Clase | Propósito |
|-------|-----------|
| [`DatGrupo`](../ModuloEJBPluriOne/src/java/sis/dat/DatGrupo.java) | Transferencia de datos de grupo |
| [`DatParticipante`](../ModuloEJBPluriOne/src/java/sis/dat/DatParticipante.java) | Transferencia de datos de participante |
| [`DatMovimiento`](../ModuloEJBPluriOne/src/java/sis/dat/DatMovimiento.java) | Transferencia de datos de movimiento |

## 5. Acceso a EJBs

### 5.1 Clase de Acceso Centralizada

[`AccesoEJB`](../ModuloEJBPluriOne/src/java/sis/ejb/AccesoEJB.java) - Clase de utilidad que centraliza la obtención de referencias a EJBs:

```java
public class AccesoEJB {
    public EjbGruposRemote inicializaEjbGrupos() { ... }
    public EjbParticipantesRemote inicializaEjbParticipantes() { ... }
    // ... métodos para cada EJB
}
```

**Patrón utilizado:** Service Locator con lookup JNDI

### 5.2 Nombres JNDI

Los EJBs se publican en JNDI con el patrón: `ejb/[NombreEJB]`

Ejemplos:
- `ejb/EjbGrupos`
- `ejb/EjbParticipantes`
- `ejb/EjbAportacion`

## 6. Librerías Compartidas

### 6.1 Librerías de Terceros

| Librería | Versión | Propósito |
|----------|---------|-----------|
| **activation.jar** | JavaBeans Activation Framework | Soporte para JavaMail |
| **mail.jar** | JavaMail API | Envío de correos electrónicos |
| **cos.jar** | O'Reilly Servlet | Upload de archivos multipart |
| **log4j** | 1.x | Logging de aplicación |
| **quartz** | 2.2.x | Programación de tareas |
| **pd4ml** | - | Generación de PDF desde HTML |
| **jxl** | - | Generación de archivos Excel |

### 6.2 Ubicación y Empaquetado

Las librerías se encuentran en [`jars/`](../jars) y se referencian en [`nbproject/project.properties`](../nbproject/project.properties:19-23):

```properties
jar.content.additional=\
    ${reference.ModuloEJBPluriOne.dist-ear}:\
    ${file.reference.activation.jar}:\
    ${file.reference.cos.jar}:\
    ${file.reference.mail.jar}
```

## 7. Diagrama de Componentes

```mermaid
graph TB
    subgraph "Capa de Presentación - ModuloWARPluriOne.war"
        JSP[JSP Views]
        NEG_WAR[sis.neg Controladores]
        SER[sis.ser Servlets]
    end
    
    subgraph "Capa de Negocio - ModuloEJBPluriOne.jar"
        EJB[sis.ejb EJBs Stateless]
        NEG_EJB[sis.neg Servicios]
        MBD[sis.mbd Persistencia JDBC]
        OBJ[sis.obj Dominio]
        DAT[sis.dat DTOs]
    end
    
    subgraph "Librerías Compartidas"
        MAIL[JavaMail]
        LOG[Log4j]
        QUARTZ[Quartz]
        PDF[PD4ML]
        EXCEL[JXL]
    end
    
    subgraph "Recursos Externos"
        DB[(Base de Datos Oracle)]
        SMTP[Servidor SMTP]
        FS[Filesystem]
    end
    
    JSP --> NEG_WAR
    JSP --> SER
    NEG_WAR --> EJB
    SER --> EJB
    
    EJB --> NEG_EJB
    EJB --> MBD
    NEG_EJB --> MBD
    MBD --> OBJ
    MBD --> DAT
    
    NEG_WAR --> MAIL
    NEG_WAR --> PDF
    NEG_WAR --> EXCEL
    EJB --> LOG
    SER --> QUARTZ
    
    MBD --> DB
    MAIL --> SMTP
    SER --> FS
```

## 8. Patrones de Diseño Utilizados

### 8.1 Patrones Arquitectónicos

- **Layered Architecture**: Separación clara en capas de presentación, negocio y persistencia
- **Service Locator**: [`AccesoEJB`](../ModuloEJBPluriOne/src/java/sis/ejb/AccesoEJB.java) para lookup de EJBs
- **Data Transfer Object (DTO)**: Paquete [`sis.dat`](../ModuloEJBPluriOne/src/java/sis/dat) para transferencia entre capas
- **Session Facade**: EJBs actúan como fachadas de servicios de negocio

### 8.2 Patrones de Persistencia

- **Data Access Object (DAO)**: Clases [`sis.mbd.*`](../ModuloEJBPluriOne/src/java/sis/mbd) encapsulan acceso a datos
- **Domain Model**: Objetos en [`sis.obj.*`](../ModuloEJBPluriOne/src/java/sis/obj) representan el modelo de dominio

### 8.3 Patrones de Presentación

- **Front Controller**: Controladores en [`sis.neg.*`](../ModuloWARPluriOne/src/java/sis/neg) orquestan flujos
- **Model-View-Controller (MVC)**: JSPs (View), Controladores (Controller), EJBs/Objetos (Model)

## 9. Convenciones de Nomenclatura

### 9.1 Clases

- **EJBs**: Prefijo `Ejb` + nombre del dominio (ej: `EjbGrupos`)
- **Interfaces Home**: Nombre del EJB + sufijo `Home` (ej: `EjbGruposHome`)
- **Interfaces Remote**: Nombre del EJB + sufijo `Remote` (ej: `EjbGruposRemote`)
- **Controladores**: Prefijo `Neg` + nombre del dominio (ej: `NegGrupos`)
- **Servlets**: Prefijo `Ser` + descripción (ej: `SerDescargaArchivo`)
- **Persistencia**: Prefijo `Mbd` + nombre del dominio (ej: `MbdGrupos`)
- **Objetos de Dominio**: Prefijo `Obj` + nombre de entidad (ej: `ObjGrupo`)
- **DTOs**: Prefijo `Dat` + nombre de entidad (ej: `DatGrupo`)

### 9.2 Métodos

- **Consultas**: `obten*`, `consulta*`, `busca*`
- **Modificaciones**: `actualiza*`, `modifica*`, `cambia*`
- **Creación**: `agrega*`, `inserta*`, `crea*`
- **Eliminación**: `elimina*`, `borra*`
- **Validaciones**: `valida*`, `verifica*`

## 10. Dependencias entre Componentes

### 10.1 Dependencias de la Capa Web

```
JSP → sis.neg (WAR) → sis.ejb → sis.mbd → Base de Datos
                    ↓
                sis.ser → sis.ejb
```

### 10.2 Dependencias de la Capa EJB

```
sis.ejb → sis.neg (EJB) → sis.mbd → sis.obj/sis.dat
```

### 10.3 Dependencias Transversales

```
Todas las capas → Log4j
sis.neg (WAR) → JavaMail, PD4ML, JXL
sis.ser → Quartz
```

## 11. Consideraciones de Diseño

### 11.1 Transaccionalidad

- Todos los EJBs usan **Container Managed Transactions (CMT)**
- Atributo de transacción: `Required` (definido en [`ejb-jar.xml`](../ModuloEJBPluriOne/src/conf/ejb-jar.xml:486))
- Las transacciones se inician al invocar un método EJB y se confirman/revierten automáticamente

### 11.2 Gestión de Estado

- **EJBs Stateless**: No mantienen estado entre invocaciones
- **Sesiones HTTP**: Gestión de estado de usuario en la capa web
- **Timeout de sesión**: 40 minutos (configurable en web.xml)

### 11.3 Escalabilidad

- Los EJBs stateless permiten pooling y balanceo de carga
- Sin afinidad de sesión requerida para EJBs
- Conexiones a BD gestionadas por pool del servidor

### 11.4 Mantenibilidad

- Separación clara de responsabilidades por capa
- Bajo acoplamiento entre módulos WAR y EJB
- Reutilización de componentes de negocio

## 12. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Datos](./arquitectura-datos.md) - Modelo de datos y persistencia
- [Arquitectura de Integración](./arquitectura-integracion.md) - APIs y servicios expuestos
- [Arquitectura de Despliegue](./arquitectura-despliegue.md) - Configuración de WebLogic
- [Arquitectura de Seguridad](./arquitectura-seguridad.md) - Autenticación y autorización