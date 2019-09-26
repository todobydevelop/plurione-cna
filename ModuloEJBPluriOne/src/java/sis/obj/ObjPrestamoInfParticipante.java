/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author aramos
 */
public class ObjPrestamoInfParticipante extends sis.obj.ObjPrestamo implements java.io.Serializable {
    private String nombreParticipante;
    private String claveParticipante;
    private String idParticipante;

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
}
