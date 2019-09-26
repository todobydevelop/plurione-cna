package sis.obj;

public class ObjListaParticipantes implements java.io.Serializable {
    int idParticipante;
    int idCuenta;
    String nombre;
	String clave;
    int estatus;
    int estatusCuenta;
    private String login;
    private String password;
    private String clabe;
    private String banco;

	public int getEstatus() {
		return estatus;
	}

	public int getEstatusCuenta() {
		return estatusCuenta;
	}

	public int getIdCuenta() {
		return idCuenta;
	}

	public int getIdParticipante() {
		return idParticipante;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public String getClaveParticipante() {
		return clave;
	}

	public void setClaveParticipante(String clave) {
		this.clave = clave;
	}

	public void setIdParticipante(int idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

	public void setEstatusCuenta(int estatusCuenta) {
		this.estatusCuenta = estatusCuenta;
	}

	public void setEstatus(int estatus) {
		this.estatus = estatus;
	}

    /**
     * @return the login
     */
    public String getLogin() {
        return login;
    }

    /**
     * @param login the login to set
     */
    public void setLogin(String login) {
        this.login = login;
    }

    /**
     * @return the password
     */
    public String getPassword() {
        return password;
    }

    /**
     * @param password the password to set
     */
    public void setPassword(String password) {
        this.password = password;
    }

    /**
     * @return the clabe
     */
    public String getClabe() {
        return clabe;
    }

    /**
     * @param clabe the clabe to set
     */
    public void setClabe(String clabe) {
        this.clabe = clabe;
    }

    /**
     * @return the banco
     */
    public String getBanco() {
        return banco;
    }

    /**
     * @param banco the banco to set
     */
    public void setBanco(String banco) {
        this.banco = banco;
    }
}
