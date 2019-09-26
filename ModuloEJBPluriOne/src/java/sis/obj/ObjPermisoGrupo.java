package sis.obj;

public class ObjPermisoGrupo implements java.io.Serializable {
	public ObjPermisoGrupo() {
	}

	private int idUsuario;
	private int idGrupo;
	private int plan;

//metodos set
	public void setIdUsuario(int idUsuario) {
		this.idUsuario = idUsuario;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setPlan(int plan) {
		this.plan = plan;
	}

//metodos get
	public int getIdUsuario() {
		return idUsuario;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public int getPlan() {
		return plan;
	}

}
