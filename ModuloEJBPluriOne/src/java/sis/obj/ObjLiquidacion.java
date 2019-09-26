package sis.obj;

public class ObjLiquidacion implements java.io.Serializable {
    private String tipo;
    private int idGrupo;
    private String claveParticipante;
    private long fecha;
    private double monto;
	private int tipoLiquidacion;
	private String cobrarComision;

	public ObjLiquidacion() {
	}

	public String getClaveParticipante() {
		return claveParticipante;
	}

	public long getFecha() {
		return fecha;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public double getMonto() {
		return monto;
	}

	public String getTipo() {
		return tipo;
	}

	public int getTipoLiquidacion() {
		return tipoLiquidacion;
	}

	public String getCobrarComision() {
		return cobrarComision;
	}

	public void setMonto(double monto) {
		this.monto = monto;
	}


	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setClaveParticipante(String claveParticipante) {
		this.claveParticipante = claveParticipante;
	}

	public void setTipo(String tipo) {
		this.tipo = tipo;
	}

	public void setTipoLiquidacion(int tipoLiquidacion) {
		this.tipoLiquidacion = tipoLiquidacion;
	}

	public void setCobrarComision(String cobrarComision) {
		this.cobrarComision = cobrarComision;
	}

}
