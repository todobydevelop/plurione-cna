/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.dat;

/**
 *
 * @author Alejandro Ramos
 */
public class DatComisiones implements java.io.Serializable {
    private String idParticipante;
    private double montoComisionAdministracion;
    private double montoComision2;
    private double montoComision3;
    private double montoComision4;
    private double montoComision5;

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
     * @return the montoComisionAdministracion
     */
    public double getMontoComisionAdministracion() {
        return montoComisionAdministracion;
    }

    /**
     * @param montoComisionAdministracion the montoComisionAdministracion to set
     */
    public void setMontoComisionAdministracion(double montoComisionAdministracion) {
        this.montoComisionAdministracion = montoComisionAdministracion;
    }

    public double getMontoComision2()
    {
        return montoComision2;
    }

    public void setMontoComision2(double montoComision2)
    {
        this.montoComision2 = montoComision2;
    }

    public double getMontoComision3()
    {
        return montoComision3;
    }

    public void setMontoComision3(double montoComision3)
    {
        this.montoComision3 = montoComision3;
    }

    public double getMontoComision4()
    {
        return montoComision4;
    }

    public void setMontoComision4(double montoComision4)
    {
        this.montoComision4 = montoComision4;
    }

    public double getMontoComision5()
    {
        return montoComision5;
    }

    public void setMontoComision5(double montoComision5)
    {
        this.montoComision5 = montoComision5;
    }

}
