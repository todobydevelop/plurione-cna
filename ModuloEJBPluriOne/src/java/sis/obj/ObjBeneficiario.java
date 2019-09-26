package sis.obj;

public class ObjBeneficiario implements java.io.Serializable
{
	private int idBeneficiario;
	private int idCuenta;
	private int idParticipante;
	private String descripcion;
	private String nombre;
	private double porcentaje;
	private int edad;
	private String objetivo;
        private long fechaNacimiento;
        private long fechaAlta;

	public ObjBeneficiario()
	{
		super();
	}

    public long getFechaAlta()
    {
        return fechaAlta;
    }

    public void setFechaAlta(long fechaAlta)
    {
        this.fechaAlta = fechaAlta;
    }

    public long getFechaNacimiento()
    {
        return fechaNacimiento;
    }

    public void setFechaNacimiento(long fechaNacimiento)
    {
        this.fechaNacimiento = fechaNacimiento;
    }

	public void setNombre(String nombre)
	{
		this.nombre = nombre;
	}

	public void setIdBeneficiario(int idBeneficiario)
	{
		this.idBeneficiario = idBeneficiario;
	}

	public void setIdCuenta(int idCuenta)
	{
		this.idCuenta = idCuenta;
	}

	public void setIdParticipante(int idParticipante)
	{
		this.idParticipante = idParticipante;
	}

	public void setPorcentaje(double porcentaje)
	{
		this.porcentaje = porcentaje;
	}

	public void setDescripcion(String descripcion)
	{
		this.descripcion = descripcion;
	}

	public void setEdad(int edad) {
		this.edad = edad;
	}

	public void setObjetivo(String objetivo) {
		this.objetivo = objetivo;
	}

	public String getNombre()
	{
		return nombre;
	}

	public int getIdBeneficiario()
	{
		return idBeneficiario;
	}

	public int getIdCuenta()
	{
		return idCuenta;
	}

	public int getIdParticipante()
	{
		return idParticipante;
	}


	public double getPorcentaje()
	{
		return porcentaje;
	}

	public String getDescripcion()
	{
		return descripcion;
	}

	public int getEdad() {
		return edad;
	}

	public String getObjetivo() {
		return objetivo;
	}

	public String toString()
	{
		return "[idBeneficiario=" + idBeneficiario + ", idCuenta=" + idCuenta + ", descripcion=" + descripcion + ", porcentaje=" + porcentaje + "]";
	}
}
