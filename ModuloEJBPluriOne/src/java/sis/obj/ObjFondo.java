package sis.obj;

public class ObjFondo implements java.io.Serializable {
	public String getDetalleFondo() {
		return detalleFondo;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public void setIdFondo(int idFondo) {
		this.idFondo = idFondo;
	}

	public void setDetalleFondo(String detalleFondo) {
		this.detalleFondo = detalleFondo;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setPlan(int plan) {
		this.plan = plan;
	}

	public int getIdFondo() {
		return idFondo;
	}

	public int getPlan() {
		return plan;
	}

	public ObjFondo() {
	}

	int idFondo;
	int idGrupo;
	String detalleFondo;
	int plan;
}
