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
public class ObjElementoCargaInicial implements java.io.Serializable {

     private String tipoNomina;
    private String idParticipante;
    private String nombreParticipante;
    private String compania;
    private String servidor;
    private double ahorroMinimo;
    private double ahorroExcedente;
    private double intAhorroMinimo;
    private double intAhorroExcedente;
    private double intRecibidosPrestamos;
    private double montoPrestamo;
    private double interesDePrestamo;
    private int numPagosFaltantes;
    private double pagoCapital;
    private double pagoInteres;
    private int    idArchivo;
    private int    estatus;
    private int    estadoDeRegistro;
    private String observaciones;
    private int numRegistros;

    public String getTipoNomina() {
        return tipoNomina;
    }

    public void setTipoNomina(String tipoNomina) {
        this.tipoNomina = tipoNomina;
    }

    public String getIdParticipante() {
        return idParticipante;
    }

    public void setIdParticipante(String idParticipante) {
        this.idParticipante = idParticipante;
    }

    public String getNombreParticipante() {
        return nombreParticipante;
    }

    public void setNombreParticipante(String nombreParticipante) {
        this.nombreParticipante = nombreParticipante;
    }

    public String getCompania() {
        return compania;
    }

    public void setCompania(String compania) {
        this.compania = compania;
    }

    public String getServidor() {
        return servidor;
    }

    public void setServidor(String servidor) {
        this.servidor = servidor;
    }

    public double getAhorroMinimo() {
        return ahorroMinimo;
    }

    public void setAhorroMinimo(double ahorroMinimo) {
        this.ahorroMinimo = ahorroMinimo;
    }

    public double getAhorroExcedente() {
        return ahorroExcedente;
    }

    public void setAhorroExcedente(double ahorroExcedente) {
        this.ahorroExcedente = ahorroExcedente;
    }

    public double getIntAhorroMinimo() {
        return intAhorroMinimo;
    }

    public void setIntAhorroMinimo(double intAhorroMinimo) {
        this.intAhorroMinimo = intAhorroMinimo;
    }

    public double getIntAhorroExcedente() {
        return intAhorroExcedente;
    }

    public void setIntAhorroExcedente(double intAhorroExcedente) {
        this.intAhorroExcedente = intAhorroExcedente;
    }

    public double getIntRecibidosPrestamos() {
        return intRecibidosPrestamos;
    }

    public void setIntRecibidosPrestamos(double intRecibidosPrestamos) {
        this.intRecibidosPrestamos = intRecibidosPrestamos;
    }

    public double getMontoPrestamo() {
        return montoPrestamo;
    }

    public void setMontoPrestamo(double montoPrestamo) {
        this.montoPrestamo = montoPrestamo;
    }

    public double getInteresDePrestamo() {
        return interesDePrestamo;
    }

    public void setInteresDePrestamo(double interesDePrestamo) {
        this.interesDePrestamo = interesDePrestamo;
    }

    public int getNumPagosFaltantes() {
        return numPagosFaltantes;
    }

    public void setNumPagosFaltantes(int numPagosFaltantes) {
        this.numPagosFaltantes = numPagosFaltantes;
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

    public int getIdArchivo() {
        return idArchivo;
    }

    public void setIdArchivo(int idArchivo) {
        this.idArchivo = idArchivo;
    }

    public int getEstatus() {
        return estatus;
    }

    public void setEstatus(int estatus) {
        this.estatus = estatus;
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
    
    
}
