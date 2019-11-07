package sis.dat;

import java.util.Vector;

public class DatCargaInicialFABatch implements java.io.Serializable {
    private int idParticipante;
    private String tipo_nomina;
    private String clave;
    private String nombre;
    private String region;
    private String sucursal;
    private double aportacionMinima;
    private double aportacionExcedente;
    private double intAportacionMinima;
    private double intAportacionExcedente;
    private double intRecibidosPrestamos;
    private double montoPrestamo;
    private double intPrestamo;
    private double numPagosFaltantes;
    private double pagoCapital;
    private double pagoInteres;

    public double getAportacionExcedente() {
        return aportacionExcedente;
    }

    public void setAportacionExcedente(double aportacionExcedente) {
        this.aportacionExcedente = aportacionExcedente;
    }

    public double getAportacionMinima() {
        return aportacionMinima;
    }

    public void setAportacionMinima(double aportacionMinima) {
        this.aportacionMinima = aportacionMinima;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }

    public int getIdParticipante() {
        return idParticipante;
    }

    public void setIdParticipante(int idParticipante) {
        this.idParticipante = idParticipante;
    }

    public double getIntAportacionExcedente() {
        return intAportacionExcedente;
    }

    public void setIntAportacionExcedente(double intAportacionExcedente) {
        this.intAportacionExcedente = intAportacionExcedente;
    }

    public double getIntAportacionMinima() {
        return intAportacionMinima;
    }

    public void setIntAportacionMinima(double intAportacionMinima) {
        this.intAportacionMinima = intAportacionMinima;
    }

    public double getIntPrestamo() {
        return intPrestamo;
    }

    public void setIntPrestamo(double intPrestamo) {
        this.intPrestamo = intPrestamo;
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

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getNumPagosFaltantes() {
        return numPagosFaltantes;
    }

    public void setNumPagosFaltantes(double numPagosFaltantes) {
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

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public String getSucursal() {
        return sucursal;
    }

    public void setSucursal(String sucursal) {
        this.sucursal = sucursal;
    }

    public String getTipo_nomina() {
        return tipo_nomina;
    }

    public void setTipo_nomina(String tipo_nomina) {
        this.tipo_nomina = tipo_nomina;
    }
    
}
