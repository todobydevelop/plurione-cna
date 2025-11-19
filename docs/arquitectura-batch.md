# Arquitectura de Procesos Batch - PluriOne

## 1. Visión General

Este documento describe la arquitectura de procesamiento batch de PluriOne, incluyendo tareas programadas, procesamiento de archivos masivos, cálculos periódicos y estrategias de monitoreo y recuperación.

## 2. Componentes de Procesamiento Batch

### 2.1 Arquitectura General

```mermaid
graph TB
    subgraph "Capa de Programación"
        Quartz[Quartz Scheduler]
        Timer[Timer Servlet]
    end
    
    subgraph "Capa de Procesamiento"
        Listeners[Batch Listeners]
        Validators[Validadores]
        Processors[Procesadores]
    end
    
    subgraph "Capa de Negocio"
        EJB[EJBs de Negocio]
        Services[Servicios]
    end
    
    subgraph "Capa de Datos"
        MBD[Capa de Persistencia]
        DB[(Base de Datos)]
        FS[Sistema de Archivos]
    end
    
    subgraph "Notificaciones"
        Mail[Correo Electrónico]
        Logs[Logs y Auditoría]
    end
    
    Quartz --> Listeners
    Timer --> Listeners
    Listeners --> Validators
    Validators --> Processors
    Processors --> EJB
    EJB --> Services
    Services --> MBD
    MBD --> DB
    Processors --> FS
    Processors --> Mail
    Processors --> Logs
```

### 2.2 Tecnologías Utilizadas

| Componente | Tecnología | Versión | Propósito |
|------------|------------|---------|-----------|
| **Scheduler** | Quartz | 2.2.x | Programación de tareas |
| **Timer** | Servlet Timer | J2EE 1.4 | Tareas simples |
| **File Processing** | Java I/O | JDK 1.6 | Lectura/escritura de archivos |
| **Validation** | Custom | - | Validación de datos |
| **Logging** | Log4j | 1.x | Registro de eventos |
| **Email** | JavaMail | 1.4 | Notificaciones |

## 3. Tareas Programadas

### 3.1 Catálogo de Jobs

#### 3.1.1 Procesamiento de Aportaciones

**Nombre:** `AportacionBatchJob`  
**Frecuencia:** Cada 5 minutos  
**Horario:** 24/7  
**Duración estimada:** 2-10 minutos

**Descripción:**
Procesa archivos de aportaciones cargados por los clientes, valida la información y aplica los movimientos a las cuentas correspondientes.

**Configuración Quartz:**
```java
JobDetail job = JobBuilder.newJob(AportacionBatchJob.class)
    .withIdentity("aportacionJob", "batch")
    .build();

Trigger trigger = TriggerBuilder.newTrigger()
    .withIdentity("aportacionTrigger", "batch")
    .withSchedule(SimpleScheduleBuilder.simpleSchedule()
        .withIntervalInMinutes(5)
        .repeatForever())
    .build();

scheduler.scheduleJob(job, trigger);
```

**Flujo de procesamiento:**
```mermaid
sequenceDiagram
    participant Quartz
    participant Listener as AportacionBatchListener
    participant Validator as NegVerificadorAportacion
    participant EJB as EjbAportacion
    participant DB as Base de Datos
    participant Mail as NegEnvioMail
    
    Quartz->>Listener: Trigger job
    Listener->>DB: Obtener archivos pendientes
    DB-->>Listener: Lista de archivos
    
    loop Para cada archivo
        Listener->>Validator: Validar archivo
        alt Archivo válido
            Validator->>EJB: Procesar aportaciones
            EJB->>DB: Insertar movimientos
            EJB->>DB: Actualizar saldos
            Listener->>DB: Marcar como procesado
            Listener->>Mail: Enviar confirmación
        else Archivo inválido
            Listener->>DB: Marcar como error
            Listener->>Mail: Enviar notificación de error
        end
    end
```

#### 3.1.2 Cálculo de Intereses

**Nombre:** `InteresesJob`  
**Frecuencia:** Mensual  
**Horario:** Día 1 a las 02:00 AM  
**Duración estimada:** 30-60 minutos

