/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author Alejandro Ramos
 */
public class ObjReportePrestamos implements java.io.Serializable {
private String identificador;
private String nombre;
private double monto;
private long fecha;
private long fechaAplicacion;
private String formaDePago;
private double pagos;
private double totalPrestamo;

    /**
     * @return the identificador
     */
    public String getIdentificador() {
        return identificador;
    }

    /**
     * @param identificador the identificador to set
     */
    public void setIdentificador(String identificador) {
        this.identificador = identificador;
    }

    /**
     * @return the nombre
     */
    public String getNombre() {
        return nombre;
    }

    /**
     * @param nombre the nombre to set
     */
    public void setNombre(String nombre) {
        this.nombre = nombre;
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

    /**
     * @return the formaDePago
     */
    public String getFormaDePago() {
        return formaDePago;
    }

    /**
     * @param formaDePago the formaDePago to set
     */
    public void setFormaDePago(String formaDePago) {
        this.formaDePago = formaDePago;
    }

    /**
     * @return the adeudo
     */
    public double getPagos() {
        return pagos;
    }

    /**
     * @param adeudo the adeudo to set
     */
    public void setPago(double pagos) {
        this.pagos = pagos;
    }

    /**
     * @return the totalPrestamo
     */
    public double getTotalPrestamo() {
        return totalPrestamo;
    }

    /**
     * @param totalPrestamo the totalPrestamo to set
     */
    public void setTotalPrestamo(double totalPrestamo) {
        this.totalPrestamo = totalPrestamo;
    }

    /**
     * @return the fechaAplicacion
     */
    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    /**
     * @param fechaAplicacion the fechaAplicacion to set
     */
    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }
}
