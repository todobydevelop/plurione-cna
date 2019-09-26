/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.obj;

/**
 *
 * @author segarf23
 */
public class ObjDeposito implements java.io.Serializable {
    
    private int id;
    private int idCuenta;
    private long fecha;
    private String horaDeposito;
    private String horario;
    private int tipoAportacion;
    private double monto;
    private int forma;
    private int procedencia;
    private String otraProcedencia;
    private String telefonoLada;
    private String telefonoNumero;
    private String telefonoExtension;
    private String email;
    private String nota;
    //Adicional
    private String nombre;

    /**
     * @return the idCuenta
     */
    public int getIdCuenta() {
        return idCuenta;
    }

    /**
     * @param idCuenta the idCuenta to set
     */
    public void setIdCuenta(int idCuenta) {
        this.idCuenta = idCuenta;
    }

    /**
     * @return the fecha
     */
    public long getFecha() {
        return fecha;
    }
    
    public String getEtiquetaFecha() {
        return sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha));
    }

    /**
     * @param fecha the fecha to set
     */
    public void setFecha(long fecha) {
        this.fecha = fecha;
    }

    /**
     * @return the horaDeposito
     */
    public String getHoraDeposito() {
        return horaDeposito;
    }

    /**
     * @param horaDeposito the horaDeposito to set
     */
    public void setHoraDeposito(String horaDeposito) {
        this.horaDeposito = horaDeposito;
    }

    /**
     * @return the horario
     */
    public String getHorario() {
        return horario;
    }

    /**
     * @param horario the horario to set
     */
    public void setHorario(String horario) {
        this.horario = horario;
    }

    /**
     * @return the tipoAportacion
     */
    public int getTipoAportacion() {
        return tipoAportacion;
    }
    
    /**
     * @param tipoAportacion the tipoAportacion to set
     */
    public void setTipoAportacion(int tipoAportacion) {
        this.tipoAportacion = tipoAportacion;
    }

    /**
     * @return the monto
     */
    public double getMonto() {
        return monto;
    }
    
    public String getEtiquetaMonto() {
        try{
            return sis.neg.HerramientasFormato.formatoNumero(monto);
        }catch(Exception e){
            return ""+monto;
        }
    }

    /**
     * @param monto the monto to set
     */
    public void setMonto(double monto) {
        this.monto = monto;
    }

    /**
     * @return the forma
     */
    public int getForma() {
        return forma;
    }
    
    public String getEtiquetaForma() {
        return sis.neg.NegConstantes.FORMA_DEPOSITO[forma];
    }

    /**
     * @param forma the forma to set
     */
    public void setForma(int forma) {
        this.forma = forma;
    }

    /**
     * @return the procedencia
     */
    public int getProcedencia() {
        return procedencia;
    }
    
    public String getEtiquetaProcedencia() {
        if(procedencia==11){
            return "Otra";
        }else{
            return sis.neg.NegConstantes.PROCEDENCIA_DEPOSITO[procedencia];
        }    
    }

    /**
     * @param procedencia the procedencia to set
     */
    public void setProcedencia(int procedencia) {
        this.procedencia = procedencia;
    }

    /**
     * @return the otraProcedencia
     */
    public String getOtraProcedencia() {
        return otraProcedencia;
    }
    
    public String getEtiquetaOtraProcedencia() {
        if(null==otraProcedencia){
            return "-";
        }else{
            return otraProcedencia;
        }
    }

    /**
     * @param otraProcedencia the otraProcedencia to set
     */
    public void setOtraProcedencia(String otraProcedencia) {
        this.otraProcedencia = otraProcedencia;
    }

    /**
     * @return the telefonoLada
     */
    public String getTelefonoLada() {
        if(null==telefonoLada){
            return "-";
        }else{
            return telefonoLada;
        }
    }

    /**
     * @param telefonoLada the telefonoLada to set
     */
    public void setTelefonoLada(String telefonoLada) {
        this.telefonoLada = telefonoLada;
    }

    /**
     * @return the telefonoNumero
     */
    public String getTelefonoNumero() {
        if(null==telefonoNumero){
            return "-";
        }else{
            return telefonoNumero;
        }
    }

    /**
     * @param telefonoNumero the telefonoNumero to set
     */
    public void setTelefonoNumero(String telefonoNumero) {
        this.telefonoNumero = telefonoNumero;
    }

    /**
     * @return the telefonoExtension
     */
    public String getTelefonoExtension() {
        if(null==telefonoExtension){
            return "-";
        }else{
            return telefonoExtension;
        }
    }

    /**
     * @param telefonoExtension the telefonoExtension to set
     */
    public void setTelefonoExtension(String telefonoExtension) {
        this.telefonoExtension = telefonoExtension;
    }

    /**
     * @return the email
     */
    public String getEmail() {
        return email;
    }

    /**
     * @param email the email to set
     */
    public void setEmail(String email) {
        this.email = email;
    }

    /**
     * @return the nota
     */
    public String getNota() {
        if(null==nota){
            return "-";
        }else{
            return nota;
        }
    }

    /**
     * @param nota the nota to set
     */
    public void setNota(String nota) {
        this.nota = nota;
    }

    /**
     * @return the id
     */
    public int getId() {
        return id;
    }

    /**
     * @param id the id to set
     */
    public void setId(int id) {
        this.id = id;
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
}
