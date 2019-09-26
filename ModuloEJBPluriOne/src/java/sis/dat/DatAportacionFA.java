package sis.dat;

import java.util.Vector;

public class DatAportacionFA implements java.io.Serializable {
	String clave;
	String nombre;
	String rfc;
	String curp;
	String sueldo;
	String fechaAlta;
        String fechaNacimiento;
	String numeroDeCuenta;
	String claveSpei;
 String banco;
	double empresa;
	double empleado;
	double adicional;
	double inicial;
	double salarioBruto;
	double salarioNeto;
	double prepago; //Selene 09-05-07
        private double extraordinaria;

	String tipo;
	Vector vecSeguroBeneficiario = new Vector();

    public String getBanco() {
        return banco;
    }

    public void setBanco(String banco) {
        this.banco = banco;
    }

        
        
	public double getEmpresa() {
		return empresa;
	}

	public String getRFC() {
		return rfc;
	}

	public double getEmpleado() {
		return empleado;
	}

	public double getAdicional() {
		return adicional;
	}

	public String getClave() {
		return clave;
	}

	public String getFechaAlta() {
		return fechaAlta;
	}

	public String getNumeroDeCuenta() {
		return numeroDeCuenta;
	}

	public Vector getVecSeguroBeneficiario() {
		return vecSeguroBeneficiario;
	}


	public String getNombre() {
		return nombre;
	}

	public double getSalarioBruto() {
		return salarioBruto;
	}

	public double getSalarioNeto() {
		return salarioNeto;
	}

	public double getInicial() {
		return inicial;
	}

	public String getTipo() {
		return tipo;
	}

	public String getCurp() {
		return curp;
	}

	public String getSueldo() {
		return sueldo;
	}

	public String getRfc() {
		return rfc;
	}

	//Selene 09-05-07
	public double getPrepago(){
		return prepago;
	}

	public String getClaveSpei() {
		return claveSpei;
	}

	public void setEmpresa(double empresa) {
		this.empresa = empresa;
	}

	public void setEmpleado(double empleado) {
		this.empleado = empleado;
	}


	public void setRFC(String rfc) {
		this.rfc = rfc;
	}

	public void setAdicional(double adicional) {
		this.adicional = adicional;
	}

	public void setClave(String clave) {
		this.clave = clave;
	}

	public void setFechaAlta(String fechaAlta) {
		this.fechaAlta = fechaAlta;
	}

	public void setNumeroDeCuenta(String numeroDeCuenta) {
		this.numeroDeCuenta = numeroDeCuenta;
	}

	public void setVecSeguroBeneficiario(Vector vecSeguroBeneficiario) {
		this.vecSeguroBeneficiario = vecSeguroBeneficiario;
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

	public void setInicial(double inicial) {
		this.inicial = inicial;
	}

	public void setTipo(String tipo) {
		this.tipo = tipo;
	}

	public void setCurp(String curp) {
		this.curp = curp;
	}

	public void setSueldo(String sueldo) {
		this.sueldo = sueldo;
	}

	public void setRfc(String rfc) {
		this.rfc = rfc;
	}

	//Selene 09-05-07
	public void setPrepago(double prepago){
		this.prepago = prepago;
	}

	public void setClaveSpei(String claveSpei) {
		this.claveSpei = claveSpei;
	}

	public DatAportacionFA() {
	}

    /**
     * @return the fechaNacimiento
     */
    public String getFechaNacimiento() {
        return fechaNacimiento;
    }

    /**
     * @param fechaNacimiento the fechaNacimiento to set
     */
    public void setFechaNacimiento(String fechaNacimiento) {
        this.fechaNacimiento = fechaNacimiento;
    }

    /**
     * @return the extraordinaria
     */
    public double getExtraordinaria() {
        return extraordinaria;
    }

    /**
     * @param extraordinaria the extraordinaria to set
     */
    public void setExtraordinaria(double extraordinaria) {
        this.extraordinaria = extraordinaria;
    }
}
