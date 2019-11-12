/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.obj;

import sis.dat.DatAportacionFA;
import sis.dat.DatClasificacionParticipante;


/**
 *
 * @author Cesar
 */
public class ObjElementoArchivoAportacion implements java.io.Serializable{

    private int idVerificacionAportacion;
    private String idParticipante;
    private String nombreParticipante;
    private String rfc;
    private String region;
    private String sucursal;
    private String nombreArchivo;
    private String banco; 
    private int numRegistros;
    private int idGrupo;
    private long fechaAplicacion;
    private int tipoNomina;
    private double sueldo;
    private long fechaIngreso;
    private long spei;
    private long clabe; //MODIFICACIONWL8 19/07/018	
    private double aportacionPatrimonial;
    private double aportacionOrdinaria;
    private double aportacionUniversitaria;
    private double aportacionExtraordinaria;
    private int idArchivo;
    private int estatus;
    private int estadoDeRegistro;
    private String observaciones;
    private ObjArchivoAportacion objArchivoAportacion;

    public int getIdVerificacionAportacion() {
        return idVerificacionAportacion;
    }

    public String getBanco() {
        return banco;
    }

    public void setBanco(String banco) {
        this.banco = banco;
    }

    public void setIdVerificacionAportacion(int idVerificacionAportacion) {
        this.idVerificacionAportacion = idVerificacionAportacion;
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

    public String getRfc() {
        return rfc;
    }

    public void setRfc(String rfc) {
        this.rfc = rfc;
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

    public int getTipoNomina() {
        return tipoNomina;
    }

    public void setTipoNomina(int tipoNomina) {
        this.tipoNomina = tipoNomina;
    }

    public double getSueldo() {
        return sueldo;
    }

    public void setSueldo(double sueldo) {
        this.sueldo = sueldo;
    }

    public long getFechaIngreso() {
        return fechaIngreso;
    }

    public void setFechaIngreso(long fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }

    public long getSpei() {
        return spei;
    }

    public void setSpei(long spei) {
        this.spei = spei;
    }

    public double getAportacionPatrimonial() {
        return aportacionPatrimonial;
    }

    public void setAportacionPatrimonial(double aportacionPatrimonial) {
        this.aportacionPatrimonial = aportacionPatrimonial;
    }

    public double getAportacionOrdinaria() {
        return aportacionOrdinaria;
    }

    public void setAportacionOrdinaria(double aportacionOrdinaria) {
        this.aportacionOrdinaria = aportacionOrdinaria;
    }

    public double getAportacionUniversitaria() {
        return aportacionUniversitaria;
    }

    public void setAportacionUniversitaria(double aportacionUniversitaria) {
        this.aportacionUniversitaria = aportacionUniversitaria;
    }

    public double getAportacionExtraordinaria() {
        return aportacionExtraordinaria;
    }

    public void setAportacionExtraordinaria(double aportacionExtraordinaria) {
        this.aportacionExtraordinaria = aportacionExtraordinaria;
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

    public String getNombreArchivo() {
        return nombreArchivo;
    }

    public void setNombreArchivo(String nombreArchivo) {
        this.nombreArchivo = nombreArchivo;
    }

    public int getNumRegistros() {
        return numRegistros;
    }

    public void setNumRegistros(int numRegistros) {
        this.numRegistros = numRegistros;
    }

    public int getIdGrupo() {
        return idGrupo;
    }

    public void setIdGrupo(int idGrupo) {
        this.idGrupo = idGrupo;
    }

    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }

    public ObjArchivoAportacion getObjArchivoAportacion() {
        return objArchivoAportacion;
    }

    public void setObjArchivoAportacion(ObjArchivoAportacion objArchivoAportacion) {
        this.objArchivoAportacion = objArchivoAportacion;
    }

    public long getClabe() {  //MODIFICACIONWL8 19/07/018
        return clabe;
    }

    public void setClabe(long clabe) { //MODIFICACIONWL8 19/07/018
        this.clabe = clabe;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }
    

    /**datAportacionFA.setBanco(this.getBanco);
     * Este método permite extraer un objeto de tipo DatAportacionFA de un
     * objeto de tipo ObjElementoArchivoAportacion
     */
    public DatAportacionFA getDatAportacionFA() {
        DatAportacionFA datAportacionFA = new DatAportacionFA();
        datAportacionFA.setClave(this.getIdParticipante());
        datAportacionFA.setNombre(this.getNombreParticipante());
        datAportacionFA.setRFC(this.getRfc());
        datAportacionFA.setBanco(this.getBanco());
        datAportacionFA.setCurp(this.getRfc());//Revisar, porque la clase ObjElementoArchivoAportacion no tiene Curp 
        datAportacionFA.setNumeroDeCuenta("" + this.getSpei());//Se pone el mismo SPEI como número de cuenta,
        datAportacionFA.setClaveSpei("" + this.getSpei());
        datAportacionFA.setSueldo("" + this.getSueldo());
        datAportacionFA.setEmpresa(this.getAportacionPatrimonial());
        datAportacionFA.setEmpleado(this.aportacionOrdinaria);
        datAportacionFA.setAdicional(this.aportacionUniversitaria);
        datAportacionFA.setExtraordinaria(this.aportacionExtraordinaria);
        datAportacionFA.setVecSeguroBeneficiario(null);
        datAportacionFA.setSalarioBruto(this.getSueldo());
        datAportacionFA.setSalarioNeto(this.getSueldo());
        return datAportacionFA;
    }

    /**
     * Este método permite extraer un objeto de tipo
     * DatClasificacionParticipante de un objeto de tipo
     * ObjElementoArchivoAportacion
     */
    public DatClasificacionParticipante getDatClasificacionParticipante() {
        DatClasificacionParticipante datClasificacionParticipante = new DatClasificacionParticipante();
        datClasificacionParticipante.setRegion(this.getRegion());
        datClasificacionParticipante.setSucursal(this.getSucursal());
        datClasificacionParticipante.setTipoNomina(this.getTipoNomina());
        datClasificacionParticipante.setTipoContrato(0);//Revisar porque la clase ObjElementoArchivoAportacion no tiene Número de cuenta
        datClasificacionParticipante.setTipoParticipante(0);//Revisar porque la clase ObjElementoArchivoAportacion no tiene Número de cuenta
        datClasificacionParticipante.setTipoPuesto(0);//Revisar porque la clase ObjElementoArchivoAportacion no tiene Número de cuenta
        return datClasificacionParticipante;
    }

}
