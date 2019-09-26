package sis.neg;

public interface NegConstantes {

	//Informacion para publicacion de Imagenes de Reportes para que en entornos que son autentificados
    //se puedan presentar los logos al descargar reportes en Word y Excel y muestren un contexto publico
    //Caso Monex privado -> fondosDeAhorroMonex debe pasar al publico -> sistemaFondos
    public static final String CONTEXTO_PUBLICO = "sistemaFondos";
    public static final String CONTEXTO_PRIVADO = "fondosDeAhorroMonex";

    public static final int COLUMNAS_REPORTE = 61;

    // Estados en los que pueden estar las contrasenias de los usuarios
    public static final int PASSWORD_ESTATUS_TEMPORAL = 0;
    public static final int PASSWORD_ESTATUS_ACTIVA = 1;
    public static final int PASSWORD_ESTATUS_INACTIVA = 2;
    public static final int PASSWORD_ESTATUS_BLOQUEADA = 3;

    public static final int ANIO_INICIO_OPERACIONES = 3;

    // Constantes para los tipos de usuario
    public static final int TIPO_USUARIO_SUPER_USUARIO = 1;
    public static final int TIPO_USUARIO_EJECUTIVO_CUENTA = 2;
    public static final int TIPO_USUARIO_CLIENTE_A = 3;
    public static final int TIPO_USUARIO_CLIENTE_B = 4;
    public static final int TIPO_USUARIO_CALL_CENTER = 5;
    public static final int TIPO_USUARIO_CORPORATIVO = 7;
    public static final int TIPO_USUARIO_SEGMENTACION_REGION = 8;
    public static final int TIPO_USUARIO_PARTICIPANTE = 10;
    public static final int TIPO_USUARIO_EJECUTIVO_CUENTA_AP = 11;

    public final class ConstantesSistema {

        public static final int DESFASE_HORAS_SERVIDOR = 1;
    }

    // Modos usuarios y participantes para entrar al sistema
    public static final int MODALIDAD_TIPO_USUARIO = 1;  // Engloba a todos los tipos de usuario excepto a participante
    public static final int MODALIDAD_TIPO_PARTICIPANTE = 2;

    //Tipo de autorización (Para autorización de préstamos)
    public static final int[] TIPO_DE_AUTORIZACION = {0, 1, 2, 3};

    public static final String[] TIPO_REPARTO_INTERESES = {"Saldos netos", "Saldos brutos simples", "Saldos brutos", "Saldos brutos compuestos"};
    public static final String[] TIPO_PORCENTAJE_INTERESES = {"No mostrar", "Dietz", "Tasa de interés promedio neta"};

    public static final String[] DIAS_SEMANA = {"Lunes", "Martes", "Miércoles", "Jueves", "Viernes"};

    public static final String[] INDICES_PARAMETROS = new String[]{"Determinada por inversion", "Tasa TIIE Anualizada mas N puntos", "Valor de Cetes 28 dias", "Indice de Sociedades de Inversion", "Valor de la UDI", "Valor del CPP"};
    public static final String[] INDICES = new String[]{"Valor de Cetes 28 dias", "Tasa TIIE Anualizada", "Indice de Sociedades de Inversion", "Valor de la UDI", "Valor del CPP"};

    public static final class INDICES_VALORES {

        public static class Cetes {

            private static final int VALOR = 0;
            private static final String DESCRIPCION = INDICES[0];

            public static int getValor() {
                return VALOR;
            }

            public static String getDescripcion() {
                return DESCRIPCION;
            }
        }

        public static class TIIE {

            private static final int VALOR = 1;
            private static final String DESCRIPCION = INDICES[1];

            public static int getValor() {
                return VALOR;
            }

            public static String getDescripcion() {
                return DESCRIPCION;
            }
        }

        public static class SOCIEDADES_INVERSION {

            private static final int VALOR = 2;
            private static final String DESCRIPCION = INDICES[2];

            public static int getValor() {
                return VALOR;
            }

            public static String getDescripcion() {
                return DESCRIPCION;
            }
        }

        public static class UDI {

            private static final int VALOR = 3;
            private static final String DESCRIPCION = INDICES[3];

            public static int getValor() {
                return VALOR;
            }

            public static String getDescripcion() {
                return DESCRIPCION;
            }
        }

        public static class CPP {

            private static final int VALOR = 4;
            private static final String DESCRIPCION = INDICES[4];

            public static int getValor() {
                return VALOR;
            }

            public static String getDescripcion() {
                return DESCRIPCION;
            }
        }

    }

    //Requerimiento Jabil
    public static final String[] FORMA_DEPOSITO = {"Selecciona", "Efectivo", "Cheque del mismo banco", "Cheque de otro banco", "Transferencia electrónica del mismo banco", "Transferencia electrónica de otro banco"};
    public static final String[] PROCEDENCIA_DEPOSITO = {"Selecciona", "Excedente de nomina", "Excedente de PTU", "Excedente de aguinaldo", "Excedente de Prima Vacacional", "Excedente de Fondo de Ahorro", "Excedente de Bono", "Retiro de inversion", "Venta de auto (producto de mi sueldo en la empresa)", "Venta de casa (producto de mi sueldo en la empresa)", "Venta de bienes (producto de mi sueldo en la empresa)", "Otra (especifique abajo)"};

    //Estos seran los movimientos que se tomaran en cuenta para los Porcentajes Ganados del Fondo - Columna Intereses
    //POSITIVOS
    //Aportaciones  1001[Empresa],1002[Empleado],1003[Voluntaria],1026[Extraordinaria]
    //Prepagos      1018[Prepago Capital],1019[Prepago Interes]
    //NEGATIVOS
    //Prestamos     1007[Prestamos]
    //Retiros       1016[Empresa],1017[Empleado],1023[Voluntaria],1029[Extraordinaria]
    //Liquidaciones 1014[Liquidacion]
    //Comisiones    1009[Prestamo],1030[Deposito Extraordinario],1031[Seguro],1032[Administracion],1033[Liquidacion]
    public static final String MOVIMIENTOS_REPORTE_ENTRADAS = "1001,1002,1003,1026,1018,1019";

