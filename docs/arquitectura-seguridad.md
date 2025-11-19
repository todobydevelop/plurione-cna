# Arquitectura de Seguridad - PluriOne

## 1. Visión General

Este documento describe los mecanismos de seguridad implementados en PluriOne, incluyendo autenticación, autorización, cifrado de datos, auditoría y mejores prácticas de seguridad.

## 2. Modelo de Seguridad

### 2.1 Capas de Seguridad

```mermaid
graph TB
    subgraph "Capa de Red"
        HTTPS[HTTPS/TLS]
        Firewall[Firewall]
    end
    
    subgraph "Capa de Aplicación"
        Auth[Autenticación]
        Authz[Autorización]
        Session[Gestión de Sesiones]
        JWT[Tokens JWT]
    end
    
    subgraph "Capa de Negocio"
        Validation[Validación de Datos]
        Crypto[Cifrado]
        Audit[Auditoría]
    end
    
    subgraph "Capa de Datos"
        DBAuth[Autenticación BD]
        Encryption[Cifrado en BD]
        Backup[Backup Seguro]
    end
    
    HTTPS --> Auth
    Firewall --> Auth
    Auth --> Authz
    Authz --> Session
    Session --> Validation
    Validation --> Crypto
    Crypto --> Audit
    Audit --> DBAuth
    DBAuth --> Encryption
```

### 2.2 Principios de Seguridad

**Defense in Depth (Defensa en Profundidad):**
- Múltiples capas de seguridad
- Fallo seguro (fail-safe)
- Principio de mínimo privilegio

**Seguridad por Diseño:**
- Validación de entrada en todas las capas
- Sanitización de salida
- Manejo seguro de errores

## 3. Autenticación

### 3.1 Autenticación de Usuarios Web

#### 3.1.1 Flujo de Login

[`NegEntrar`](../ModuloWARPluriOne/src/java/sis/neg/NegEntrar.java) gestiona el proceso de autenticación:

```java
public class NegEntrar {
    public ObjUsuario validarUsuario(String username, String password) {
        // 1. Validar formato de entrada
        if (!validarFormatoUsername(username)) {
            throw new SecurityException("Formato de usuario inválido");
        }
        
        // 2. Obtener usuario de BD
        EjbUsuariosRemote ejb = accesoEJB.inicializaEjbUsuarios();
        ObjUsuario usuario = ejb.obtenUsuarioPorUsername(username);
        
        if (usuario == null) {
            registrarIntentoFallido(username);
            return null;
        }
        
        // 3. Verificar contraseña
        if (!verificarPassword(password, usuario.getPasswordHash())) {
            registrarIntentoFallido(username);
            incrementarContadorFallos(usuario.getIdUsuario());
            return null;
        }
        
        // 4. Verificar estado de cuenta
        if (usuario.getEstatus() != USUARIO_ACTIVO) {
            throw new SecurityException("Usuario inactivo o bloqueado");
        }
        
        // 5. Verificar bloqueo por intentos fallidos
        if (estaBloqueadoPorIntentos(usuario.getIdUsuario())) {
            throw new SecurityException("Usuario bloqueado por intentos fallidos");
        }
        
        // 6. Registrar acceso exitoso
        registrarAccesoExitoso(usuario.getIdUsuario());
        resetearContadorFallos(usuario.getIdUsuario());
        
        return usuario;
    }
}
```

#### 3.1.2 Almacenamiento de Contraseñas

