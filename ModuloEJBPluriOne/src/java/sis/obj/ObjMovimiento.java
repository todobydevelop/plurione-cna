package sis.obj;

public class ObjMovimiento implements java.io.Serializable {
	public ObjMovimiento() {
	}

	private long fecha;
	private int idCuenta;
	private int tipo;
	private double monto;
	private double saldo;
	private String signo;
        private String descripcion;
        private long fechaAplicacion;

	public void setFecha(long fecha){
		this.fecha = fecha;
	}

	public void setIdCuenta(int idCuenta){
		this.idCuenta = idCuenta;
	}

	public void setTipo(int tipo){
		this.tipo = tipo;
	}

	public void setMonto(double monto){
		this.monto = monto;
	}

	public void setSaldo(double saldo){
		this.saldo = saldo;
	}

	public void setSigno(String signo) {
		this.signo = signo;
	}


	public long getFecha(){
		return fecha;
	}

	public int getIdCuenta(){
		return idCuenta;
	}

	public int getTipo(){
		return tipo;
	}

	public double getMonto(){
		return monto;
	}

	public double getSaldo(){
		return saldo;
	}

	public String getSigno() {
		return signo;
	}

    public String getDescripcion()
    {
        return descripcion;
    }

    public void setDescripcion(String descripcion)
    {
        this.descripcion = descripcion;
    }

    /**
     * @return the fechaAplicacion
     */
    public long getFechaAplicacion() {
        return fechaAplicacion;
    }

    /**
     * @param fechaAplicacion the fechaAplicacion to set
     */
    public void setFechaAplicacion(long fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }

        
}