**Descripción:**
Calcula y aplica intereses mensuales a todas las cuentas activas basándose en el saldo promedio del período.

**Configuración Quartz:**
```java
JobDetail job = JobBuilder.newJob(InteresesJob.class)
    .withIdentity("interesesJob", "batch")
    .build();

// Ejecutar el día 1 de cada mes a las 2:00 AM
Trigger trigger = TriggerBuilder.newTrigger()
    .withIdentity("interesesTrigger", "batch")
    .withSchedule(CronScheduleBuilder.cronSchedule("0 0 2 1 * ?"))
    .build();

scheduler.scheduleJob(job, trigger);
```

**Proceso:**
1. Obtener todas las cuentas activas
2. Calcular saldo promedio del mes
3. Aplicar tasa de interés configurada
4. Generar movimiento de interés
5. Actualizar saldo de cuenta
6. Generar reporte consolidado
7. Enviar notificaciones

#### 3.1.3 Dispersión de Fondos

**Nombre:** `DispersionJob`  
**Frecuencia:** Diaria  
**Horario:** Lunes a Viernes a las 18:00  
**Duración estimada:** 15-30 minutos

**Descripción:**
Procesa las solicitudes de dispersión aprobadas y genera los archivos para transferencia bancaria.

**Configuración Quartz:**
```java
JobDetail job = JobBuilder.newJob(DispersionJob.class)
    .withIdentity("dispersionJob", "batch")
    .build();

// Lunes a Viernes a las 6:00 PM
Trigger trigger = TriggerBuilder.newTrigger()
    .withIdentity("dispersionTrigger", "batch")
    .withSchedule(CronScheduleBuilder.cronSchedule("0 0 18 ? * MON-FRI"))
    .build();

scheduler.scheduleJob(job, trigger);
```

#### 3.1.4 Generación de Estados de Cuenta

**Nombre:** `EstadoCuentaJob`  
**Frecuencia:** Mensual  
**Horario:** Día 5 a las 03:00 AM  
**Duración estimada:** 2-4 horas

**Descripción:**
Genera estados de cuenta en PDF para todos los participantes activos y los envía por correo electrónico.

**Configuración Quartz:**
```java
JobDetail job = JobBuilder.newJob(EstadoCuentaJob.class)
    .withIdentity("estadoCuentaJob", "batch")
    .build();

// Día 5 de cada mes a las 3:00 AM
Trigger trigger = TriggerBuilder.newTrigger()
    .withIdentity("estadoCuentaTrigger", "batch")
    .withSchedule(CronScheduleBuilder.cronSchedule("0 0 3 5 * ?"))
    .build();

scheduler.scheduleJob(job, trigger);
```

#### 3.1.5 Limpieza de Archivos Temporales

**Nombre:** `CleanupJob`  
**Frecuencia:** Diaria  
**Horario:** Todos los días a las 01:00 AM  
**Duración estimada:** 5-10 minutos

**Descripción:**
Elimina archivos temporales antiguos y logs obsoletos para liberar espacio en disco.

**Configuración Quartz:**
```java
JobDetail job = JobBuilder.newJob(CleanupJob.class)
    .withIdentity("cleanupJob", "batch")
    .build();

// Todos los días a la 1:00 AM
Trigger trigger = TriggerBuilder.newTrigger()
    .withIdentity("cleanupTrigger", "batch")
    .withSchedule(CronScheduleBuilder.cronSchedule("0 0 1 * * ?"))
    .build();

scheduler.scheduleJob(job, trigger);
```

**Reglas de limpieza:**
- Archivos temporales > 7 días
- Logs de aplicación > 30 días
- Reportes generados > 90 días
- Archivos procesados > 180 días

#### 3.1.6 Conciliación Bancaria

**Nombre:** `ConciliacionJob`  
**Frecuencia:** Diaria  
**Horario:** Lunes a Viernes a las 08:00 AM  
**Duración estimada:** 20-40 minutos

**Descripción:**
Concilia los movimientos registrados en el sistema con los estados de cuenta bancarios.

