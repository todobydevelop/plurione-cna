package sis.obj;

public class ObjPeriodo implements java.io.Serializable {
	public ObjPeriodo() {
	}

	long fechaInicio;
	long fechaFin;
	String periodo;

	public void setFechaInicio(long fechaInicio) {
		this.fechaInicio = fechaInicio;
	}

	public void setFechaFin(long fechaFin) {
		this.fechaFin = fechaFin;
	}

	public void setPeriodo(String periodo) {
		this.periodo = periodo;
	}

	public long getFechaInicio() {
		return fechaInicio;
	}

	public long getFechaFin() {
		return fechaFin;
	}

	public String getPeriodo() {
		return periodo;
	}
}
