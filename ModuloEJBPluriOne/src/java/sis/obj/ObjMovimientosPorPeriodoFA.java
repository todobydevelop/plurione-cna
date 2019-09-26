package sis.obj;

public class ObjMovimientosPorPeriodoFA implements java.io.Serializable {
	public ObjMovimientosPorPeriodoFA() {
	}

	public double getEmpleado() {
		return empleado;
	}

	public double getEmpresa() {
		return empresa;
	}

	public long getFecha() {
		return fecha;
	}

	public String getMovimiento() {
		return movimiento;
	}

	public double getVoluntaria() {
		return voluntaria;
	}

	public void setVoluntaria(double voluntaria) {
		this.voluntaria = voluntaria;
	}

	public void setMovimiento(String movimiento) {
		this.movimiento = movimiento;
	}

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setEmpresa(double empresa) {
		this.empresa = empresa;
	}

	public void setEmpleado(double empleado) {
		this.empleado = empleado;
	}

	private long fecha;
	private String movimiento;
	private double empresa;
	private double empleado;
	private double voluntaria;

}
