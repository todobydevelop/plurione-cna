/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.obj;

/**
 *
 * @author segarf23
 */
public class ObjPrestamoComplemento implements java.io.Serializable {
    
    private int idCuenta;
    private long fecha;
    private int id;
    private double porNomina;
    private double porLiquidacion;
    private int numPagosNomina;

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

    /**
     * @param fecha the fecha to set
     */
    public void setFecha(long fecha) {
        this.fecha = fecha;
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
     * @return the porNomina
     */
    public double getPorNomina() {
        return porNomina;
    }

    /**
     * @param porNomina the porNomina to set
     */
    public void setPorNomina(double porNomina) {
        this.porNomina = porNomina;
    }

    /**
     * @return the porLiquidacion
     */
    public double getPorLiquidacion() {
        return porLiquidacion;
    }

    /**
     * @param porLiquidacion the porLiquidacion to set
     */
    public void setPorLiquidacion(double porLiquidacion) {
        this.porLiquidacion = porLiquidacion;
    }

    /**
     * @return the numPagosNomina
     */
    public int getNumPagosNomina() {
        return numPagosNomina;
    }

    /**
     * @param numPagosNomina the numPagosNomina to set
     */
    public void setNumPagosNomina(int numPagosNomina) {
        this.numPagosNomina = numPagosNomina;
    }
    
}
