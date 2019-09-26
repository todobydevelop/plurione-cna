package sis.obj;

public class ObjBitacora implements java.io.Serializable {
	private int idBitacora;
	private int idGrupo;
	private int idUsuario;
	private long hora;
	private int tipoMovimiento;
	private int tipoUsuario;
	private int status;
	private String nombre;
	private String plan;

	public ObjBitacora() {}

	public void setIdBitacora(int idBitacora) {
		this.idBitacora = idBitacora;
	}
	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}
	public void setIdUsuario(int idUsuario) {
		this.idUsuario = idUsuario;
	}
	public void setHora(long hora) {
		this.hora = hora;
	}
	public void setTipoMovimiento(int tipoMovimiento) {
		this.tipoMovimiento = tipoMovimiento;
	}
	public void setStatus(int status) {
		this.status = status;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setPlan(String plan) {
		this.plan = plan;
	}

	public void setTipoUsuario(int tipoUsuario) {
		this.tipoUsuario = tipoUsuario;
	}

	public int getIdBitacora() {
		return idBitacora;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public int getIdUsuario() {
		return idUsuario;
	}

	public long getHora() {
		return hora;
	}

	public int getTipoMovimiento() {
		return tipoMovimiento;
	}

	public int getStatus() {
		return status;
	}

	public String getNombre() {
		return nombre;
	}

	public String getPlan() {
		return plan;
	}

	public int getTipoUsuario() {
		return tipoUsuario;
	}
}