**Hash con Salt:**
```java
public class PasswordUtil {
    private static final int SALT_LENGTH = 32;
    private static final int ITERATIONS = 10000;
    
    public static String hashPassword(String password) {
        // Generar salt aleatorio
        byte[] salt = generateSalt();
        
        // Hash con PBKDF2
        byte[] hash = pbkdf2(password, salt, ITERATIONS);
        
        // Combinar salt + hash
        byte[] combined = new byte[salt.length + hash.length];
        System.arraycopy(salt, 0, combined, 0, salt.length);
        System.arraycopy(hash, 0, combined, salt.length, hash.length);
        
        // Codificar en Base64
        return Base64.getEncoder().encodeToString(combined);
    }
    
    public static boolean verifyPassword(String password, String storedHash) {
        byte[] combined = Base64.getDecoder().decode(storedHash);
        
        // Extraer salt
        byte[] salt = new byte[SALT_LENGTH];
        System.arraycopy(combined, 0, salt, 0, SALT_LENGTH);
        
        // Extraer hash almacenado
        byte[] storedHashBytes = new byte[combined.length - SALT_LENGTH];
        System.arraycopy(combined, SALT_LENGTH, storedHashBytes, 0, storedHashBytes.length);
        
        // Calcular hash de la contraseña proporcionada
        byte[] calculatedHash = pbkdf2(password, salt, ITERATIONS);
        
        // Comparación en tiempo constante
        return MessageDigest.isEqual(storedHashBytes, calculatedHash);
    }
}
```

#### 3.1.3 Políticas de Contraseñas

**Requisitos:**
- Longitud mínima: 8 caracteres
- Al menos una mayúscula
- Al menos una minúscula
- Al menos un número
- Al menos un carácter especial
- No puede contener el nombre de usuario
- No puede ser una de las últimas 5 contraseñas

**Validación:**
```java
public class PasswordPolicy {
    private static final int MIN_LENGTH = 8;
    private static final String REGEX = 
        "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$";
    
    public static boolean validarPassword(String password, String username) {
        // Longitud mínima
        if (password.length() < MIN_LENGTH) {
            return false;
        }
        
        // Complejidad
        if (!password.matches(REGEX)) {
            return false;
        }
        
        // No contiene username
        if (password.toLowerCase().contains(username.toLowerCase())) {
            return false;
        }
        
        return true;
    }
}
```

#### 3.1.4 Bloqueo por Intentos Fallidos

**Configuración:**
- Máximo de intentos: 5
- Tiempo de bloqueo: 30 minutos
- Reset automático tras login exitoso

```java
public class LoginAttemptService {
    private static final int MAX_ATTEMPTS = 5;
    private static final long LOCK_TIME_DURATION = 30 * 60 * 1000; // 30 minutos
    
    public void loginFailed(int idUsuario) {
        int attempts = getAttempts(idUsuario) + 1;
        updateAttempts(idUsuario, attempts);
        
        if (attempts >= MAX_ATTEMPTS) {
            lockUser(idUsuario, System.currentTimeMillis() + LOCK_TIME_DURATION);
        }
    }
    
    public boolean isBlocked(int idUsuario) {
        Long lockTime = getLockTime(idUsuario);
        if (lockTime == null) {
            return false;
        }
        
        if (System.currentTimeMillis() > lockTime) {
            unlockUser(idUsuario);
            return false;
        }
        
        return true;
    }
    
    public void loginSucceeded(int idUsuario) {
        resetAttempts(idUsuario);
        unlockUser(idUsuario);
    }
}
```

### 3.2 Autenticación mediante JWT

#### 3.2.1 Generación de Tokens

[`NegJWT`](../ModuloWARPluriOne/src/java/sis/neg/NegJWT.java) implementa JWT:

```java
public class NegJWT {
    private static final String SECRET_KEY = "your-256-bit-secret"; // Debe estar en configuración segura
    private static final long EXPIRATION_TIME = 3600000; // 1 hora
    
    public String generarToken(ObjUsuario usuario) {
        long now = System.currentTimeMillis();
        long expiration = now + EXPIRATION_TIME;
        
        // Crear claims
        Map<String, Object> claims = new HashMap<>();
        claims.put("sub", usuario.getUsername());
        claims.put("idUsuario", usuario.getIdUsuario());
        claims.put("tipoUsuario", usuario.getTipoUsuario());
        claims.put("iat", now / 1000);
        claims.put("exp", expiration / 1000);
        
        // Crear token
        return Jwts.builder()
            .setClaims(claims)
            .signWith(SignatureAlgorithm.HS256, SECRET_KEY)
            .compact();
    }
    
    public Claims validarToken(String token) {
        try {
            return Jwts.parser()
                .setSigningKey(SECRET_KEY)
                .parseClaimsJws(token)
                .getBody();
        } catch (ExpiredJwtException e) {
            throw new SecurityException("Token expirado");
        } catch (JwtException e) {
            throw new SecurityException("Token inválido");
        }
    }
}
```

