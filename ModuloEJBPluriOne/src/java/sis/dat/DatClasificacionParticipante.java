package sis.dat;

public class DatClasificacionParticipante implements java.io.Serializable  {
	String region;
	String sucursal;
	int tipoNomina;
	int tipoContrato;
	int tipoParticipante;
	int tipoPuesto;
	int idParticipante;

//getters
	public String getRegion() {
		return region;
	}

	public String getSucursal() {
		return sucursal;
	}

	public int getTipoNomina() {
		return tipoNomina;
	}

	public int getTipoContrato() {
		return tipoContrato;
	}

	public int getTipoParticipante() {
		return tipoParticipante;
	}

	public int getTipoPuesto() {
		return tipoPuesto;
	}

	public int getIdParticipante() {
		return idParticipante;
	}

	//setters
	public void setRegion(String region) {
		this.region = region;
	}

	public void setSucursal(String sucursal) {
		this.sucursal = sucursal;
	}

	public void setTipoNomina(int tipoNomina) {
		this.tipoNomina = tipoNomina;
	}

	public void setTipoContrato(int tipoContrato) {
		this.tipoContrato = tipoContrato;
	}

	public void setTipoParticipante(int tipoParticipante) {
		this.tipoParticipante = tipoParticipante;
	}

	public void setTipoPuesto(int tipoPuesto) {
		this.tipoPuesto = tipoPuesto;
	}

	public void setIdParticipante(int idParticipante) {
		this.idParticipante = idParticipante;
	}

	public DatClasificacionParticipante() {
	}
}
