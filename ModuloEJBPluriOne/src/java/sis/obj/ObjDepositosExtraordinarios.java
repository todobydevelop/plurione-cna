package sis.obj;
public class ObjDepositosExtraordinarios implements java.io.Serializable {
	long idbitacora;
	long idparticipante;
	double cantidaddepositada;
	String banco;
	long tipodeposito;
	long fechadeposito;
	long fechaoperacion;
	long nombrecajon;
	long status;
	String plan;

	public ObjDepositosExtraordinarios() {
	}

	public String getBanco() {
		return banco;
	}

	public double getCantidaddepositada() {
		return cantidaddepositada;
	}

	public long getFechadeposito() {
		return fechadeposito;
	}

	public long getFechaoperacion() {
		return fechaoperacion;
	}

	public long getIdbitacora() {
		return idbitacora;
	}

	public long getIdparticipante() {
		return idparticipante;
	}

	public long getNombrecajon() {
		return nombrecajon;
	}

	public String getPlan() {
		return plan;
	}

	public long getStatus() {
		return status;
	}

	public long getTipodeposito() {
		return tipodeposito;
	}

	public void setTipodeposito(long tipodeposito) {
		this.tipodeposito = tipodeposito;
	}

	public void setStatus(long status) {
		this.status = status;
	}

	public void setPlan(String plan) {
		this.plan = plan;
	}

	public void setNombrecajon(long nombrecajon) {
		this.nombrecajon = nombrecajon;
	}

	public void setIdparticipante(long idparticipante) {
		this.idparticipante = idparticipante;
	}

	public void setIdbitacora(long idbitacora) {
		this.idbitacora = idbitacora;
	}

	public void setFechaoperacion(long fechaoperacion) {
		this.fechaoperacion = fechaoperacion;
	}

	public void setFechadeposito(long fechadeposito) {
		this.fechadeposito = fechadeposito;
	}

	public void setCantidaddepositada(double cantidaddepositada) {
		this.cantidaddepositada = cantidaddepositada;
	}

	public void setBanco(String banco) {
		this.banco = banco;
	}
}