#### 3.2.2 Uso de JWT en APIs

**Filtro de autenticación:**
```java
public class JWTAuthenticationFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, 
                        FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String authHeader = httpRequest.getHeader("Authorization");
        
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            httpResponse.sendError(HttpServletResponse.SC_UNAUTHORIZED, 
                                  "Token no proporcionado");
            return;
        }
        
        String token = authHeader.substring(7);
        
        try {
            Claims claims = negJWT.validarToken(token);
            
            // Agregar información del usuario al request
            httpRequest.setAttribute("idUsuario", claims.get("idUsuario"));
            httpRequest.setAttribute("username", claims.getSubject());
            httpRequest.setAttribute("tipoUsuario", claims.get("tipoUsuario"));
            
            chain.doFilter(request, response);
        } catch (SecurityException e) {
            httpResponse.sendError(HttpServletResponse.SC_UNAUTHORIZED, 
                                  e.getMessage());
        }
    }
}
```

## 4. Autorización

### 4.1 Modelo de Permisos

**Estructura:**
```
Usuario → Tipo de Usuario → Permisos
Usuario → Permisos Individuales (override)
```

**Tipos de usuario:**
- **Administrador (1)**: Acceso completo
- **Operador (2)**: Operaciones del día a día
- **Cliente (3)**: Consultas y reportes propios
- **Participante (4)**: Consulta de información personal

### 4.2 Gestión de Permisos

[`EjbPermisos`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbPermisos.java) gestiona los permisos:

```java
public class EjbPermisos {
    public boolean tienePermiso(int idUsuario, String operacion) {
        // 1. Obtener permisos del usuario
        Vector permisos = obtenPermisos(idUsuario);
        
        // 2. Verificar permiso específico
        for (Object obj : permisos) {
            ObjPermiso permiso = (ObjPermiso) obj;
            if (permiso.getOperacion().equals(operacion) && permiso.isActivo()) {
                return true;
            }
        }
        
        // 3. Verificar permisos por tipo de usuario
        ObjUsuario usuario = obtenUsuario(idUsuario);
        Vector permisosGrupo = obtenPermisosPorTipo(usuario.getTipoUsuario());
        
        for (Object obj : permisosGrupo) {
            ObjPermiso permiso = (ObjPermiso) obj;
            if (permiso.getOperacion().equals(operacion) && permiso.isActivo()) {
                return true;
            }
        }
        
        return false;
    }
}
```

### 4.3 Anotaciones de Seguridad

**Decorador de métodos:**
```java
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
public @interface RequierePermiso {
    String value();
}

// Uso
@RequierePermiso("CREAR_GRUPO")
public boolean agregarGrupo(ObjGrupo grupo) {
    // Implementación
}
```

**Interceptor:**
```java
public class SecurityInterceptor {
    public Object checkPermission(InvocationContext ctx) throws Exception {
        Method method = ctx.getMethod();
        RequierePermiso annotation = method.getAnnotation(RequierePermiso.class);
        
        if (annotation != null) {
            int idUsuario = getCurrentUserId();
            String operacion = annotation.value();
            
            if (!ejbPermisos.tienePermiso(idUsuario, operacion)) {
                throw new SecurityException("Permiso denegado: " + operacion);
            }
        }
        
        return ctx.proceed();
    }
}
```

### 4.4 Control de Acceso a Datos