**Configuración Quartz:**
```java
JobDetail job = JobBuilder.newJob(ConciliacionJob.class)
    .withIdentity("conciliacionJob", "batch")
    .build();

// Lunes a Viernes a las 8:00 AM
Trigger trigger = TriggerBuilder.newTrigger()
    .withIdentity("conciliacionTrigger", "batch")
    .withSchedule(CronScheduleBuilder.cronSchedule("0 0 8 ? * MON-FRI"))
    .build();

scheduler.scheduleJob(job, trigger);
```

### 3.2 Calendario de Ejecución

```
┌─────────────┬─────────┬─────────┬─────────┬─────────┬─────────┬─────────┬─────────┐
│   Hora      │   Dom   │   Lun   │   Mar   │   Mié   │   Jue   │   Vie   │   Sáb   │
├─────────────┼─────────┼─────────┼─────────┼─────────┼─────────┼─────────┼─────────┤
│ 01:00 AM    │ Cleanup │ Cleanup │ Cleanup │ Cleanup │ Cleanup │ Cleanup │ Cleanup │
│ 02:00 AM    │ Día 1: Intereses                                                     │
│ 03:00 AM    │ Día 5: Estados de Cuenta                                             │
│ 08:00 AM    │         │ Concil. │ Concil. │ Concil. │ Concil. │ Concil. │         │
│ 18:00 PM    │         │ Dispers.│ Dispers.│ Dispers.│ Dispers.│ Dispers.│         │
│ Cada 5 min  │ Aportaciones (24/7)                                                  │
└─────────────┴─────────┴─────────┴─────────┴─────────┴─────────┴─────────┴─────────┘
```

## 4. Procesamiento de Archivos

### 4.1 Formatos de Archivo Soportados

#### 4.1.1 Archivo de Aportaciones (CSV)

**Estructura:**
```csv
TIPO_REGISTRO,NUMERO_CUENTA,MONTO,FECHA,CONCEPTO,REFERENCIA
N,1234567890,1500.00,20240115,APORTACION NORMAL,REF001
E,1234567891,500.00,20240115,APORTACION EXTRAORDINARIA,REF002
R,1234567892,2000.00,20240115,REINGRESO,REF003
```

**Campos:**
- `TIPO_REGISTRO`: N=Normal, E=Extraordinaria, R=Reingreso
- `NUMERO_CUENTA`: 10 dígitos
- `MONTO`: Decimal con 2 decimales
- `FECHA`: YYYYMMDD
- `CONCEPTO`: Texto hasta 100 caracteres
- `REFERENCIA`: Alfanumérico hasta 20 caracteres

**Validaciones:**
```java
public class AportacionValidator {
    public List<String> validarArchivo(File archivo) {
        List<String> errores = new ArrayList<>();
        
        try (BufferedReader br = new BufferedReader(new FileReader(archivo))) {
            String linea;
            int numeroLinea = 0;
            
            while ((linea = br.readLine()) != null) {
                numeroLinea++;
                
                // Validar estructura
                String[] campos = linea.split(",");
                if (campos.length != 6) {
                    errores.add("Línea " + numeroLinea + ": Número de campos incorrecto");
                    continue;
                }
                
                // Validar tipo de registro
                if (!campos[0].matches("[NER]")) {
                    errores.add("Línea " + numeroLinea + ": Tipo de registro inválido");
                }
                
                // Validar número de cuenta
                if (!campos[1].matches("\\d{10}")) {
                    errores.add("Línea " + numeroLinea + ": Número de cuenta inválido");
                }
                
                // Validar monto
                try {
                    double monto = Double.parseDouble(campos[2]);
                    if (monto <= 0) {
                        errores.add("Línea " + numeroLinea + ": Monto debe ser mayor a cero");
                    }
                } catch (NumberFormatException e) {
                    errores.add("Línea " + numeroLinea + ": Formato de monto inválido");
                }
                
                // Validar fecha
                if (!campos[3].matches("\\d{8}")) {
                    errores.add("Línea " + numeroLinea + ": Formato de fecha inválido");
                }
            }
        } catch (IOException e) {
            errores.add("Error leyendo archivo: " + e.getMessage());
        }
        
        return errores;
    }
}
```

