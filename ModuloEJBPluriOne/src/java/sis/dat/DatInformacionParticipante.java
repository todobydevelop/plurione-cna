package sis.dat;

public class DatInformacionParticipante implements java.io.Serializable {

    private int idParticipante;
    private String claveParticipante;
    private String login;
    private String password;
    private double maximoAPrestar;
    private String clabe;
    private String banco;

    private String numeroSeguridadSocial;
    private String edad;
    private String rfc;
    private String identificacion;
    private String numeroIdentificacion;
    private String fechaValidezIdentificacion;
    private String sexo;
    private String estadoCivil;
    private String direccion;
    private String numeroExterior;
    private String numeroInterior;
    private String coloniaOFraccionamiento;
    private String municipioODelegacion;
    private String claveEstado;
    private String codigoPostal;
    private String prefijoTelefono1;
    private String numeroTelefonico1;
    private String numeroCelular;
    private String email;
    private String fechaOtorgamientoCreditoInfonavit;
    private String fechaOtorgamientoCreditoMonex;
    private String numeroCreditoInfonavit;
    private String plazoCreditoMeses;
    private String montoTotalCredito;
    private String montoDisponibleEfectivo;
    private String pagoMensual;
    private String numeroTarjetaSiVale;
    private String tasaDeInteres;
    private String cat;
    private String saldoSubcuentaVivienda97;
    private String folioBuro;
    private String codigoOcupacion;
    private String fechaDePago;
    private String fechaDeCorte;
    
    private String contrato;
    private String unidades;
    private String montoContratado;
    private String anioDeMaduracion;
    private String beneficiario;
    private String tipoDePlan;
    private String fechaDeNacimiento;
    
    private boolean existe;
    private String fechaIngreso;
    
    private String descuentoApo1;
    private String descuentoApo2;
    private String descuentoApo3;
    private String descuentoApo4;
    private String tipoDescuento;
    private String solicitudDescuentoApo;
    private String nombre;
    
    private String salarioMensual;
    private String salarioNetoQuincenal;
    private String porcentaje;
    
    private String aportacionOrdinaria;
    private String pagoCapital;
    private String pagoInteres;
    private String aguinaldo;
    

    public DatInformacionParticipante() {
    }

    public String getPorcentaje()
    {
        return porcentaje;
    }

    public String getAguinaldo() {
        return aguinaldo;
    }

    public void setAguinaldo(String aguinaldo) {
        this.aguinaldo = aguinaldo;
    }

    public void setPorcentaje(String porcentaje)
    {
        this.porcentaje = porcentaje;
    }

    public String getNombre()
    {
        return nombre;
    }

    public void setNombre(String nombre)
    {
        this.nombre = nombre;
    }

    public String getSalarioMensual()
    {
        return salarioMensual;
    }

    public void setSalarioMensual(String salarioMensual)
    {
        this.salarioMensual = salarioMensual;
    }

    public String getSalarioNetoQuincenal()
    {
        return salarioNetoQuincenal;
    }

    public void setSalarioNetoQuincenal(String salarioNetoQuincenal)
    {
        this.salarioNetoQuincenal = salarioNetoQuincenal;
    }

    public String getTipoDescuento()
    {
        return tipoDescuento;
    }

    public String getSolicitudDescuentoApo()
    {
        return solicitudDescuentoApo;
    }

    public void setSolicitudDescuentoApo(String solicitudDescuentoApo)
    {
        this.solicitudDescuentoApo = solicitudDescuentoApo;
    }

    public void setTipoDescuento(String tipoDescuento)
    {
        this.tipoDescuento = tipoDescuento;
    }

    public String getDescuentoApo1()
    {
        return descuentoApo1;
    }

    public void setDescuentoApo1(String descuentoApo1)
    {
        this.descuentoApo1 = descuentoApo1;
    }

    public String getDescuentoApo2()
    {
        return descuentoApo2;
    }

    public void setDescuentoApo2(String descuentoApo2)
    {
        this.descuentoApo2 = descuentoApo2;
    }

