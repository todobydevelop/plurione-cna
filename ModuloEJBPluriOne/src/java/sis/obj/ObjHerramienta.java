package sis.obj;

public class ObjHerramienta implements java.io.Serializable{
	private int idHerramienta;
	private String nombre;
	private int idSeccion;

	public ObjHerramienta(){}

	//metodos set
	public void setIdHerramienta(int idHerramienta){
		this.idHerramienta = idHerramienta;
	}

	public void setNombre(String nombre){
		this.nombre = nombre;
	}

	public void setIdSeccion(int idSeccion){
		this.idSeccion = idSeccion;
	}

	//metodos get
	public int getIdHerramienta(){
		return idHerramienta;
	}

	public String getNombre(){
		return nombre;
	}

	public int getIdSeccion(){
		return idSeccion;
	}
}
