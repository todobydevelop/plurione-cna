# Diagramas de Secuencia - PluriOne

## 1. Visión General

Este documento presenta los diagramas de secuencia para los flujos funcionales críticos de PluriOne, mostrando la interacción entre componentes de las diferentes capas de la aplicación.

## 2. Convenciones

**Actores:**
- 👤 Usuario: Usuario final (operador, administrador, cliente)
- 🌐 Browser: Navegador web
- 📄 JSP: Páginas JSP
- 🎮 Controller: Controladores [`sis.neg.*`](../ModuloWARPluriOne/src/java/sis/neg)
- 🔧 Servlet: Servlets especializados [`sis.ser.*`](../ModuloWARPluriOne/src/java/sis/ser)
- 📦 EJB: Enterprise JavaBeans [`sis.ejb.*`](../ModuloEJBPluriOne/src/java/sis/ejb)
- 💾 DAO: Capa de persistencia [`sis.mbd.*`](../ModuloEJBPluriOne/src/java/sis/mbd)
- 🗄️ DB: Base de datos Oracle

## 3. Flujo de Autenticación y Acceso

### 3.1 Login de Usuario

```mermaid
sequenceDiagram
    actor Usuario
    participant Browser
    participant JSP as index.jsp
    participant Neg as NegEntrar
    participant EJB as EjbUsuarios
    participant MBD as MbdUsuarios
    participant DB as Oracle DB
    participant Session as HTTP Session
    
    Usuario->>Browser: Ingresa credenciales
    Browser->>JSP: POST /login
    JSP->>Neg: validarUsuario(username, password)
    
    Neg->>Neg: Validar formato de entrada
    Neg->>EJB: lookup JNDI "ejb/EjbUsuarios"
    Neg->>EJB: autenticarUsuario(username, password)
    
    EJB->>MBD: obtenUsuarioPorUsername(username)
    MBD->>DB: SELECT * FROM USUARIOS WHERE username=?
    DB-->>MBD: ResultSet
    MBD->>MBD: mapResultSetToObjUsuario()
    MBD-->>EJB: ObjUsuario
    
    EJB->>EJB: validarPassword(password, hash)
    EJB->>EJB: verificarEstatus(usuario)
    
    alt Usuario válido y activo
        EJB-->>Neg: ObjUsuario
        Neg->>Session: setAttribute("usuario", objUsuario)
        Neg->>Session: setAttribute("permisos", permisos)
        Neg->>EJB: registrarAcceso(idUsuario)
        EJB->>MBD: insertarBitacora(acceso)
        MBD->>DB: INSERT INTO BITACORA
        Neg-->>JSP: redirect("/home.jsp")
        JSP-->>Browser: Página principal
        Browser-->>Usuario: Dashboard
    else Credenciales inválidas
        EJB-->>Neg: null
        Neg->>EJB: registrarIntentoFallido(username)
        Neg-->>JSP: error="Credenciales inválidas"
        JSP-->>Browser: Mensaje de error
        Browser-->>Usuario: Error de autenticación
    end
```

**Componentes involucrados:**
- [`index.jsp`](../ModuloWARPluriOne/web/index.jsp) - Formulario de login
- [`NegEntrar`](../ModuloWARPluriOne/src/java/sis/neg/NegEntrar.java) - Controlador de autenticación
- [`EjbUsuarios`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbUsuarios.java) - Lógica de negocio de usuarios
- [`MbdUsuarios`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdUsuarios.java) - Acceso a datos de usuarios

### 3.2 Generación y Validación de JWT

```mermaid
sequenceDiagram
    actor Cliente as Cliente Externo
    participant API as Endpoint API
    participant JWT as NegJWT
    participant EJB as EjbUsuarios
    participant DB as Oracle DB
    
    Cliente->>API: POST /api/token (credentials)
    API->>JWT: generarToken(username, password)
    
    JWT->>EJB: autenticarUsuario(username, password)
    EJB->>DB: Validar credenciales
    DB-->>EJB: Usuario válido
    EJB-->>JWT: ObjUsuario
    
    JWT->>JWT: crearPayload(usuario)
    JWT->>JWT: firmarToken(payload, secretKey)
    JWT-->>API: token JWT
    API-->>Cliente: {"token": "eyJ...", "expires": "..."}
    
    Note over Cliente,DB: Uso del token en peticiones subsecuentes
    
    Cliente->>API: GET /api/data (Authorization: Bearer token)
    API->>JWT: validarToken(token)
    
    JWT->>JWT: verificarFirma(token, secretKey)
    JWT->>JWT: verificarExpiracion(token)
    
    alt Token válido
        JWT-->>API: Claims del usuario
        API->>EJB: procesarPeticion(claims)
        EJB-->>API: Datos solicitados
        API-->>Cliente: Response 200 OK
    else Token inválido o expirado
        JWT-->>API: TokenInvalidException
        API-->>Cliente: Response 401 Unauthorized
    end
```

