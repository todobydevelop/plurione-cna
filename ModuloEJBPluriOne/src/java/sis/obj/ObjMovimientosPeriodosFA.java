package sis.obj;

public class ObjMovimientosPeriodosFA implements java.io.Serializable {
	public ObjMovimientosPeriodosFA() {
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

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setMovimiento(String movimiento) {
		this.movimiento = movimiento;
	}

	public void setEmpresa(double empresa) {
		this.empresa = empresa;
	}

	public void setEmpleado(double empleado) {
		this.empleado = empleado;
	}

	public long fecha;
    public String movimiento;
    public double empresa;
    public double empleado;
    public double voluntaria;

}
