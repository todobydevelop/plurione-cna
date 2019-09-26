package sis.obj;

public class ObjCuenta implements java.io.Serializable {
    String nombre;
	int idCuenta;
	int idParticipante;
	long fechaIngreso;
	int estatus;
	int plan;

	public ObjCuenta() {
	}

	public int getEstatus() {
		return estatus;
	}
        
        public String getEtiquetaEstatus() {
            String resultado = "";
            if(estatus == 1){
                resultado = "Activo";
            }else{
                resultado = "Liquidado";
            }
            return resultado;
	}

	public long getFechaIngreso() {
		return fechaIngreso;
	}

	public int getIdCuenta() {
		return idCuenta;
	}

	public int getIdParticipante() {
		return idParticipante;
	}

	public int getPlan() {
		return plan;
	}

	public String getNombre() {
		return nombre;
	}

	public void setEstatus(int estatus) {
		this.estatus = estatus;
	}

	public void setFechaIngreso(long fechaIngreso) {
		this.fechaIngreso = fechaIngreso;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

	public void setIdParticipante(int idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setPlan(int plan) {
		this.plan = plan;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
}
