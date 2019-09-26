/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.dat;

/**
 *
 * @author Alejandro Ramos
 */
public class DatDescripcion implements java.io.Serializable {

    private int idPrestamo;
    private int idDescripcion;
    private String claveParticipante;
    private String idPrestamoAnterior;

    /**
     * @return the idPrestamo
     */
    public int getIdPrestamo() {
        return idPrestamo;
    }

    /**
     * @param idPrestamo the idPrestamo to set
     */
    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    /**
     * @return the idDescripcion
     */
    public int getIdDescripcion() {
        return idDescripcion;
    }

    /**
     * @param idDescripcion the idDescripcion to set
     */
    public void setIdDescripcion(int idDescripcion) {
        this.idDescripcion = idDescripcion;
    }

    public String getClaveParticipante() {
        return claveParticipante;
    }

    public void setClaveParticipante(String claveParticipante) {
        this.claveParticipante = claveParticipante;
    }

    public String getIdPrestamoAnterior() {
        return idPrestamoAnterior;
    }

    public void setIdPrestamoAnterior(String idPrestamoAnterior) {
        this.idPrestamoAnterior = idPrestamoAnterior;
    }
    
    

}
