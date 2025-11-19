# Arquitectura de Datos - PluriOne

## 1. Visión General

PluriOne utiliza Oracle Database como sistema de gestión de base de datos principal, con acceso mediante JDBC puro (sin ORM). La persistencia se gestiona manualmente a través de la capa [`sis.mbd.*`](../ModuloEJBPluriOne/src/java/sis/mbd).

## 2. Fuentes de Datos (DataSources)

### 2.1 DataSource Principal - PluriOne

**Nombre JNDI:** `pluriOnePool`

**Propósito:** Base de datos principal de la aplicación PluriOne

**Configuración:**
- **Tipo:** Oracle Database
- **Pool de conexiones:** Gestionado por WebLogic
- **Transacciones:** Soporte XA para transacciones distribuidas
- **Uso:** Todas las operaciones CRUD de la aplicación

**Acceso desde código:**
```java
Context ctx = new InitialContext();
DataSource ds = (DataSource) ctx.lookup("pluriOnePool");
Connection conn = ds.getConnection();
```

### 2.2 DataSource Transaccional Monex

**Nombre JNDI:** `dcorp.DSDCorpTransaccional`

**Propósito:** Base de datos corporativa de Monex para consultas cruzadas

**Configuración:**
- **Tipo:** Oracle Database
- **Pool de conexiones:** Gestionado por WebLogic
- **Modo:** Solo lectura (consultas)
- **Uso:** Integración con sistemas corporativos de Monex

**Casos de uso:**
- Validación de información corporativa
- Consultas de datos maestros
- Conciliación de información

## 3. Modelo de Datos Conceptual

### 3.1 Entidades Principales

```mermaid
erDiagram
    GRUPOS ||--o{ PARTICIPANTES : contiene
    GRUPOS ||--o{ CUENTAS : posee
    PARTICIPANTES ||--o{ CUENTAS : tiene
    CUENTAS ||--o{ MOVIMIENTOS : registra
    CUENTAS ||--o{ APORTACIONES : recibe
    CUENTAS ||--o{ RETIROS : procesa
    CUENTAS ||--o{ PRESTAMOS : otorga
    USUARIOS ||--o{ GRUPOS : administra
    USUARIOS ||--o{ PERMISOS : tiene
    GRUPOS ||--o{ CORPORATIVOS : pertenece
    PARTICIPANTES ||--o{ BENEFICIARIOS : designa
    PARTICIPANTES ||--o{ DOCUMENTOS : adjunta
    CUENTAS ||--o{ INTERESES : genera
    
    GRUPOS {
        int id_grupo PK
        string nombre
        string razon_social
        string rfc
        date fecha_alta
        int estatus
        int id_corporativo FK
    }
    
    PARTICIPANTES {
        int id_participante PK
        int id_grupo FK
        string nombre
        string apellido_paterno
        string apellido_materno
        string curp
        string rfc
        date fecha_nacimiento
        date fecha_ingreso
        int estatus
    }
    
    CUENTAS {
        int id_cuenta PK
        int id_participante FK
        int id_grupo FK
        string numero_cuenta
        decimal saldo_actual
        date fecha_apertura
        int tipo_cuenta
        int estatus
    }
    
    MOVIMIENTOS {
        int id_movimiento PK
        int id_cuenta FK
        int tipo_movimiento FK
        decimal monto
        date fecha_movimiento
        string descripcion
        string referencia
        int id_usuario FK
    }
    
    USUARIOS {
        int id_usuario PK
        string username
        string password
        string nombre
        string email
        int tipo_usuario
        int estatus
        date fecha_alta
    }
```

### 3.2 Dominios de Datos

#### Gestión de Grupos y Empresas
- **GRUPOS**: Empresas cliente
- **CORPORATIVOS**: Agrupaciones corporativas
- **RELACION_CORPORATIVOS**: Relaciones entre grupos y corporativos
- **PARAMETROS_CUENTAS**: Configuración por grupo

#### Gestión de Participantes
- **PARTICIPANTES**: Empleados/participantes
- **BENEFICIARIOS**: Beneficiarios designados
- **SEGUROS**: Información de seguros
- **DOCUMENTOS_PARTICIPANTES**: Documentación adjunta