    public static final String MOVIMIENTOS_REPORTE_SALIDAS = "1007,1016,1017,1023,1029,1014,1009,1030,1031,1032,1033";

    public static final String MOVIMIENTOS_REPORTE_TODOS = "1001,1002,1003,1026,1018,1019,1007,1016,1017,1023,1029,1014,1009,1030,1031,1032,1033";

    // Numero de intentos fallidos que la aplicacion permite en el login
    public static final int MAX_NUM_ERRORES_PERMITIDOS = 3;

    // Tipos de recursos que se encuentran en el sistema
    public static final int RECURSO_COMPARTIDO = 0; // Este recurso lo puede ver cualquier persona
    public static final int RECURSO_NORMAL = 1; // Es solo el registro de un recurso

    // Acciones que se realizaron en los privilegios
    public static final int PRIVILEGIOS_REVOCAR_RECURSO = 0;
    public static final int PRIVILEGIOS_CONCEDER_RECURSO = 1;

    // Tipos de Usuarios en transferencia
    public static final int TRANSFERENCIA_UN_PARTICIPANTE = 1;
    public static final int TRANSFERENCIA_TODOS_PARTICIPANTES = 2;
    public static final int TRANSFERENCIA_CUENTA_DE_EMPRESA = 3;

    public static final int NUMERO_COLUMNAS_REPORTES_FA = 43;

    public static final int NUMERO_DE_ERRORES_PERMITIDOS_EN_ACCESO = 3;

    public static final int MAX_LONGITUD_MONTO = 22;
    public static final int MAX_LONGITUD_ID_EMPRESA = 5;
    public static final int MAX_LONGITUD_CLAVE_PARTICIPANTE = 19;
    public static final int MAXIMO_ERRORES_EN_VISTA = 20;

    //La siguiente sección es utilizada para
    public static final String ERROR_SELECCION_EMPRESA = "El identificador de empresa del encabezado no corresponde con el de la empresa actual.";
    public static final String ERROR_ID_EMPRESA = "El identificador de empresa debe contener solo números.";
    public static final String ERROR_LONGITUD_ID_EMPRESA = "El identificador de empresa no debe ser mayor a 5 digitos.";

    public static final String[] TIPO_DE_NOMINA = {"Semanal", "Catorcenal", "Quincenal", "Mensual", "Bimestral"};
    public static final String[] PERIODICIDAD_PRESTAMOS = {"Semanal", "Quincenal", "Mensual", "Anual", "Bimestral"};
    ;


    public static final int SEMANAL = 7;
    public static final int CATORCENAL = 14;
    public static final int QUINCENAL = 15;
    public static final int MENSUAL = 30;

    public static final int NUM_CARACTERES_CLABE = 16;
    public static final int NUM_CARACTERES_CLABE_MAX = 18;

    public static final class PRESTAMOS_ID_DESCRIPCION {

        public static class PrestamoOrdinario {

            private static int valor = 44;
            private static String descripcion = "Préstamo Ordinario";

            public static int getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }

        public static class PrestamoGarantia {

            private static int valor = 45;
            private static String descripcion = "Préstamo Garantía";

            public static int getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }

    }

    public static final class EstatusPrestamo {

        public static class Solicitado {

            private static int valor = 1;
            private static String descripcion = "Solicitado";

            public static int getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }

        public static class Aplicado {

            private static int valor = 2;
            private static String descripcion = "Aplicado";

            public static int getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }

        public static class Rechazado {

            private static int valor = 3;
            private static String descripcion = "Rechazado";

            public static int getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }

        public static class Cancelado {

            private static int valor = 4;
            private static String descripcion = "Cancelado";

            public static int getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }
    }

    public static final class DefinicionMovimientos {

        public static class Positivo {

            private static String valor = ">0";
            private static String descripcion = "Movimiento mayor a Cero";

            private Positivo() {
            }

            public static String getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }

        public static class Negativo {

            private static String valor = "<0";
            private static String descripcion = "Movimiento menor a Cero";

            private Negativo() {
            }

            public static String getValor() {
                return valor;
            }

            public static String getDescripcion() {
                return descripcion;
            }
        }
    }

    public final class EstatusParticipantes {

        public final static class Activo {

            private static int valor = 1;
            private static String descripcion = "Activo";

            private Activo() {
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return descripcion;
            }
        }

        public final static class Liquidado {

            public final static class Normal {

                private static int valor = 3;
                private static String descripcion = "Normal";

                private Normal() {
                }

                public int getValor() {
                    return valor;
                }

                public String getDescripcion() {
                    return descripcion;
                }
            }

            public final static class Fonac {

                public final static class BajaEntidad {

                    private static int valor = 301;
                    private static String descripcion = "Baja en la entidad donde presta servicios";

