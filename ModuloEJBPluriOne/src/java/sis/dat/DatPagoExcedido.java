/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.dat;

/**
 *
 * @author Alejandro Ramos
 */
public class DatPagoExcedido implements java.io.Serializable {

    private String idParticipante;
    private double capital;
    private double interes;

    /**
     * @return the idParticipante
     */
    public String getIdParticipante() {
        return idParticipante;
    }

    /**
     * @param idParticipante the idParticipante to set
     */
    public void setIdParticipante(String idParticipante) {
        this.idParticipante = idParticipante;
    }

    /**
     * @return the capital
     */
    public double getCapital() {
        return capital;
    }

    /**
     * @param capital the capital to set
     */
    public void setCapital(double capital) {
        this.capital = capital;
    }

    /**
     * @return the interes
     */
    public double getInteres() {
        return interes;
    }

    /**
     * @param interes the interes to set
     */
    public void setInteres(double interes) {
        this.interes = interes;
    }

}
