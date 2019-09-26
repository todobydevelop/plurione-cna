package sis.obj;

public class ObjInformacionPrestamo implements java.io.Serializable {
    private String nombreParticipante;
    private String claveParticipante;
    private int idCuenta;
    private int id;
    private int idParticipante;
    private String formaDeposito;
    private double monto;
    private long fecha;
    private long fechaAplicacion;
    private String numeroDePagos;
    private String comision;
    private String tasa;
    private String folio;
    private String idAnterior;
    
    private ObjPrestamoComplemento objPrestamoComplemento;
    
    public String getIdAnterior() {
        return idAnterior;
    }

    public void setIdAnterior(String idAnterior) {
        this.idAnterior = idAnterior;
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
     * @return the idCuenta
     */
    public int getIdCuenta() {
        return idCuenta;
    }

    /**
     * @param idCuenta the idCuenta to set
     */
    public void setIdCuenta(int idCuenta) {
        this.idCuenta = idCuenta;
    }

    /**
     * @return the formaDeposito
     */
    public String getFormaDeposito() {
        return formaDeposito;
    }

    /**
     * @param formaDeposito the formaDeposito to set
     */
    public void setFormaDeposito(String formaDeposito) {
        this.formaDeposito = formaDeposito;
    }

    /**
     * @return the monto
     */
    public double getMonto() {
        return monto;
    }

    /**
     * @param monto the monto to set
     */
    public void setMonto(double monto) {
        this.monto = monto;
    }

    /**
     * @return the fecha
     */
    public long getFecha() {
        return fecha;
    }

    /**
     * @param fecha the fecha to set
     */
    public void setFecha(long fecha) {
        this.fecha = fecha;
    }

    /**
     * @return the numeroDePagos
     */
    public String getNumeroDePagos() {
        return numeroDePagos;
    }

    /**
     * @param numeroDePagos the numeroDePagos to set
     */
    public void setNumeroDePagos(String numeroDePagos) {
        this.numeroDePagos = numeroDePagos;
    }

    /**
     * @return the comision
     */
    public String getComision() {
        return comision;
    }

    /**
     * @param comision the comision to set
     */
    public void setComision(String comision) {
        this.comision = comision;
    }

    /**
     * @return the tasa
     */
    public String getTasa() {
        return tasa;
    }

    /**
     * @param tasa the tasa to set
     */
    public void setTasa(String tasa) {
        this.tasa = tasa;
    }

    /**
     * @return the id
     */
    public int getId() {
        return id;
    }

    /**
     * @param id the id to set
     */
    public void setId(int id) {
        this.id = id;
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
     * @return the objPrestamoComplemento
     */
    public ObjPrestamoComplemento getObjPrestamoComplemento() {
        return objPrestamoComplemento;
    }

    /**
     * @param objPrestamoComplemento the objPrestamoComplemento to set
     */
    public void setObjPrestamoComplemento(ObjPrestamoComplemento objPrestamoComplemento) {
        this.objPrestamoComplemento = objPrestamoComplemento;
    }

    /**
     * @return the folio
     */
    public String getFolio() {
        return folio;
    }

    /**
     * @param folio the folio to set
     */
    public void setFolio(String folio) {
        this.folio = folio;
    }

    /**
     * @return the fechaAplicacion
     */
    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    /**
     * @param fechaAplicacion the fechaAplicacion to set
     */
    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }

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
}