**Componentes involucrados:**
- [`NegJWT`](../ModuloWARPluriOne/src/java/sis/neg/NegJWT.java) - Generación y validación de tokens JWT

## 4. Flujo de Gestión de Grupos y Participantes

### 4.1 Alta de Grupo (Empresa)

```mermaid
sequenceDiagram
    actor Usuario
    participant JSP as grupos.jsp
    participant Neg as NegGrupos
    participant EJB as EjbGrupos
    participant MBD as MbdGrupos
    participant DB as Oracle DB
    participant Bitacora as EjbBitacora
    
    Usuario->>JSP: Completa formulario de grupo
    JSP->>Neg: agregarGrupo(datosGrupo)
    
    Neg->>Neg: validarDatosGrupo(datos)
    Neg->>Neg: validarRFC(rfc)
    Neg->>Neg: generarClaveGrupo()
    
    Neg->>EJB: lookup "ejb/EjbGrupos"
    Neg->>EJB: insertarGrupo(objGrupo)
    
    EJB->>MBD: verificarGrupoExistente(rfc)
    MBD->>DB: SELECT COUNT(*) FROM GRUPOS WHERE rfc=?
    DB-->>MBD: count
    
    alt Grupo no existe
        MBD->>DB: SELECT seq_grupos.NEXTVAL
        DB-->>MBD: nuevoId
        
        MBD->>DB: INSERT INTO GRUPOS (id, nombre, rfc, ...)
        DB-->>MBD: 1 row inserted
        MBD-->>EJB: true, idGrupo
        
        EJB->>Bitacora: registrarOperacion("ALTA_GRUPO", idGrupo)
        Bitacora->>DB: INSERT INTO BITACORA
        
        EJB-->>Neg: idGrupo
        Neg-->>JSP: success, idGrupo
        JSP-->>Usuario: "Grupo creado exitosamente"
    else Grupo ya existe
        MBD-->>EJB: false, "RFC duplicado"
        EJB-->>Neg: Exception
        Neg-->>JSP: error
        JSP-->>Usuario: "El RFC ya está registrado"
    end
```

