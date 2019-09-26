package sis.obj;



public class ObjGrupoConPlan implements java.io.Serializable{
	private int idGrupo;

	private String nombre;
	private String login;
	private String password;
	private int estatus;
	private byte[] imagen;
	private int tamanioImagen;
        private int anioVigencia;
        private int plan;

	public int getIdGrupo() {
		return idGrupo;
	}

	public String getLogin() {
		return login;
	}

	public int getEstatus() {
		return estatus;
	}

	public String getNombre() {
		return nombre;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setLogin(String login) {
		this.login = login;
	}

	public void setEstatus(int estatus) {
		this.estatus = estatus;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setTamanioImagen(int tamanioImagen) {
		this.tamanioImagen = tamanioImagen;
	}

	public void setImagen(byte[] imagen) {
		this.imagen = imagen;
	}

	public String getPassword() {
		return password;
	}

	public int getTamanioImagen() {
		return tamanioImagen;
	}

	public byte[] getImagen() {
		return imagen;
	}

        public int getAnioVigencia() {
            return anioVigencia;
        }

        public void setAnioVigencia(int anioVigencia) {
            this.anioVigencia = anioVigencia;
        }

        public int getPlan() {
            return plan;
        }

        public void setPlan(int plan) {
            this.plan = plan;
        }

	public ObjGrupoConPlan(){}


}
