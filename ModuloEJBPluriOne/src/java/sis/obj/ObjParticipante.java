package sis.obj;

public class ObjParticipante implements java.io.Serializable {
	int idParticipante;
	int idGrupo;
	String clave;
	String nombre;
        String apellidoPaterno;
        String apellidoMaterno;
	String rfc;
	String login;
	String password;
	long fechaIngreso;
	int idStatus;
	double salarioBruto;
	double salarioNeto;
	String passwordOriginal;
	String clabe;
	String spei;
        long fechaLiquidacion;
        String Banco;
    private sis.dat.DatInformacionParticipante dip;
    
        int idCuenta;

        public int getIdCuenta()
        {
            return idCuenta;
        }

        public void setIdCuenta(int idCuenta)
        {
            this.idCuenta = idCuenta;
        }
        

	public String getRfc() {
		return rfc;
	}

	public long getFechaIngreso() {
		return fechaIngreso;
	}

	public int getIdParticipante() {
		return idParticipante;
	}

	public String getClave() {
		return clave;
	}
        
        public String getEtiquetaClabe() {
            String resultado = clabe;
            
            if(clabe == null){
                resultado = "-";
            }else if(clabe.equals("null")){
                resultado = "-";
            }else if(clabe.equals("0")){
                resultado = "-";
            }
            
            return resultado;
	}

	public String getLogin() {
		return login;
	}

	public int getIdStatus() {
		return idStatus;
	}

        public String getNombre() {
		return nombre.replace('|', ' '); //Se obtiene el nombre sin las '|'
	}

        public String getNombreSegmentado() {
		return nombre;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setPasswordOriginal(String passwordOriginal) {
		this.passwordOriginal = passwordOriginal;
	}


	public void setRfc(String rfc) {
		this.rfc = rfc;
	}

	public void setFechaIngreso(long fechaIngreso) {
		this.fechaIngreso = fechaIngreso;
	}

	public void setIdParticipante(int idParticipante) {
		this.idParticipante = idParticipante;
	}

	public void setClave(String clave) {
		this.clave = clave;
	}

	public void setLogin(String login) {
		this.login = login;
	}

	public void setIdStatus(int idStatus) {
		this.idStatus = idStatus;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setIdGrupo(int idGrupo) {
		this.idGrupo = idGrupo;
	}

	public void setSalarioBruto(double salarioBruto) {
		this.salarioBruto = salarioBruto;
	}

	public void setSalarioNeto(double salarioNeto) {
		this.salarioNeto = salarioNeto;
	}

	public void setClabe(String clabe) {
		this.clabe = clabe;
	}

	public void setSpei(String spei) {
		this.spei = spei;
	}

	public String getPassword() {
		return password;
	}

	public String getPasswordOriginal() {
		return passwordOriginal;
	}

	public int getIdGrupo() {
		return idGrupo;
	}

	public double getSalarioBruto() {
		return salarioBruto;
	}

	public double getSalarioNeto() {
		return salarioNeto;
	}

	public String getSpei() {
		return spei;
	}

	public String getClabe() {
		return clabe;
	}

    public String getApellidoMaterno() {
        return apellidoMaterno;
    }

    public void setApellidoMaterno(String apellidoMaterno) {
        this.apellidoMaterno = apellidoMaterno;
    }

    public String getApellidoPaterno() {
        return apellidoPaterno;
    }

    public void setApellidoPaterno(String apellidoPaterno) {
        this.apellidoPaterno = apellidoPaterno;
    }

    public long getFechaLiquidacion() {
        return fechaLiquidacion;
    }

    public void setFechaLiquidacion(long fechaLiquidacion) {
        this.fechaLiquidacion = fechaLiquidacion;
    }

        

	public ObjParticipante() {}

    /**
     * @return the dip
     */
    public sis.dat.DatInformacionParticipante getDip() {
        return dip;
    }

    /**
     * @param dip the dip to set
     */
    public void setDip(sis.dat.DatInformacionParticipante dip) {
        this.dip = dip;
    }

    public String getBanco() {
        return Banco;
    }

    public void setBanco(String Banco) {
        this.Banco = Banco;
    }    
}
