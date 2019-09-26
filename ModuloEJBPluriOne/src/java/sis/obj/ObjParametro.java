package sis.obj;

public class ObjParametro implements java.io.Serializable {
	int idGrupo;
	int tipo;
	String valor;

	public int getTipo() {
		return tipo;
	}

	public String getValor() {
		return valor;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setTipo(int tipo) {
		this.tipo = tipo;
	}

	public void setValor(String valor) {
		this.valor = valor;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public ObjParametro() {}

	public String toString()
	{
		return "idGrupo > "+idGrupo+" tipo>"+tipo+" valor>"+valor;
	}
}