**Row-Level Security:**
```java
public Vector obtenGrupos(int idUsuario) {
    ObjUsuario usuario = obtenUsuario(idUsuario);
    
    switch (usuario.getTipoUsuario()) {
        case ADMINISTRADOR:
            // Ver todos los grupos
            return obtenTodosLosGrupos();
            
        case OPERADOR:
            // Ver grupos asignados
            return obtenGruposAsignados(idUsuario);
            
        case CLIENTE:
            // Ver solo su grupo
            return obtenGrupoPorUsuario(idUsuario);
            
        default:
            return new Vector();
    }
}
```

## 5. Gestión de Sesiones

### 5.1 Configuración de Sesiones HTTP

**web.xml:**
```xml
<session-config>
    <session-timeout>40</session-timeout>
    <cookie-config>
        <http-only>true</http-only>
        <secure>true</secure>
        <max-age>2400</max-age>
    </cookie-config>
    <tracking-mode>COOKIE</tracking-mode>
</session-config>
```

### 5.2 Gestión de Sesión

```java
public class SessionManager {
    public void iniciarSesion(HttpServletRequest request, ObjUsuario usuario) {
        HttpSession session = request.getSession(true);
        
        // Regenerar ID de sesión (prevenir session fixation)
        request.changeSessionId();
        
        // Almacenar información del usuario
        session.setAttribute("usuario", usuario);
        session.setAttribute("idUsuario", usuario.getIdUsuario());
        session.setAttribute("tipoUsuario", usuario.getTipoUsuario());
        session.setAttribute("loginTime", System.currentTimeMillis());
        
        // Configurar timeout
        session.setMaxInactiveInterval(40 * 60); // 40 minutos
        
        // Registrar en auditoría
        registrarInicioSesion(usuario.getIdUsuario(), request.getRemoteAddr());
    }
    
    public void cerrarSesion(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            int idUsuario = (Integer) session.getAttribute("idUsuario");
            
            // Registrar cierre de sesión
            registrarCierreSesion(idUsuario);
            
            // Invalidar sesión
            session.invalidate();
        }
    }
    
    public boolean validarSesion(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        
        if (session == null) {
            return false;
        }
        
        Object usuario = session.getAttribute("usuario");
        if (usuario == null) {
            return false;
        }
        
        // Verificar timeout de inactividad
        long loginTime = (Long) session.getAttribute("loginTime");
        long now = System.currentTimeMillis();
        long maxInactive = session.getMaxInactiveInterval() * 1000;
        
        if (now - loginTime > maxInactive) {
            session.invalidate();
            return false;
        }
        
        return true;
    }
}
```

### 5.3 Filtro de Sesión

```java
public class SessionValidationFilter implements Filter {
    private static final String[] EXCLUDED_PATHS = {
        "/login.jsp", "/api/auth/login", "/resources/", "/css/", "/js/"
    };
    
    public void doFilter(ServletRequest request, ServletResponse response, 
                        FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        String path = httpRequest.getRequestURI();
        
        // Excluir rutas públicas
        if (isExcluded(path)) {
            chain.doFilter(request, response);
            return;
        }
        
        // Validar sesión
        if (!sessionManager.validarSesion(httpRequest)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
            return;
        }
        
        chain.doFilter(request, response);
    }
}
```

## 6. Cifrado de Datos

### 6.1 Cifrado Simétrico

[`Cripto`](../ModuloEJBPluriOne/src/java/sis/neg/Cripto.java) proporciona cifrado AES:

