package sis.obj;

public class ObjParametroCuenta implements java.io.Serializable{

	private int idCuenta;
	private int idTipoParametroCuenta;
	private int idParticipante;
	private String valor;

	public ObjParametroCuenta() {
		super();
	}

	public void setIdCuenta(int idCuenta)
	{
		this.idCuenta = idCuenta;
	}

	public void setIdTipoParametroCuenta(int idTipoParametroCuenta)
	{
		this.idTipoParametroCuenta = idTipoParametroCuenta;
	}

	public void setValor(String valor)
	{
		this.valor = valor;
	}

	public void setIdParticipante(int idParticipante)
	{
		this.idParticipante = idParticipante;
	}

	public int getIdCuenta()
	{
		return idCuenta;
	}

	public int getIdTipoParametroCuenta()
	{
		return idTipoParametroCuenta;
	}

	public String getValor()
	{
		return valor;
	}

	public int getIdParticipante()
	{
		return idParticipante;
	}
}