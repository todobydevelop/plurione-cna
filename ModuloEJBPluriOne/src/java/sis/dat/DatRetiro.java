package sis.dat;

public class DatRetiro implements java.io.Serializable {
	String idParticipante;
	String fecha;
	double montoEmpresa;
	double montoParticipante;
	double montoParticipanteVoluntaria;
	double montoPagoExcedido;
	double montoExtraordinaria;
        
        private double montoIntEmpresa;
        private double montoIntEmpleado;
        private double montoIntEmpleadoVol;
        private double montoIntPagoExcedido;
        private double montoIntRecXPres;
        private double montoIntRecXLiq;
        private double montoPremioAlAhorro;

	public String getIdParticipante() {
		return idParticipante;
	}

	public String getFecha() {
		return fecha;
	}

	public double getMontoEmpresa() {
		return montoEmpresa;
	}

	public double getMontoParticipante() {
		return montoParticipante;
	}

	public double getMontoParticipanteVoluntaria() {
		return montoParticipanteVoluntaria;
	}

	public double getMontoPagoExcedido() {
		return montoPagoExcedido;
	}

	public double getMontoExtraordinaria() {
		return montoExtraordinaria;
	}

	public void setIdParticipante(String idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setFecha(String fecha) {
		this.fecha = fecha;
	}

	public void setMontoEmpresa(double montoEmpresa) {
		this.montoEmpresa = montoEmpresa;
	}

	public void setMontoParticipante(double montoParticipante) {
		this.montoParticipante = montoParticipante;
	}

	public void setMontoParticipanteVoluntaria(double montoParticipanteVoluntaria) {
		this.montoParticipanteVoluntaria = montoParticipanteVoluntaria;
	}

	public void setMontoPagoExcedido(double montoPagoExcedido) {
		this.montoPagoExcedido = montoPagoExcedido;
	}

	public void setMontoExtraordinaria(double montoExtraordinaria) {
		this.montoExtraordinaria = montoExtraordinaria;
	}

	public DatRetiro() {
	}

    /**
     * @return the montoIntEmpresa
     */
    public double getMontoIntEmpresa() {
        return montoIntEmpresa;
    }

    /**
     * @param montoIntEmpresa the montoIntEmpresa to set
     */
    public void setMontoIntEmpresa(double montoIntEmpresa) {
        this.montoIntEmpresa = montoIntEmpresa;
    }

    /**
     * @return the montoIntEmpleado
     */
    public double getMontoIntEmpleado() {
        return montoIntEmpleado;
    }

    /**
     * @param montoIntEmpleado the montoIntEmpleado to set
     */
    public void setMontoIntEmpleado(double montoIntEmpleado) {
        this.montoIntEmpleado = montoIntEmpleado;
    }

    /**
     * @return the montoIntEmpleadoVol
     */
    public double getMontoIntEmpleadoVol() {
        return montoIntEmpleadoVol;
    }

    /**
     * @param montoIntEmpleadoVol the montoIntEmpleadoVol to set
     */
    public void setMontoIntEmpleadoVol(double montoIntEmpleadoVol) {
        this.montoIntEmpleadoVol = montoIntEmpleadoVol;
    }

    /**
     * @return the montoIntPagoExcedido
     */
    public double getMontoIntPagoExcedido() {
        return montoIntPagoExcedido;
    }

    /**
     * @param montoIntPagoExcedido the montoIntPagoExcedido to set
     */
    public void setMontoIntPagoExcedido(double montoIntPagoExcedido) {
        this.montoIntPagoExcedido = montoIntPagoExcedido;
    }

    /**
     * @return the montoIntRecXPres
     */
    public double getMontoIntRecXPres() {
        return montoIntRecXPres;
    }

    /**
     * @param montoIntRecXPres the montoIntRecXPres to set
     */
    public void setMontoIntRecXPres(double montoIntRecXPres) {
        this.montoIntRecXPres = montoIntRecXPres;
    }

    /**
     * @return the montoIntRecXLiq
     */
    public double getMontoIntRecXLiq() {
        return montoIntRecXLiq;
    }

    /**
     * @param montoIntRecXLiq the montoIntRecXLiq to set
     */
    public void setMontoIntRecXLiq(double montoIntRecXLiq) {
        this.montoIntRecXLiq = montoIntRecXLiq;
    }

    /**
     * @return the montoPremioAlAhorro
     */
    public double getMontoPremioAlAhorro() {
        return montoPremioAlAhorro;
    }

    /**
     * @param montoPremioAlAhorro the montoPremioAlAhorro to set
     */
    public void setMontoPremioAlAhorro(double montoPremioAlAhorro) {
        this.montoPremioAlAhorro = montoPremioAlAhorro;
    }
	}