**Componentes involucrados:**
- [`NegGrupos`](../ModuloWARPluriOne/src/java/sis/neg/NegGrupos.java) - Controlador de grupos
- [`EjbGrupos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbGrupos.java) - Lógica de negocio de grupos
- [`MbdGrupos`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdGrupos.java) - Persistencia de grupos

### 4.2 Alta de Participante

```mermaid
sequenceDiagram
    actor Usuario
    participant JSP as participantes.jsp
    participant Neg as NegParticipantes
    participant EJBPart as EjbParticipantes
    participant EJBCuenta as EjbCuentas
    participant MBD as MbdParticipantes
    participant MBDCuenta as MbdCuentas
    participant DB as Oracle DB
    
    Usuario->>JSP: Completa datos del participante
    JSP->>Neg: agregarParticipante(datos)
    
    Neg->>Neg: validarDatosPersonales(datos)
    Neg->>Neg: validarCURP(curp)
    Neg->>Neg: calcularDigitoVerificador(curp)
    
    Neg->>EJBPart: insertarParticipante(objParticipante)
    
    Note over EJBPart,DB: Transacción CMT inicia
    
    EJBPart->>MBD: verificarCURPExistente(curp, idGrupo)
    MBD->>DB: SELECT COUNT(*) FROM PARTICIPANTES
    DB-->>MBD: count
    
    alt CURP no existe en el grupo
        MBD->>DB: INSERT INTO PARTICIPANTES
        DB-->>MBD: idParticipante
        MBD-->>EJBPart: idParticipante
        
        EJBPart->>EJBCuenta: crearCuentaParticipante(idParticipante)
        EJBCuenta->>MBDCuenta: generarNumeroCuenta(idGrupo, idPart)
        MBDCuenta->>DB: INSERT INTO CUENTAS
        DB-->>MBDCuenta: idCuenta
        
        Note over EJBPart,DB: Transacción CMT commit
        
        EJBCuenta-->>EJBPart: idCuenta
        EJBPart-->>Neg: success, idParticipante
        Neg-->>JSP: success
        JSP-->>Usuario: "Participante registrado"
    else CURP duplicado
        MBD-->>EJBPart: Exception
        Note over EJBPart,DB: Transacción CMT rollback
        EJBPart-->>Neg: Exception
        Neg-->>JSP: error
        JSP-->>Usuario: "CURP ya registrado"
    end
```

**Componentes involucrados:**
- [`NegParticipantes`](../ModuloWARPluriOne/src/java/sis/neg/NegParticipantes.java) - Controlador de participantes
- [`EjbParticipantes`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbParticipantes.java) - Lógica de participantes
- [`EjbCuentas`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCuentas.java) - Gestión de cuentas
- [`MbdParticipantes`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdParticipantes.java) - Persistencia de participantes

## 5. Flujo de Procesamiento de Aportaciones

### 5.1 Carga de Archivo de Aportaciones

```mermaid
sequenceDiagram
    actor Usuario
    participant JSP as cargarAportaciones.jsp
    participant Servlet as SerCargaArchivo
    participant Neg as NegVerificadorAportacion
    participant EJBArchivo as EjbArchivos
    participant EJBBitacora as EjbBitacoraArchivos
    participant FS as FileSystem
    participant DB as Oracle DB
    
    Usuario->>JSP: Selecciona archivo y sube
    JSP->>Servlet: POST multipart/form-data
    
    Servlet->>Servlet: validarFormatoArchivo()
    Servlet->>FS: guardarArchivo(temp/)
    FS-->>Servlet: rutaArchivo
    
    Servlet->>Neg: validarEstructuraArchivo(ruta)
    Neg->>FS: leerArchivo()
    FS-->>Neg: contenido
    
    Neg->>Neg: validarEncabezados()
    Neg->>Neg: validarFormatoRegistros()
    Neg->>Neg: validarTotales()
    
    alt Archivo válido
        Neg-->>Servlet: validacionOK
        
        Servlet->>EJBArchivo: registrarArchivo(metadata)
        EJBArchivo->>DB: INSERT INTO ARCHIVOS_CARGA
        DB-->>EJBArchivo: idArchivo
        
        Servlet->>FS: moverArchivo(temp/, procesamiento/)
        
        Servlet->>EJBBitacora: registrarCarga(idArchivo)
        EJBBitacora->>DB: INSERT INTO BITACORA_ARCHIVOS
        
        Servlet-->>JSP: success, idArchivo
        JSP-->>Usuario: "Archivo cargado. ID: {idArchivo}"
        
        Note over Servlet,DB: Listener Quartz procesará el archivo
    else Archivo inválido
        Neg-->>Servlet: errores[]
        Servlet->>FS: eliminarArchivo(temp/)
        Servlet-->>JSP: error, detalles
        JSP-->>Usuario: "Errores en archivo: {detalles}"
    end
```

### 5.2 Procesamiento Batch de Aportaciones

```mermaid
sequenceDiagram
    participant Quartz as QuartzScheduler
    participant Listener as AportacionBatchListener
    participant Neg as NegVerificadorAportacion
    participant EJBAport as EjbAportacion
    participant EJBArchivo as EjbArchivos
    participant MBD as MbdAportacion
    participant DB as Oracle DB
    participant Mail as NegEnvioMail
    
    Quartz->>Listener: trigger (cada 5 minutos)
    
    Listener->>EJBArchivo: obtenerArchivosPendientes()
    EJBArchivo->>DB: SELECT * FROM ARCHIVOS_CARGA WHERE estatus='PENDIENTE'
    DB-->>EJBArchivo: archivos[]
    
    loop Para cada archivo
        Listener->>Neg: procesarArchivo(idArchivo)
        Neg->>Neg: leerRegistros(archivo)
        
        Neg->>EJBAport: validarAportaciones(registros)
        EJBAport->>MBD: validarCuentasExisten(cuentas)
        MBD->>DB: SELECT id_cuenta FROM CUENTAS WHERE numero IN (...)
        DB-->>MBD: cuentasValidas[]
        
        alt Todas las cuentas válidas
            loop Para cada aportación
                EJBAport->>MBD: insertarAportacion(aportacion)
                MBD->>DB: BEGIN TRANSACTION
                MBD->>DB: INSERT INTO APORTACIONES
                MBD->>DB: INSERT INTO MOVIMIENTOS
                MBD->>DB: UPDATE CUENTAS SET saldo_actual
                MBD->>DB: COMMIT
            end
            
            EJBAport->>EJBArchivo: actualizarEstatus(idArchivo, 'PROCESADO')
            EJBArchivo->>DB: UPDATE ARCHIVOS_CARGA SET estatus='PROCESADO'
            
            Listener->>Mail: enviarNotificacion(idGrupo, resumen)
            Mail->>Mail: generarCorreo(resumen)
            Mail->>Mail: enviarSMTP(destinatarios)
            
            Listener-->>Quartz: Archivo procesado exitosamente
        else Errores en validación
            EJBAport->>EJBArchivo: actualizarEstatus(idArchivo, 'ERROR')
            EJBArchivo->>DB: UPDATE ARCHIVOS_CARGA SET estatus='ERROR'
            EJBArchivo->>DB: INSERT INTO BITACORA_ARCHIVOS (errores)
            
            Listener->>Mail: enviarNotificacionError(idGrupo, errores)
            Listener-->>Quartz: Archivo con errores
        end
    end
```

**Componentes involucrados:**
- Listeners batch en [`sis.ser.*`](../ModuloWARPluriOne/src/java/sis/ser)
- [`NegVerificadorAportacion`](../ModuloWARPluriOne/src/java/sis/neg) - Validación de archivos
- [`EjbAportacion`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbAportacion.java) - Procesamiento de aportaciones
- [`MbdAportacion`](../ModuloEJBPluriOne/src/java/sis/mbd/MbdAportacion.java) - Persistencia de aportaciones

## 6. Flujo de Cálculo de Intereses

### 6.1 Cálculo Programado de Intereses

```mermaid
sequenceDiagram
    participant Quartz as QuartzScheduler
    participant Job as InteresesJob
    participant Neg as NegIntereses
    participant EJB as EjbIntereses
    participant MBD as MbdIntereses
    participant DB as Oracle DB
    participant SP as StoredProcedure
    
    Note over Quartz,DB: Ejecución mensual (día 1 a las 02:00)
    
    Quartz->>Job: execute()
    Job->>Neg: calcularInteresesMensual(periodo)
    
    Neg->>Neg: obtenerFechasPeriodo()
    Neg->>Neg: obtenerTasaInteres()
    
    Neg->>EJB: procesarInteresesPorGrupo()
    
    loop Para cada grupo activo
        EJB->>MBD: obtenerCuentasActivas(idGrupo)
        MBD->>DB: SELECT * FROM CUENTAS WHERE id_grupo=? AND estatus=1
        DB-->>MBD: cuentas[]
        
        loop Para cada cuenta
            EJB->>MBD: calcularSaldoPromedio(idCuenta, periodo)
            MBD->>DB: SELECT AVG(saldo_diario) FROM SALDOS_DIARIOS
            DB-->>MBD: saldoPromedio
            
            EJB->>Neg: calcularInteres(saldoPromedio, tasa, dias)
            Neg->>Neg: interes = (saldo * tasa * dias) / 36000
            Neg-->>EJB: montoInteres
            
            alt Interés > 0
                EJB->>MBD: aplicarInteres(idCuenta, monto)
                MBD->>DB: BEGIN TRANSACTION
                MBD->>DB: INSERT INTO INTERESES
                MBD->>DB: INSERT INTO MOVIMIENTOS (tipo='INTERES')
                MBD->>DB: UPDATE CUENTAS SET saldo_actual
                MBD->>DB: COMMIT
            end
        end
        
        EJB->>MBD: generarResumenGrupo(idGrupo)
        MBD->>DB: INSERT INTO RESUMEN_INTERESES
    end
    
    EJB->>SP: ejecutarConciliacion()
    SP->>DB: CALL SP_CONCILIA_INTERESES(periodo)
    DB-->>SP: resultado
    
    EJB-->>Neg: totalProcesado
    Neg-->>Job: resumen
    Job->>Job: generarReporte(resumen)
    Job-->>Quartz: Job completado
```

**Componentes involucrados:**
- Jobs Quartz para programación
- [`NegIntereses`](../ModuloEJBPluriOne/src/java/sis/neg/NegIntereses.java) - Lógica de cálculo
- [`EjbIntereses`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbIntereses.java) - Procesamiento de intereses
- Stored procedures para conciliación

## 7. Flujo de Generación de Reportes

### 7.1 Estado de Cuenta de Participante

```mermaid
sequenceDiagram
    actor Usuario
    participant JSP as estadoCuenta.jsp
    participant Neg as NegReportes
    participant EJB as EjbEstadoDeCuentaParticipante
    participant MBD as MbdEstadoDeCuenta
    participant DB as Oracle DB
    participant PDF as NegPDF
    participant PD4ML as PD4ML Library
    
    Usuario->>JSP: Solicita estado de cuenta
    JSP->>Neg: generarEstadoCuenta(idParticipante, periodo)
    
    Neg->>EJB: obtenerDatosEstadoCuenta(idPart, fechaIni, fechaFin)
    
    EJB->>MBD: obtenerDatosParticipante(idParticipante)
    MBD->>DB: SELECT p.*, c.* FROM PARTICIPANTES p JOIN CUENTAS c
    DB-->>MBD: datosParticipante
    
    EJB->>MBD: obtenerMovimientos(idCuenta, periodo)
    MBD->>DB: SELECT * FROM MOVIMIENTOS WHERE id_cuenta=? AND fecha BETWEEN ? AND ?
    DB-->>MBD: movimientos[]
    
    EJB->>MBD: obtenerSaldos(idCuenta, periodo)
    MBD->>DB: SELECT saldo_inicial, saldo_final, aportaciones, retiros
    DB-->>MBD: saldos
    
    EJB-->>Neg: datosCompletos
    
    Neg->>PDF: generarPDF(datosCompletos, plantilla)
    PDF->>PDF: cargarPlantillaHTML()
    PDF->>PDF: reemplazarVariables(datos)
    PDF->>PDF: aplicarEstilos()
    
    PDF->>PD4ML: render(htmlContent)
    PD4ML->>PD4ML: convertirHTMLaPDF()
    PD4ML-->>PDF: bytesPDF
    
    PDF->>PDF: guardarArchivo(temp/)
    PDF-->>Neg: rutaPDF
    
    Neg-->>JSP: urlDescarga
    JSP-->>Usuario: Link de descarga
    
    Usuario->>JSP: Click en descargar
    JSP->>Servlet: SerDescargaArchivo
    Servlet->>Servlet: leerArchivo(ruta)
    Servlet-->>Usuario: Descarga PDF
```

**Componentes involucrados:**
- [`EjbEstadoDeCuentaParticipante`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbEstadoDeCuentaParticipante.java) - Datos del reporte
- [`NegPDF`](../ModuloEJBPluriOne/src/java/sis/neg/NegPDF.java) - Generación de PDF
- [`SerDescargaArchivo`](../ModuloWARPluriOne/src/java/sis/ser/SerDescargaArchivo.java) - Descarga de archivos
- PD4ML para conversión HTML a PDF

### 7.2 Reporte Excel de Movimientos

```mermaid
sequenceDiagram
    actor Usuario
    participant JSP as reporteMovimientos.jsp
    participant Neg as NegReportes
    participant EJB as EjbReporteMovimientosCliente
    participant MBD as MbdMovimientos
    participant DB as Oracle DB
    participant Excel as NegExcel
    participant JXL as JXL Library
    
    Usuario->>JSP: Solicita reporte de movimientos
    JSP->>Neg: generarReporteExcel(idGrupo, periodo)
    
    Neg->>EJB: obtenerMovimientosGrupo(idGrupo, fechas)
    EJB->>MBD: consultarMovimientos(idGrupo, fechaIni, fechaFin)
    
    MBD->>DB: SELECT m.*, p.nombre, c.numero_cuenta, tm.descripcion
    MBD->>DB: FROM MOVIMIENTOS m JOIN CUENTAS c JOIN PARTICIPANTES p
    DB-->>MBD: movimientos[]
    
    MBD-->>EJB: movimientos[]
    EJB->>EJB: calcularTotales(movimientos)
    EJB-->>Neg: datos, totales
    
    Neg->>Excel: crearExcel(datos, totales)
    Excel->>JXL: createWorkbook()
    
    Excel->>JXL: createSheet("Movimientos")
    Excel->>JXL: addHeaders(columnas)
    
    loop Para cada movimiento
        Excel->>JXL: addRow(movimiento)
    end
    
    Excel->>JXL: addTotalsRow(totales)
    Excel->>JXL: applyFormatting()
    Excel->>JXL: write()
    JXL-->>Excel: archivo.xls
    
    Excel-->>Neg: rutaExcel
    Neg-->>JSP: urlDescarga
    JSP-->>Usuario: Link de descarga
```

**Componentes involucrados:**
- [`EjbReporteMovimientosCliente`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbReporteMovimientosCliente.java) - Datos del reporte
- Utilidades de generación Excel con JXL

## 8. Flujo de Procesamiento de Retiros

### 8.1 Solicitud de Retiro

```mermaid
sequenceDiagram
    actor Participante
    participant JSP as solicitarRetiro.jsp
    participant Neg as NegRetiros
    participant EJBRetiro as EjbRetiros
    participant EJBCuenta as EjbCuentas
    participant MBD as MbdRetiros
    participant DB as Oracle DB
    participant Mail as NegEnvioMail
    
    Participante->>JSP: Completa solicitud de retiro
    JSP->>Neg: solicitarRetiro(idParticipante, monto, tipo)
    
    Neg->>Neg: validarMontoMinimo(monto)
    Neg->>Neg: validarTipoRetiro(tipo)
    
    Neg->>EJBCuenta: verificarSaldoDisponible(idCuenta, monto)
    EJBCuenta->>DB: SELECT saldo_actual, saldo_bloqueado FROM CUENTAS
    DB-->>EJBCuenta: saldos
    
    alt Saldo suficiente
        EJBCuenta->>EJBCuenta: saldoDisponible = actual - bloqueado
        EJBCuenta-->>Neg: true
        
        Neg->>EJBRetiro: crearSolicitudRetiro(datos)
        
        Note over EJBRetiro,DB: Transacción CMT inicia
        
        EJBRetiro->>MBD: insertarSolicitud(solicitud)
        MBD->>DB: INSERT INTO RETIROS (estatus='PENDIENTE')
        DB-->>MBD: idRetiro
        
        EJBRetiro->>EJBCuenta: bloquearMonto(idCuenta, monto)
        EJBCuenta->>DB: UPDATE CUENTAS SET saldo_bloqueado
        
        Note over EJBRetiro,DB: Transacción CMT commit
        
        EJBRetiro-->>Neg: idRetiro
        
        Neg->>Mail: notificarSolicitud(participante, idRetiro)
        Mail->>Mail: enviarCorreo(destinatario, plantilla)
        
        Neg-->>JSP: success, idRetiro
        JSP-->>Participante: "Solicitud registrada. Folio: {idRetiro}"
    else Saldo insuficiente
        EJBCuenta-->>Neg: false, "Saldo insuficiente"
        Neg-->>JSP: error
        JSP-->>Participante: "Saldo insuficiente para el retiro"
    end
```

### 8.2 Autorización y Procesamiento de Retiro

```mermaid
sequenceDiagram
    actor Operador
    participant JSP as autorizarRetiros.jsp
    participant Neg as NegRetiros
    participant EJBRetiro as EjbRetiros
    participant EJBMov as EjbMovimientos
    participant MBD as MbdRetiros
    participant DB as Oracle DB
    participant Mail as NegEnvioMail
    
    Operador->>JSP: Revisa solicitudes pendientes
    JSP->>Neg: obtenerRetirosPendientes(idGrupo)
    Neg->>EJBRetiro: consultarRetirosPendientes(idGrupo)
    EJBRetiro->>DB: SELECT * FROM RETIROS WHERE estatus='PENDIENTE'
    DB-->>JSP: retiros[]
    
    Operador->>JSP: Autoriza retiro
    JSP->>Neg: autorizarRetiro(idRetiro, idOperador)
    
    Neg->>EJBRetiro: procesarRetiro(idRetiro)
    
    Note over EJBRetiro,DB: Transacción CMT inicia
    
    EJBRetiro->>MBD: obtenerDatosRetiro(idRetiro)
    MBD->>DB: SELECT * FROM RETIROS WHERE id_retiro=?
    DB-->>MBD: datosRetiro
    
    EJBRetiro->>EJBMov: registrarMovimiento(retiro)
    EJBMov->>DB: INSERT INTO MOVIMIENTOS (tipo='RETIRO', monto)
    
    EJBRetiro->>DB: UPDATE CUENTAS SET saldo_actual = saldo_actual - monto
    EJBRetiro->>DB: UPDATE CUENTAS SET saldo_bloqueado = saldo_bloqueado - monto
    
    EJBRetiro->>MBD: actualizarEstatus(idRetiro, 'AUTORIZADO')
    MBD->>DB: UPDATE RETIROS SET estatus='AUTORIZADO', fecha_autorizacion
    
    Note over EJBRetiro,DB: Transacción CMT commit
    
    EJBRetiro-->>Neg: success
    
    Neg->>Mail: notificarAutorizacion(participante, retiro)
    Mail->>Mail: enviarCorreo(confirmacion)
    
    Neg-->>JSP: success
    JSP-->>Operador: "Retiro autorizado y procesado"
```

**Componentes involucrados:**
- [`EjbRetiros`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbRetiros.java) - Gestión de retiros
- [`EjbMovimientos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbMovimientos.java) - Registro de movimientos
- [`NegEnvioMail`](../ModuloWARPluriOne/src/java/sis/neg/NegEnvioMail.java) - Notificaciones