#### 4.1.2 Archivo de Dispersiones (TXT - Layout Fijo)

**Estructura:**
```
Posición  Longitud  Campo              Formato
1-10      10        Número de cuenta   Numérico
11-25     15        Monto              Numérico (13,2)
26-33     8         Fecha              YYYYMMDD
34-53     20        Referencia         Alfanumérico
54-73     20        Beneficiario       Alfanumérico
74-93     20        CLABE              Numérico
```

**Ejemplo:**
```
1234567890000000150000202401150001234567890123456JUAN PEREZ          012345678901234567890
```

### 4.2 Flujo de Procesamiento de Archivos

```mermaid
stateDiagram-v2
    [*] --> Cargado: Usuario carga archivo
    Cargado --> Validando: Job detecta archivo
    Validando --> Procesando: Validación exitosa
    Validando --> Error: Validación fallida
    Procesando --> Completado: Procesamiento exitoso
    Procesando --> Error: Error en procesamiento
    Completado --> Archivado: Mover a procesados
    Error --> Rechazado: Mover a errores
    Archivado --> [*]
    Rechazado --> [*]
```

### 4.3 Gestión de Archivos

**Directorios:**
```
/data/plurione/
├── uploads/          # Archivos recién cargados
├── validating/       # En proceso de validación
├── processing/       # En proceso de aplicación
├── processed/        # Procesados exitosamente
├── errors/           # Con errores
└── archive/          # Archivados (> 180 días)
```

**Nomenclatura de archivos:**
```
{TIPO}_{IDGRUPO}_{FECHA}_{HORA}_{SECUENCIA}.{EXT}

Ejemplo:
APORT_00123_20240115_143022_001.csv
DISPER_00456_20240115_180000_001.txt
```

## 5. Implementación de Jobs

### 5.1 Clase Base para Jobs

```java
public abstract class BaseJob implements Job {
    protected static final Logger log = Logger.getLogger(BaseJob.class);
    
    @Override
    public void execute(JobExecutionContext context) throws JobExecutionException {
        String jobName = context.getJobDetail().getKey().getName();
        log.info("Iniciando job: " + jobName);
        
        long startTime = System.currentTimeMillis();
        
        try {
            // Registrar inicio en bitácora
            registrarInicio(jobName);
            
            // Ejecutar lógica del job
            executeJob(context);
            
            // Registrar finalización exitosa
            long duration = System.currentTimeMillis() - startTime;
            registrarExito(jobName, duration);
            
            log.info("Job completado: " + jobName + " en " + duration + "ms");
            
        } catch (Exception e) {
            log.error("Error ejecutando job: " + jobName, e);
            registrarError(jobName, e);
            
            // Enviar alerta
            enviarAlerta(jobName, e);
            
            throw new JobExecutionException(e);
        }
    }
    
    protected abstract void executeJob(JobExecutionContext context) throws Exception;
    
    protected void registrarInicio(String jobName) {
        // Implementación
    }
    
    protected void registrarExito(String jobName, long duration) {
        // Implementación
    }
    
    protected void registrarError(String jobName, Exception e) {
        // Implementación
    }
    
    protected void enviarAlerta(String jobName, Exception e) {
        // Implementación
    }
}
```

### 5.2 Ejemplo: Job de Aportaciones