#### Gestión de Cuentas y Movimientos
- **CUENTAS**: Cuentas individuales
- **MOVIMIENTOS**: Registro de transacciones
- **TIPO_MOVIMIENTOS**: Catálogo de tipos de movimiento
- **MOVIMIENTOS_VISIBLES**: Vista de movimientos para clientes

#### Operaciones Financieras
- **APORTACIONES**: Aportaciones normales y extraordinarias
- **RETIROS**: Solicitudes y procesamiento de retiros
- **PRESTAMOS**: Préstamos otorgados
- **INTERESES**: Cálculo y aplicación de intereses
- **LIQUIDACIONES**: Liquidaciones procesadas
- **PREPAGOS**: Prepagos de préstamos

#### Administración y Seguridad
- **USUARIOS**: Usuarios del sistema
- **PERMISOS**: Permisos individuales
- **PERMISOS_GRUPO**: Permisos por grupo de usuarios
- **BITACORA**: Auditoría de operaciones
- **BITACORA_ARCHIVOS**: Auditoría de archivos procesados
- **BITACORA_DESCRIPCION**: Descripciones de eventos

#### Catálogos y Parámetros
- **PARAMETROS**: Parámetros del sistema
- **FONDOS**: Fondos de inversión
- **INDICES**: Índices financieros
- **TIPO_PARAMETROS_CUENTAS**: Tipos de parámetros

## 4. Estrategia de Persistencia

### 4.1 Patrón DAO (Data Access Object)

Cada clase en [`sis.mbd.*`](../ModuloEJBPluriOne/src/java/sis/mbd) implementa el patrón DAO:

```java
public class MbdGrupos {
    // Operaciones CRUD
    public ObjGrupo obtenGrupo(int idGrupo) { ... }
    public boolean agregaGrupo(ObjGrupo grupo) { ... }
    public boolean actualizaGrupo(ObjGrupo grupo) { ... }
    public boolean eliminaGrupo(int idGrupo) { ... }
    
    // Consultas especializadas
    public Vector obtenGruposPorCorporativo(int idCorporativo) { ... }
    public Vector obtenGruposActivos() { ... }
}
```

### 4.2 Gestión de Conexiones

**Obtención de conexión:**
```java
Context ctx = new InitialContext();
DataSource ds = (DataSource) ctx.lookup("pluriOnePool");
Connection conn = ds.getConnection();
```

**Patrón de uso:**
```java
Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;
try {
    conn = getConnection();
    pstmt = conn.prepareStatement(sql);
    // Configurar parámetros
    rs = pstmt.executeQuery();
    // Procesar resultados
} catch (SQLException e) {
    // Manejo de errores
} finally {
    // Cerrar recursos en orden inverso
    if (rs != null) rs.close();
    if (pstmt != null) pstmt.close();
    if (conn != null) conn.close();
}
```

### 4.3 Transacciones

**Transacciones gestionadas por contenedor (CMT):**
- Los EJBs tienen transacciones automáticas
- Atributo: `Required` (definido en [`ejb-jar.xml`](../ModuloEJBPluriOne/src/conf/ejb-jar.xml))
- Commit/Rollback automático al finalizar el método EJB

**Transacciones manuales (cuando es necesario):**
```java
conn.setAutoCommit(false);
try {
    // Operaciones múltiples
    pstmt1.executeUpdate();
    pstmt2.executeUpdate();
    conn.commit();
} catch (SQLException e) {
    conn.rollback();
    throw e;
}
```

### 4.4 Mapeo de Resultados

**Mapeo manual de ResultSet a objetos:**
```java
private ObjGrupo mapResultSetToGrupo(ResultSet rs) throws SQLException {
    ObjGrupo grupo = new ObjGrupo();
    grupo.setIdGrupo(rs.getInt("id_grupo"));
    grupo.setNombre(rs.getString("nombre"));
    grupo.setRazonSocial(rs.getString("razon_social"));
    grupo.setRfc(rs.getString("rfc"));
    grupo.setFechaAlta(rs.getDate("fecha_alta"));
    grupo.setEstatus(rs.getInt("estatus"));
    return grupo;
}
```

## 5. Stored Procedures y Funciones

### 5.1 Procedimientos Almacenados Principales

La aplicación utiliza stored procedures para operaciones complejas:

