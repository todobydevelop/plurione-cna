package sis.obj;

public class ObjDigitoVerificador  implements java.io.Serializable
{

	private int idCuenta;
	private String digito;
	private int idParticipante;

	public ObjDigitoVerificador()
	{

	}

	public int getidCuenta()
	{
		return idCuenta;
	}

	public String getDigito()
	{
		return digito;
	}

	public int getIdParticipante()
	{
		return idParticipante;
	}

	public void setIdCuenta(int idCuenta)
	{
		this.idCuenta = idCuenta;
	}

	public void setDigito(String digito)
	{
		this.digito = digito;
	}

	public void setIdParticipante(int idParticipante)
	{
		this.idParticipante = idParticipante;
	}
}