```java
public class Cripto {
    private static final String ALGORITHM = "AES/CBC/PKCS5Padding";
    private static final int KEY_SIZE = 256;
    private static final int IV_SIZE = 16;
    
    private SecretKey secretKey;
    
    public Cripto() {
        // Cargar clave desde configuración segura
        this.secretKey = loadSecretKey();
    }
    
    public String cifrar(String texto) throws Exception {
        // Generar IV aleatorio
        byte[] iv = generateIV();
        IvParameterSpec ivSpec = new IvParameterSpec(iv);
        
        // Cifrar
        Cipher cipher = Cipher.getInstance(ALGORITHM);
        cipher.init(Cipher.ENCRYPT_MODE, secretKey, ivSpec);
        byte[] encrypted = cipher.doFinal(texto.getBytes(StandardCharsets.UTF_8));
        
        // Combinar IV + datos cifrados
        byte[] combined = new byte[iv.length + encrypted.length];
        System.arraycopy(iv, 0, combined, 0, iv.length);
        System.arraycopy(encrypted, 0, combined, iv.length, encrypted.length);
        
        // Codificar en Base64
        return Base64.getEncoder().encodeToString(combined);
    }
    
    public String descifrar(String textoCifrado) throws Exception {
        byte[] combined = Base64.getDecoder().decode(textoCifrado);
        
        // Extraer IV
        byte[] iv = new byte[IV_SIZE];
        System.arraycopy(combined, 0, iv, 0, IV_SIZE);
        IvParameterSpec ivSpec = new IvParameterSpec(iv);
        
        // Extraer datos cifrados
        byte[] encrypted = new byte[combined.length - IV_SIZE];
        System.arraycopy(combined, IV_SIZE, encrypted, 0, encrypted.length);
        
        // Descifrar
        Cipher cipher = Cipher.getInstance(ALGORITHM);
        cipher.init(Cipher.DECRYPT_MODE, secretKey, ivSpec);
        byte[] decrypted = cipher.doFinal(encrypted);
        
        return new String(decrypted, StandardCharsets.UTF_8);
    }
    
    private byte[] generateIV() {
        byte[] iv = new byte[IV_SIZE];
        new SecureRandom().nextBytes(iv);
        return iv;
    }
}
```

### 6.2 Datos a Cifrar

**Información sensible:**
- Contraseñas (hash, no cifrado)
- Números de cuenta bancaria
- CURP completo (almacenar solo últimos 4 dígitos en claro)
- RFC
- Información médica
- Datos de beneficiarios

**Ejemplo de uso:**
```java
public void guardarParticipante(ObjParticipante participante) {
    Cripto cripto = new Cripto();
    
    // Cifrar datos sensibles
    String curpCifrado = cripto.cifrar(participante.getCurp());
    String rfcCifrado = cripto.cifrar(participante.getRfc());
    
    participante.setCurpCifrado(curpCifrado);
    participante.setRfcCifrado(rfcCifrado);
    
    // Guardar en BD
    mbd.insertarParticipante(participante);
}
```

## 7. Protección contra Vulnerabilidades

### 7.1 SQL Injection

**Usar PreparedStatements:**
```java
// ❌ INCORRECTO - Vulnerable a SQL Injection
String sql = "SELECT * FROM USUARIOS WHERE username = '" + username + "'";
Statement stmt = conn.createStatement();
ResultSet rs = stmt.executeQuery(sql);

// ✅ CORRECTO - Protegido
String sql = "SELECT * FROM USUARIOS WHERE username = ?";
PreparedStatement pstmt = conn.prepareStatement(sql);
pstmt.setString(1, username);
ResultSet rs = pstmt.executeQuery();
```

### 7.2 Cross-Site Scripting (XSS)

**Sanitización de salida:**
```java
public class XSSUtil {
    public static String sanitize(String input) {
        if (input == null) {
            return null;
        }
        
        return input
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#x27;")
            .replace("/", "&#x2F;");
    }
}

// Uso en JSP
<c:out value="${param.nombre}" escapeXml="true"/>
```

### 7.3 Cross-Site Request Forgery (CSRF)

**Token CSRF:**
```java
public class CSRFTokenManager {
    public String generateToken(HttpSession session) {
        String token = UUID.randomUUID().toString();
        session.setAttribute("csrfToken", token);
        return token;
    }
    
    public boolean validateToken(HttpServletRequest request) {
        String sessionToken = (String) request.getSession().getAttribute("csrfToken");
        String requestToken = request.getParameter("csrfToken");
        
        return sessionToken != null && sessionToken.equals(requestToken);
    }
}
```

