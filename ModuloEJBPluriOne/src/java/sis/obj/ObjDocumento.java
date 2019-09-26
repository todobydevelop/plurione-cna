package sis.obj;

public class ObjDocumento implements java.io.Serializable {
	public ObjDocumento() {
	}

	private int idDocumento;
	private int idGrupo;
	private int plan;
	private String nombreArchivo;
	private String descripcion;

	public void setIdGrupo(int idGrupo){
		this.idGrupo = idGrupo;
	}

	public void setNombreArchivo(String nombreArchivo){
		this.nombreArchivo = nombreArchivo;
	}

	public void setPlan(int plan){
		this.plan = plan;
	}

	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}

	public void setIdDocumento(int idDocumento) {
		this.idDocumento = idDocumento;
	}

	public int getIdGrupo(){
		return idGrupo;
	}

	public String getNombreArchivo(){
		return nombreArchivo;
	}

	public int getPlan(){
		return plan;
	}

	public int getIdDocumento() {
		return idDocumento;
	}

	public String getDescripcion() {
		return descripcion;
	}
}