                    private BajaEntidad() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class TransferenciaEntidad {

                    private static int valor = 302;
                    private static String descripcion = "Transferencia a otra entidad";

                    private TransferenciaEntidad() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Renuncia {

                    private static int valor = 303;
                    private static String descripcion = "Renuncia al Plan";

                    private Renuncia() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Promocion {

                    private static int valor = 304;
                    private static String descripcion = "Promoción a nivel mas alto";

                    private Promocion() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Licencia {

                    private static int valor = 305;
                    private static String descripcion = "Licencia sin goce de sueldo";

                    private Licencia() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Enfermedad {

                    private static int valor = 306;
                    private static String descripcion = "Enfermedad que cauce que el trabajador deje de percibir salario";

                    private Enfermedad() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class IncorporacionRetiroVoluntario {

                    private static int valor = 307;
                    private static String descripcion = "Incorporación al Plan de Retiro Voluntario";

                    private IncorporacionRetiroVoluntario() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Disolucion {

                    private static int valor = 308;
                    private static String descripcion = "Disolución o extinción de la entidad donde presta servicios el participante";

                    private Disolucion() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Incapacidad {

                    private static int valor = 309;
                    private static String descripcion = "Incapacidad total y permanente";

                    private Incapacidad() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }
                public static String idsLiquidadosFonac = String.valueOf(EstatusParticipantes.Liquidado.Fonac.BajaEntidad.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.TransferenciaEntidad.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.Renuncia.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.Promocion.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.Licencia.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.Enfermedad.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.IncorporacionRetiroVoluntario.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.Disolucion.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Fonac.Incapacidad.valor);
            }

            public final static class Multiplan {

                public final static class BajaVoluntaria {

                    private static int valor = 310;
                    private static String descripcion = "Baja Voluntaria";

                    private BajaVoluntaria() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class BajaObligatoria {

                    private static int valor = 313;
                    private static String descripcion = "Baja Obligatoria";

                    private BajaObligatoria() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Jubilacion {

                    private static int valor = 312;
                    private static String descripcion = "Jubilación";

                    private Jubilacion() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }
                public static String idsLiquidadosMultiplan = String.valueOf(EstatusParticipantes.Liquidado.Multiplan.BajaVoluntaria.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Multiplan.BajaObligatoria.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Multiplan.Jubilacion.valor);
            }

            public final static class Pensiones {

                public final static class Jubilacion {

                    private static int valor = 301;
                    private static String descripcion = "Jubilación";

                    private Jubilacion() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class RetiroEdadYTiempoServicios {

                    private static int valor = 302;
                    private static String descripcion = "Retiro por edad y tiempo de servicios";

                    private RetiroEdadYTiempoServicios() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Cesantia {

                    private static int valor = 303;
                    private static String descripcion = "Cesantía en edad avanzada";

                    private Cesantia() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Invalidez {

                    private static int valor = 304;
                    private static String descripcion = "Invalidez";

                    private Invalidez() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public final static class Muerte {

                    private static int valor = 305;
                    private static String descripcion = "Muerte";

                    private Muerte() {
                    }

                    public int getValor() {
                        return valor;
                    }

                    public String getDescripcion() {
                        return descripcion;
                    }
                }

                public static String idsLiquidadosPensiones = String.valueOf(EstatusParticipantes.Liquidado.Pensiones.Jubilacion.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Pensiones.RetiroEdadYTiempoServicios.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Pensiones.Cesantia.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Pensiones.Invalidez.valor) + ","
                        + String.valueOf(EstatusParticipantes.Liquidado.Pensiones.Muerte.valor);
            }

        }
        //EstatusParticipantes{
        //private final static class Activo
        public static String idsTodosLosParticipantes = String.valueOf(EstatusParticipantes.Activo.valor) + ","
                + String.valueOf(EstatusParticipantes.Liquidado.Normal.valor) + ","
                + EstatusParticipantes.Liquidado.Multiplan.idsLiquidadosMultiplan + ","
                + EstatusParticipantes.Liquidado.Pensiones.idsLiquidadosPensiones + ","
                + EstatusParticipantes.Liquidado.Fonac.idsLiquidadosFonac;
        public static String idsParticipantesActivos = String.valueOf(EstatusParticipantes.Activo.valor);

    }

    public final class SolicitudPrestamos {

        /**
         * Representa un estado de pendiente en una solicitud de pr&eacute;stamo
         * (valor {@value}).
         */
        public static final int PENDIENTE = 1;
        /**
         * Representa un estado de aprobaci&oacute;n en una solicitud de
         * pr&eacute;stamo (valor {@value}).
         */
        public static final int APROBADA = 2;
        /**
         * Representa un estado de rechazo en una solicitud de pr&eacute;stamo
         * (valor {@value}).
         */
        public static final int RECHAZADA = 3;
        /**
         * Representa un estado de cancelacion en una solicitud de
         * pr&eacute;stamo (valor {@value}).
         */
        public static final int CANCELADA = 4;
        /**
         * Representa un estado de pagado en una solicitud de pr&eacute;stamo
         * (valor {@value}).
         */
        public static final int PAGADA = 5;
        //Representa 
        public static final int PRESTAMOS = 108;

        /**
         * Define por que usuario fue realizada la solicitud del prestamo (valor
         * {@value}).
         */
        public static final int SOLICTTADA_POR_ANALISTA = 0;
        public static final int SOLICTTADA_POR_PARTICIPANTE = 3;
    }

    public final class SolicitudRetiros {

        /**
         * Representa un estado de pendiente en una solicitud de pr&eacute;stamo
         * (valor {@value}).
         */
        public static final int PENDIENTE = 1;
        /**
         * Representa un estado de aprobaci&oacute;n en una solicitud de
         * pr&eacute;stamo (valor {@value}).
         */
        public static final int APROBADA = 2;
        /**
         * Representa un estado de rechazo en una solicitud de pr&eacute;stamo
         * (valor {@value}).
         */
        public static final int RECHAZADA = 3;
    }

    public final class InformacionParticipante {

        /**
         * Representa un estado de pendiente en una solicitud de pr&eacute;stamo
         * (valor {@value}).
         */
        public static final int MAXIMO_A_PRESTAR = 1;
    }

    public final class CajaFlexible {

        public static final String SEGURO_MENSUAL = "1";
    }

    public final class TiposDeUsuarios {

        public static final int SUPERUSUARIO = 1;
        public static final int ANALISTA = 2;
        public static final int CLIENTE_A = 3;
        public static final int CLIENTE_B = 4;
        public static final int CALL_CENTER = 5;
        public static final int CONTRALORIA = 6;
    }

    public final class IdentificadorMovimiento {

        public static final int APORTACION_EMPRESA = 0;
        public static final int INTERES_APORTACION_EMPRESA = 1;
        public static final int APORTACION_EMPLEADO = 2;
        public static final int INTERES_APORTACION_EMPLEADO = 3;
        public static final int APORTACION_VOLUNTARIA = 4;
        public static final int INTERES_APORTACION_VOLUNTARIA = 5;

        public static final int TOTAL_DE_APORTACIONES = 6;
        public static final int TOTAL_DE_INTERESES = 7;

        public static final int PRESTAMO = 8;
        public static final int INTERES_DE_PRESTAMO = 9;
        public static final int COMISION_DE_PRESTAMO = 10;

        public static final int PREPAGO_CAPITAL = 11;
        public static final int PREPAGO_INTERES = 12;
        public static final int TOTAL_PREPAGOS = 13;

        public static final int RETIRO_EMPRESA = 14;
        public static final int RETIRO_EMPLEADO = 15;
        public static final int RETIRO_VOLUNTARIA = 22;
        public static final int RETIRO_PAGO_EXCEDIDO = 43;
        public static final int RETIRO_EXTRAORDINARIA = 32;

        public static final int RETIRO_INT_EMPRESA = 47;
        public static final int RETIRO_INT_EMPLEADO = 48;
        public static final int RETIRO_INT_VOLUNTARIA = 49;
        public static final int RETIRO_INT_PAGOEXCEDIDO = 50;
        public static final int RETIRO_INT_RECXPRES = 51;
        public static final int RETIRO_INT_RECXLIQ = 52;
        public static final int RETIRO_PREMIOALAHORRO = 53;

        public static final int TOTAL_RETIROS = 16;

        public static final int MOVIMIENTOS_EN_TRANSITO = 17;
        public static final int INTERES_MOVIMIENTOS_EN_TRANSITO = 18;

        public static final int PAGO_EXCEDIDO = 19;
        public static final int INTERES_PAGO_EXCEDIDO = 20;
        public static final int INTERES_RECIBIDOS_POR_PRESTAMOS = 21;

        public static final int TOTAL_PRESTAMOS = 25;

        public static final int INTERES_RECIBIDO_POR_DIFERENCIA_LIQUIDACION = 26;

        public static final int TOTAL_RECIBIDO = 27;

        public static final int AHORRO_DE_LIQUIDACIONES = 28;
        public static final int AHORRO_DE_LIQUIDACIONES_ACUMULADO = 29;
        public static final int RECUPERACION_DE_PRESTAMOS_POR_LIQUIDACIONES = 30;
        public static final int RECUPERACION_DE_RETIROS_POR_LIQUIDACIONES = 44;
        public static final int TOTAL_DE_INTERESES_PART_ACTIVOS_Y_LIQUIDADOS = 31;
        public static final int COMISION_POR_LIQUIDACION = 36;
        public static final int COMISION_POR_ADMINISTRACION = 37;
        public static final int COMISION_2 = 54;
        public static final int COMISION_3 = 55;
        public static final int COMISION_4 = 56;
        public static final int COMISION_5 = 57;
        public static final int COMISION_POR_RETIRO = 39;
        public static final int TOTAL_COMISIONES = 35;
        public static final int PREMIO_AL_AHORRO = 38;

        public static final int SALDO = 40;
        public static final int SALDO_TOTAL_A_LIQUIDAR = 41;
        public static final int FECHA_DE_LIQUIDACION = 42;

        public static final int APORTACION_EXTRAORDINARIA = 23;
        public static final int INTERES_APORTACION_EXTRAORDINARIA = 24;
        public static final int COMISION_POR_DEPOSITO_EXTRAORDINARIO = 33;
        public static final int PRIMA_SEGURO_DE_VIDA = 34;
    }

    public final class movimientosPP {

        public static final int APORTACION_EMPRESA_BASICA = 1;
        public static final int APORTACION_EMPRESA_ADICIONAL = 2;
        public static final int APORTACION_EMPLEADO_BASICA = 3;
        public static final int APORTACION_EMPLEADO_ADICIONAL = 4;
        public static final int APORTACION_EMPLEADO_COMPLEMENTARIA = 5;
        public static final int APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA = 13;
        public static final int INTERES_EMPRESA_BASICA = 6;
        public static final int INTERES_EMPRESA_ADICIONAL = 7;
        public static final int INTERES_EMPLEADO_BASICA = 8;
        public static final int INTERES_EMPLEADO_ADICIONAL = 9;
        public static final int INTERES_EMPLEADO_COMPLEMENTARIA = 10;
        public static final int INTERES_EMPLEADO_COMPLEMENTARIA_EXCEDIDA = 15;
        public static final int MOVIMIENTOS_TRANSITO = 17;
        public static final int INTERESES_MOVIMIENTOS_TRANSITO = 18;
        public static final int LIQUIDACION_EMPLEADO = 19;
        public static final int LIQUIDACION_EMPRESA_BASICA = 20;
        public static final int LIQUIDACION_EMPRESA_ADICIONAL = 21;
        public static final int LIQUIDACION_INTERES_EMPRESA_BASICA = 22;
        public static final int LIQUIDACION_INTERES_EMPRESA_ADICIONAL = 23;
        public static final int COMISION_POR_LIQUIDACION = 24;
        public static final int COMISION_POR_ADMINISTRACION = 25;
    }

    public final class movimientosFA {

        public static final int APORTACION_EMPRESA = 1001;
        public static final int APORTACION_EMPLEADO = 1002;
        public static final int APORTACION_VOLUNTARIA = 1003;
        public static final int INTERES_APORTACION_EMPRESA = 1004;
        public static final int INTERES_APORTACION_EMPLEADO = 1005;
        public static final int INTERES_APORTACION_VOLUNTARIA = 1006;
        public static final int PRESTAMO = 1007;
        public static final int INTERES_PRESTAMO = 1008;
        public static final int COMISION_PRESTAMO = 1009;
        public static final int MOVIMIENTOS_TRANSITO = 1011;
        public static final int INTERES_MOVIMIENTOS_TRANSITO = 1012;
        public static final int LIQUIDACION = 1014;
        public static final int RETIRO_EMPRESA = 1016;
        public static final int RETIRO_PARTICIPANTE = 1017;
        public static final int PREPAGO_CAPITAL = 1018;
        public static final int PREPAGO_INTERESES = 1019;
        public static final int PAGO_EXCEDIDO = 1020;
        public static final int INTERES_PAGO_EXCEDIDO = 1021;
        public static final int INTERESES_RECIBIDOS_PRESTAMOS = 1022;
        public static final int RETIRO_VOLUNTARIA = 1023;
        public static final int RETIRO_PAGO_EXCEDIDO = 1024;
        public static final int COMISION_DEPOSITO_EXTRAORDINARIO = 1030;
        public static final int COMISION_SEGURO = 1031;

        //Comisiones personalizadas:
        public static final int COMISION_ADMINISTRACION = 1032;
        public static final int COMISION_2 = 1043;
        public static final int COMISION_3 = 1044;
        public static final int COMISION_4 = 1045;
        public static final int COMISION_5 = 1046;

        public static final int COMISION_LIQUIDACION = 1033;
        public static final int COMISION_RETIRO = 1034;
        public static final int RETIRO_EXTRAORDINARIA = 1029;
        public static final int PREMIO_AL_AHORRO = 1025;
        public static final int APORTACION_EXTRAORDINARIA = 1026;
        public static final int INTERES_APORTACION_EXTRAORDINARIA = 1027;
        public static final int INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION = 1028;

        public static final int RETIRO_INT_EMPRESA = 1035;
        public static final int RETIRO_INT_EMPLEADO = 1036;
        public static final int RETIRO_INT_EMPLEADOVOL = 1037;
        public static final int RETIRO_INT_PAGOEXCEDIDO = 1038;
        public static final int RETIRO_INT_RECXPRES = 1039;
        public static final int RETIRO_INT_RECXLIQ = 1040;
        public static final int RETIRO_PREMIOALAHORRO = 1041;
        public static final int RETIRO_INT_EXTRAORDINARIA = 1042;
    }

    public final class VALIDA_PRESTAMOS_ORDINARIOS {

        public static final int ANTIGUEDAD_MESES_PLAN = 3;
        public static final int ANTIGUEDAD_ANIOS_EMPRESA = 1;
    }

    public final class LongitudesCampos {

        /**
         * Esta constante representa la longitud de un texto de Titulo de
         * reporte, Nombre completo, de institución, es un texto para
         * dependencias (valor {@value}).
         */
        public static final int NOMBRE = 150;
        /**
         * Esta constante representa la longitud de un campo por sección como
         * puede ser nombre, apellido paterno ó apellido materno (valor
         * {@value}).
         */
        public static final int NOMBRE_POR_SECCION = 20;
        public static final int DESCRIPCION = 200;
        public static final int USUARIO = 19;
        public static final int CONTRASENIA = 19;
        public static final int TELEFONO = 30;
        public static final int CORREO_ELECTRONICO = 30;
        public static final int NUM_CONTRATO = 15;
        public static final int PORCENTAJE_NORMAL = 5;
        public static final int PORCENTAJE_EXTENDIDO = 12;
        public static final int ETIQUETA_TITULO_REPORTE = 12;
        public static final int ETIQUETA_TITULO_PLAN = 40;
        public static final int NUMERO_MESES = 2;
        public static final int NUMERO_DIAS = 2;
        public static final int CANTIDAD_NUMERICA = 22;
        public static final int TOKEN_PIN = 6;
        public static final int REPORTES_POR_BLOQUES = 4;
        public static final int RFC = 13;

    }

    public final class IdentificadorMovimientosReportesPP {

        //MOVIMIENTOS

        public static final int APORTACION_EMPRESA_BASICA = 1;
        public static final int APORTACION_EMPRESA_ADICIONAL = 2;
        public static final int APORTACION_EMPLEADO_BASICA = 3;
        public static final int APORTACION_EMPLEADO_ADICIONAL = 4;
        public static final int APORTACION_EMPLEADO_COMPLEMENTARIA = 5;
        public static final int INTERES_APORTACION_EMPRESA_BASICA = 6;
        public static final int INTERES_APORTACION_EMPRESA_ADICIONAL = 7;
        public static final int INTERES_APORTACION_EMPLEADO_BASICA = 8;
        public static final int INTERES_APORTACION_EMPLEADO_ADICIONAL = 9;
        public static final int INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA = 10;
        public static final int APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA = 13;
        public static final int INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA = 16;
        public static final int MOVIMIENTOS_TRANSITO = 17;
        public static final int INTERESES_MOVIMIENTOS_TRANSITO = 18;
        public static final int LIQUIDACION = 19;
        public static final int COMISION_POR_LIQUIDACION = 26;
        public static final int COMISION_POR_ADMINISTRACION = 27;
        //TOTALES Y SALDOS
        public static final int TOTAL_DE_APORTACIONES = 20;
        public static final int TOTAL_DE_INTERESES = 21;
        public static final int SALDO_NETO = 22;
        public static final int SALDO_EN_TRANSITO = 23;
        public static final int SALDO_CON_CUENTA_EMPRESA = 24;
        public static final int SALDO_DE_CUENTA_VIRTUAL = 25;

    }

    public final class IdentificadoresLiquidacion {

        public final class Pensiones {

            public static final int JUBILACION = 301;
            public static final int RETIRO_EDAD_Y_TIEMPO_SERVICIOS = 302;
            public static final int CESANTIA_EN_EDAD_AVANZADA = 303;
            public static final int INVALIDEZ = 304;
            public static final int MUERTE = 305;
        }
    }

    public final class Prestamos {

        public static final int OPCIONES_PAGO_PRESTAMO_PARTICIPANTE = 4;
        public static final String[] MECANICA_PRESTAMOS_MAYORES = new String[]{"Porcentaje del monto ahorrado", "Meses de sueldo", "Porcentaje del monto que se ahorrara en el año", "Saldo con finiquito", "Por tabla de préstamos con riesgo", "Por ecuacion", "Monto Máximo", "Monto Máximo por participante", "Limite calculadora universal", "Límite calculadora por descuentos mensuales", "Calculadora E|Y", "Simulador préstamos ordinarios","Simulador de préstamos ICA"};
                                                                                 // ID  //0                               1                 2                                               3                      4                                   5              6              7                               8                               9                                              10                 11                              12
    }

    public static final String[] mecanicaIntereses = new String[]{"Tasa variable por anticipado", "Tasa fija por anticipado", "Tasa fija por préstamo por anticipado", "Monto por préstamo por anticipado", "Tasa variable sobre saldos insolutos", "Tasa fija sobre saldos insolutos", "Tasa fija por préstamo sobre saldos insolutos", "Tasa fija por anticipado sobre saldos insolutos", "Tasa Lineal Global", "Monto de Interes Acumulado"};
    //                                           0                               1                           2                                        3                                    4                                       5                                   6                                                7                                                  8                    9

    interface tasaDeInteres {

        public int getValor();

        public String getDescripcion();
    }

    public interface tasaFija extends tasaDeInteres {
    }

    public interface tasaVariable extends tasaDeInteres {
    }

    public interface tasaPorAnticipado extends tasaDeInteres {
    }

    public interface tasaPorPrestamo extends tasaDeInteres {
    }

    public interface tasaSobreSaldosInsolutos extends tasaDeInteres {
    }

    public interface tasaPorMonto extends tasaDeInteres {
    }

    /**
     * Esta clase describe constantes representativas cada una de las
     * m&eacute;canicas de intereses que pueden ser aplicadas.
     * <ul>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_variable_por_anticipado Tasa variable por anticipado.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_fija_por_anticipado Tasa fija por anticipado.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_fija_por_prestamo_por_anticipado Tasa fija por prestamo por anticipado.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#monto_por_prestamo_por_anticipado Monto por prestamo por anticipado.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_variable_sobre_saldos_insolutos Tasa variable sobre saldos insolutos.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_fija_sobre_saldos_insolutos Tasa fija sobre saldos insolutos.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_fija_por_prestamo_sobre_saldos_insolutos Tasa fija por prestamo sobre saldos insolutos.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_fija_por_anticipado_sobre_saldos_insolutos Tasa fija por anticipado sobre saldos insolutos.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#tasa_lineal_global Tasa lineal global.}
     * </li>
     * <li>
     * {@link sis.neg.NegConstantes.MecanicaIntereses#monto_de_interes_acumulado Monto de interes acumulado.}
     * </li>
     * </ul>
     */
    public final class MecanicaIntereses {

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Variable_Por_Anticipado implements tasaVariable, tasaPorAnticipado {

            private static Tasa_Variable_Por_Anticipado tasa = null;
            private static int valor = 0;
            private static String desc = "Tasa variable por anticipado";

            private Tasa_Variable_Por_Anticipado() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Variable_Por_Anticipado();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_variable_por_anticipado = Tasa_Variable_Por_Anticipado.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Fija_Por_Anticipado implements tasaFija, tasaPorAnticipado {

            private static Tasa_Fija_Por_Anticipado tasa = null;
            private static int valor = 1;
            private static String desc = "Tasa fija por anticipado";

            private Tasa_Fija_Por_Anticipado() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Fija_Por_Anticipado();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_fija_por_anticipado = Tasa_Fija_Por_Anticipado.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Fija_Por_Prestamo_Por_Anticipado implements tasaFija, tasaPorPrestamo, tasaPorAnticipado {

            private static Tasa_Fija_Por_Prestamo_Por_Anticipado tasa = null;
            private static int valor = 2;
            private static String desc = "Tasa fija por préstamo por anticipado";

            private Tasa_Fija_Por_Prestamo_Por_Anticipado() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Fija_Por_Prestamo_Por_Anticipado();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_fija_por_prestamo_por_anticipado = Tasa_Fija_Por_Prestamo_Por_Anticipado.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Monto_Por_Prestamo_Por_Anticipado implements tasaPorMonto, tasaPorPrestamo, tasaPorAnticipado {

            private static Monto_Por_Prestamo_Por_Anticipado tasa = null;
            private static int valor = 3;
            private static String desc = "Monto por préstamo por anticipado";

            private Monto_Por_Prestamo_Por_Anticipado() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Monto_Por_Prestamo_Por_Anticipado();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres monto_por_prestamo_por_anticipado = Monto_Por_Prestamo_Por_Anticipado.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Variable_Sobre_Saldos_Insolutos implements tasaVariable, tasaSobreSaldosInsolutos {

            private static Tasa_Variable_Sobre_Saldos_Insolutos tasa = null;
            private static int valor = 4;
            private static String desc = "Tasa variable sobre saldos insolutos";

            private Tasa_Variable_Sobre_Saldos_Insolutos() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Variable_Sobre_Saldos_Insolutos();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_variable_sobre_saldos_insolutos = Tasa_Variable_Sobre_Saldos_Insolutos.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Fija_Sobre_Saldos_Insolutos implements tasaFija, tasaSobreSaldosInsolutos {

            private static Tasa_Fija_Sobre_Saldos_Insolutos tasa = null;
            private static int valor = 5;
            private static String desc = "Tasa fija sobre saldos insolutos";

            private Tasa_Fija_Sobre_Saldos_Insolutos() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Fija_Sobre_Saldos_Insolutos();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_fija_sobre_saldos_insolutos = Tasa_Fija_Sobre_Saldos_Insolutos.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Fija_Por_Prestamo_Sobre_Saldos_Insolutos implements tasaFija, tasaPorPrestamo, tasaSobreSaldosInsolutos {

            private static Tasa_Fija_Por_Prestamo_Sobre_Saldos_Insolutos tasa = null;
            private static int valor = 6;
            private static String desc = "Tasa fija por préstamo sobre saldos insolutos";

            private Tasa_Fija_Por_Prestamo_Sobre_Saldos_Insolutos() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Fija_Por_Prestamo_Sobre_Saldos_Insolutos();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_fija_por_prestamo_sobre_saldos_insolutos = Tasa_Fija_Por_Prestamo_Sobre_Saldos_Insolutos.getTipoTasa();

        /**
         * Descripci&oacute;n pendiente por realizar.
         */
        private final static class Tasa_Fija_Por_Anticipado_Sobre_Saldos_Insolutos implements tasaFija, tasaPorAnticipado, tasaSobreSaldosInsolutos {

            private static Tasa_Fija_Por_Anticipado_Sobre_Saldos_Insolutos tasa = null;
            private static int valor = 7;
            private static String desc = "Tasa fija por anticipado sobre saldos insolutos";

            private Tasa_Fija_Por_Anticipado_Sobre_Saldos_Insolutos() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Fija_Por_Anticipado_Sobre_Saldos_Insolutos();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_fija_por_anticipado_sobre_saldos_insolutos = Tasa_Fija_Por_Anticipado_Sobre_Saldos_Insolutos.getTipoTasa();

        private final static class Tasa_Lineal_Global implements tasaSobreSaldosInsolutos {

            private static Tasa_Lineal_Global tasa = null;
            private static int valor = 7;
            private static String desc = "Tasa Lineal Global";

            private Tasa_Lineal_Global() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Tasa_Lineal_Global();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres tasa_lineal_global = Tasa_Lineal_Global.getTipoTasa();

        /*La siguiente tasa se definio por anticipado debido a que no esta correctamente especificado como es
         que genera intereses (se realiza de forma manual), pero se especifica que no los calcula
         el sistema por cada interes; es decir, sobre saldos insolutos
         */
        private final static class Monto_De_Interes_Acumulado implements tasaPorAnticipado {

            private static Monto_De_Interes_Acumulado tasa = null;
            private static int valor = 7;
            private static String desc = "Monto de Interés Acumulado";

            private Monto_De_Interes_Acumulado() {
            }

            public static tasaDeInteres getTipoTasa() {
                if (tasa == null) {
                    tasa = new Monto_De_Interes_Acumulado();
                }
                return tasa;
            }

            public int getValor() {
                return valor;
            }

            public String getDescripcion() {
                return desc;
            }
        }
        public static final tasaDeInteres monto_de_interes_acumulado = Monto_De_Interes_Acumulado.getTipoTasa();

        public static tasaDeInteres mecanicasIntereses[] = new tasaDeInteres[]{Tasa_Variable_Por_Anticipado.getTipoTasa(),
            Tasa_Fija_Por_Anticipado.getTipoTasa(),
            Tasa_Fija_Por_Prestamo_Por_Anticipado.getTipoTasa(),
            Monto_Por_Prestamo_Por_Anticipado.getTipoTasa(),
            Tasa_Variable_Sobre_Saldos_Insolutos.getTipoTasa(),
            Tasa_Fija_Sobre_Saldos_Insolutos.getTipoTasa(),
            Tasa_Fija_Por_Prestamo_Sobre_Saldos_Insolutos.getTipoTasa(),
            Tasa_Fija_Por_Anticipado_Sobre_Saldos_Insolutos.getTipoTasa(),
            Tasa_Lineal_Global.getTipoTasa(),
            Monto_De_Interes_Acumulado.getTipoTasa()
        };
    }

        //ACTUALIZAR CALENDARIO EY//<editor-fold defaultstate="collapsed" desc="Calendario Mancera 2018">
        //NOTA todos los conteos de fecha entre cada quincena especifica deben de ser iguales para las siguientes variables:
    //diasACalcular2018
    //fechasMancera2018
    //fechasStringMancera2018
    //IMPORTANTE QUE SOLO SEAN 21 PAGOS MAXIMO
//    public static int diasACalcularActual[] = {16, 15, 13, 15, 13, 16, 17, 15, 16, 15, 14, 14, 18, 15, 16, 14, 14, 17, 16, 15, 15};
//    
//    public static long fechaInicialMancera = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/01/2018"));
//    public static long fechaInicialManceraInicioDia = sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/01/2018"));
//
//    //IMPORTANTE, la longitud de diasACalcularActual y fechasManceraActual siempre deben de coincidir
//    public static long fechasManceraActual[] = {
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/01/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/02/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/02/2018")),//13
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/03/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/03/2018")),//13
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/04/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/04/2018")),//17
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/05/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/05/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/06/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("29/06/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/07/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/07/2018")),//18
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/08/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/08/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/09/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/09/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/10/2018")),//17
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/10/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/11/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/11/2018")),//15
//    };
//
//    public static long fechasManceraActualAportaciones[] = {
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/01/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/02/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/02/2018")),//13
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/03/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/03/2018")),//13
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/04/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/04/2018")),//17
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/05/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/05/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/06/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("29/06/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/07/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/07/2018")),//18
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/08/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/08/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/09/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/09/2018")),//14
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/10/2018")),//17
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/10/2018")),//16
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/11/2018")),//15
//        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/11/2018")),//15
//    };
//
//    public static String fechasStringManceraActual[] = {
//        "31/01/2018",//1
//        "15/02/2018",//2
//        "28/02/2018",//3
//        "15/03/2018",//4
//        "28/03/2018",//5
//        "13/04/2018",//6
//        "30/04/2018",//7
//        "15/05/2018",//8
//        "31/05/2018",//9
//        "15/06/2018",//10
//        "29/06/2018",//11
//        "13/07/2018",//12
//        "31/07/2018",//13
//        "15/08/2018",//14
//        "31/08/2018",//15
//        "14/09/2018",//16
//        "28/09/2018",//17
//        "15/10/2018",//18
//        "31/10/2018",//19
//        "15/11/2018",//20
//        "30/11/2018",//21
//    };
        //</editor-fold>

        //<editor-fold defaultstate="collapsed" desc="Calendario Mancera 2017">
        //NOTA todos los conteos de fecha entre cada quincena especifica deben de ser iguales para las siguientes variables:
    //diasACalcular2017
    //fechasMancera2017
    //fechasStringMancera2017
    //IMPORTANTE QUE SOLO SEAN 21 PAGOS MAXIMO
//        public static int diasACalcularActual [] = {18,15,13,15,16,12,16,17,16,15,15,14,17,15,16,14,15,14,18,15,15};
//        //IMPORTANTE, la longitud de diasACalcularActual y fechasManceraActual siempre deben de coincidir
//        public static long fechasManceraActual[] = {
//                        //sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/01/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/01/2017")),//18
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/02/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/02/2017")),//13
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/03/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/03/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("12/04/2017")),//12
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/04/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/05/2017")),//17
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/05/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/06/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/06/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/07/2017")),//14
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/07/2017")),//17
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/08/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/08/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/09/2017")),//14
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("29/09/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/10/2017")),//14
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/10/2017")),//18
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/11/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/11/2017")) //15
//                        };
//        
//        
//        public static long fechasManceraActualAportaciones[] = {
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/01/2017")),//18
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/02/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/02/2017")),//13
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/03/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/03/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("12/04/2017")),//12
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/04/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/05/2017")),//17
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/05/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/06/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/06/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/07/2017")),//14
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/07/2017")),//17
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/08/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/08/2017")),//16
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/09/2017")),//14
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("29/09/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/10/2017")),//14
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/10/2017")),//18
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/11/2017")),//15
//                        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/11/2017")) //15
//                        };
//        
//        public static String fechasStringManceraActual[] = {
//                        "31/01/2017",//1
//                        "15/02/2017",//2
//                        "28/02/2017",//3
//                        "15/03/2017",//4
//                        "31/03/2017",//5
//                        "12/04/2017",//6
//                        "28/04/2017",//7
//                        "15/05/2017",//8
//                        "31/05/2017",//9
//                        "15/06/2017",//10
//                        "30/06/2017",//11
//                        "14/07/2017",//12
//                        "31/07/2017",//13
//                        "15/08/2017",//14
//                        "31/08/2017",//15
//                        "14/09/2017",//16
//                        "29/09/2017",//17
//                        "13/10/2017",//18
//                        "31/10/2017",//19
//                        "15/11/2017",//20
//                        "30/11/2017" //21
//        };
    //</editor-fold>
        //<editor-fold defaultstate="collapsed" desc="Calendario Mancera 2014">
         //Calculadora EY MANCERA
    public static int diasACalcular[] = {14, 14, 14, 17, 15, 15, 15, 15, 13, 17, 15, 16, 15, 14, 17, 15, 15, 16, 14, 14, 14};

    public static long fechas[] = {
        //sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/01/2014")),//16
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/01/2014")),//14
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/02/2014")),//14
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/02/2014")),//14
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/03/2014")),//17
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/03/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/04/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/04/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/05/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/05/2014")),//13
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("13/06/2014")),//17
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/06/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/07/2014")),//16
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/07/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/08/2014")),//14
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("29/08/2014")),//17
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/09/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("30/09/2014")),//15
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("15/10/2014")),//16
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("31/10/2014")),//14
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("14/11/2014")),//14
        sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALong("28/11/2014")) //14
    };

    public static String fechasString[] = {
        //"15/01/2014",//16 0 // hasta el 14 de enero deben de ser 21 quincenas
        "31/01/2014",//14 1
        "14/02/2014",//14 2
        "28/02/2014",//14 3
        "14/03/2014",//17 4
        "31/03/2014",//15 5
        "15/04/2014",//15 6
        "30/04/2014",//15 7
        "15/05/2014",//15 8
        "30/05/2014",//13 9
        "13/06/2014",//17 10
        "30/06/2014",//15 11
        "15/07/2014",//16 12
        "31/07/2014",//15 13
        "15/08/2014",//14 14
        "29/08/2014",//17 15
        "15/09/2014",//15 16
        "30/09/2014",//15 17
        "15/10/2014",//16 18
        "31/10/2014",//14 19
        "14/11/2014",//14 20
        "28/11/2014" //14 21
    };
         //</editor-fold>

  public final class SolicitudAportacion {
        //Tipo de archivo
        public static final String tiposDeArchivo[] = {"Aplicado","Solicitud de aportación","Carga inicial","Solicitud de pago"};
        // Constantes para distinguir el tipo de archivo en la operación
        public static final int TIPO_ARCHIVO_DESCONOCIDO = 0;
        public static final int TIPO_ARCHIVO_SOLICITUD_APORTACION = 1;
        public static final int TIPO_ARCHIVO_CARGA_INICIAL = 2;
        public static final int TIPO_ARCHIVO_PAGOS = 3;
        
        //Estatus del archivo
        public static final String estatusArchivo[] = {"","Pendiente de analizar","En revisión","Analizado","Aportado","Rechazado","Error","En proceso"}; // MONEXCAMBIOS8 SE AGREGÓ UN ESTATUS MÁS A LA LISTA
        /**
         * Representa un estado de pendiente en una solicitud de aportaci&oacute;n
         * (valor {@value}).
         */
        public static final int ARCHIVO_PENDIENTE = 1;
        /**
         * Representa un estado de revisi&oacute;n en una solicitud de
         * aportaci&oacute;n (valor {@value}).
         */
        public static final int ARCHIVO_EN_REVISION = 2;
        /**
         * Representa que el archivo fue analizado y aportado.
         * (valor {@value}).
         */
        public static final int ARCHIVO_ANALIZADO = 3;
        /**
         * Representa que el archivo fue analizado y aportado.
         * (valor {@value}).
         */
        public static final int ARCHIVO_APORTADO = 4;
        /**
         * Representa un estado de rechazo en una solicitud de aportaci&oacute;n
         */
        public static final int ARCHIVO_RECHAZADO = 5;
        /**
         * Representa un estado de error en una solicitud de aportaci&oacute;n
         */
        public static final int ARCHIVO_ERROR = 6;
        /**
          * Representa un estado de error en una solicitud de aportaci&oacute;n
         */
        public static final int ARCHIVO_ENPROCESO = 7; // MONEXCAMBIOS8 SE AGREGÓ UN NUEVO ESTATUS PARA EL TEMA DE BATCH
        
        //Estatus de un elemento del archivo
        public static final String estatusElementoArchivo[] = {"","Pendiente de analizar","Validado","Aportado","Error"};
        /**
         * Representa un estado de pendiente en un elemento de la solicitud de aportaci&oacute;n
         */
        public static final int ELEMENTO_PENDIENTE = 1;
        /**
         * Representa un estado de validado en un elemento de la solicitud de aportaci&oacute;n
         */
        public static final int ELEMENTO_VALIDADO = 2;
        /**
         * Representa un estado de aportado en un elemento de la solicitud de aportaci&oacute;n
         */
        public static final int ELEMENTO_APORTADO = 3;
        /**
         * Representa un estado de error en un elemento de la solicitud de aportaci&oacute;n
         */
        public static final int ELEMENTO_ERROR = 4;

    }
}