**Uso en formularios:**
```jsp
<form method="POST" action="procesarOperacion.jsp">
    <input type="hidden" name="csrfToken" value="${csrfToken}"/>
    <!-- Otros campos -->
</form>
```

### 7.4 Path Traversal

**Validación de rutas:**
```java
public class FileSecurityUtil {
    private static final String BASE_DIR = "/data/plurione/";
    
    public static File getSecureFile(String filename) throws SecurityException {
        File file = new File(BASE_DIR, filename);
        
        try {
            String canonicalPath = file.getCanonicalPath();
            String canonicalBase = new File(BASE_DIR).getCanonicalPath();
            
            if (!canonicalPath.startsWith(canonicalBase)) {
                throw new SecurityException("Path traversal attempt detected");
            }
            
            return file;
        } catch (IOException e) {
            throw new SecurityException("Invalid file path", e);
        }
    }
}
```

## 8. Auditoría y Logging

### 8.1 Registro de Eventos de Seguridad

[`EjbBitacora`](../ModuloEJBPluriOne/src/java/sis/ejb/EjbBitacora.java) registra eventos:

```java
public class SecurityAuditService {
    public void registrarLoginExitoso(int idUsuario, String ip) {
        ejbBitacora.registraEvento(
            "LOGIN_EXITOSO",
            idUsuario,
            "Login exitoso desde IP: " + ip
        );
    }
    
    public void registrarLoginFallido(String username, String ip) {
        ejbBitacora.registraEvento(
            "LOGIN_FALLIDO",
            0,
            "Intento fallido para usuario: " + username + " desde IP: " + ip
        );
    }
    
    public void registrarCambioPassword(int idUsuario) {
        ejbBitacora.registraEvento(
            "CAMBIO_PASSWORD",
            idUsuario,
            "Usuario cambió su contraseña"
        );
    }
    
    public void registrarAccesoDenegado(int idUsuario, String recurso) {
        ejbBitacora.registraEvento(
            "ACCESO_DENEGADO",
            idUsuario,
            "Intento de acceso denegado a: " + recurso
        );
    }
    
    public void registrarOperacionSensible(int idUsuario, String operacion, String detalles) {
        ejbBitacora.registraEvento(
            operacion,
            idUsuario,
            detalles
        );
    }
}
```

### 8.2 Eventos a Auditar

**Eventos de autenticación:**
- Login exitoso
- Login fallido
- Logout
- Cambio de contraseña
- Bloqueo de cuenta
- Desbloqueo de cuenta

**Eventos de autorización:**
- Acceso denegado
- Cambio de permisos
- Cambio de rol

**Eventos de datos:**
- Creación de registros sensibles
- Modificación de datos críticos
- Eliminación de registros
- Exportación de datos

## 9. Configuración de Seguridad en WebLogic

### 9.1 SSL/TLS

**Configuración de certificado:**
```bash
# Generar keystore
keytool -genkey -alias plurione -keyalg RSA -keysize 2048 \
  -keystore plurione.jks -validity 365

# Importar certificado
keytool -import -alias plurione -file plurione.cer \
  -keystore plurione.jks
```

**Configuración en WebLogic:**
```xml
<Server>
    <SSL>
        <Name>AdminServer</Name>
        <Enabled>true</Enabled>
        <ListenPort>7002</ListenPort>
        <ServerPrivateKeyAlias>plurione</ServerPrivateKeyAlias>
        <ServerPrivateKeyPassPhraseEncrypted>encrypted_password</ServerPrivateKeyPassPhraseEncrypted>
    </SSL>
</Server>
```

### 9.2 Seguridad de EJB