## 9. Flujo de Gestión de Préstamos

### 9.1 Otorgamiento de Préstamo

```mermaid
sequenceDiagram
    actor Operador
    participant JSP as prestamos.jsp
    participant Neg as NegPrestamos
    participant EJBPrest as EjbPrestamos
    participant EJBCuenta as EjbCuentas
    participant MBD as MbdPrestamos
    participant DB as Oracle DB
    
    Operador->>JSP: Captura datos del préstamo
    JSP->>Neg: otorgarPrestamo(datos)
    
    Neg->>Neg: validarMontoMaximo(monto, saldo)
    Neg->>Neg: calcularTablaAmortizacion(monto, plazo, tasa)
    
    Neg->>EJBPrest: crearPrestamo(prestamo, tabla)
    
    Note over EJBPrest,DB: Transacción CMT inicia
    
    EJBPrest->>MBD: insertarPrestamo(prestamo)
    MBD->>DB: INSERT INTO PRESTAMOS
    DB-->>MBD: idPrestamo
    
    loop Para cada pago en tabla
        EJBPrest->>MBD: insertarPago(idPrestamo, pago)
        MBD->>DB: INSERT INTO PAGOS_PRESTAMO
    end
    
    EJBPrest->>EJBCuenta: registrarDispersion(idCuenta, monto)
    EJBCuenta->>DB: INSERT INTO MOVIMIENTOS (tipo='PRESTAMO')
    EJBCuenta->>DB: UPDATE CUENTAS SET saldo_actual
    
    Note over EJBPrest,DB: Transacción CMT commit
    
    EJBPrest-->>Neg: idPrestamo
    Neg-->>JSP: success, idPrestamo
    JSP-->>Operador: "Préstamo otorgado. ID: {idPrestamo}"
```

