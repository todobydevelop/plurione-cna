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
public class ObjPrestamoOrdinario implements java.io.Serializable {
    
    private int mesesDeSalarioOtorgados;
    private int plazoMaximoDePago;
    private double maximoAPrestar;

    /**
     * @return the mesesDeSalarioOtorgados
     */
    public int getMesesDeSalarioOtorgados() {
        return mesesDeSalarioOtorgados;
    }

    /**
     * @param mesesDeSalarioOtorgados the mesesDeSalarioOtorgados to set
     */
    public void setMesesDeSalarioOtorgados(int mesesDeSalarioOtorgados) {
        this.mesesDeSalarioOtorgados = mesesDeSalarioOtorgados;
    }

    /**
     * @return the plazoMaximoDePago
     */
    public int getPlazoMaximoDePago() {
        return plazoMaximoDePago;
    }

    /**
     * @param plazoMaximoDePago the plazoMaximoDePago to set
     */
    public void setPlazoMaximoDePago(int plazoMaximoDePago) {
        this.plazoMaximoDePago = plazoMaximoDePago;
    }

    /**
     * @return the maximoAPrestar
     */
    public double getMaximoAPrestar() {
        return maximoAPrestar;
    }

    /**
     * @param maximoAPrestar the maximoAPrestar to set
     */
    public void setMaximoAPrestar(double maximoAPrestar) {
        this.maximoAPrestar = maximoAPrestar;
    }
    
}
