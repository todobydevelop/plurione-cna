package sis.obj;

public class ObjDatosPersonales implements java.io.Serializable {
	public ObjDatosPersonales() {
	}

	public String getId() {
		return id;
	}

	public String getNombre() {
		return nombre;
	}

	public String getRfc() {
		return rfc;
	}

	public void setId(String id) {
		this.id = id;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setRfc(String rfc) {
		this.rfc = rfc;
	}

	private String id;
	private String nombre;
	private String rfc;


}
