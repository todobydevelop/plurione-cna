package sis.dat;

public class DatLiquidacion implements java.io.Serializable {
	String tipo;
	String idParticipante;
	String fecha;
	double monto;
	int tipoLiquidacion;
	String cobrarComision;

	public String getIdParticipante() {
		return idParticipante;
	}

	public String getFecha() {
		return fecha;
	}

	public double getMonto() {
		return monto;
	}

	public String getTipo() {
		return tipo;
	}

	public String getCobrarComision() {
		return cobrarComision;
	}

	public int getTipoLiquidacion() {
		return tipoLiquidacion;
	}

	public void setIdParticipante(String idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setFecha(String fecha) {
		this.fecha = fecha;
	}

	public void setMonto(double montoEmpresa) {
		this.monto = montoEmpresa;
	}

	public void setTipo(String tipo) {
		this.tipo = tipo;
	}

	public void setCobrarComision(String cobrarComision) {
		this.cobrarComision = cobrarComision;
	}

	public void setTipoLiquidacion(int tipoLiquidacion) {
		this.tipoLiquidacion = tipoLiquidacion;
	}

	public DatLiquidacion() {
	}
}
