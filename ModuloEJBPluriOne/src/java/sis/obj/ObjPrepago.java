package sis.obj;

public class ObjPrepago implements java.io.Serializable {

    public ObjPrepago() {
    }
    private int idGrupo;
    private String claveParticipante;
    private long fecha;
    private double montoCapital;
    private double montoIntereses;
    private double saldoPrestamo;
    private String tipo;
    private int idCuenta;
    private String nombre;
    private int idReferencia;
    private long fechaIngresoAlPlan;
    private int idParticipante;
    private long fechaNueva;//Para intereses retroactivos

    public void setIdGrupo(int idGrupo) {
        this.idGrupo = idGrupo;
    }

    public void setClaveParticipante(String claveParticipante) {
        this.claveParticipante = claveParticipante;
    }

    public void setFecha(long fecha) {
        this.fecha = fecha;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public void setSaldoPrestamo(double saldoPrestamo) {
        this.saldoPrestamo = saldoPrestamo;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public void setIdCuenta(int idCuenta) {
        this.idCuenta = idCuenta;
    }

    public void setMontoCapital(double montoCapital) {
        this.montoCapital = montoCapital;
    }

    public void setMontoIntereses(double montoIntereses) {
        this.montoIntereses = montoIntereses;
    }

    public int getIdGrupo() {
        return idGrupo;
    }

    public String getClaveParticipante() {
        return claveParticipante;
    }

    public long getFecha() {
        return fecha;
    }

    public String getTipo() {
        return tipo;
    }

    public double getSaldoPrestamo() {
        return saldoPrestamo;
    }

    public String getNombre() {
        return nombre;
    }

    public int getIdCuenta() {
        return idCuenta;
    }

    public double getMontoCapital() {
        return montoCapital;
    }

    public double getMontoIntereses() {
        return montoIntereses;
    }

    /**
     * @return the idReferencia
     */
    public int getIdReferencia() {
        return idReferencia;
    }

    /**
     * @param idReferencia the idReferencia to set
     */
    public void setIdReferencia(int idReferencia) {
        this.idReferencia = idReferencia;
    }

    /**
     * @return the fechaIngresoAlPlan
     */
    public long getFechaIngresoAlPlan() {
        return fechaIngresoAlPlan;
    }

    /**
     * @param fechaIngresoAlPlan the fechaIngresoAlPlan to set
     */
    public void setFechaIngresoAlPlan(long fechaIngresoAlPlan) {
        this.fechaIngresoAlPlan = fechaIngresoAlPlan;
    }

    /**
     * @return the idParticipante
     */
    public int getIdParticipante() {
        return idParticipante;
    }

    /**
     * @param idParticipante the idParticipante to set
     */
    public void setIdParticipante(int idParticipante) {
        this.idParticipante = idParticipante;
    }

    /**
     * @return the fechaNueva
     */
    public long getFechaNueva() {
        return fechaNueva;
    }

    /**
     * @param fechaNueva the fechaNueva to set
     */
    public void setFechaNueva(long fechaNueva) {
        this.fechaNueva = fechaNueva;
    }
}
