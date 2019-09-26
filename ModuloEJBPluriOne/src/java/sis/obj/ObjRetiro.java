package sis.obj;

public class ObjRetiro implements java.io.Serializable {
    public ObjRetiro() {
    }

    private int idRetiro;
    private int idGrupo;
    private String claveParticipante;
    private long fecha;
    private double montoE;
    private double montoP;
    private double montoPVol;
    private double montoPExc;
    private double montoExtraordinaria;

    private double montoIntEmpresa;
    private double montoIntEmpleado;
    private double montoIntEmpleadoVol;
    private double montoIntPagoExcedido;
    private double montoIntRecXPres;
    private double montoIntRecXLiq;
    private double montoPremioAlAhorro;
    private int idCuenta;
    private double monto;
    private String concepto;
    private int estatus;
    private int tipo;

    public int getIdCuenta()
    {
        return idCuenta;
    }

    public void setIdCuenta(int idCuenta)
    {
        this.idCuenta = idCuenta;
    }

    public double getMonto()
    {
        return monto;
    }

    public void setMonto(double monto)
    {
        this.monto = monto;
    }

    public String getConcepto()
    {
        return concepto;
    }

    public void setConcepto(String concepto)
    {
        this.concepto = concepto;
    }

    public int getEstatus()
    {
        return estatus;
    }

    public void setEstatus(int estatus)
    {
        this.estatus = estatus;
    }

    public int getTipo()
    {
        return tipo;
    }

    public void setTipo(int tipo)
    {
        this.tipo = tipo;
    }
        
	public void setIdRetiro(int idRetiro) {
		this.idRetiro = idRetiro;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setClaveParticipante(String claveParticipante) {
		this.claveParticipante = claveParticipante;
	}

	public void setFecha(long fecha) {
		this.fecha = fecha;
	}

	public void setMontoE(double montoE) {
		this.montoE = montoE;
	}

	public void setMontoP(double montoP) {
		this.montoP = montoP;
	}

	public void setMontoPVol(double montoPVol) {
		this.montoPVol = montoPVol;
	}

	public void setMontoPExc(double montoPExc) {
		this.montoPExc = montoPExc;
	}

	public void setMontoExtraordinaria(double montoExtraordinaria) {
		this.montoExtraordinaria = montoExtraordinaria;
	}

	public int getIdRetiro() {
			return idRetiro;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public String getClaveParticipante() {
		return claveParticipante;
	}

	public long getFecha() {
		return fecha;
	}

	public double getMontoE() {
		return montoE;
	}

	public double getMontoP() {
		return montoP;
	}

	public double getMontoPVol() {
		return montoPVol;
	}

	public double getMontoPExc() {
		return montoPExc;
	}

	public double getMontoExtraordinaria() {
		return montoExtraordinaria;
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
