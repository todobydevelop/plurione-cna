package sis.obj;

public class ObjRelacionFondo implements java.io.Serializable {

	public int getIdMovimiento() {
		return idMovimiento;
	}

	public void setIdFondo(int idFondo) {
		this.idFondo = idFondo;
	}

	public void setIdMovimiento(int idMovimiento) {
		this.idMovimiento = idMovimiento;
	}

	public int getIdFondo() {
		return idFondo;
	}

	public ObjRelacionFondo() {
	}
	int idFondo;
	int idMovimiento;

}
