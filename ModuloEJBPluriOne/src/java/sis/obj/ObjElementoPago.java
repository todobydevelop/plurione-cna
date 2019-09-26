/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.obj;

/**
 *
 * @author Plurione
 */
public class ObjElementoPago implements java.io.Serializable{
    
    private String claveParticipante;
    private long fechaAplicacion;
    private double pagoCapital;
    private double pagoInteres;
    private double saldoPrestamo;
    private int idCuenta;
    private int idParticipante;
    private String nombreParticipante;
    private long fechaIngreso;
    private int    idArchivo;
    private int    idPrestamo;
    private int    estadoDeRegistro;
    private String observaciones;
    private int numRegistros;
    private int estatus;

    public String getClaveParticipante() {
        return claveParticipante;
    }

    public void setClaveParticipante(String claveParticipante) {
        this.claveParticipante = claveParticipante;
    }

    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }

    public double getPagoCapital() {
        return pagoCapital;
    }

    public void setPagoCapital(double pagoCapital) {
        this.pagoCapital = pagoCapital;
    }

    public double getPagoInteres() {
        return pagoInteres;
    }

    public void setPagoInteres(double pagoInteres) {
        this.pagoInteres = pagoInteres;
    }

    public double getSaldoPrestamo() {
        return saldoPrestamo;
    }

    public void setSaldoPrestamo(double saldoPrestamo) {
        this.saldoPrestamo = saldoPrestamo;
    }

    public int getIdCuenta() {
        return idCuenta;
    }

    public void setIdCuenta(int idCuenta) {
        this.idCuenta = idCuenta;
    }

    public int getIdParticipante() {
        return idParticipante;
    }

    public void setIdParticipante(int idParticipante) {
        this.idParticipante = idParticipante;
    }

    public String getNombreParticipante() {
        return nombreParticipante;
    }

    public void setNombreParticipante(String nombreParticipante) {
        this.nombreParticipante = nombreParticipante;
    }

    public long getFechaIngreso() {
        return fechaIngreso;
    }

    public void setFechaIngreso(long fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }

    public int getIdArchivo() {
        return idArchivo;
    }

    public void setIdArchivo(int idArchivo) {
        this.idArchivo = idArchivo;
    }

    public int getIdPrestamo() {
        return idPrestamo;
    }

    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    public int getEstadoDeRegistro() {
        return estadoDeRegistro;
    }

    public void setEstadoDeRegistro(int estadoDeRegistro) {
        this.estadoDeRegistro = estadoDeRegistro;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public int getNumRegistros() {
        return numRegistros;
    }

    public void setNumRegistros(int numRegistros) {
        this.numRegistros = numRegistros;
    }

    public int getEstatus() {
        return estatus;
    }

    public void setEstatus(int estatus) {
        this.estatus = estatus;
    }
    
    
    
}
