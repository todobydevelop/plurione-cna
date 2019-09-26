package sis.obj;

public class ObjReportePrestamosTotales implements java.io.Serializable {

        private int idCuenta;
        private String identificador;
        private String nombre;
        private long fechaSolicitud;
        private long fechaAplicacion;
        private String formaDePago;

        private double montoPrestamo;
        private double totalPrestamos;
        private double totalInteresPrestamos;
        private double totalPrepagos;

//	Variables para la clasificacion
	private String region;
	private String sucursal;
	private String nomina;
	private String contrato;
	private String tipoParticipante;
	private String puesto;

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
     * @return the identificador
     */
    public String getIdentificador() {
        return identificador;
    }

    /**
     * @param identificador the identificador to set
     */
    public void setIdentificador(String identificador) {
        this.identificador = identificador;
    }

    /**
     * @return the nombre
     */
    public String getNombre() {
        return nombre;
    }

    /**
     * @param nombre the nombre to set
     */
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    /**
     * @return the fechaSolicitud
     */
    public long getFechaSolicitud() {
        return fechaSolicitud;
    }

    /**
     * @param fechaSolicitud the fechaSolicitud to set
     */
    public void setFechaSolicitud(long fechaSolicitud) {
        this.fechaSolicitud = fechaSolicitud;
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
     * @return the montoPrestamo
     */
    public double getMontoPrestamo() {
        return montoPrestamo;
    }

    /**
     * @param montoPrestamo the montoPrestamo to set
     */
    public void setMontoPrestamo(double montoPrestamo) {
        this.montoPrestamo = montoPrestamo;
    }

    /**
     * @return the totalPrestamos
     */
    public double getTotalPrestamos() {
        return totalPrestamos;
    }

    /**
     * @param totalPrestamos the totalPrestamos to set
     */
    public void setTotalPrestamos(double totalPrestamos) {
        this.totalPrestamos = totalPrestamos;
    }

    /**
     * @return the totalInteresPrestamos
     */
    public double getTotalInteresPrestamos() {
        return totalInteresPrestamos;
    }

    /**
     * @param totalInteresPrestamos the totalInteresPrestamos to set
     */
    public void setTotalInteresPrestamos(double totalInteresPrestamos) {
        this.totalInteresPrestamos = totalInteresPrestamos;
    }

    /**
     * @return the totalPrepagos
     */
    public double getTotalPrepagos() {
        return totalPrepagos;
    }

    /**
     * @param totalPrepagos the totalPrepagos to set
     */
    public void setTotalPrepagos(double totalPrepagos) {
        this.totalPrepagos = totalPrepagos;
    }

    /**
     * @return the region
     */
    public String getRegion() {
        return region;
    }

    /**
     * @param region the region to set
     */
    public void setRegion(String region) {
        this.region = region;
    }

    /**
     * @return the sucursal
     */
    public String getSucursal() {
        return sucursal;
    }

    /**
     * @param sucursal the sucursal to set
     */
    public void setSucursal(String sucursal) {
        this.sucursal = sucursal;
    }

    /**
     * @return the nomina
     */
    public String getNomina() {
        return nomina;
    }

    /**
     * @param nomina the nomina to set
     */
    public void setNomina(String nomina) {
        this.nomina = nomina;
    }

    /**
     * @return the contrato
     */
    public String getContrato() {
        return contrato;
    }

    /**
     * @param contrato the contrato to set
     */
    public void setContrato(String contrato) {
        this.contrato = contrato;
    }

    /**
     * @return the tipoParticipante
     */
    public String getTipoParticipante() {
        return tipoParticipante;
    }

    /**
     * @param tipoParticipante the tipoParticipante to set
     */
    public void setTipoParticipante(String tipoParticipante) {
        this.tipoParticipante = tipoParticipante;
    }

    /**
     * @return the puesto
     */
    public String getPuesto() {
        return puesto;
    }

    /**
     * @param puesto the puesto to set
     */
    public void setPuesto(String puesto) {
        this.puesto = puesto;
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

}
