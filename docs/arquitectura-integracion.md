# Arquitectura de Integración y APIs - PluriOne

## 1. Visión General

PluriOne expone servicios a través de EJBs remotos y proporciona mecanismos de integración con sistemas externos mediante JNDI, JDBC y servicios web básicos. Este documento describe los contratos de integración, APIs disponibles y patrones de comunicación.

## 2. Servicios EJB Expuestos

### 2.1 Patrón de Acceso a EJBs

Todos los EJBs se exponen mediante el patrón **Remote Interface** de EJB 2.1:

```
Home Interface → Remote Interface → EJB Implementation
```

**Ejemplo de acceso:**
```java
// 1. Obtener contexto JNDI
Context ctx = new InitialContext();

// 2. Lookup de Home Interface
EjbGruposHome home = (EjbGruposHome) ctx.lookup("ejb/EjbGrupos");

// 3. Crear instancia Remote
EjbGruposRemote ejb = home.create();

// 4. Invocar métodos de negocio
Vector grupos = ejb.obtenGrupos();
```

### 2.2 Clase de Utilidad para Acceso

[`AccesoEJB`](../ModuloEJBPluriOne/src/java/sis/ejb/AccesoEJB.java) centraliza el acceso a todos los EJBs:

```java
public class AccesoEJB {
    public EjbGruposRemote inicializaEjbGrupos() throws Exception {
        Context ctx = getInitialContext();
        EjbGruposHome home = (EjbGruposHome) ctx.lookup("ejb/EjbGrupos");
        return home.create();
    }
    
    private Context getInitialContext() throws Exception {
        Properties props = new Properties();
        props.put(Context.INITIAL_CONTEXT_FACTORY, 
                  "weblogic.jndi.WLInitialContextFactory");
        props.put(Context.PROVIDER_URL, "t3://localhost:7001");
        return new InitialContext(props);
    }
}
```

## 3. Catálogo de Servicios EJB

### 3.1 Servicios de Gestión de Entidades

#### EjbGrupos
**JNDI Name:** `ejb/EjbGrupos`  
**Interface:** [`EjbGruposRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbGruposRemote.java)

**Métodos principales:**
```java
// Consultas
Vector obtenGrupos() throws RemoteException;
ObjGrupo obtenGrupo(int idGrupo) throws RemoteException;
Vector obtenGruposPorCorporativo(int idCorporativo) throws RemoteException;

// Modificaciones
boolean agregaGrupo(ObjGrupo grupo) throws RemoteException;
boolean actualizaGrupo(ObjGrupo grupo) throws RemoteException;
boolean eliminaGrupo(int idGrupo) throws RemoteException;
```

#### EjbParticipantes
**JNDI Name:** `ejb/EjbParticipantes`  
**Interface:** [`EjbParticipantesRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbParticipantesRemote.java)

**Métodos principales:**
```java
Vector obtenParticipantes(int idGrupo) throws RemoteException;
ObjParticipante obtenParticipante(int idParticipante) throws RemoteException;
boolean agregaParticipante(ObjParticipante participante) throws RemoteException;
boolean actualizaParticipante(ObjParticipante participante) throws RemoteException;
Vector buscaParticipante(String criterio, int idGrupo) throws RemoteException;
```

#### EjbCuentas
**JNDI Name:** `ejb/EjbCuentas`  
**Interface:** [`EjbCuentasRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbCuentasRemote.java)

**Métodos principales:**
```java
ObjCuenta obtenCuenta(int idCuenta) throws RemoteException;
Vector obtenCuentasPorParticipante(int idParticipante) throws RemoteException;
double obtenSaldoActual(int idCuenta) throws RemoteException;
boolean actualizaSaldo(int idCuenta, double nuevoSaldo) throws RemoteException;
```

#### EjbUsuarios
**JNDI Name:** `ejb/EjbUsuarios`  
**Interface:** [`EjbUsuariosRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbUsuariosRemote.java)

**Métodos principales:**
```java
ObjUsuario autenticarUsuario(String username, String password) throws RemoteException;
Vector obtenUsuarios() throws RemoteException;
boolean agregaUsuario(ObjUsuario usuario) throws RemoteException;
boolean cambiaPassword(int idUsuario, String nuevoPassword) throws RemoteException;
```

