package sis.obj;


public class ObjValidaPrestamo implements java.io.Serializable {
	public ObjValidaPrestamo() {
	}

	public String getComision() {
		return comision;
	}

	public String getFormaDeposito() {
		return formaDeposito;
	}

	public String getIdParticipante() {
		return idParticipante;
	}

	public String getMensaje() {
		return mensaje;
	}

	public String getMonto() {
		return monto;
	}

	public String getMontoMaximo() {
		return montoMaximo;
	}

	public String getNumeroDePagos() {
		return numeroDePagos;
	}

	public String getTasa() {
		return tasa;
	}

	public String getNombre() {
		return Nombre;
	}

	public void setTasa(String tasa) {
		this.tasa = tasa;
	}

	public void setNumeroDePagos(String numeroDePagos) {
		this.numeroDePagos = numeroDePagos;
	}

	public void setMontoMaximo(String montoMaximo) {
		this.montoMaximo = montoMaximo;
	}

	public void setMonto(String monto) {
		this.monto = monto;
	}

	public void setMensaje(String mensaje) {
		this.mensaje = mensaje;
	}

	public void setIdParticipante(String idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setFormaDeposito(String formaDeposito) {
		this.formaDeposito = formaDeposito;
	}

	public void setComision(String comision) {
		this.comision = comision;
	}

	public void setNombre(String Nombre) {
		this.Nombre = Nombre;
	}

	private String Nombre;
	private String idParticipante;
        private String idCuenta;
	private String monto;
	private String montoMaximo;
	private String tasa;
	private String comision;
	private String numeroDePagos;
	private String formaDeposito;
	private String mensaje;

    /**
     * @return the idCuenta
     */
    public String getIdCuenta() {
        return idCuenta;
    }

    /**
     * @param idCuenta the idCuenta to set
     */
    public void setIdCuenta(String idCuenta) {
        this.idCuenta = idCuenta;
    }

}
