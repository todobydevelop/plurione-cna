package sis.obj;

public class ObjReporteSolicitudesPrestamos implements java.io.Serializable {
    private long fecha;
    private int folio;
    private String claveParticipante;
    private String nombreParticipante;
    private double monto;
    private String formaDePago;
    private String estatus;
    private int numeroDePagos;
    private int idParticipante;
    private int idPrestamo;
    private int idDescripcion = 0;
    
    private ObjPrestamoComplemento objPrestamoComplemento;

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
     * @return the folio
     */
    public int getFolio() {
        return folio;
    }

    /**
     * @param folio the folio to set
     */
    public void setFolio(int folio) {
        this.folio = folio;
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
     * @return the formaDePago
     */
    public String getFormaDePago() {
        return formaDePago;
    }

    /**
     * @param formaDePago the formaDePago to set
     */
    public void setFormaDePago(String formaDePago) {
        this.formaDePago = formaDePago;
    }

    /**
     * @return the estatus
     */
    public String getEstatus() {
        return estatus;
    }

    /**
     * @param estatus the estatus to set
     */
    public void setEstatus(String estatus) {
        this.estatus = estatus;
    }

    /**
     * @return the numeroDePagos
     */
    public int getNumeroDePagos() {
        return numeroDePagos;
    }

    /**
     * @param numeroDePagos the numeroDePagos to set
     */
    public void setNumeroDePagos(int numeroDePagos) {
        this.numeroDePagos = numeroDePagos;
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
     * @return the idPrestamo
     */
    public int getIdPrestamo() {
        return idPrestamo;
    }

    /**
     * @param idPrestamo the idPrestamo to set
     */
    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    /**
     * @return the idDescripcion
     */
    public int getIdDescripcion() {
        return idDescripcion;
    }

    /**
     * @param idDescripcion the idDescripcion to set
     */
    public void setIdDescripcion(int idDescripcion) {
        this.idDescripcion = idDescripcion;
    }
}