### 3.2 Servicios de Operaciones Financieras

#### EjbAportacion
**JNDI Name:** `ejb/EjbAportacion`  
**Interface:** [`EjbAportacionRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbAportacionRemote.java)

**Métodos principales:**
```java
boolean aportarNormal(int idCuenta, double monto, Date fecha) throws RemoteException;
boolean aportarExtraordinaria(int idCuenta, double monto, String concepto) throws RemoteException;
void aportarNormalArrayList(int idGrupo, ArrayList normales, ArrayList reingresos, 
                            ArrayList extraordinarias, Date fecha) throws RemoteException;
Vector obtenAportaciones(int idCuenta, Date fechaInicio, Date fechaFin) throws RemoteException;
```

#### EjbMovimientos
**JNDI Name:** `ejb/EjbMovimientos`  
**Interface:** [`EjbMovimientosRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbMovimientosRemote.java)

**Métodos principales:**
```java
Vector obtenMovimientos(int idCuenta, Date fechaInicio, Date fechaFin) throws RemoteException;
ObjMovimiento obtenMovimiento(int idMovimiento) throws RemoteException;
boolean registraMovimiento(ObjMovimiento movimiento) throws RemoteException;
Vector obtenMovimientosPorTipo(int idCuenta, int tipoMovimiento) throws RemoteException;
```

#### EjbRetiros
**JNDI Name:** `ejb/EjbRetiros`  
**Interface:** [`EjbRetirosRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbRetirosRemote.java)

**Métodos principales:**
```java
int solicitarRetiro(int idParticipante, double monto, int tipoRetiro) throws RemoteException;
boolean autorizarRetiro(int idRetiro, int idAutorizador) throws RemoteException;
boolean rechazarRetiro(int idRetiro, String motivo) throws RemoteException;
Vector obtenRetirosPendientes(int idGrupo) throws RemoteException;
```

#### EjbPrestamos
**JNDI Name:** `ejb/EjbPrestamos`  
**Interface:** [`EjbPrestamosRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPrestamosRemote.java)

**Métodos principales:**
```java
int otorgarPrestamo(int idParticipante, double monto, int plazo, double tasa) throws RemoteException;
boolean registrarPago(int idPrestamo, double monto, Date fecha) throws RemoteException;
Vector obtenPrestamosActivos(int idParticipante) throws RemoteException;
double calculaSaldoPrestamo(int idPrestamo) throws RemoteException;
```

#### EjbIntereses
**JNDI Name:** `ejb/EjbIntereses`  
**Interface:** [`EjbInteresesRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbInteresesRemote.java)

**Métodos principales:**
```java
boolean calcularIntereses(int idGrupo, Date periodo) throws RemoteException;
boolean aplicarIntereses(int idCuenta, double monto) throws RemoteException;
Vector obtenInteresesPorPeriodo(int idCuenta, Date inicio, Date fin) throws RemoteException;
```

### 3.3 Servicios de Reportes

#### EjbEstadoDeCuentaParticipante
**JNDI Name:** `ejb/EjbEstadoDeCuentaParticipante`  
**Interface:** [`EjbEstadoDeCuentaParticipanteRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbEstadoDeCuentaParticipanteRemote.java)

**Métodos principales:**
```java
Hashtable obtenEstadoDeCuenta(int idParticipante, Date fechaInicio, Date fechaFin) throws RemoteException;
Vector obtenTotalesPorFechas(int idParticipante, Date inicio, Date fin) throws RemoteException;
```