| Procedimiento | Propósito |
|---------------|-----------|
| `SP_PROCESA_APORTACIONES` | Procesamiento batch de aportaciones |
| `SP_CALCULA_INTERESES` | Cálculo de intereses por período |
| `SP_GENERA_DISPERSION` | Generación de dispersiones |
| `SP_APLICA_LIQUIDACION` | Aplicación de liquidaciones |
| `SP_CONCILIA_MOVIMIENTOS` | Conciliación de movimientos |

### 5.2 Invocación desde Java

```java
CallableStatement cstmt = null;
try {
    cstmt = conn.prepareCall("{call SP_PROCESA_APORTACIONES(?, ?, ?)}");
    cstmt.setInt(1, idGrupo);
    cstmt.setDate(2, fechaProceso);
    cstmt.registerOutParameter(3, Types.INTEGER);
    cstmt.execute();
    int resultado = cstmt.getInt(3);
} finally {
    if (cstmt != null) cstmt.close();
}
```

## 6. Consultas SQL Comunes

### 6.1 Consultas de Saldos

```sql
-- Saldo actual de una cuenta
SELECT saldo_actual, fecha_ultimo_movimiento
FROM CUENTAS
WHERE id_cuenta = ?

-- Saldo histórico por fecha
SELECT SUM(CASE WHEN tipo_movimiento IN (1,2,3) THEN monto ELSE -monto END) as saldo
FROM MOVIMIENTOS
WHERE id_cuenta = ?
  AND fecha_movimiento <= ?
```

### 6.2 Consultas de Movimientos

```sql
-- Movimientos por período
SELECT m.*, tm.descripcion as tipo_desc
FROM MOVIMIENTOS m
INNER JOIN TIPO_MOVIMIENTOS tm ON m.tipo_movimiento = tm.id_tipo
WHERE m.id_cuenta = ?
  AND m.fecha_movimiento BETWEEN ? AND ?
ORDER BY m.fecha_movimiento DESC

-- Movimientos visibles para cliente
SELECT * FROM MOVIMIENTOS_VISIBLES
WHERE id_cuenta = ?
  AND fecha_movimiento BETWEEN ? AND ?
```

### 6.3 Consultas de Participantes

```sql
-- Participantes activos de un grupo
SELECT p.*, c.numero_cuenta, c.saldo_actual
FROM PARTICIPANTES p
LEFT JOIN CUENTAS c ON p.id_participante = c.id_participante
WHERE p.id_grupo = ?
  AND p.estatus = 1
ORDER BY p.apellido_paterno, p.apellido_materno, p.nombre

-- Búsqueda de participante
SELECT * FROM PARTICIPANTES
WHERE (UPPER(nombre) LIKE ? OR UPPER(apellido_paterno) LIKE ?)
  AND id_grupo = ?
```

## 7. Índices y Optimización

### 7.1 Índices Recomendados

**Tablas principales:**
```sql
-- GRUPOS
CREATE INDEX idx_grupos_corporativo ON GRUPOS(id_corporativo);
CREATE INDEX idx_grupos_estatus ON GRUPOS(estatus);

-- PARTICIPANTES
CREATE INDEX idx_part_grupo ON PARTICIPANTES(id_grupo);
CREATE INDEX idx_part_curp ON PARTICIPANTES(curp);
CREATE INDEX idx_part_estatus ON PARTICIPANTES(estatus);

-- CUENTAS
CREATE INDEX idx_cuentas_participante ON CUENTAS(id_participante);
CREATE INDEX idx_cuentas_grupo ON CUENTAS(id_grupo);
CREATE INDEX idx_cuentas_numero ON CUENTAS(numero_cuenta);

-- MOVIMIENTOS
CREATE INDEX idx_mov_cuenta ON MOVIMIENTOS(id_cuenta);
CREATE INDEX idx_mov_fecha ON MOVIMIENTOS(fecha_movimiento);
CREATE INDEX idx_mov_tipo ON MOVIMIENTOS(tipo_movimiento);
CREATE INDEX idx_mov_cuenta_fecha ON MOVIMIENTOS(id_cuenta, fecha_movimiento);
```

### 7.2 Estrategias de Optimización

**Paginación de resultados:**
```sql
SELECT * FROM (
    SELECT a.*, ROWNUM rnum FROM (
        SELECT * FROM MOVIMIENTOS
        WHERE id_cuenta = ?
        ORDER BY fecha_movimiento DESC
    ) a
    WHERE ROWNUM <= ?
)
WHERE rnum >= ?
```