**ejb-jar.xml:**
```xml
<assembly-descriptor>
    <security-role>
        <role-name>Administrador</role-name>
    </security-role>
    <security-role>
        <role-name>Operador</role-name>
    </security-role>
    
    <method-permission>
        <role-name>Administrador</role-name>
        <method>
            <ejb-name>EjbGrupos</ejb-name>
            <method-name>*</method-name>
        </method>
    </method-permission>
    
    <method-permission>
        <role-name>Operador</role-name>
        <method>
            <ejb-name>EjbGrupos</ejb-name>
            <method-name>obtenGrupos</method-name>
        </method>
    </method-permission>
</assembly-descriptor>
```

## 10. Mejores Prácticas

### 10.1 Desarrollo Seguro

✅ **Hacer:**
- Validar toda entrada de usuario
- Usar PreparedStatements
- Implementar principio de mínimo privilegio
- Cifrar datos sensibles
- Registrar eventos de seguridad
- Mantener dependencias actualizadas
- Realizar code reviews de seguridad

❌ **Evitar:**
- Hardcodear credenciales
- Confiar en datos del cliente
- Exponer stack traces al usuario
- Usar algoritmos de cifrado débiles
- Almacenar contraseñas en texto plano
- Deshabilitar validaciones de seguridad

### 10.2 Configuración Segura

**Archivo de propiedades seguro:**
```properties
# NO incluir en control de versiones
# Usar variables de ambiente o vault

# Base de datos
db.host=${DB_HOST}
db.port=${DB_PORT}
db.user=${DB_USER}
db.password=${DB_PASSWORD}

# Cifrado
crypto.key=${CRYPTO_KEY}
jwt.secret=${JWT_SECRET}

# SMTP
smtp.host=${SMTP_HOST}
smtp.user=${SMTP_USER}
smtp.password=${SMTP_PASSWORD}
```

### 10.3 Gestión de Secretos

**Usar WebLogic Credential Store:**
```bash
# Crear credential
wlst.sh
connect('weblogic', 'password', 't3://localhost:7001')
createCred(map="plurione", key="db.password", user="plurione_user", password="secure_password")
disconnect()
exit()
```

**Acceso desde código:**
```java
public String getPassword() throws Exception {
    InitialContext ctx = new InitialContext();
    CredentialMapper mapper = (CredentialMapper) ctx.lookup("weblogic.security.CredentialMapper");
    PasswordCredential cred = mapper.getPasswordCredential("plurione", "db.password");
    return new String(cred.getPassword());
}
```

## 11. Checklist de Seguridad

### 11.1 Pre-Despliegue

- [ ] Contraseñas seguras configuradas
- [ ] Certificados SSL instalados
- [ ] Cifrado de datos sensibles implementado
- [ ] Validación de entrada en todas las capas
- [ ] Auditoría configurada
- [ ] Permisos de archivos correctos
- [ ] Firewall configurado
- [ ] Backup de seguridad configurado

### 11.2 Post-Despliegue

- [ ] Cambiar contraseñas por defecto
- [ ] Verificar logs de seguridad
- [ ] Probar autenticación y autorización
- [ ] Verificar cifrado SSL
- [ ] Revisar permisos de usuarios
- [ ] Probar recuperación de desastres
- [ ] Documentar configuración de seguridad

## 12. Respuesta a Incidentes

### 12.1 Detección

**Monitorear:**
- Intentos de login fallidos
- Accesos denegados frecuentes
- Patrones de acceso anormales
- Errores de seguridad en logs
- Cambios no autorizados

### 12.2 Procedimiento de Respuesta

1. **Identificación:** Detectar y confirmar el incidente
2. **Contención:** Aislar sistemas afectados
3. **Erradicación:** Eliminar la amenaza
4. **Recuperación:** Restaurar operaciones normales
5. **Lecciones aprendidas:** Documentar y mejorar

## 13. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Componentes](./arquitectura-componentes.md) - Componentes de seguridad
- [Arquitectura de Datos](./arquitectura-datos.md) - Seguridad de base de datos
- [Arquitectura de Despliegue](./arquitectura-despliegue.md) - Configuración segura
- [Arquitectura de Infraestructura](./arquitectura-infraestructura.md) - Seguridad de red