#### EjbReporteMovimientosCliente
**JNDI Name:** `ejb/EjbReporteMovimientosCliente`  
**Interface:** [`EjbReporteMovimientosClienteRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbReporteMovimientosClienteRemote.java)

**Métodos principales:**
```java
Vector obtenReporteMovimientos(int idGrupo, Date fechaInicio, Date fechaFin) throws RemoteException;
Hashtable obtenResumenMovimientos(int idGrupo, Date periodo) throws RemoteException;
```

### 3.4 Servicios de Auditoría

#### EjbBitacora
**JNDI Name:** `ejb/EjbBitacora`  
**Interface:** [`EjbBitacoraRemote`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbBitacoraRemote.java)

**Métodos principales:**
```java
boolean registraEvento(String evento, int idUsuario, String descripcion) throws RemoteException;
Vector consultaBitacora(Date fechaInicio, Date fechaFin, int idUsuario) throws RemoteException;
Vector movimientoUsuario(long fechaInicio, long fechaFinal, int idUsuario) throws RemoteException;
```

## 4. Integración mediante JWT

### 4.1 Generación de Tokens

[`NegJWT`](../ModuloWARPluriOne/src/java/sis/neg/NegJWT.java) proporciona funcionalidad para autenticación basada en tokens:

**Estructura del token:**
```json
{
  "header": {
    "alg": "HS256",
    "typ": "JWT"
  },
  "payload": {
    "sub": "username",
    "idUsuario": 123,
    "tipoUsuario": 1,
    "iat": 1234567890,
    "exp": 1234571490
  },
  "signature": "..."
}
```

**Generación:**
```java
public String generarToken(String username, int idUsuario, int tipoUsuario) {
    long ahora = System.currentTimeMillis();
    long expiracion = ahora + (60 * 60 * 1000); // 1 hora
    
    String payload = crearPayload(username, idUsuario, tipoUsuario, ahora, expiracion);
    String firma = firmarPayload(payload, SECRET_KEY);
    
    return encodeBase64(header) + "." + encodeBase64(payload) + "." + firma;
}
```

**Validación:**
```java
public boolean validarToken(String token) {
    String[] partes = token.split("\\.");
    if (partes.length != 3) return false;
    
    String payload = partes[1];
    String firma = partes[2];
    
    // Verificar firma
    String firmaEsperada = firmarPayload(payload, SECRET_KEY);
    if (!firma.equals(firmaEsperada)) return false;
    
    // Verificar expiración
    JSONObject claims = parsePayload(payload);
    long exp = claims.getLong("exp");
    return System.currentTimeMillis() < exp;
}
```

### 4.2 Uso de JWT en APIs

**Endpoint de autenticación:**
```
POST /api/auth/login
Content-Type: application/json

{
  "username": "usuario",
  "password": "contraseña"
}

Response:
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "expiresIn": 3600,
  "usuario": {
    "id": 123,
    "nombre": "Usuario Ejemplo",
    "tipo": 1
  }
}
```

**Uso del token:**
```
GET /api/cuentas/123/saldo
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...

Response:
{
  "idCuenta": 123,
  "saldo": 50000.00,
  "fecha": "2024-01-15"
}
```

## 5. Integración con Base de Datos Externa

### 5.1 DataSource Monex Transaccional

**JNDI Name:** `dcorp.DSDCorpTransaccional`

**Propósito:** Consultas a la base de datos corporativa de Monex

**Uso típico:**
```java
Context ctx = new InitialContext();
DataSource ds = (DataSource) ctx.lookup("dcorp.DSDCorpTransaccional");
Connection conn = ds.getConnection();

try {
    PreparedStatement pstmt = conn.prepareStatement(
        "SELECT * FROM CORPORATIVOS WHERE id_corporativo = ?"
    );
    pstmt.setInt(1, idCorporativo);
    ResultSet rs = pstmt.executeQuery();
    
    // Procesar resultados
} finally {
    conn.close();
}
```

**Casos de uso:**
- Validación de información corporativa
- Consulta de catálogos maestros
- Conciliación de datos
- Reportes consolidados

## 6. Integración de Correo Electrónico

### 6.1 Servicio de Envío de Correos

[`NegEnvioMail`](../ModuloWARPluriOne/src/java/sis/neg/NegEnvioMail.java) encapsula el envío de notificaciones:

**Configuración JavaMail:**
```java
Properties props = new Properties();
props.put("mail.smtp.host", SMTP_HOST);
props.put("mail.smtp.port", SMTP_PORT);
props.put("mail.smtp.auth", "true");
props.put("mail.smtp.starttls.enable", "true");