**Uso de hints:**
```sql
SELECT /*+ INDEX(m idx_mov_cuenta_fecha) */
    m.*
FROM MOVIMIENTOS m
WHERE id_cuenta = ?
  AND fecha_movimiento BETWEEN ? AND ?
```

## 8. Integridad de Datos

### 8.1 Constraints

**Primary Keys:**
- Todas las tablas principales tienen PK auto-incrementales
- Generación mediante secuencias Oracle

**Foreign Keys:**
- Relaciones entre tablas principales
- Cascada configurada según reglas de negocio

**Check Constraints:**
```sql
-- Validación de estatus
ALTER TABLE GRUPOS ADD CONSTRAINT chk_grupos_estatus 
    CHECK (estatus IN (0, 1, 2));

-- Validación de montos
ALTER TABLE MOVIMIENTOS ADD CONSTRAINT chk_mov_monto 
    CHECK (monto > 0);
```

### 8.2 Triggers

**Auditoría automática:**
```sql
CREATE OR REPLACE TRIGGER trg_grupos_audit
BEFORE UPDATE ON GRUPOS
FOR EACH ROW
BEGIN
    :NEW.fecha_modificacion := SYSDATE;
    :NEW.usuario_modificacion := USER;
END;
```

**Validaciones de negocio:**
```sql
CREATE OR REPLACE TRIGGER trg_movimientos_saldo
AFTER INSERT ON MOVIMIENTOS
FOR EACH ROW
BEGIN
    -- Actualizar saldo de cuenta
    UPDATE CUENTAS
    SET saldo_actual = saldo_actual + :NEW.monto
    WHERE id_cuenta = :NEW.id_cuenta;
END;
```

## 9. Vistas de Base de Datos

### 9.1 Vistas Principales

**MOVIMIENTOS_VISIBLES:**
```sql
CREATE OR REPLACE VIEW MOVIMIENTOS_VISIBLES AS
SELECT m.*, tm.descripcion, c.numero_cuenta
FROM MOVIMIENTOS m
INNER JOIN TIPO_MOVIMIENTOS tm ON m.tipo_movimiento = tm.id_tipo
INNER JOIN CUENTAS c ON m.id_cuenta = c.id_cuenta
WHERE m.visible_cliente = 1;
```

**RESUMEN_CUENTAS:**
```sql
CREATE OR REPLACE VIEW RESUMEN_CUENTAS AS
SELECT 
    c.id_cuenta,
    c.numero_cuenta,
    p.nombre || ' ' || p.apellido_paterno as nombre_completo,
    g.nombre as nombre_grupo,
    c.saldo_actual,
    c.fecha_apertura
FROM CUENTAS c
INNER JOIN PARTICIPANTES p ON c.id_participante = p.id_participante
INNER JOIN GRUPOS g ON c.id_grupo = g.id_grupo;
```

## 10. Secuencias

### 10.1 Generación de IDs

```sql
-- Secuencia para grupos
CREATE SEQUENCE seq_grupos START WITH 1 INCREMENT BY 1;

-- Secuencia para participantes
CREATE SEQUENCE seq_participantes START WITH 1 INCREMENT BY 1;

-- Secuencia para movimientos
CREATE SEQUENCE seq_movimientos START WITH 1 INCREMENT BY 1;
```

### 10.2 Uso desde Java

```java
// Obtener siguiente ID
String sql = "SELECT seq_grupos.NEXTVAL FROM DUAL";
PreparedStatement pstmt = conn.prepareStatement(sql);
ResultSet rs = pstmt.executeQuery();
if (rs.next()) {
    int nuevoId = rs.getInt(1);
}
```

## 11. Backup y Recuperación

### 11.1 Estrategia de Backup

**Backup completo:**
- Frecuencia: Diario (horario nocturno)
- Retención: 30 días
- Método: RMAN (Recovery Manager)

**Backup incremental:**
- Frecuencia: Cada 4 horas
- Retención: 7 días

**Archive logs:**
- Modo: ARCHIVELOG habilitado
- Retención: 7 días

### 11.2 Puntos de Recuperación

**Tablas críticas para backup prioritario:**
- MOVIMIENTOS
- CUENTAS
- APORTACIONES
- PRESTAMOS
- BITACORA