```java
public class AportacionBatchJob extends BaseJob {
    
    @Override
    protected void executeJob(JobExecutionContext context) throws Exception {
        AccesoEJB accesoEJB = new AccesoEJB();
        EjbArchivosRemote ejbArchivos = accesoEJB.inicializaEjbArchivos();
        
        // 1. Obtener archivos pendientes
        Vector archivos = ejbArchivos.obtenerArchivosPendientes("APORTACION");
        log.info("Archivos pendientes: " + archivos.size());
        
        if (archivos.isEmpty()) {
            return;
        }
        
        // 2. Procesar cada archivo
        for (Object obj : archivos) {
            ObjArchivo archivo = (ObjArchivo) obj;
            procesarArchivo(archivo);
        }
    }
    
    private void procesarArchivo(ObjArchivo archivo) throws Exception {
        log.info("Procesando archivo: " + archivo.getNombreArchivo());
        
        try {
            // 1. Validar archivo
            NegVerificadorAportacion validador = new NegVerificadorAportacion();
            List<String> errores = validador.validarArchivo(archivo.getRuta());
            
            if (!errores.isEmpty()) {
                marcarArchivoConError(archivo, errores);
                return;
            }
            
            // 2. Leer y procesar registros
            List<ObjAportacion> aportaciones = leerAportaciones(archivo.getRuta());
            
            // 3. Aplicar aportaciones
            EjbAportacionRemote ejbAportacion = new AccesoEJB().inicializaEjbAportacion();
            
            int procesados = 0;
            int errores = 0;
            
            for (ObjAportacion aportacion : aportaciones) {
                try {
                    ejbAportacion.aplicarAportacion(aportacion);
                    procesados++;
                } catch (Exception e) {
                    log.error("Error aplicando aportación", e);
                    errores++;
                }
            }
            
            // 4. Actualizar estado del archivo
            if (errores == 0) {
                marcarArchivoProcesado(archivo, procesados);
                moverArchivo(archivo, "processed");
            } else {
                marcarArchivoConErroresParciales(archivo, procesados, errores);
            }
            
            // 5. Enviar notificación
            enviarNotificacion(archivo, procesados, errores);
            
        } catch (Exception e) {
            log.error("Error procesando archivo: " + archivo.getNombreArchivo(), e);
            marcarArchivoConError(archivo, Arrays.asList(e.getMessage()));
            moverArchivo(archivo, "errors");
            throw e;
        }
    }
    
    private List<ObjAportacion> leerAportaciones(String ruta) throws IOException {
        List<ObjAportacion> aportaciones = new ArrayList<>();
        
        try (BufferedReader br = new BufferedReader(new FileReader(ruta))) {
            String linea;
            while ((linea = br.readLine()) != null) {
                ObjAportacion aportacion = parsearLinea(linea);
                aportaciones.add(aportacion);
            }
        }
        
        return aportaciones;
    }
    
    private ObjAportacion parsearLinea(String linea) {
        String[] campos = linea.split(",");
        
        ObjAportacion aportacion = new ObjAportacion();
        aportacion.setTipo(campos[0]);
        aportacion.setNumeroCuenta(campos[1]);
        aportacion.setMonto(Double.parseDouble(campos[2]));
        aportacion.setFecha(parseDate(campos[3]));
        aportacion.setConcepto(campos[4]);
        aportacion.setReferencia(campos[5]);
        
        return aportacion;
    }
}
```

## 6. Manejo de Errores y Recuperación

### 6.1 Estrategias de Recuperación

**Reintentos automáticos:**
```java
public class RetryableJob extends BaseJob {
    private static final int MAX_RETRIES = 3;
    private static final long RETRY_DELAY = 60000; // 1 minuto
    
    @Override
    protected void executeJob(JobExecutionContext context) throws Exception {
        int attempt = 0;
        Exception lastException = null;
        
        while (attempt < MAX_RETRIES) {
            try {
                attempt++;
                log.info("Intento " + attempt + " de " + MAX_RETRIES);
                
                executeJobLogic(context);
                return; // Éxito
                
            } catch (Exception e) {
                lastException = e;
                log.warn("Intento " + attempt + " fallido", e);
                
                if (attempt < MAX_RETRIES) {
                    Thread.sleep(RETRY_DELAY);
                }
            }
        }
        
        // Todos los intentos fallaron
        throw new JobExecutionException("Job falló después de " + MAX_RETRIES + " intentos", lastException);
    }
    
    protected abstract void executeJobLogic(JobExecutionContext context) throws Exception;
}
```

### 6.2 Transacciones y Rollback

