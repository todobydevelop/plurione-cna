package sis.obj;

public class ObjReporteCronogramaPrepagos implements java.io.Serializable {

    private String claveParticipante;
    private String nombreParticipante;
    private double capital;
    private double interes;
    private double interesTotal;

    private long fechaSolicitud;
    private double montoSolicitado;
    private long fechaAplicacion;
    private String pagoActual;

    /**
     * @return the claveParticipante
     */
    public String getClaveParticipante() {
        return claveParticipante;
    }

    /**
     * @param claveParticipante the claveParticipante to set
     */
    public void setClaveParticipante(String claveParticipante) {
        this.claveParticipante = claveParticipante;
    }

    /**
     * @return the nombreParticipante
     */
    public String getNombreParticipante() {
        return nombreParticipante;
    }

    /**
     * @param nombreParticipante the nombreParticipante to set
     */
    public void setNombreParticipante(String nombreParticipante) {
        this.nombreParticipante = nombreParticipante;
    }

    /**
     * @return the capital
     */
    public double getCapital() {
        return capital;
    }

    /**
     * @param capital the capital to set
     */
    public void setCapital(double capital) {
        this.capital = capital;
    }

    /**
     * @return the interes
     */
    public double getInteres() {
        return interes;
    }

    /**
     * @param interes the interes to set
     */
    public void setInteres(double interes) {
        this.interes = interes;
    }

    public double getSaldo() {
        return capital+interes;
    }
    
    public long getFechaSolicitud() {
        return fechaSolicitud;
    }

    public void setFechaSolicitud(long fechaSolicitud) {
        this.fechaSolicitud = fechaSolicitud;
    }

    public double getMontoSolicitado() {
        return montoSolicitado;
    }

    public void setMontoSolicitado(double montoSolicitado) {
        this.montoSolicitado = montoSolicitado;
    }

    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }

    public String getPagoActual() {
        return pagoActual;
    }

    public void setPagoActual(String pagoActual) {
        this.pagoActual = pagoActual;
    }

    /**
     * @return the interesTotal
     */
    public double getInteresTotal() {
        return interesTotal;
    }

    /**
     * @param interesTotal the interesTotal to set
     */
    public void setInteresTotal(double interesTotal) {
        this.interesTotal = interesTotal;
    }

}
