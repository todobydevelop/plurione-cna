package sis.obj;
import java.io.*;

public class UsuariosInternos implements Serializable{
	int idUsuario;
	String loginUsuario;
	String passwordUsuario;
	String nombreUsuario;
	int tipoUsuario;

	public UsuariosInternos(){}

	public UsuariosInternos(int idUsuario,String loginUsuario,String passwordUsuario,String nombreUsuario,int tipoUsuario){
		this.idUsuario=idUsuario;this.loginUsuario=loginUsuario;this.passwordUsuario=passwordUsuario;this.nombreUsuario=nombreUsuario;this.tipoUsuario=tipoUsuario;
	}

	public void setIdUsuario(int idUsuario){ this.idUsuario=idUsuario; }
	public void setLoginUsuario(String loginUsuario){ this.loginUsuario=loginUsuario; }
	public void setPasswordUsuario(String passwordUsuario){ this.passwordUsuario=passwordUsuario; }
	public void setNombreUsuario(String nombreUsuario){ this.nombreUsuario=nombreUsuario; }
	public void setTipoUsuario(int tipoUsuario){ this.tipoUsuario=tipoUsuario; }

	public int getIdUsuario(){ return idUsuario; }
	public String getLoginUsuario(){ return loginUsuario; }
	public String getPasswordUsuario(){ return passwordUsuario; }
	public String getNombreUsuario(){ return nombreUsuario; }
	public int getTipoUsuario(){ return tipoUsuario; }
}
