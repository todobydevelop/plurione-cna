package sis.obj;

public class ObjRelacionCorporativoGrupo implements java.io.Serializable {
	public ObjRelacionCorporativoGrupo() {
	}

	public int getIdCorporativo() {
		return idCorporativo;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setIdCorporativo(int idCorporativo) {
		this.idCorporativo = idCorporativo;
	}

	private int idCorporativo;
	private int idGrupo;
}
