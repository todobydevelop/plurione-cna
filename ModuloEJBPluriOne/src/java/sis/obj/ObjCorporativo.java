package sis.obj;

public class ObjCorporativo implements java.io.Serializable {
	private int idCorporativo;
	private String nombre;
        private ObjUsuario objUsuario;

	public ObjCorporativo() {
	}

	public void setIdCorporativo(int idCorporativo) {
		this.idCorporativo = idCorporativo;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public int getIdCorporativo() {
		return idCorporativo;
	}

	public String getNombre() {
		return nombre;
	}

    /**
     * @return the objUsuario
     */
    public ObjUsuario getObjUsuario() {
        return objUsuario;
    }

    /**
     * @param objUsuario the objUsuario to set
     */
    public void setObjUsuario(ObjUsuario objUsuario) {
        this.objUsuario = objUsuario;
    }
}
