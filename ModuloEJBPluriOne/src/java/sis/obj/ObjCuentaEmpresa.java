/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author aramos
 */
public class ObjCuentaEmpresa implements java.io.Serializable {

    private int tipo;
    private double monto;
    private long fecha;
    private String descripcion;

    public String getDescripcion()
    {
        return descripcion;
    }

    public void setDescripcion(String descripcion)
    {
        this.descripcion = descripcion;
    }

    public long getFecha()
    {
        return fecha;
    }

    public void setFecha(long fecha)
    {
        this.fecha = fecha;
    }

    public double getMonto()
    {
        return monto;
    }

    public void setMonto(double monto)
    {
        this.monto = monto;
    }

    public int getTipo()
    {
        return tipo;
    }

    public void setTipo(int tipo)
    {
        this.tipo = tipo;
    }

}