**Procesamiento transaccional:**
```java
public void procesarLote(List<ObjAportacion> aportaciones) throws Exception {
    Connection conn = null;
    try {
        conn = dataSource.getConnection();
        conn.setAutoCommit(false);
        
        for (ObjAportacion aportacion : aportaciones) {
            insertarAportacion(conn, aportacion);
            actualizarSaldo(conn, aportacion);
        }
        
        conn.commit();
        log.info("Lote procesado exitosamente: " + aportaciones.size() + " registros");
        
    } catch (Exception e) {
        if (conn != null) {
            conn.rollback();
            log.error("Error procesando lote, rollback ejecutado", e);
        }
        throw e;
    } finally {
        if (conn != null) {
            conn.close();
        }
    }
}
```

### 6.3 Checkpoint y Reanudación

**Guardar progreso:**
```java
public class CheckpointManager {
    public void guardarCheckpoint(String jobName, int registrosProcesados) {
        try {
            PreparedStatement pstmt = conn.prepareStatement(
                "UPDATE JOB_CHECKPOINT SET registros_procesados = ?, " +
                "fecha_actualizacion = SYSDATE WHERE job_name = ?"
            );
            pstmt.setInt(1, registrosProcesados);
            pstmt.setString(2, jobName);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            log.error("Error guardando checkpoint", e);
        }
    }
    
    public int obtenerCheckpoint(String jobName) {
        try {
            PreparedStatement pstmt = conn.prepareStatement(
                "SELECT registros_procesados FROM JOB_CHECKPOINT WHERE job_name = ?"
            );
            pstmt.setString(1, jobName);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt("registros_procesados");
            }
        } catch (SQLException e) {
            log.error("Error obteniendo checkpoint", e);
        }
        return 0;
    }
}
```

## 7. Monitoreo y Alertas

### 7.1 Métricas de Jobs

**Tabla de control:**
```sql
CREATE TABLE JOB_EXECUTION_LOG (
    id_log NUMBER PRIMARY KEY,
    job_name VARCHAR2(100),
    fecha_inicio TIMESTAMP,
    fecha_fin TIMESTAMP,
    duracion_ms NUMBER,
    estado VARCHAR2(20), -- SUCCESS, ERROR, RUNNING
    registros_procesados NUMBER,
    registros_error NUMBER,
    mensaje_error CLOB,
    servidor VARCHAR2(50)
);
```

**Consultas de monitoreo:**
```sql
-- Jobs en ejecución
SELECT job_name, fecha_inicio, 
       ROUND((SYSDATE - fecha_inicio) * 24 * 60, 2) as minutos_ejecucion
FROM JOB_EXECUTION_LOG
WHERE estado = 'RUNNING'
ORDER BY fecha_inicio;

-- Jobs fallidos últimas 24 horas
SELECT job_name, fecha_inicio, mensaje_error
FROM JOB_EXECUTION_LOG
WHERE estado = 'ERROR'
  AND fecha_inicio > SYSDATE - 1
ORDER BY fecha_inicio DESC;

-- Performance de jobs
SELECT job_name,
       COUNT(*) as ejecuciones,
       AVG(duracion_ms/1000) as duracion_promedio_seg,
       MAX(duracion_ms/1000) as duracion_maxima_seg,
       SUM(CASE WHEN estado = 'ERROR' THEN 1 ELSE 0 END) as errores
FROM JOB_EXECUTION_LOG
WHERE fecha_inicio > SYSDATE - 30
GROUP BY job_name
ORDER BY duracion_promedio_seg DESC;
```

### 7.2 Alertas Automáticas

**Configuración de alertas:**
```java
public class JobAlertManager {
    private static final long MAX_DURATION = 3600000; // 1 hora
    
    public void verificarJob(String jobName, long duration, String estado) {
        // Alerta por duración excesiva
        if (duration > MAX_DURATION) {
            enviarAlerta(
                "Job Lento",
                "El job " + jobName + " tardó " + (duration/60000) + " minutos"
            );
        }
        
        // Alerta por error
        if ("ERROR".equals(estado)) {
            enviarAlerta(
                "Job Fallido",
                "El job " + jobName + " falló. Revisar logs."
            );
        }
    }
    
    private void enviarAlerta(String asunto, String mensaje) {
        try {
            NegEnvioMail mail = new NegEnvioMail();
            mail.enviarNotificacion(
                "admin@example.com",
                "[ALERTA] " + asunto,
                mensaje
            );
        } catch (Exception e) {
            log.error("Error enviando alerta", e);
        }
    }
}
```

