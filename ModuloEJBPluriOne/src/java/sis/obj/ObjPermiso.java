package sis.obj;

public class ObjPermiso implements java.io.Serializable{
	private int idAdministrador;
	private int idHerramienta;
	private int tipo;
	private ObjHerramienta objHerramienta;

	public ObjPermiso(){}

	//metodos set
	public void setIdAdministrador(int idAdministrador){
		this.idAdministrador = idAdministrador;
	}

	public void setIdHerramienta(int idHerramienta){
		this.idHerramienta = idHerramienta;
	}

	public void setTipo(int tipo){
		this.tipo = tipo;
	}

	public void setObjHerramienta(ObjHerramienta objHerramienta){
		this.objHerramienta = objHerramienta;
	}

	//metodos get
	public int getIdAdministrador(){
		return idAdministrador;
	}

	public int getIdHerramienta(){
		return idHerramienta;
	}

	public int getTipo(){
		return tipo;
	}

	public ObjHerramienta getObjHerramienta(){
		return objHerramienta;
	}
}