**Componentes involucrados:**
- [`EjbPrestamos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPrestamos.java) - Gestión de préstamos
- [`MbdPrestamos`](../ModuloEJBPluriOne/src/java/sis/mbd) - Persistencia de préstamos

## 10. Consideraciones de Performance

### 10.1 Optimizaciones Implementadas

**Uso de PreparedStatements:**
- Prevención de SQL injection
- Reutilización de planes de ejecución
- Mejor performance en operaciones repetitivas

**Transacciones CMT:**
- Gestión automática de transacciones
- Rollback automático en caso de error
- Menor código boilerplate

**Batch Processing:**
- Procesamiento asíncrono de archivos
- No bloquea la interfaz de usuario
- Permite procesamiento de grandes volúmenes

**Caching de EJBs:**
- Pool de instancias EJB en WebLogic
- Reutilización de conexiones JNDI
- Reducción de overhead de lookup

### 10.2 Puntos de Atención

**Timeouts:**
- Operaciones batch pueden ser largas
- Configurar timeouts adecuados en WebLogic
- Implementar heartbeat en procesos largos

**Deadlocks:**
- Orden consistente de acceso a tablas
- Transacciones cortas cuando sea posible
- Manejo de excepciones de concurrencia

## 11. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Componentes](./arquitectura-componentes.md) - Detalle de componentes involucrados
- [Arquitectura de Datos](./arquitectura-datos.md) - Estructura de base de datos
- [Arquitectura Batch](./arquitectura-batch.md) - Procesamiento asíncrono detallado
- [Arquitectura de Seguridad](./arquitectura-seguridad.md) - Flujos de autenticación y autorización