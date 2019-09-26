package sis.obj;

public class ObjParticipanteCuenta extends ObjParticipante implements java.io.Serializable{
	public ObjParticipanteCuenta() {
	}

	public int getIdCuenta() {
		return idCuenta;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

	int idCuenta;
}
