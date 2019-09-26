package sis.obj;

public class ObjMovimientosPorPeriodoPP implements java.io.Serializable {
	public ObjMovimientosPorPeriodoPP() {
	}

	public double getEmpresaBasica() {
		return empresaBasica;
	}

	public double getEmpresaAdicional() {
		return empresaAdicional;
	}

	public double getEmpleadoBasica() {
		return empleadoBasica;
	}

	public double getEmpleadoAdicional() {
		return empleadoAdicional;
	}

	public double getEmpleadoComplementaria() {
		return empleadoComplementaria;
	}

	public double getEmpleadoComplementariaExcedida() {
		return empleadoComplementariaExcedida;
	}

	public long getFecha() {
		return fecha;
	}

	public String getMovimiento() {
		return movimiento;
	}

	public void setEmpresaBasica(double empresaBasica) {
		this.empresaBasica = empresaBasica;
	}

	public void setEmpresaAdicional(double empresaAdicional) {
		this.empresaAdicional = empresaAdicional;
	}

	public void setEmpleadoBasica(double empleadoBasica) {
		this.empleadoBasica = empleadoBasica;
	}

	public void setEmpleadoAdicional(double empleadoAdicional) {
		this.empleadoAdicional = empleadoAdicional;
	}

	public void setEmpleadoComplementaria(double empleadoComplementaria) {
		this.empleadoComplementaria = empleadoComplementaria;
	}

	public void setEmpleadoComplementariaExcedida(double empleadoComplementariaExcedida) {
		this.empleadoComplementariaExcedida = empleadoComplementariaExcedida;
	}

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setMovimiento(String movimiento) {
		this.movimiento = movimiento;
	}

	private long fecha;
	private String movimiento;
	private double empresaBasica;
	private double empresaAdicional;
	private double empleadoBasica;
	private double empleadoAdicional;
	private double empleadoComplementaria;
	private double empleadoComplementariaExcedida;

}