Session session = Session.getInstance(props, new Authenticator() {
    protected PasswordAuthentication getPasswordAuthentication() {
        return new PasswordAuthentication(SMTP_USER, SMTP_PASSWORD);
    }
});
```

**Envío de correo:**
```java
public boolean enviarNotificacion(String destinatario, String asunto, String cuerpo) {
    try {
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(FROM_EMAIL));
        message.setRecipients(Message.RecipientType.TO, 
                            InternetAddress.parse(destinatario));
        message.setSubject(asunto);
        message.setContent(cuerpo, "text/html; charset=utf-8");
        
        Transport.send(message);
        return true;
    } catch (MessagingException e) {
        log.error("Error enviando correo", e);
        return false;
    }
}
```

### 6.2 Plantillas de Correo

**Tipos de notificaciones:**
- Confirmación de registro
- Solicitud de retiro
- Autorización de retiro
- Estado de cuenta
- Alertas de saldo
- Vencimiento de préstamos
- Procesamiento de aportaciones

**Ejemplo de plantilla:**
```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Notificación PluriOne</title>
</head>
<body>
    <h2>Estimado {NOMBRE_PARTICIPANTE}</h2>
    <p>Le informamos que su solicitud de retiro por ${MONTO} ha sido procesada.</p>
    <p>Folio: {FOLIO_RETIRO}</p>
    <p>Fecha: {FECHA_PROCESO}</p>
    <p>El monto será depositado en su cuenta en un plazo de 3 días hábiles.</p>
</body>
</html>
```

## 7. Integración con Sistema de Archivos

### 7.1 Gestión de Archivos

**Directorios principales:**
```
/web/llave/              - Plantillas y archivos de configuración
/web/imagenes/           - Imágenes de grupos y participantes
/web/resources/          - Recursos estáticos
/temp/uploads/           - Archivos temporales de carga
/procesamiento/          - Archivos en proceso
/procesados/             - Archivos procesados exitosamente
/errores/                - Archivos con errores
```

**Servlet de descarga:**
[`SerDescargaArchivo`](../ModuloWARPluriOne/src/java/sis/ser/SerDescargaArchivo.java)

```java
protected void doGet(HttpServletRequest request, HttpServletResponse response) {
    String archivo = request.getParameter("archivo");
    String ruta = DIRECTORIO_BASE + archivo;
    
    File file = new File(ruta);
    if (!file.exists()) {
        response.sendError(HttpServletResponse.SC_NOT_FOUND);
        return;
    }
    
    response.setContentType(getMimeType(archivo));
    response.setContentLength((int) file.length());
    response.setHeader("Content-Disposition", 
                      "attachment; filename=\"" + file.getName() + "\"");
    
    try (FileInputStream in = new FileInputStream(file);
         OutputStream out = response.getOutputStream()) {
        byte[] buffer = new byte[4096];
        int bytesRead;
        while ((bytesRead = in.read(buffer)) != -1) {
            out.write(buffer, 0, bytesRead);
        }
    }
}
```

### 7.2 Procesamiento de Archivos Batch

**Formatos soportados:**
- CSV (aportaciones, dispersiones)
- TXT (layout fijo)
- Excel (reportes de entrada)

**Validaciones:**
- Estructura del archivo
- Formato de campos
- Totales de control
- Duplicados
- Cuentas existentes

## 8. Contratos de Integración

### 8.1 Objetos de Transferencia de Datos

#### ObjGrupo
```java
public class ObjGrupo implements Serializable {
    private int idGrupo;
    private String nombre;
    private String razonSocial;
    private String rfc;
    private Date fechaAlta;
    private int estatus;
    private int idCorporativo;
    // Getters y Setters
}
```

#### ObjParticipante
```java
public class ObjParticipante implements Serializable {
    private int idParticipante;
    private int idGrupo;
    private String nombre;
    private String apellidoPaterno;
    private String apellidoMaterno;
    private String curp;
    private String rfc;
    private Date fechaNacimiento;
    private Date fechaIngreso;
    private int estatus;
    // Getters y Setters
}
```

#### ObjMovimiento
```java
public class ObjMovimiento implements Serializable {
    private int idMovimiento;
    private int idCuenta;
    private int tipoMovimiento;
    private double monto;
    private Date fechaMovimiento;
    private String descripcion;
    private String referencia;
    private int idUsuario;
    // Getters y Setters
}
```

### 8.2 Códigos de Respuesta

**Operaciones exitosas:**
- `0` - Operación exitosa
- `1` - Registro creado
- `2` - Registro actualizado

**Errores de validación:**
- `-1` - Error general
- `-2` - Datos inválidos
- `-3` - Registro duplicado
- `-4` - Registro no encontrado

**Errores de negocio:**
- `-10` - Saldo insuficiente
- `-11` - Cuenta bloqueada
- `-12` - Operación no permitida
- `-13` - Límite excedido

## 9. Seguridad en Integraciones

### 9.1 Autenticación

**Niveles de autenticación:**
1. **Usuario/Password**: Autenticación básica para usuarios web
2. **JWT**: Tokens para APIs y servicios externos
3. **Certificados**: Para integraciones B2B (futuro)

### 9.2 Autorización

**Validación de permisos:**
```java
public boolean tienePermiso(int idUsuario, String operacion) {
    try {
        EjbPermisosRemote ejb = accesoEJB.inicializaEjbPermisos();
        Vector permisos = ejb.obtenPermisos(idUsuario);
        
        for (Object obj : permisos) {
            ObjPermiso permiso = (ObjPermiso) obj;
            if (permiso.getOperacion().equals(operacion)) {
                return true;
            }
        }
        return false;
    } catch (Exception e) {
        log.error("Error validando permisos", e);
        return false;
    }
}
```

### 9.3 Cifrado de Datos Sensibles

[`Cripto`](../ModuloEJBPluriOne/src/java/sis/neg/Cripto.java) proporciona cifrado simétrico:

```java
public String cifrar(String texto) {
    try {
        Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
        cipher.init(Cipher.ENCRYPT_MODE, secretKey);
        byte[] encrypted = cipher.doFinal(texto.getBytes("UTF-8"));
        return Base64.getEncoder().encodeToString(encrypted);
    } catch (Exception e) {
        throw new RuntimeException("Error cifrando datos", e);
    }
}

