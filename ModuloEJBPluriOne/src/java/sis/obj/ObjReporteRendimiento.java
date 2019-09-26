/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjReporteRendimiento implements java.io.Serializable {

    private String mes;
    private double saldoInicial;
    private double aportaciones;
    private double retiros;
    private double liquidaciones;
    private double intereses;

    private double interesesAcumulados;

    private double interesMensual;
    private double rendimientoAnual;
    private double acumuladoInteresesAnual;
    private double promedioAnual;

    public double getSaldoConIntereses() {
        return aportaciones - retiros - liquidaciones + intereses;
    }

    /**
     * @return the mes
     */
    public String getMes() {
        return mes;
    }

    /**
     * @param mes the mes to set
     */
    public void setMes(String mes) {
        this.mes = mes;
    }

    /**
     * @return the saldoInicial
     */
    public double getSaldoInicial() {
        return saldoInicial;
    }

    /**
     * @param saldoInicial the saldoInicial to set
     */
    public void setSaldoInicial(double saldoInicial) {
        this.saldoInicial = saldoInicial;
    }

    /**
     * @return the aportaciones
     */
    public double getAportaciones() {
        return aportaciones;
    }

    /**
     * @param aportaciones the aportaciones to set
     */
    public void setAportaciones(double aportaciones) {
        this.aportaciones = aportaciones;
    }

    /**
     * @return the retiros
     */
    public double getRetiros() {
        return retiros;
    }

    /**
     * @param retiros the retiros to set
     */
    public void setRetiros(double retiros) {
        this.retiros = retiros;
    }

    /**
     * @return the liquidaciones
     */
    public double getLiquidaciones() {
        return liquidaciones;
    }

    /**
     * @param liquidaciones the liquidaciones to set
     */
    public void setLiquidaciones(double liquidaciones) {
        this.liquidaciones = liquidaciones;
    }

    /**
     * @return the intereses
     */
    public double getIntereses() {
        return intereses;
    }

    /**
     * @param intereses the intereses to set
     */
    public void setIntereses(double intereses) {
        this.intereses = intereses;
    }

    /**
     * @return the interesesAcumulados
     */
    public double getInteresesAcumulados() {
        return interesesAcumulados;
    }

    /**
     * @param interesesAcumulados the interesesAcumulados to set
     */
    public void setInteresesAcumulados(double interesesAcumulados) {
        this.interesesAcumulados = interesesAcumulados;
    }

    /**
     * @return the interesMensual
     */
    public double getInteresMensual() {
        return interesMensual;
    }

    /**
     * @param interesMensual the interesMensual to set
     */
    public void setInteresMensual(double interesMensual) {
        this.interesMensual = interesMensual;
    }

    /**
     * @return the rendimientoAnual
     */
    public double getRendimientoAnual() {
        return rendimientoAnual;
    }

    /**
     * @param rendimientoAnual the rendimientoAnual to set
     */
    public void setRendimientoAnual(double rendimientoAnual) {
        this.rendimientoAnual = rendimientoAnual;
    }

    /**
     * @return the acumuladoInteresesAnual
     */
    public double getAcumuladoInteresesAnual() {
        return acumuladoInteresesAnual;
    }

    /**
     * @param acumuladoInteresesAnual the acumuladoInteresesAnual to set
     */
    public void setAcumuladoInteresesAnual(double acumuladoInteresesAnual) {
        this.acumuladoInteresesAnual = acumuladoInteresesAnual;
    }

    /**
     * @return the promedioAnual
     */
    public double getPromedioAnual() {
        return promedioAnual;
    }

    /**
     * @param promedioAnual the promedioAnual to set
     */
    public void setPromedioAnual(double promedioAnual) {
        this.promedioAnual = promedioAnual;
    }


}
