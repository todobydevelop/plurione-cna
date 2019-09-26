package sis.obj;

public class ObjEmpresa implements java.io.Serializable{
	int idEmpresa;
	String nombre;
	String login;
	String password;
	int estatus;

	public String getLogin() {
		return login;
	}

	public int getEstatus() {
		return estatus;
	}

	public String getNombre() {
		return nombre;
	}

	public int getIdGrupo() {
		return idEmpresa;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setLogin(String login) {
		this.login = login;
	}

	public void setEstatus(int estatus) {
		this.estatus = estatus;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setIdEmpresa(int idEmpresa) {
		this.idEmpresa = idEmpresa;
	}

	public String getPassword() {
		return password;
	}

	public ObjEmpresa() {
	}
}
