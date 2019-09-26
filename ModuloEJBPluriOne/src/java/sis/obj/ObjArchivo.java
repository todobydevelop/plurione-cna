package sis.obj;

public class ObjArchivo implements java.io.Serializable{
	public ObjArchivo(String nombreArchivo,byte[]archivo) {
		this.setNombreArchivo(nombreArchivo);
		this.setArchivo(archivo);
	}

	public byte[] getArchivo() {
		return archivo;
	}

	public String getNombreArchivo() {
		return nombreArchivo;
	}

	public void setArchivo(byte[] archivo) {
		this.archivo = archivo;
	}

	public void setNombreArchivo(String nombreArchivo) {
		this.nombreArchivo = nombreArchivo;
	}

	private String nombreArchivo;
	private byte[] archivo;
}