## 8. Optimización y Performance

### 8.1 Procesamiento Paralelo

**Thread pool para procesamiento:**
```java
public class ParallelBatchProcessor {
    private ExecutorService executor;
    
    public ParallelBatchProcessor(int threads) {
        this.executor = Executors.newFixedThreadPool(threads);
    }
    
    public void procesarArchivos(List<ObjArchivo> archivos) throws Exception {
        List<Future<ResultadoProceso>> futures = new ArrayList<>();
        
        // Enviar tareas al pool
        for (ObjArchivo archivo : archivos) {
            Future<ResultadoProceso> future = executor.submit(() -> {
                return procesarArchivo(archivo);
            });
            futures.add(future);
        }
        
        // Esperar resultados
        for (Future<ResultadoProceso> future : futures) {
            try {
                ResultadoProceso resultado = future.get();
                log.info("Archivo procesado: " + resultado.getNombreArchivo());
            } catch (Exception e) {
                log.error("Error en procesamiento paralelo", e);
            }
        }
    }
    
    public void shutdown() {
        executor.shutdown();
    }
}
```

### 8.2 Batch Updates

**Optimización de inserciones:**
```java
public void insertarAportacionesBatch(List<ObjAportacion> aportaciones) throws SQLException {
    String sql = "INSERT INTO APORTACIONES (id, cuenta, monto, fecha) VALUES (?, ?, ?, ?)";
    
    try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
        for (ObjAportacion aportacion : aportaciones) {
            pstmt.setInt(1, aportacion.getId());
            pstmt.setString(2, aportacion.getCuenta());
            pstmt.setDouble(3, aportacion.getMonto());
            pstmt.setDate(4, aportacion.getFecha());
            pstmt.addBatch();
            
            // Ejecutar cada 1000 registros
            if (aportaciones.indexOf(aportacion) % 1000 == 0) {
                pstmt.executeBatch();
                conn.commit();
            }
        }
        
        // Ejecutar registros restantes
        pstmt.executeBatch();
        conn.commit();
    }
}
```

## 9. Mejores Prácticas

### 9.1 Diseño de Jobs

✅ **Hacer:**
- Jobs idempotentes (pueden ejecutarse múltiples veces)
- Logging detallado de progreso
- Manejo robusto de errores
- Checkpoints para jobs largos
- Validación exhaustiva de datos
- Notificaciones de éxito y error

❌ **Evitar:**
- Jobs que bloquean recursos por mucho tiempo
- Transacciones muy largas
- Procesamiento síncrono de archivos grandes
- Hardcodear configuraciones
- Ignorar errores silenciosamente

### 9.2 Configuración

**Archivo de configuración:**
```properties
# Quartz
quartz.threadPool.threadCount=10
quartz.jobStore.class=org.quartz.simpl.RAMJobStore

# Batch processing
batch.chunk.size=1000
batch.max.threads=4
batch.retry.attempts=3
batch.retry.delay=60000

# Directorios
batch.dir.uploads=/data/plurione/uploads
batch.dir.processing=/data/plurione/processing
batch.dir.processed=/data/plurione/processed
batch.dir.errors=/data/plurione/errors

# Notificaciones
batch.alert.email=admin@example.com
batch.alert.enabled=true
```

## 10. Próximos Pasos

Para información complementaria, consulte:

- [Arquitectura de Componentes](./arquitectura-componentes.md) - Listeners y procesadores
- [Arquitectura de Datos](./arquitectura-datos.md) - Stored procedures batch
- [Arquitectura de Infraestructura](./arquitectura-infraestructura.md) - Recursos para batch
- [Arquitectura de Seguridad](./arquitectura-seguridad.md) - Seguridad en procesamiento
- [README](./README.md) - Índice de documentación