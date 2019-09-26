/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjInfoGralPrestamo implements java.io.Serializable {
    private String claveParticipante;
    private String nombreParticipante;
    private int idCuenta;
    private int idParticipante;
    private long fecha;
    private long fechaAplicacion;
    private double monto;
    private double montoPagoCapital;
    private double montoPagoInteres;
    private double montoPagoExcedidoCapital;
    private double montoPagoExcedidoInteres;
    private double tasa;
    private int numeroDePagos;
    private int idPrestamo;
    private int idTipoPrestamo;
    private int folio;
    private String idPrestamoAnterior;

    private double saldoIntPrestamo;
    private double saldoPrepagos;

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
     * @return the fecha
     */
    public long getFecha() {
        return fecha;
    }
    
    public long getFechaPublicacion() {
        if(fechaAplicacion>0){
            return fechaAplicacion;
        }else{
            return fecha;
        }
    }

    /**
     * @param fecha the fecha to set
     */
    public void setFecha(long fecha) {
        this.fecha = fecha;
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
     * @return the tasa
     */
    public double getTasa() {
        return tasa;
    }

    /**
     * @param tasa the tasa to set
     */
    public void setTasa(double tasa) {
        this.tasa = tasa;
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
     * @return the saldoIntPrestamo
     */
    public double getSaldoIntPrestamo() {
        return saldoIntPrestamo;
    }

    /**
     * @param saldoIntPrestamo the saldoIntPrestamo to set
     */
    public void setSaldoIntPrestamo(double saldoIntPrestamo) {
        this.saldoIntPrestamo = saldoIntPrestamo;
    }

    /**
     * @return the saldoPrepagos
     */
    public double getSaldoPrepagos() {
        return (getMontoPagoCapital() + getMontoPagoInteres());
    }

    /**
     * @return the montoPagoCapital
     */
    public double getMontoPagoCapital() {
        return montoPagoCapital;
    }

    /**
     * @param montoPagoCapital the montoPagoCapital to set
     */
    public void setMontoPagoCapital(double montoPagoCapital) {
        this.montoPagoCapital = montoPagoCapital;
    }

    /**
     * @return the montoPagoInteres
     */
    public double getMontoPagoInteres() {
        return montoPagoInteres;
    }

    /**
     * @param montoPagoInteres the montoPagoInteres to set
     */
    public void setMontoPagoInteres(double montoPagoInteres) {
        this.montoPagoInteres = montoPagoInteres;
    }

    /**
     * @return the idTipoPrestamo
     */
    public int getIdTipoPrestamo() {
        return idTipoPrestamo;
    }

    /**
     * @param idTipoPrestamo the idTipoPrestamo to set
     */
    public void setIdTipoPrestamo(int idTipoPrestamo) {
        this.idTipoPrestamo = idTipoPrestamo;
    }

    /**
     * @return the montoPagoExcedidoCapital
     */
    public double getMontoPagoExcedidoCapital() {
        return montoPagoExcedidoCapital;
    }

    /**
     * @param montoPagoExcedidoCapital the montoPagoExcedidoCapital to set
     */
    public void setMontoPagoExcedidoCapital(double montoPagoExcedidoCapital) {
        this.montoPagoExcedidoCapital = montoPagoExcedidoCapital;
    }

    /**
     * @return the montoPagoExcedidoInteres
     */
    public double getMontoPagoExcedidoInteres() {
        return montoPagoExcedidoInteres;
    }

    /**
     * @param montoPagoExcedidoInteres the montoPagoExcedidoInteres to set
     */
    public void setMontoPagoExcedidoInteres(double montoPagoExcedidoInteres) {
        this.montoPagoExcedidoInteres = montoPagoExcedidoInteres;
    }

    /**
     * @return the saldo Pagos Excedidos
     */
    public double getSaldoPagoExcedido() {
        return (getMontoPagoExcedidoCapital() + getMontoPagoExcedidoInteres());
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

    public String getIdPrestamoAnterior() {
        return idPrestamoAnterior;
    }

    public void setIdPrestamoAnterior(String idPrestamoAnterior) {
        this.idPrestamoAnterior = idPrestamoAnterior;
    }

}
