package sis.dat;

public class DatMenuOperaciones implements java.io.Serializable {
	String fechaInicio = "";
	String fechaFin = "";
	String diasParaFinFondo = "";
	String prestamosInternet = "";
        String retirosSolicitados = "";
	String saldoTotal = "";
	String numeroParticipantes = "";
	String nombreUsuario = "";
	String nombreEmpresa = "";
	String plan = "";
	String depositosReferenciados = "";
	String depositosExtraordinarios = "";
	String conciliacion = "";
	String fechaActualizacion = "";
	boolean esMultiplan = false;

	public DatMenuOperaciones() {}

	public boolean esMultiplan()
	{
		return esMultiplan;
	}

	public String getDepositosExtraordinarios()
	{
		return depositosExtraordinarios;
	}

	public String getDiasParaFinFondo() {
		return diasParaFinFondo;
	}

	public String getFechaFin() {
		return fechaFin;
	}

	public String getNombreEmpresa() {
		return nombreEmpresa;
	}

	public String getNumeroParticipantes() {
		return numeroParticipantes;
	}

	public String getPrestamosInternet() {
		return prestamosInternet;
	}

	public String getSaldoTotal() {
		return saldoTotal;
	}

	public String getFechaInicio() {
		return fechaInicio;
	}

	public String getNombreUsuario() {
		return nombreUsuario;
	}

	public String getPlan() {
		return plan;
	}

	public String getDepositosReferenciados() {
		return depositosReferenciados;
	}

	public String getConciliacion() {
		return conciliacion;
	}

	public String getFechaActualizacion() {
		return fechaActualizacion;
	}

	public void setEsMultiplan(boolean esMultiplan)
	{
		this.esMultiplan = esMultiplan;
	}

	public void setDepositosExtraordinarios(String depositosExtraordinarios)
	{
		this.depositosExtraordinarios = depositosExtraordinarios;
	}

	public void setDiasParaFinFondo(String diasParaFinFondo) {
		this.diasParaFinFondo = diasParaFinFondo;
	}

	public void setFechaFin(String fechaFin) {
		this.fechaFin = fechaFin;
	}

	public void setFechaInicio(String fechaInicio) {
		this.fechaInicio = fechaInicio;
	}

	public void setNombreEmpresa(String nombreEmpresa) {
		this.nombreEmpresa = nombreEmpresa;
	}

	public void setNombreUsuario(String nombreUsuario) {
		this.nombreUsuario = nombreUsuario;
	}

	public void setNumeroParticipantes(String numeroParticipantes) {
		this.numeroParticipantes = numeroParticipantes;
	}


	public void setPrestamosInternet(String prestamosInternet) {
		this.prestamosInternet = prestamosInternet;
	}

	public void setSaldoTotal(String saldoTotal) {
		this.saldoTotal = saldoTotal;
	}

	public void setPlan(String plan) {
		this.plan = plan;
	}

	public void setConciliacion(String conciliacion) {
		this.conciliacion = conciliacion;
	}

	public void setDepositosReferenciados(String depositosReferenciados) {
		this.depositosReferenciados = depositosReferenciados;
	}

	public void setFechaActualizacion(String fechaActualizacion) {
		this.fechaActualizacion = fechaActualizacion;
	}

    /**
     * @return the retirosSolicitados
     */
    public String getRetirosSolicitados() {
        return retirosSolicitados;
    }

    /**
     * @param retirosSolicitados the retirosSolicitados to set
     */
    public void setRetirosSolicitados(String retirosSolicitados) {
        this.retirosSolicitados = retirosSolicitados;
    }

}
