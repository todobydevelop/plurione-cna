/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

public class ObjValorCartera implements java.io.Serializable  {
private String fecha;
private String numContrato;
private double valor;
private int tipo;

        public ObjValorCartera(){}

	public String getFecha() {
		return fecha;
	}

	public void setFecha(String fecha) {
		this.fecha = fecha;
	}

	public String getNumContrato() {
		return numContrato;
	}

	public void setNumContrato(String numContrato) {
		this.numContrato = numContrato;
	}

	public double getValor() {
		return valor;
	}

	public void setValor(double valor) {
		this.valor = valor;
	}

	public int getTipo() {
		return tipo;
	}

	public void setTipo(int tipo) {
		this.tipo = tipo;
	}
}
