package sis.dat;

public class DatPrepago implements java.io.Serializable {
	String idParticipante;
	String fecha;
	double montoCapital;
	double montoIntereses;
        int idReferencia;
        private String fechaNueva; //Solo para los Intereses Retroactivos

	public String getIdParticipante() {
		return idParticipante;
	}

        public int getIdReferencia() {
		return idReferencia;
	}

	public String getFecha() {
		return fecha;
	}

	public double getMontoCapital() {
		return montoCapital;
	}

	public double getMontoIntereses() {
		return montoIntereses;
	}

	public void setIdParticipante(String idParticipante) {
		this.idParticipante = idParticipante;
	}

        public void setIdReferencia(int idReferencia) {
		this.idReferencia = idReferencia;
	}

	public void setFecha(String fecha) {
		this.fecha = fecha;
	}

	public void setMontoCapital(double montoCapital) {
		this.montoCapital = montoCapital;
	}

	public void setMontoIntereses(double montoIntereses) {
		this.montoIntereses = montoIntereses;
	}

	public DatPrepago() {
	}

    /**
     * @return the fechaNueva
     */
    public String getFechaNueva() {
        return fechaNueva;
    }

    /**
     * @param fechaNueva the fechaNueva to set
     */
    public void setFechaNueva(String fechaNueva) {
        this.fechaNueva = fechaNueva;
    }
}