public String descifrar(String textoCifrado) {
    try {
        Cipher cipher = Cipher.getInstance("AES/ECB/PKCS5Padding");
        cipher.init(Cipher.DECRYPT_MODE, secretKey);
        byte[] decoded = Base64.getDecoder().decode(textoCifrado);
        byte[] decrypted = cipher.doFinal(decoded);
        return new String(decrypted, "UTF-8");
    } catch (Exception e) {
        throw new RuntimeException("Error descifrando datos", e);
    }
}
```

## 10. Monitoreo y Logging

### 10.1 Logging de Integraciones

**Configuración Log4j:**
```properties
# Logger para integraciones
log4j.logger.sis.ejb=INFO, ejbAppender
log4j.logger.sis.neg=INFO, negAppender

# Appender para EJBs
log4j.appender.ejbAppender=org.apache.log4j.RollingFileAppender
log4j.appender.ejbAppender.File=logs/ejb.log
log4j.appender.ejbAppender.MaxFileSize=10MB
log4j.appender.ejbAppender.MaxBackupIndex=10
log4j.appender.ejbAppender.layout=org.apache.log4j.PatternLayout
log4j.appender.ejbAppender.layout.ConversionPattern=%d{yyyy-MM-dd HH:mm:ss} %-5p %c{1}:%L - %m%n
```

**Logging en código:**
```java
private static final Logger log = Logger.getLogger(EjbGrupos.class);

public boolean agregaGrupo(ObjGrupo grupo) {
    log.info("Iniciando alta de grupo: " + grupo.getNombre());
    try {
        // Lógica de negocio
        log.info("Grupo creado exitosamente. ID: " + grupo.getIdGrupo());
        return true;
    } catch (Exception e) {
        log.error("Error creando grupo", e);
        return false;
    }
}
```

### 10.2 Auditoría de Operaciones

Todas las operaciones críticas se registran en [`EjbBitacora`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbBitacora.java):

```java
public void registrarOperacion(String operacion, int idUsuario, String detalles) {
    try {
        EjbBitacoraRemote bitacora = accesoEJB.inicializaEjbBitacora();
        bitacora.registraEvento(operacion, idUsuario, detalles);
    } catch (Exception e) {
        log.error("Error registrando en bitácora", e);
    }
}
```

## 11. Manejo de Errores

### 11.1 Excepciones Personalizadas

```java
public class PluriOneException extends Exception {
    private int codigoError;
    private String detalles;
    
