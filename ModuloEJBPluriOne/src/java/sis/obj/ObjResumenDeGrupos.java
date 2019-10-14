package sis.obj;

public class ObjResumenDeGrupos implements java.io.Serializable {

    public ObjResumenDeGrupos() {
    }

    private int idGrupo;

    private String ejecutivoDeCuenta;
    private String sucursal;
    private String contrato;
    private String nombreGrupo;
    private String promotor;
    private String promotorOperativo;
    private String empleadoReferenciador;
    private String fechaUltimaAportacion;
    private int numeroDeParticipantes;
    private String periodicidad;
    private long fechaInicioFondo;
    private long fechaFinFondo;
    private double cuentaVirtual;
    private double interesesPorRepartirAlFinalDeFondo;
    private double premioAlAhorro;
    private double totalGrupo;

    public void setIdGrupo(int idGrupo) {
        this.idGrupo = idGrupo;
    }

    public void setNombreGrupo(String nombreGrupo) {
        this.nombreGrupo = nombreGrupo;
    }

    public void setNumeroDeParticipantes(int numeroDeParticipantes) {
        this.numeroDeParticipantes = numeroDeParticipantes;
    }

    public void setEjecutivoDeCuenta(String ejecutivoDeCuenta) {
        this.ejecutivoDeCuenta = ejecutivoDeCuenta;
    }

    public void setPeriodicidad(String periodicidad) {
        this.periodicidad = periodicidad;
    }

    public void setFechaInicioFondo(long fechaInicioFondo) {
        this.fechaInicioFondo = fechaInicioFondo;
    }

    public void setFechaFinFondo(long fechaFinFondo) {
        this.fechaFinFondo = fechaFinFondo;
    }

    public void setContrato(String contrato) {
        this.contrato = contrato;
    }

    public int getIdGrupo() {
        return idGrupo;
    }

    public String getNombreGrupo() {
        return nombreGrupo;
    }

    public int getNumeroDeParticipantes() {
        return numeroDeParticipantes;
    }

    public String getEjecutivoDeCuenta() {
        return ejecutivoDeCuenta;
    }

    public String getPeriodicidad() {
        return periodicidad;
    }

    public long getFechaInicioFondo() {
        return fechaInicioFondo;
    }

    public long getFechaFinFondo() {
        return fechaFinFondo;
    }

    public String getContrato() {
        return contrato;
    }

    public String getFechaUltimaAportacion() {
        return fechaUltimaAportacion;
    }

    public void setFechaUltimaAportacion(String fechaUltimaAportacion) {
        this.fechaUltimaAportacion = fechaUltimaAportacion;
    }

    public String getPromotor() {
        return promotor;
    }

    public void setPromotor(String promotor) {
        this.promotor = promotor;
    }

    public String getSucursal() {
        return sucursal;
    }

    public void setSucursal(String sucursal) {
        this.sucursal = sucursal;
    }

    /**
     * @return the cuentaVirtual
     */
    public double getCuentaVirtual() {
        return cuentaVirtual;
    }

    /**
     * @param cuentaVirtual the cuentaVirtual to set
     */
    public void setCuentaVirtual(double cuentaVirtual) {
        this.cuentaVirtual = cuentaVirtual;
    }

    /**
     * @return the promotorOperativo
     */
    public String getPromotorOperativo() {
        return promotorOperativo;
    }

    /**
     * @param promotorOperativo the promotorOperativo to set
     */
    public void setPromotorOperativo(String promotorOperativo) {
        this.promotorOperativo = promotorOperativo;
    }

    /**
     * @return the empleadoReferenciador
     */
    public String getEmpleadoReferenciador() {
        return empleadoReferenciador;
    }

    /**
     * @param empleadoReferenciador the empleadoReferenciador to set
     */
    public void setEmpleadoReferenciador(String empleadoReferenciador) {
        this.empleadoReferenciador = empleadoReferenciador;
    }

    public double getInteresesPorRepartirAlFinalDeFondo() {
        return interesesPorRepartirAlFinalDeFondo;
    }

    public void setInteresesPorRepartirAlFinalDeFondo(double interesesPorRepartirAlFinalDeFondo) {
        this.interesesPorRepartirAlFinalDeFondo = interesesPorRepartirAlFinalDeFondo;
    }

    public double getPremioAlAhorro() {
        return premioAlAhorro;
    }

    public void setPremioAlAhorro(double premioAlAhorro) {
        this.premioAlAhorro = premioAlAhorro;
    }

    public double getTotalGrupo() {
        return totalGrupo;
    }

    public void setTotalGrupo(double totalGrupo) {
        this.totalGrupo = totalGrupo;
    }

    public double getSaldoTotal() {
        return totalGrupo + cuentaVirtual + interesesPorRepartirAlFinalDeFondo + premioAlAhorro;
    }

}
