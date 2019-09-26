/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjParticipanteConPrestamo implements java.io.Serializable {

    private ObjParticipante objParticipante;
    private int idPrestamo;
    private double monto;
    private double tasa;
    private long fecha;

    /**
     * @return the objParticipante
     */
    public ObjParticipante getObjParticipante() {
        return objParticipante;
    }

    /**
     * @param objParticipante the objParticipante to set
     */
    public void setObjParticipante(ObjParticipante objParticipante) {
        this.objParticipante = objParticipante;
    }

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
     * @return the tasa
     */
    public double getTasa() {
        return tasa;
    }

    /**
     * @param tasa the tasa to set
     */
    public void setTasa(double tasa) {
        this.tasa = tasa;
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

}
