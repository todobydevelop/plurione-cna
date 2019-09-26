/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.dat;

/**
 *
 * @author Alejandro Ramos
 */
public class DatInteresesPensiones implements java.io.Serializable {
	private String idParticipante;
	private double empresaBasica;
	private double empresaAdicional;
	private double empleadoBasica;
	private double empleadoAdicional;
	private double empleadoComplementaria;
	private double empleadoComplementariaExcedida;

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
     * @return the empresaBasica
     */
    public double getEmpresaBasica() {
        return empresaBasica;
    }

    /**
     * @param empresaBasica the empresaBasica to set
     */
    public void setEmpresaBasica(double empresaBasica) {
        this.empresaBasica = empresaBasica;
    }

    /**
     * @return the empresAdicional
     */
    public double getEmpresAdicional() {
        return empresaAdicional;
    }

    /**
     * @param empresAdicional the empresAdicional to set
     */
    public void setEmpresaAdicional(double empresaAdicional) {
        this.empresaAdicional = empresaAdicional;
    }

    /**
     * @return the empleadoBasica
     */
    public double getEmpleadoBasica() {
        return empleadoBasica;
    }

    /**
     * @param empleadoBasica the empleadoBasica to set
     */
    public void setEmpleadoBasica(double empleadoBasica) {
        this.empleadoBasica = empleadoBasica;
    }

    /**
     * @return the empleadoAdicional
     */
    public double getEmpleadoAdicional() {
        return empleadoAdicional;
    }

    /**
     * @param empleadoAdicional the empleadoAdicional to set
     */
    public void setEmpleadoAdicional(double empleadoAdicional) {
        this.empleadoAdicional = empleadoAdicional;
    }

    /**
     * @return the empleadoComplementaria
     */
    public double getEmpleadoComplementaria() {
        return empleadoComplementaria;
    }

    /**
     * @param empleadoComplementaria the empleadoComplementaria to set
     */
    public void setEmpleadoComplementaria(double empleadoComplementaria) {
        this.empleadoComplementaria = empleadoComplementaria;
    }

    /**
     * @return the empleadoComplementariaExcedida
     */
    public double getEmpleadoComplementariaExcedida() {
        return empleadoComplementariaExcedida;
    }

    /**
     * @param empleadoComplementariaExcedida the empleadoComplementariaExcedida to set
     */
    public void setEmpleadoComplementariaExcedida(double empleadoComplementariaExcedida) {
        this.empleadoComplementariaExcedida = empleadoComplementariaExcedida;
    }
}
