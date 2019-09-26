/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.obj;

import java.util.Vector;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjNumeroDePrestamosPorCuenta implements java.io.Serializable {

    private int idCuenta;
    private String clave;
    private double numeroDePrestamos;
    private Vector fechas;
    private Vector montos;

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
     * @return the numeroDePrestamos
     */
    public double getNumeroDePrestamos() {
        return numeroDePrestamos;
    }

    /**
     * @param numeroDePrestamos the numeroDePrestamos to set
     */
    public void setNumeroDePrestamos(double numeroDePrestamos) {
        this.numeroDePrestamos = numeroDePrestamos;
    }

    /**
     * @return the fecha
     */
    public Vector getFechas() {
        return fechas;
    }

    /**
     * @param fecha the fecha to set
     */
    public void setFechas(Vector fechas) {
        this.fechas = fechas;
    }

    /**
     * @return the montos
     */
    public Vector getMontos() {
        return montos;
    }

    /**
     * @param montos the montos to set
     */
    public void setMontos(Vector montos) {
        this.montos = montos;
    }

    /**
     * @return the clave
     */
    public String getClave() {
        return clave;
    }

    /**
     * @param clave the clave to set
     */
    public void setClave(String clave) {
        this.clave = clave;
    }
}
