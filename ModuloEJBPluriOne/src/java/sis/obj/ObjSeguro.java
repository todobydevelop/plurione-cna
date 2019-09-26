package sis.obj;

public class ObjSeguro implements java.io.Serializable
{
	String mecanica;
	String formaPago;
	double monto;
	String numeroPoliza;
	String numeroPolizaAnt;
	String aseguradora;
	int idCuenta;
	private int idParticipante;
	String numeroDeCuenta;
	long inicioVigencia;
	long finVigemcia;

	public ObjSeguro()
	{
		super();
	}

	public void setMecanica(String mecanica)
	{
		this.mecanica = mecanica;
	}

	public String getMecanica()
	{
		return mecanica;
	}

	public void setFormaPago(String formaPago)
	{
		this.formaPago = formaPago;
	}

	public String getFormaPago()
	{
		return formaPago;
	}

	public void setMonto(double monto)
	{
		this.monto = monto;
	}

	public double getMonto()
	{
		return monto;
	}

	public void setNumeroPoliza(String numeroPoliza)
	{
		this.numeroPoliza = numeroPoliza;
	}

	public String getNumeroPoliza()
	{
		return numeroPoliza;
	}

	public void setAseguradora(String aseguradora)
	{
		this.aseguradora = aseguradora;
	}

	public String getAseguradora()
	{
		return aseguradora;
	}

	public void setIdCuenta(int idCuenta)
	{
		this.idCuenta = idCuenta;
	}

	public void setIdParticipante(int idParticipante)
	{
		this.idParticipante = idParticipante;
	}

	public int getIdCuenta()
	{
		return idCuenta;
	}

	public int getIdParticipante()
	{
		return idParticipante;
	}

	public String toString()
	{
		return "[mecanica=" + mecanica + ", formaPago="+formaPago+", monto="+monto+", numeroPoliza="+numeroPoliza+", aseguradora="+aseguradora+"]";
	}

	public void setNumeroDeCuenta(String numeroDeCuenta)
		{
			this.numeroDeCuenta = numeroDeCuenta;
	}

	public void setFinVigemcia(long finVigemcia) {
		this.finVigemcia = finVigemcia;
	}

	public void setInicioVigencia(long inicioVigencia) {
		this.inicioVigencia = inicioVigencia;
	}

	public void setNumeroPolizaAnt(String numeroPolizaAnt) {
		this.numeroPolizaAnt = numeroPolizaAnt;
	}

	public String getNumeroDeCuenta()
		{
			return numeroDeCuenta;
	}

	public long getFinVigemcia() {
		return finVigemcia;
	}

	public long getInicioVigencia() {
		return inicioVigencia;
	}

	public String getNumeroPolizaAnt() {
		return numeroPolizaAnt;
	}
}
