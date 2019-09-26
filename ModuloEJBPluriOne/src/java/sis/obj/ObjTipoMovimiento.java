package sis.obj;

public class ObjTipoMovimiento implements java.io.Serializable {
	int idTipoMovimiento;
	String tipoMovimiento;
	int tipoFondo;
	int plan;
    private int clasificacion;
    private int segmentacion;

	public int getIdTipoMovimiento() {
		return idTipoMovimiento;
	}

	public void setTipoMovimiento(String tipoMovimiento) {
		this.tipoMovimiento = tipoMovimiento;
	}

	public void setIdTipoMovimiento(int idTipoMovimiento) {
		this.idTipoMovimiento = idTipoMovimiento;
	}

	public void setTipoFondo(int tipoFondo) {
		this.tipoFondo = tipoFondo;
	}

	public void setPlan(int plan) {
		this.plan = plan;
	}

	public String getTipoMovimiento() {
		return tipoMovimiento;
	}

	public int getTipoFondo() {
		return tipoFondo;
	}

	public int getPlan() {
		return plan;
	}

	public ObjTipoMovimiento() {
	}

    /**
     * @return the clasificacion
     */
    public int getClasificacion() {
        return clasificacion;
    }

    /**
     * @param clasificacion the clasificacion to set
     */
    public void setClasificacion(int clasificacion) {
        this.clasificacion = clasificacion;
    }

    /**
     * @return the segmentacion
     */
    public int getSegmentacion() {
        return segmentacion;
    }

    /**
     * @param segmentacion the segmentacion to set
     */
    public void setSegmentacion(int segmentacion) {
        this.segmentacion = segmentacion;
    }
}
