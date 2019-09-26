package sis.obj;

public class ObjMovimientosPorPeriodo implements java.io.Serializable {
	public ObjMovimientosPorPeriodo() {
	}

	public double getEmplAdicional() {
		return emplAdicional;
	}

	public double getEmplBasica() {
		return emplBasica;
	}

	public double getEmplComplementaria() {
		return emplComplementaria;
	}

	public double getEmprAdicional() {
		return emprAdicional;
	}

	public double getEmprBasica() {
		return emprBasica;
	}

	public long getFecha() {
		return fecha;
	}

	public String getMovimiento() {
		return movimiento;
	}

	public void setMovimiento(String movimiento) {
		this.movimiento = movimiento;
	}

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setEmprBasica(double emprBasica) {
		this.emprBasica = emprBasica;
	}

	public void setEmprAdicional(double emprAdicional) {
		this.emprAdicional = emprAdicional;
	}

	public void setEmplComplementaria(double emplComplementaria) {
		this.emplComplementaria = emplComplementaria;
	}

	public void setEmplBasica(double emplBasica) {
		this.emplBasica = emplBasica;
	}

	public void setEmplAdicional(double emplAdicional) {
		this.emplAdicional = emplAdicional;
	}


	private long fecha;
    private String movimiento;
    private double emprBasica;
    private double emprAdicional;
    private double emplBasica;
    private double emplAdicional;
    private double emplComplementaria;

}
