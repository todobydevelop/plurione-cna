/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjDetalleDispersion implements java.io.Serializable {

    private String nombreBeneficiaro;
    private double importe;
    private String cuentaClabe;
    private String banco;
    private String situacion;
    private String descripcion;

    /**
     * @return the nombreBeneficiaro
     */
    public String getNombreBeneficiaro() {
        return nombreBeneficiaro;
    }

    /**
     * @param nombreBeneficiaro the nombreBeneficiaro to set
     */
    public void setNombreBeneficiaro(String nombreBeneficiaro) {
        this.nombreBeneficiaro = nombreBeneficiaro;
    }

    /**
     * @return the importe
     */
    public double getImporte() {
        return importe;
    }

    /**
     * @param importe the importe to set
     */
    public void setImporte(double importe) {
        this.importe = importe;
    }

    /**
     * @return the cuentaClabe
     */
    public String getCuentaClabe() {
        return cuentaClabe;
    }

    /**
     * @param cuentaClabe the cuentaClabe to set
     */
    public void setCuentaClabe(String cuentaClabe) {
        this.cuentaClabe = cuentaClabe;
    }

    /**
     * @return the banco
     */
    public String getBanco() {
        return banco;
    }

    /**
     * @param banco the banco to set
     */
    public void setBanco(String banco) {
        this.banco = banco;
    }

    /**
     * @return the situacion
     */
    public String getSituacion() {
        return situacion;
    }

    /**
     * @param situacion the situacion to set
     */
    public void setSituacion(String situacion) {
        this.situacion = situacion;
    }

    /**
     * @return the descripcion
     */
    public String getDescripcion() {
        return descripcion;
    }

    /**
     * @param descripcion the descripcion to set
     */
    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

}
