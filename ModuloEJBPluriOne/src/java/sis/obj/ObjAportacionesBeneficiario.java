package sis.obj;

public class ObjAportacionesBeneficiario implements java.io.Serializable{
	public ObjAportacionesBeneficiario() {
	}
	public String nombre;
	public String descripcion;
	public double patrimonial;
	public double ordinaria;
	public double universitaria;
	public double extraordinaria;
        
        private int idCuenta;
	private int idParticipante;

    public String getDescripcion()
    {
        return descripcion;
    }

    public void setDescripcion(String descripcion)
    {
        this.descripcion = descripcion;
    }

    public double getExtraordinaria()
    {
        return extraordinaria;
    }

    public void setExtraordinaria(double extraordinaria)
    {
        this.extraordinaria = extraordinaria;
    }

    public String getNombre()
    {
        return nombre;
    }

    public void setNombre(String nombre)
    {
        this.nombre = nombre;
    }

    public double getOrdinaria()
    {
        return ordinaria;
    }

    public void setOrdinaria(double ordinaria)
    {
        this.ordinaria = ordinaria;
    }

    public double getPatrimonial()
    {
        return patrimonial;
    }

    public void setPatrimonial(double patrimonial)
    {
        this.patrimonial = patrimonial;
    }

    public double getUniversitaria()
    {
        return universitaria;
    }

    public void setUniversitaria(double universitaria)
    {
        this.universitaria = universitaria;
    }

    public int getIdCuenta()
    {
        return idCuenta;
    }

    public void setIdCuenta(int idCuenta)
    {
        this.idCuenta = idCuenta;
    }

    public int getIdParticipante()
    {
        return idParticipante;
    }

    public void setIdParticipante(int idParticipante)
    {
        this.idParticipante = idParticipante;
    }
     
    
        
}
