/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

import sis.neg.HerramientasFormato;

/**
 *
 * @author aramos
 */
public class ObjPresentacionMovimiento {

    private String etiqueta;
    private double monto;

    /**
     * @return the etiqueta
     */
    public String getEtiqueta() {
        return etiqueta;
    }

    /**
     * @param etiqueta the etiqueta to set
     */
    public void setEtiqueta(String etiqueta) {
        this.etiqueta = etiqueta;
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
     * @return the presentacionMonto
     */
    public String getMontoConFormato() {
        if(etiqueta.equals("&nbsp;")){
            return "";
        }else{
            return HerramientasFormato.formatoNumero(monto);
        }
    }
}
