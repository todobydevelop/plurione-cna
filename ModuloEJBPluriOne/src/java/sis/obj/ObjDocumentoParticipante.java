package sis.obj;

public class ObjDocumentoParticipante implements java.io.Serializable
{

	private int idDocumento;
	private int idCuenta;
	private int idParticipante;
	private String descripcion;
	private boolean entregado;

	public ObjDocumentoParticipante()
	{
		super();
	}

	public void setIdDocumento(int idDocumento)
	{
		this.idDocumento = idDocumento;
	}

	public void setIdCuenta(int idCuenta)
	{
		this.idCuenta = idCuenta;
	}

	public void setDescripcion(String descripcion)
	{
		this.descripcion = descripcion;
	}

	public void setEntregado (int entregado)
	{
		this.entregado = entregado==0?false:true;
	}

	public void setEntregado(boolean entregado)
	{
		this.entregado = entregado;
	}

	public void setIdParticipante(int idParticipante) {
		this.idParticipante = idParticipante;
	}

	public int getIdDocumento()
	{
		return idDocumento;
	}

	public int getIdCuenta()
	{
		return idCuenta;
	}

	public String getDescripcion()
	{
		return descripcion;
	}

	public boolean getEntregado()
	{
		return entregado;
	}

	public int getIdParticipante() {
		return idParticipante;
	}

	public String toString()
	{
		return "[idDocumento="+idDocumento+", idCuenta="+idCuenta+", descripcion="+descripcion+", entregado="+entregado+"]";
	}
}
