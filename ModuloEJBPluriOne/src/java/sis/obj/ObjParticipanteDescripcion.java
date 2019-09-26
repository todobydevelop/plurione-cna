package sis.obj;

public class ObjParticipanteDescripcion implements java.io.Serializable {
	public ObjParticipanteDescripcion() {
	}

	public String getDescripcion() {
		return Descripcion;
	}

	public ObjParticipante getObjParticipante() {
		return objParticipante;
	}

	public double getMonto() {
		return monto;
	}

	public void setDescripcion(String Descripcion) {
		this.Descripcion = Descripcion;
	}

	public void setObjParticipante(ObjParticipante objParticipante) {
		this.objParticipante = objParticipante;
	}

	public void setMonto(double monto) {
		this.monto = monto;
	}

	private ObjParticipante objParticipante;
    private String Descripcion;
    private double monto;
}
