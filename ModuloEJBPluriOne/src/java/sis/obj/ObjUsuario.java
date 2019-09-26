package sis.obj;
import sis.obj.*;

public class ObjUsuario
	implements ObjUsuarioSistema, java.io.Serializable{
	private int idUsuario;
	private String login;
	private String password;
	private String nombre;
	private String direccionCorreo;
	private String telefono;
	private int tipo;
	private String passwordEliminarEmpresa;/*Ernesto*/
        private int nivel_autorizacion; /* Para autorizar préstamo */

	public int getIdUsuario() {
		return idUsuario;
	}

	public String getTelefono() {
		return telefono;
	}

	public String getDireccionCorreo() {
		return direccionCorreo;
	}

	public int getTipo() {
		return tipo;
	}

	public String getLogin() {
		return login;
	}

	public String getNombre() {
		return nombre;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setIdUsuario(int idUsuario) {
		this.idUsuario = idUsuario;
	}

	public void setTelefono(String telefono) {
		this.telefono = telefono;
	}

	public void setDireccionCorreo(String direccionCorreo) {
		this.direccionCorreo = direccionCorreo;
	}

	public void setTipo(int tipo) {
		this.tipo = tipo;
	}

	public void setLogin(String login) {
		this.login = login;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setPasswordEliminarEmpresa(String passwordEliminarEmpresa) {
		this.passwordEliminarEmpresa = passwordEliminarEmpresa;
	}

	public String getPassword() {
		return password;
	}

	public String getPasswordEliminarEmpresa() {
		return passwordEliminarEmpresa;
	}

        public int getNivel_autorizacion() {
            return nivel_autorizacion;
        }

        public void setNivel_autorizacion(int nivel_autorizacion) {
            this.nivel_autorizacion = nivel_autorizacion;
        }
        
        
	public ObjUsuario(){}

}
