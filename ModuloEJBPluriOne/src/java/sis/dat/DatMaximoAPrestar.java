/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.dat;

/**
 *
 * @author aramos
 */
public class DatMaximoAPrestar implements java.io.Serializable {
private String clave;
private double monto;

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

}
