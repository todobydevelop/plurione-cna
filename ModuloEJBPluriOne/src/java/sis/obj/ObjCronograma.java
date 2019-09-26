/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjCronograma implements java.io.Serializable {

    private double pagoCapital;
    private double pagoACapital;
    private double saldoInsoluto;
    private double interesesDelPeriodo;
    private double diasCalculados;
    private double pagoFijo;
    private double pagoVariable;

    /**
     * @return the pagoCapital
     */
    public double getPagoCapital() {
        return pagoCapital;
    }

    /**
     * @param pagoCapital the pagoCapital to set
     */
    public void setPagoCapital(double pagoCapital) {
        this.pagoCapital = pagoCapital;
    }

    /**
     * @return the pagoACapital
     */
    public double getPagoACapital() {
        return pagoACapital;
    }

    /**
     * @param pagoACapital the pagoACapital to set
     */
    public void setPagoACapital(double pagoACapital) {
        this.pagoACapital = pagoACapital;
    }

    /**
     * @return the saldoInsoluto
     */
    public double getSaldoInsoluto() {
        return saldoInsoluto;
    }

    /**
     * @param saldoInsoluto the saldoInsoluto to set
     */
    public void setSaldoInsoluto(double saldoInsoluto) {
        this.saldoInsoluto = saldoInsoluto;
    }

    /**
     * @return the interesesDelPeriodo
     */
    public double getInteresesDelPeriodo() {
        return interesesDelPeriodo;
    }

    /**
     * @param interesesDelPeriodo the interesesDelPeriodo to set
     */
    public void setInteresesDelPeriodo(double interesesDelPeriodo) {
        this.interesesDelPeriodo = interesesDelPeriodo;
    }

    /**
     * @return the diasCalculados
     */
    public double getDiasCalculados() {
        return diasCalculados;
    }

    /**
     * @param diasCalculados the diasCalculados to set
     */
    public void setDiasCalculados(double diasCalculados) {
        this.diasCalculados = diasCalculados;
    }

    /**
     * @return the pagoFijo
     */
    public double getPagoFijo() {
        return pagoFijo;
    }

    /**
     * @param pagoFijo the pagoFijo to set
     */
    public void setPagoFijo(double pagoFijo) {
        this.pagoFijo = pagoFijo;
    }

    /**
     * @return the pagoVariable
     */
    public double getPagoVariable() {
        return pagoVariable;
    }

    /**
     * @param pagoVariable the pagoVariable to set
     */
    public void setPagoVariable(double pagoVariable) {
        this.pagoVariable = pagoVariable;
    }
}