    public String getDescuentoApo3()
    {
        return descuentoApo3;
    }

    public void setDescuentoApo3(String descuentoApo3)
    {
        this.descuentoApo3 = descuentoApo3;
    }

    public String getDescuentoApo4()
    {
        return descuentoApo4;
    }

    public void setDescuentoApo4(String descuentoApo4)
    {
        this.descuentoApo4 = descuentoApo4;
    }

    public boolean isExiste()
    {
        return existe;
    }

    public void setExiste(boolean existe)
    {
        this.existe = existe;
    }

    public String getFechaIngreso()
    {
        return fechaIngreso;
    }

    public void setFechaIngreso(String fechaIngreso)
    {
        this.fechaIngreso = fechaIngreso;
    }

    public void setClaveParticipante(String claveParticipante) {
        this.claveParticipante = claveParticipante;
    }

    public void setLogin(String login) {
        this.login = login;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setClabe(String clabe) {
        this.clabe = clabe;
    }

    public void setBanco(String banco) {
        this.banco = banco;
    }

    public String getClaveParticipante() {
        return claveParticipante;
    }

    public String getLogin() {
        return login;
    }

    public String getPassword() {
        return password;
    }

    public String getClabe() {
        return clabe;
    }

    public String getBanco() {
        return banco;
    }

    /**
     * @return the maximoAPrestar
     */
    public double getMaximoAPrestar() {
        return maximoAPrestar;
    }

    /**
     * @param maximoAPrestar the maximoAPrestar to set
     */
    public void setMaximoAPrestar(double maximoAPrestar) {
        this.maximoAPrestar = maximoAPrestar;
    }

    /**
     * @return the idParticipante
     */
    public int getIdParticipante() {
        return idParticipante;
    }

    /**
     * @param idParticipante the idParticipante to set
     */
    public void setIdParticipante(int idParticipante) {
        this.idParticipante = idParticipante;
    }

    public String getCat() {
        return cat;
    }

    public void setCat(String cat) {
        this.cat = cat;
    }

    public String getClaveEstado() {
        return claveEstado;
    }

    public void setClaveEstado(String claveEstado) {
        this.claveEstado = claveEstado;
    }

    public String getCodigoOcupacion() {
        return codigoOcupacion;
    }

    public void setCodigoOcupacion(String codigoOcupacion) {
        this.codigoOcupacion = codigoOcupacion;
    }

    public String getCodigoPostal() {
        return codigoPostal;
    }

    public void setCodigoPostal(String codigoPostal) {
        this.codigoPostal = codigoPostal;
    }

    public String getColoniaOFraccionamiento() {
        return coloniaOFraccionamiento;
    }

    public void setColoniaOFraccionamiento(String coloniaOFraccionamiento) {
        this.coloniaOFraccionamiento = coloniaOFraccionamiento;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getEdad() {
        return edad;
    }

    public void setEdad(String edad) {
        this.edad = edad;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getEstadoCivil() {
        return estadoCivil;
    }

    public void setEstadoCivil(String estadoCivil) {
        this.estadoCivil = estadoCivil;
    }

    public String getFechaDeCorte() {
        return fechaDeCorte;
    }

    public void setFechaDeCorte(String fechaDeCorte) {
        this.fechaDeCorte = fechaDeCorte;
    }

    public String getFechaDePago() {
        return fechaDePago;
    }

    public void setFechaDePago(String fechaDePago) {
        this.fechaDePago = fechaDePago;
    }

    public String getFechaOtorgamientoCreditoInfonavit() {
        return fechaOtorgamientoCreditoInfonavit;
    }

    public void setFechaOtorgamientoCreditoInfonavit(String fechaOtorgamientoCreditoInfonavit) {
        this.fechaOtorgamientoCreditoInfonavit = fechaOtorgamientoCreditoInfonavit;
    }

    public String getFechaOtorgamientoCreditoMonex() {
        return fechaOtorgamientoCreditoMonex;
    }

    public void setFechaOtorgamientoCreditoMonex(String fechaOtorgamientoCreditoMonex) {
        this.fechaOtorgamientoCreditoMonex = fechaOtorgamientoCreditoMonex;
    }

    public String getFechaValidezIdentificacion() {
        return fechaValidezIdentificacion;
    }

    public void setFechaValidezIdentificacion(String fechaValidezIdentificacion) {
        this.fechaValidezIdentificacion = fechaValidezIdentificacion;
    }

    public String getFolioBuro() {
        return folioBuro;
    }

    public void setFolioBuro(String folioBuro) {
        this.folioBuro = folioBuro;
    }

    public String getIdentificacion() {
        return identificacion;
    }

    public void setIdentificacion(String identificacion) {
        this.identificacion = identificacion;
    }

    public String getMontoDisponibleEfectivo() {
        return montoDisponibleEfectivo;
    }

    public void setMontoDisponibleEfectivo(String montoDisponibleEfectivo) {
        this.montoDisponibleEfectivo = montoDisponibleEfectivo;
    }

    public String getMontoTotalCredito() {
        return montoTotalCredito;
    }

    public void setMontoTotalCredito(String montoTotalCredito) {
        this.montoTotalCredito = montoTotalCredito;
    }

    public String getMunicipioODelegacion() {
        return municipioODelegacion;
    }

    public void setMunicipioODelegacion(String municipioODelegacion) {
        this.municipioODelegacion = municipioODelegacion;
    }

    public String getNumeroCelular() {
        return numeroCelular;
    }

    public void setNumeroCelular(String numeroCelular) {
        this.numeroCelular = numeroCelular;
    }

    public String getNumeroCreditoInfonavit() {
        return numeroCreditoInfonavit;
    }

    public void setNumeroCreditoInfonavit(String numeroCreditoInfonavit) {
        this.numeroCreditoInfonavit = numeroCreditoInfonavit;
    }

    public String getNumeroExterior() {
        return numeroExterior;
    }

    public void setNumeroExterior(String numeroExterior) {
        this.numeroExterior = numeroExterior;
    }

    public String getNumeroIdentificacion() {
        return numeroIdentificacion;
    }

    public void setNumeroIdentificacion(String numeroIdentificacion) {
        this.numeroIdentificacion = numeroIdentificacion;
    }

    public String getNumeroInterior() {
        return numeroInterior;
    }

    public void setNumeroInterior(String numeroInterior) {
        this.numeroInterior = numeroInterior;
    }

    public String getNumeroSeguridadSocial() {
        return numeroSeguridadSocial;
    }

    public void setNumeroSeguridadSocial(String numeroSeguridadSocial) {
        this.numeroSeguridadSocial = numeroSeguridadSocial;
    }

    public String getNumeroTarjetaSiVale() {
        return numeroTarjetaSiVale;
    }

    public void setNumeroTarjetaSiVale(String numeroTarjetaSiVale) {
        this.numeroTarjetaSiVale = numeroTarjetaSiVale;
    }

    public String getNumeroTelefonico1() {
        return numeroTelefonico1;
    }

    public void setNumeroTelefonico1(String numeroTelefonico1) {
        this.numeroTelefonico1 = numeroTelefonico1;
    }

    public String getPagoMensual() {
        return pagoMensual;
    }

    public void setPagoMensual(String pagoMensual) {
        this.pagoMensual = pagoMensual;
    }

    public String getPlazoCreditoMeses() {
        return plazoCreditoMeses;
    }

    public void setPlazoCreditoMeses(String plazoCreditoMeses) {
        this.plazoCreditoMeses = plazoCreditoMeses;
    }

    public String getPrefijoTelefono1() {
        return prefijoTelefono1;
    }

    public void setPrefijoTelefono1(String prefijoTelefono1) {
        this.prefijoTelefono1 = prefijoTelefono1;
    }

    public String getRfc() {
        return rfc;
    }

    public void setRfc(String rfc) {
        this.rfc = rfc;
    }

    public String getSaldoSubcuentaVivienda97() {
        return saldoSubcuentaVivienda97;
    }

    public void setSaldoSubcuentaVivienda97(String saldoSubcuentaVivienda97) {
        this.saldoSubcuentaVivienda97 = saldoSubcuentaVivienda97;
    }

    public String getSexo() {
        return sexo;
    }

    public void setSexo(String sexo) {
        this.sexo = sexo;
    }

    public String getTasaDeInteres() {
        return tasaDeInteres;
    }

    public void setTasaDeInteres(String tasaDeInteres) {
        this.tasaDeInteres = tasaDeInteres;
    }

    /**
     * @return the contrato
     */
    public String getContrato() {
        if(null != contrato){
            return contrato;
        }else{
            return "";
        }    
    }

    /**
     * @param contrato the contrato to set
     */
    public void setContrato(String contrato) {
        this.contrato = contrato;
    }

    /**
     * @return the unidades
     */
    public String getUnidades() {
        if(null != unidades){
            return unidades;
        }else{
            return "";
        }  
    }

    /**
     * @param unidades the unidades to set
     */
    public void setUnidades(String unidades) {
        this.unidades = unidades;
    }

    /**
     * @return the montoContratado
     */
    public String getMontoContratado() {
        if(null != montoContratado){
            return montoContratado;
        }else{
            return "";
        }  
    }

    /**
     * @param montoContratado the montoContratado to set
     */
    public void setMontoContratado(String montoContratado) {
        this.montoContratado = montoContratado;
    }

    /**
     * @return the anioDeMaduracion
     */
    public String getAnioDeMaduracion() {
        if(null != anioDeMaduracion){
            return anioDeMaduracion;
        }else{
            return "";
        }  
    }

    /**
     * @param anioDeMaduracion the anioDeMaduracion to set
     */
    public void setAnioDeMaduracion(String anioDeMaduracion) {
        this.anioDeMaduracion = anioDeMaduracion;
    }

    /**
     * @return the beneficiario
     */
    public String getBeneficiario() {
        if(null != beneficiario){
            return beneficiario;
        }else{
            return "";
        }  
    }

    /**
     * @param beneficiario the beneficiario to set
     */
    public void setBeneficiario(String beneficiario) {
        this.beneficiario = beneficiario;
    }

    /**
     * @return the tipoDePlan
     */
    public String getTipoDePlan() {
        if(null != tipoDePlan){
            return tipoDePlan;
        }else{
            return "";
        }  
    }

    /**
     * @param tipoDePlan the tipoDePlan to set
     */
    public void setTipoDePlan(String tipoDePlan) {
        this.tipoDePlan = tipoDePlan;
    }

    /**
     * @return the fechaDeNacimiento
     */
    public String getFechaDeNacimiento() {
        if(null != fechaDeNacimiento){
            return fechaDeNacimiento;
        }else{
            return "";
        }  
    }

    /**
     * @param fechaDeNacimiento the fechaDeNacimiento to set
     */
    public void setFechaDeNacimiento(String fechaDeNacimiento) {
        this.fechaDeNacimiento = fechaDeNacimiento;
    }

    /**
     * @return the aportacionOrdinaria
     */
    public String getAportacionOrdinaria() {
        return aportacionOrdinaria;
    }

    /**
     * @param aportacionOrdinaria the aportacionOrdinaria to set
     */
    public void setAportacionOrdinaria(String aportacionOrdinaria) {
        this.aportacionOrdinaria = aportacionOrdinaria;
    }

    /**
     * @return the pagoCapital
     */
    public String getPagoCapital() {
        return pagoCapital;
    }

    /**
     * @param pagoCapital the pagoCapital to set
     */
    public void setPagoCapital(String pagoCapital) {
        this.pagoCapital = pagoCapital;
    }

    /**
     * @return the pagoInteres
     */
    public String getPagoInteres() {
        return pagoInteres;
    }

    /**
     * @param pagoInteres the pagoInteres to set
     */
    public void setPagoInteres(String pagoInteres) {
        this.pagoInteres = pagoInteres;
    }
}
