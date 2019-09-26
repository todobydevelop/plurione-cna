package sis.obj;

public class ObjSaldosMovimientosPP implements java.io.Serializable {
	public ObjSaldosMovimientosPP(){}

	public int identificador;
    public String identificadorReporte;
    private int idCuenta;
    public int estatus;
    public String nombre;
    public long fechaLiqidacion;

	public double apoEmprBas;
	public double apoEmprAdi;
	public double apoEmplBas;
	public double apoEmplAdi;
	public double apoEmplCom;
	public double apoEmplComExc;
	public double intApoEmprBas;
	public double intApoEmprAdi;
	public double intApoEmplBas;
	public double intApoEmplAdi;
	public double intApoEmplCom;
	public double intApoEmplComExc;
	public double transito;
	public double intTransito;

    public double liquidacionCompleta;
    public double liquidacionCompletaAcumulada;

    public double liquidacionEmpresaBasica;
    public double liquidacionEmpresaAdicional;
	public double liquidacionEmpleado;
    public double intliquidacionEmpresaBasica;
    public double intliquidacionEmpresaAdicional;
    public double comisionPorLiquidacion;
    public double comisionPorAdministracion;
	public double intRecPorDifLiquidacion;

	public double ahorroDeLiquidaciones;

    public double cuentaVirtual;
    public double intCuentaVirtual;
    public double fondoContingencia;
    public double intFondoContingencia;

    public double saldoTotalDelFondo;
    public double saldoEgresos;
    public double saldoALiquidar;
    public double saldoActualBA;

	public double getSaldoAportaciones(){
		return getAportacionesEmpresa()+getAportacionesEmpleado();
	}

    public double getComisiones(){
		return comisionPorLiquidacion+comisionPorAdministracion;
	}

	public double getAportacionesEmpresa(){
		return apoEmprBas+apoEmprAdi;
	}

	public double getAportacionesEmpleado(){
		return apoEmplBas+apoEmplAdi+apoEmplCom+apoEmplComExc;
	}

	public double getSaldoIntereses(){
		return intApoEmprBas+intApoEmprAdi+intApoEmplBas+intApoEmplAdi+intApoEmplCom+intApoEmplComExc;
	}

	public double getInteresesEmpleado(){
		return intApoEmplBas+intApoEmplAdi+intApoEmplCom+intApoEmplComExc;
	}

	public double getInteresesEmpresa(){
		return intApoEmprBas+intApoEmprAdi;
	}

	public double getSaldoFondo(){
		return getSaldoAportaciones() + getSaldoIntereses() - getComisiones() - getSaldoLiquidacion();
	}

	public double getSaldoTransito(){
		return transito;
	}

    public double getSaldoLiquidacion(){
		return liquidacionEmpresaBasica+liquidacionEmpresaAdicional+liquidacionEmpleado+intliquidacionEmpresaBasica+intliquidacionEmpresaAdicional;
	}

    public double getSaldoCuentaVirtual(){
		return cuentaVirtual + intCuentaVirtual;
	}

    public double getSaldoFondoContingencia(){
		return fondoContingencia + intFondoContingencia;
	}

    public double getSaldoCuentasEmpresa(){
		return getSaldoCuentaVirtual() + getSaldoFondoContingencia();
	}

	public double getSaldoTotalLiquidado(){
		return getSaldoAportaciones() + getSaldoIntereses() - getComisiones();
	}

    public double getAhorroDeLiquidaciones() {
        return ahorroDeLiquidaciones;
    }

    /**
     * @return the idCuenta
     */
    public int getIdCuenta() {
        return idCuenta;
    }

    /**
     * @param idCuenta the idCuenta to set
     */
    public void setIdCuenta(int idCuenta) {
        this.idCuenta = idCuenta;
    }
        
        
}
