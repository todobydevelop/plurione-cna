package sis.obj;

public class ObjParticipantePrestamo implements java.io.Serializable {
	public ObjParticipantePrestamo() {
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

	public ObjPrestamo getObjPrestamo() {
		return objPrestamo;
	}

	public double getMaximoAPrestar() {
		return maximoAPrestar;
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

	public void setObjPrestamo(ObjPrestamo objPrestamo) {
		this.objPrestamo = objPrestamo;
	}

	public void setMaximoAPrestar(double maximoAPrestar) {
		this.maximoAPrestar = maximoAPrestar;
	}

private ObjParticipante objParticipante;
private String Descripcion;
private double monto;
private ObjPrestamo objPrestamo;
private double maximoAPrestar;

}
