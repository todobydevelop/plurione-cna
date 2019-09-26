package sis.obj;

public class ObjAdministrador implements ObjUsuarioSistema, java.io.Serializable{
	private int idAdministrador;
	private String login;
	private String password;
	private String nombre;
	private String descripcion;
	private String email;
	private String telefono;
	private int tipo;

	public ObjAdministrador(){}

	//metodos set
	public void setIdAdministrador(int idAdministrador){
		this.idAdministrador = idAdministrador;
	}

	public void setLogin(String login){
		this.login = login;
	}

	public void setPassword(String password){
		this.password = password;
	}

	public void setNombre(String nombre){
		this.nombre = nombre;
	}

	public void setDescripcion(String descripcion){
		this.descripcion = descripcion;
	}

	public void setEmail(String email){
		this.email = email;
	}

	public void setTelefono(String telefono){
		this.telefono = telefono;
	}

	public void setTipo(int tipo){
		this.tipo = tipo;
	}

	//metodos get
	public int getIdAdministrador(){
		return idAdministrador;
	}

	public String getLogin(){
		return login;
	}

	public String getPassword(){
		return this.password;
	}

	public String getNombre(){
		return nombre;
	}

	public String getDescripcion(){
		return this.descripcion;
	}

	public String getEmail(){
		return email;
	}

	public String getTelefono(){
		return telefono;
	}

	public int getTipo(){
		return tipo;
	}
}
