package sis.dat;

public class DatAportacionPP implements java.io.Serializable {
	String clave;
	String nombre;
	String rfc;
	String fechaAlta;

	double empresaBasica;
	double empresaAdicional;
	double empleadoBasica;
	double empleadoAdicional;
    double empleadoComplementaria;
	double salarioBruto;
	double salarioNeto;

	int status;


	public double getEmpleadoBasica() {
		return empleadoBasica;
	}

    public double getEmpleadoComplementaria() {
		return empleadoComplementaria;
	}

	public String getRFC() {
		return rfc;
	}

	public double getEmpresaBasica() {
		return empresaBasica;
	}

	public int getStatus() {
		return status;
	}

	public double getEmpresaAdicional() {
		return empresaAdicional;
	}

	public String getClave() {
		return clave;
	}

	public String getFechaAlta() {
		return fechaAlta;
	}

	public String getNombre() {
		return nombre;
	}

	public void setEmpleadoAdicional(double empleadoAdicional) {
		this.empleadoAdicional = empleadoAdicional;
	}

	public void setEmpleadoBasica(double empleadoBasica) {
		this.empleadoBasica = empleadoBasica;
	}

    public void setEmpleadoComplementaria(double empleadoComplementaria) {
		this.empleadoComplementaria = empleadoComplementaria;
	}

	public void setRFC(String rfc) {
		this.rfc = rfc;
	}

	public void setEmpresaBasica(double empresaBasica) {
		this.empresaBasica = empresaBasica;
	}

	public void setStatus(int status) {
		this.status = status;
	}

	public void setEmpresaAdicional(double empresaAdicional) {
		this.empresaAdicional = empresaAdicional;
	}

	public void setClave(String clave) {
		this.clave = clave;
	}

	public void setFechaAlta(String fechaAlta) {
		this.fechaAlta = fechaAlta;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setSalarioBruto(double salarioBruto) {
		this.salarioBruto = salarioBruto;
	}

	public void setSalarioNeto(double salarioNeto) {
		this.salarioNeto = salarioNeto;
	}

	public double getEmpleadoAdicional() {
		return empleadoAdicional;
	}

	public double getSalarioBruto() {
		return salarioBruto;
	}

	public double getSalarioNeto() {
		return salarioNeto;
	}

	public DatAportacionPP() {
	}
}
