package sis.dat;

import java.util.Vector;

public class DatAportacionFABatch implements java.io.Serializable {
    private int idParticipante;
    private String clave;
    private String nombre;
    private String rfc;
    private String region;
    private String sucursal;
    private String tipo_nomina;
    private int tipoNomina;
    private double sueldo;
    private String fechaAlta;
    private String claveSpei;
    private String banco;
    private String idBanco;
    private double aportacionPatrimonial;
    private double aportacionMinima;
    private double aportacionUniversitaria;
    private double aportacionExtraordinaria;

    public double getAportacionExtraordinaria() {
        return aportacionExtraordinaria;
    }

    public void setAportacionExtraordinaria(double aportacionExtraordinaria) {
        this.aportacionExtraordinaria = aportacionExtraordinaria;
    }

    public double getAportacionMinima() {
        return aportacionMinima;
    }

    public void setAportacionMinima(double aportacionMinima) {
        this.aportacionMinima = aportacionMinima;
    }

    public double getAportacionPatrimonial() {
        return aportacionPatrimonial;
    }

    public void setAportacionPatrimonial(double aportacionPatrimonial) {
        this.aportacionPatrimonial = aportacionPatrimonial;
    }

    public double getAportacionUniversitaria() {
        return aportacionUniversitaria;
    }

    public void setAportacionUniversitaria(double aportacionUniversitaria) {
        this.aportacionUniversitaria = aportacionUniversitaria;
    }

    public String getBanco() {
        return banco;
    }

    public void setBanco(String banco) {
        this.banco = banco;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }

    public String getClaveSpei() {
        return claveSpei;
    }

    public void setClaveSpei(String claveSpei) {
        this.claveSpei = claveSpei;
    }

    public String getFechaAlta() {
        return fechaAlta;
    }

    public void setFechaAlta(String fechaAlta) {
        this.fechaAlta = fechaAlta;
    }

    public String getIdBanco() {
        return idBanco;
    }

    public void setIdBanco(String idBanco) {
        this.idBanco = idBanco;
    }

    public int getIdParticipante() {
        return idParticipante;
    }

    public void setIdParticipante(int idParticipante) {
        this.idParticipante = idParticipante;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public String getRfc() {
        return rfc;
    }

    public void setRfc(String rfc) {
        this.rfc = rfc;
    }

    public String getSucursal() {
        return sucursal;
    }

    public void setSucursal(String sucursal) {
        this.sucursal = sucursal;
    }

    public double getSueldo() {
        return sueldo;
    }

    public void setSueldo(double sueldo) {
        this.sueldo = sueldo;
    }

    public String getTipo_nomina() {
        return tipo_nomina;
    }

    public void setTipo_nomina(String tipo_nomina) {
        this.tipo_nomina = tipo_nomina;
    }

    public int getTipoNomina() {
        return tipoNomina;
    }

    public void setTipoNomina(int tipoNomina) {
        this.tipoNomina = tipoNomina;
    }
    
}
