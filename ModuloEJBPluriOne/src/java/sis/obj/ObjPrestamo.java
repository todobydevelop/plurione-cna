package sis.obj;

public class ObjPrestamo implements java.io.Serializable{
	public ObjPrestamo() {
	}

	private int idCuenta;
        private int idPrestamo;
	private long fecha;
        private long fechaSolicitud;
        private long fechaAplicacion;
	private String direccionCorreo;
	private String telefono;
	private double monto;
	private double tasa;
	private double comision;
	private String numeroDePagos;
	private String formaDeposito;
	private int estatus;
	private int tipo;
        private int folio;
        private int tipoNomina;
        private int idDescripcion = 0;
    private String motivo;

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setDireccionCorreo(String direccionCorreo) {
		this.direccionCorreo = direccionCorreo;
	}

	public void setTelefono(String telefono) {
		this.telefono = telefono;
	}

	public void setMonto(double monto) {
		this.monto = monto;
	}

	public void setTasa(double tasa) {
		this.tasa = tasa;
	}

	public void setComision(double comision) {
		this.comision = comision;
	}

	public void setNumeroDePagos(String numeroDePagos) {
		this.numeroDePagos = numeroDePagos;
	}

	public void setFormaDeposito(String formaDeposito) {
		this.formaDeposito = formaDeposito;
	}

	public void setEstatus(int estatus) {
		this.estatus = estatus;
	}

	public void setTipo(int tipo) {
		this.tipo = tipo;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

	public long getFecha() {
		return fecha;
	}

	public String getDireccionCorreo()  {
	return direccionCorreo;
	}

	public String getTelefono() {
		return telefono;
	}

	public double getMonto() {
		return monto;
	}

	public double getTasa() {
		return tasa;
	}

	public double getComision() {
		return comision;
	}

	public String getNumeroDePagos() {
		return numeroDePagos;
	}

	public String getFormaDeposito() {
		return formaDeposito;
	}

	public int getEstatus() {
		return estatus;
	}

	public int getTipo() {
		return tipo;
	}

	public int getIdCuenta() {
		return idCuenta;
	}

    /**
     * @return the folio
     */
    public int getFolio() {
        return folio;
    }

    /**
     * @param folio the folio to set
     */
    public void setFolio(int folio) {
        this.folio = folio;
    }

    /**
     * @return the tipoNomina
     */
    public int getTipoNomina() {
        return tipoNomina;
    }

    /**
     * @param tipoNomina the tipoNomina to set
     */
    public void setTipoNomina(int tipoNomina) {
        this.tipoNomina = tipoNomina;
    }

    /**
     * @return the fechaSolicitud
     */
    public long getFechaSolicitud() {
        return fechaSolicitud;
    }
    
    /**
     * @return the fechaAplicacion
     */
    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    /**
     * @param fechaSolicitud the fechaSolicitud to set
     */
    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }
    
    /**
     * @param fechaSolicitud the fechaSolicitud to set
     */
    public void setFechaSolicitud(long fechaSolicitud) {
        this.fechaSolicitud = fechaSolicitud;
    }

    /**
     * @return the idPrestamo
     */
    public int getIdPrestamo() {
        return idPrestamo;
    }

    /**
     * @param idPrestamo the idPrestamo to set
     */
    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    /**
     * @return the idDescripcion
     */
    public int getIdDescripcion() {
        return idDescripcion;
    }

    /**
     * @param idDescripcion the idDescripcion to set
     */
    public void setIdDescripcion(int idDescripcion) {
        this.idDescripcion = idDescripcion;
    }

    public String getMotivo() {
        return motivo;
    }

    public void setMotivo(String motivo) {
        this.motivo = motivo;
    }
}
