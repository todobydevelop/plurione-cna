package sis.obj;
import java.io.*;

public class Operaciones implements Serializable{
	int idUsuario;
	int idTipoOperacion;
	long fecha;
	int idEmpresa;
	String detalle;

	public Operaciones() {}

	public Operaciones(int idUsuario, int idEmpresa, long fecha, int idTipoOperacion, String detalle){
		  this.idUsuario=idUsuario;this.idEmpresa=idEmpresa;this.fecha=fecha;this.idTipoOperacion=idTipoOperacion;this.detalle=detalle;
	}

	public void setIdUsuario(int idUsuario){ this.idUsuario=idUsuario; }
	public void setIdEmpresa(int idEmpresa){ this.idEmpresa=idEmpresa; }
	public void setFecha(long fecha){ this.fecha=fecha; }
	public void setIdTipoOperacion(int idTipoOperacion){ this.idTipoOperacion=idTipoOperacion; }
	public void setDetalle(String detalle){ this.detalle=detalle; }

	public int getIdUsuario(){ return idUsuario; }
	public int getIdGrupo() { return idEmpresa; }
	public long getFecha(){ return fecha; }
	public int getIdTipoOperaciono(){ return idTipoOperacion; }
	public String getDetalle(){ return detalle; }
}
