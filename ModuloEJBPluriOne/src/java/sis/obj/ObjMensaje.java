package sis.obj;

public class ObjMensaje implements java.io.Serializable {
	public ObjMensaje() {
	}

	public String getDescripcion() {
		return descripcion;
	}

	public long getFechaFin() {
		return fechaFin;
	}

	public long getFechaInicio() {
		return fechaInicio;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public int getIdMensaje() {
		return idMensaje;
	}

	public String getMensaje() {
		return mensaje;
	}

	public int getPlan() {
		return plan;
	}

	public void setPlan(int plan) {
		this.plan = plan;
	}

	public void setMensaje(String mensaje) {
		this.mensaje = mensaje;
	}

	public void setIdMensaje(int idMensaje) {
		this.idMensaje = idMensaje;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setFechaInicio(long fechaInicio) {
		this.fechaInicio = fechaInicio;
	}

	public void setFechaFin(long fechaFin) {
		this.fechaFin = fechaFin;
	}

	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}

	private int idMensaje;
	private int idGrupo;
	private int plan;
	private String mensaje;
	private String descripcion;
	private long fechaInicio;
	private long fechaFin;

}
