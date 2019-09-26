package sis.obj;

public class ObjCamposPrevios implements java.io.Serializable {
    public ObjCamposPrevios() {
    }

    public String getFecha() {
        return fecha;
    }

    public String getId() {
        return id;
    }

    public String getMonto() {
        return monto;
    }

    public String getTipoMovimiento() {
        return tipoMovimiento;
    }

	public String getFormaPago() {
		return formaPago;
	}

	public String getNumeroPagos() {
		return numeroPagos;
	}

	public String getTasa() {
		return tasa;
	}

	public void setFecha(String fecha) {
        this.fecha = fecha;
    }

    public void setId(String id) {
        this.id = id;
    }

    public void setMonto(String monto) {
        this.monto = monto;
    }

    public void setTipoMovimiento(String tipoMovimiento) {
        this.tipoMovimiento = tipoMovimiento;
    }

	public void setTasa(String tasa) {
		this.tasa = tasa;
	}

	public void setNumeroPagos(String numeroPagos) {
		this.numeroPagos = numeroPagos;
	}

	public void setFormaPago(String formaPago) {
		this.formaPago = formaPago;
	}

	String tipoMovimiento;
    String id;
    String fecha;
    String monto;
	String tasa;
	String formaPago;
	String numeroPagos;
}
