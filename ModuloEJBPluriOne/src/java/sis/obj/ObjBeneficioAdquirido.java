package sis.obj;

public class ObjBeneficioAdquirido implements java.io.Serializable
{
	/**
     * Indica el grupo al que pertenecerá el beneficio adquirido
     */
    private int idGrupo;
    /**
     * Es el inicio del rango de antigüedad al que se aplica este beneficio.
     */
	private int inicio;
    /**
     * Es el inicio del rango de antigüedad al que se aplica este beneficio.
     */
	private int fin;
    /**
     * Indica el movimiento al que hace referencia este beneficio
     */
	private int tipoMovimiento;
    /**
     * es el porcentaje del tipo de movimiento que se le dará al liquidarse.
     */
	private double porcentajeMonto;
    /**
     * es el porcentaje del tipo de movimiento que se le dará al liquidarse.
     */
	private double porcentajeIntereses;


	public ObjBeneficioAdquirido()
	{
		super();
	}

    /**
     * @return the idGrupo
     */
    public int getIdGrupo() {
        return idGrupo;
    }

    /**
     * @param idGrupo the idGrupo to set
     */
    public void setIdGrupo(int idGrupo) {
        this.idGrupo = idGrupo;
    }

    /**
     * @return the inicio
     */
    public int getInicio() {
        return inicio;
    }

    /**
     * @param inicio the inicio to set
     */
    public void setInicio(int inicio) {
        this.inicio = inicio;
    }

    /**
     * @return the fin
     */
    public int getFin() {
        return fin;
    }

    /**
     * @param fin the fin to set
     */
    public void setFin(int fin) {
        this.fin = fin;
    }

    /**
     * @return the tipoMovimiento
     */
    public int getTipoMovimiento() {
        return tipoMovimiento;
    }

    /**
     * @param tipoMovimiento the tipoMovimiento to set
     */
    public void setTipoMovimiento(int tipoMovimiento) {
        this.tipoMovimiento = tipoMovimiento;
    }

    /**
     * @return the porcentajeMonto
     */
    public double getPorcentajeMonto() {
        return porcentajeMonto;
    }

    /**
     * @param porcentajeMonto the porcentajeMonto to set
     */
    public void setPorcentajeMonto(double porcentajeMonto) {
        this.porcentajeMonto = porcentajeMonto;
    }

    /**
     * @return the porcentajeIntereses
     */
    public double getPorcentajeIntereses() {
        return porcentajeIntereses;
    }

    /**
     * @param porcentajeIntereses the porcentajeIntereses to set
     */
    public void setPorcentajeIntereses(double porcentajeIntereses) {
        this.porcentajeIntereses = porcentajeIntereses;
    }
}
