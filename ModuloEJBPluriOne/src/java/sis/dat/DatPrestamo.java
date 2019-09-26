package sis.dat;

public class DatPrestamo implements java.io.Serializable {
	String idParticipante;
	String fecha;
	String numeroPagos;
	String formaPago;
	String tasa;
	double monto;
        private String idDescripcion;

	public String getIdParticipante() {
		return idParticipante;
	}

	public String getFecha() {
		return fecha;
	}

	public String getNumeroPagos() {
		return numeroPagos;
	}

	public String getFormaPago() {
		return formaPago;
	}

	public double getMonto() {
		return monto;
	}

	public String getTasa() {
		return tasa;
	}

	public void setIdParticipante(String idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setFecha(String fecha) {
		this.fecha = fecha;
	}

	public void setNumeroPagos(String numeroPagos) {
		this.numeroPagos = numeroPagos;
	}

	public void setFormaPago(String formaPago) {
		this.formaPago = formaPago;
	}

	public void setMonto(double monto) {
		this.monto = monto;
	}

	public void setTasa(String tasa) {
		this.tasa = tasa;
	}


	public DatPrestamo() {
	}

    /**
     * @return the idDescripcion
     */
    public String getIdDescripcion() {
        return idDescripcion;
    }

    /**
     * @param idDescripcion the tipo to set
     */
    public void setIdDescripcion(String idDescripcion) {
        this.idDescripcion = idDescripcion;
    }
}