## 12. Seguridad de Datos

### 12.1 Cifrado

**Datos sensibles cifrados:**
- Contraseñas de usuarios (hash + salt)
- Información bancaria
- Datos personales sensibles (mediante [`Cripto`](../ModuloEJBPluriOne/src/java/sis/neg/Cripto.java))

### 12.2 Permisos de Base de Datos

**Usuario de aplicación:**
```sql
-- Permisos mínimos necesarios
GRANT SELECT, INSERT, UPDATE, DELETE ON GRUPOS TO plurione_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON PARTICIPANTES TO plurione_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON CUENTAS TO plurione_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON MOVIMIENTOS TO plurione_app;
GRANT EXECUTE ON SP_PROCESA_APORTACIONES TO plurione_app;
```

**Usuario de solo lectura (reportes):**
```sql
GRANT SELECT ON GRUPOS TO plurione_readonly;
GRANT SELECT ON PARTICIPANTES TO plurione_readonly;
GRANT SELECT ON CUENTAS TO plurione_readonly;
GRANT SELECT ON MOVIMIENTOS TO plurione_readonly;
```

## 13. Monitoreo y Mantenimiento

### 13.1 Consultas de Monitoreo

**Tamaño de tablas:**
```sql
SELECT segment_name, bytes/1024/1024 as size_mb
FROM user_segments
WHERE segment_type = 'TABLE'
ORDER BY bytes DESC;
```

**Sesiones activas:**
```sql
SELECT username, program, status, sql_id
FROM v$session
WHERE username = 'PLURIONE_APP';
```

**Locks activos:**
```sql
SELECT l.session_id, l.oracle_username, l.locked_mode, o.object_name
FROM v$locked_object l
JOIN dba_objects o ON l.object_id = o.object_id;
```

### 13.2 Mantenimiento Periódico

**Recopilación de estadísticas:**
```sql
-- Semanal
EXEC DBMS_STATS.GATHER_SCHEMA_STATS('PLURIONE', CASCADE => TRUE);
```

**Reorganización de índices:**
```sql
-- Mensual
ALTER INDEX idx_mov_cuenta_fecha REBUILD ONLINE;
```

## 14. Migración y Versionado

### 14.1 Scripts de Migración

**Estructura de directorios:**
```
database/
├── schema/
│   ├── 01_tables.sql
│   ├── 02_indexes.sql
│   ├── 03_constraints.sql
│   └── 04_sequences.sql
├── procedures/
│   ├── sp_procesa_aportaciones.sql
│   └── sp_calcula_intereses.sql
├── views/
│   └── movimientos_visibles.sql
└── migrations/
    ├── v1.0_to_v1.1.sql
    └── v1.1_to_v1.2.sql
```

### 14.2 Control de Versiones

**Tabla de control:**
```sql
CREATE TABLE DB_VERSION (
    version VARCHAR2(20) PRIMARY KEY,
    descripcion VARCHAR2(500),
    fecha_aplicacion DATE,
    usuario VARCHAR2(50)
);
```

## 15. Consideraciones de Performance

### 15.1 Pool de Conexiones

**Configuración recomendada en WebLogic:**
```
Initial Capacity: 10
Maximum Capacity: 50
Capacity Increment: 5
Statement Cache Size: 50
Test Connections On Reserve: true
Test Frequency: 120 seconds
```

### 15.2 Timeouts

```
Connection Timeout: 30 seconds
Statement Timeout: 60 seconds
Inactive Connection Timeout: 300 seconds
```

### 15.3 Batch Operations

Para operaciones masivas, usar batch updates:
```java
PreparedStatement pstmt = conn.prepareStatement(sql);
for (ObjAportacion aportacion : aportaciones) {
    pstmt.setInt(1, aportacion.getIdCuenta());
    pstmt.setDouble(2, aportacion.getMonto());
    pstmt.addBatch();
}
int[] results = pstmt.executeBatch();
```

## 16. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Componentes](./arquitectura-componentes.md) - Capa de persistencia MBD
- [Arquitectura de Integración](./arquitectura-integracion.md) - DataSources JNDI
- [Arquitectura de Despliegue](./arquitectura-despliegue.md) - Configuración de DataSources
- [Arquitectura Batch](./arquitectura-batch.md) - Procesamiento masivo de datos