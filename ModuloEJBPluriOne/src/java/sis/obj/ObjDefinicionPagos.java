/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjDefinicionPagos implements java.io.Serializable {
    private String exigible;
    private double pagosTrabajador;
    private double aportacionPatron;
    private double diferenciaEnPagos;
    private String estadoDelPago;
    private double moratorios;
    private long fechaPago;

    /**
     * @return the exigible
     */
    public String getExigible() {
        return exigible;
    }

    /**
     * @param exigible the exigible to set
     */
    public void setExigible(String exigible) {
        this.exigible = exigible;
    }

    /**
     * @return the pagosTrabajador
     */
    public double getPagosTrabajador() {
        return pagosTrabajador;
    }

    /**
     * @param pagosTrabajador the pagosTrabajador to set
     */
    public void setPagosTrabajador(double pagosTrabajador) {
        this.pagosTrabajador = pagosTrabajador;
    }

    /**
     * @return the aportacionPatron
     */
    public double getAportacionPatron() {
        return aportacionPatron;
    }

    /**
     * @param aportacionPatron the aportacionPatron to set
     */
    public void setAportacionPatron(double aportacionPatron) {
        this.aportacionPatron = aportacionPatron;
    }

    /**
     * @return the diferenciaEnPagos
     */
    public double getDiferenciaEnPagos() {
        return diferenciaEnPagos;
    }

    /**
     * @param diferenciaEnPagos the diferenciaEnPagos to set
     */
    public void setDiferenciaEnPagos(double diferenciaEnPagos) {
        this.diferenciaEnPagos = diferenciaEnPagos;
    }

    /**
     * @return the estadoDelPago
     */
    public String getEstadoDelPago() {
        return estadoDelPago;
    }

    /**
     * @param estadoDelPago the estadoDelPago to set
     */
    public void setEstadoDelPago(String estadoDelPago) {
        this.estadoDelPago = estadoDelPago;
    }

    /**
     * @return the moratorios
     */
    public double getMoratorios() {
        return moratorios;
    }

    /**
     * @param moratorios the moratorios to set
     */
    public void setMoratorios(double moratorios) {
        this.moratorios = moratorios;
    }

    /**
     * @return the fechaPago
     */
    public long getFechaPago() {
        return fechaPago;
    }

    /**
     * @param fechaPago the fechaPago to set
     */
    public void setFechaPago(long fechaPago) {
        this.fechaPago = fechaPago;
    }
}