    public PluriOneException(int codigo, String mensaje, String detalles) {
        super(mensaje);
        this.codigoError = codigo;
        this.detalles = detalles;
    }
}
```

### 11.2 Propagación de Errores

```java
public ObjGrupo obtenGrupo(int idGrupo) throws RemoteException {
    try {
        return mbd.obtenGrupo(idGrupo);
    } catch (SQLException e) {
        log.error("Error obteniendo grupo " + idGrupo, e);
        throw new RemoteException("Error de base de datos", e);
    } catch (Exception e) {
        log.error("Error inesperado", e);
        throw new RemoteException("Error interno del servidor", e);
    }
}
```

## 12. Mejores Prácticas

### 12.1 Uso de EJBs

✅ **Hacer:**
- Usar transacciones CMT cuando sea posible
- Mantener métodos EJB cortos y enfocados
- Validar parámetros de entrada
- Registrar operaciones en bitácora
- Cerrar recursos en bloques finally

❌ **Evitar:**
- Operaciones de larga duración en EJBs
- Mantener estado en EJBs stateless
- Exponer detalles de implementación
- Retornar objetos mutables directamente

### 12.2 Integración Segura

✅ **Hacer:**
- Validar todos los datos de entrada
- Usar PreparedStatements
- Cifrar datos sensibles
- Implementar timeouts
- Registrar intentos de acceso

❌ **Evitar:**
- Concatenar SQL directamente
- Exponer mensajes de error detallados
- Hardcodear credenciales
- Confiar en datos del cliente

## 13. Ejemplos de Integración

### 13.1 Cliente Java

```java
public class PluriOneClient {
    private AccesoEJB accesoEJB;
    
    public PluriOneClient(String host, int port) {
        Properties props = new Properties();
        props.put(Context.INITIAL_CONTEXT_FACTORY, 
                  "weblogic.jndi.WLInitialContextFactory");
        props.put(Context.PROVIDER_URL, "t3://" + host + ":" + port);
        
        this.accesoEJB = new AccesoEJB();
    }
    
    public List<ObjGrupo> obtenerGrupos() throws Exception {
        EjbGruposRemote ejb = accesoEJB.inicializaEjbGrupos();
        Vector grupos = ejb.obtenGrupos();
        return new ArrayList<>(grupos);
    }
    
    public double consultarSaldo(int idCuenta) throws Exception {
        EjbCuentasRemote ejb = accesoEJB.inicializaEjbCuentas();
        return ejb.obtenSaldoActual(idCuenta);
    }
}
```

### 13.2 Cliente REST (Wrapper)

```java
@Path("/api/v1")
public class PluriOneRestAPI {
    private AccesoEJB accesoEJB = new AccesoEJB();
    
    @GET
    @Path("/grupos")
    @Produces(MediaType.APPLICATION_JSON)
    public Response obtenerGrupos() {
        try {
            EjbGruposRemote ejb = accesoEJB.inicializaEjbGrupos();
            Vector grupos = ejb.obtenGrupos();
            return Response.ok(grupos).build();
        } catch (Exception e) {
            return Response.serverError()
                          .entity(new ErrorResponse(e.getMessage()))
                          .build();
        }
    }
    
    @GET
    @Path("/cuentas/{id}/saldo")
    @Produces(MediaType.APPLICATION_JSON)
    public Response consultarSaldo(@PathParam("id") int idCuenta) {
        try {
            EjbCuentasRemote ejb = accesoEJB.inicializaEjbCuentas();
            double saldo = ejb.obtenSaldoActual(idCuenta);
            return Response.ok(new SaldoResponse(idCuenta, saldo)).build();
        } catch (Exception e) {
            return Response.serverError()
                          .entity(new ErrorResponse(e.getMessage()))
                          .build();
        }
    }
}
```

## 14. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Componentes](./arquitectura-componentes.md) - Detalle de EJBs y servicios
- [Arquitectura de Seguridad](./arquitectura-seguridad.md) - Autenticación y autorización
- [Arquitectura de Despliegue](./arquitectura-despliegue.md) - Configuración de JNDI
- [Arquitectura de Datos](./arquitectura-datos.md) - DataSources y persistencia