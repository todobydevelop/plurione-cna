package sis.obj;

public class ObjBitacoraArchivos implements java.io.Serializable{
	private int idBitacora;
	private String nombreArchivo;
	private byte[] archivo;

	public ObjBitacoraArchivos(){}

	//metodos set
	public void setIdBitacora(int idBitacora){
		this.idBitacora = idBitacora;
	}

	public void setNombreArchivo(String nombreArchivo){
		  this.nombreArchivo = nombreArchivo;
	}
	public void setArchivo(byte[] archivo){
		this.archivo = archivo;
	}

	//metodos get
	public int getIdBitacora(){
		return idBitacora;
	}
	public String getNombreArchivo(){
		return nombreArchivo;
	}
	public byte[] getArchivo(){
		return archivo;
	}
}
