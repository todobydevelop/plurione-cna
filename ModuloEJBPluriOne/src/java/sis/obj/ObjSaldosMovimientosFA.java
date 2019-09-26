package sis.obj;

public class ObjSaldosMovimientosFA implements java.io.Serializable {
	public String nombre;
	public int identificador;
	public int idCuenta;
	public int estatus;
	public long fechaLiqidacion;
	public String identificadorReporte = "";
	public double apoEmpresa;
	public double apoEmpleado;
	public double apoVoluntaria;
	public double intApoEmpresa;
	public double intApoEmpleado;
	public double intApoVoluntaria;
	public double prestamo;
	public double intPrestamo;
	public double comision;
	public double retiroEmpresa;
	public double retiroParticipante;
	public double retiroParticipanteVol;
	public double retiroPagoExcedido;
	public double retiroExtraordinarias;
	public double movTransito;
	public double intMovTransito;
	public double liquidacion;
	public double prepagoCapital;
	public double prepagoIntereses;
	public double pagoExcedido;
	public double intPagoExcedido;
	public double saldoAportaciones;
	public double saldoPrestamos;
	public double saldoIntereses;
	public double saldoTotalDelFondo;
	public double saldoALiquidar;
	public double saldoPrepago;
	public double saldoRetiro;
	public double intRecibidosPorPrestamo;
	public double ahorroDeLiquidaciones;
	public double recuperacionDePrestamosPorLiquidaciones;
	public double recuperacionDeRetirosPorLiquidaciones;
	public double aportacionExtraordinaria;
	public double intAportacionExtraordinaria;
	public double intRecPorDifLiquidacion;
	public double saldoInteresesTP; // Saldo de intereses de todos los participantes
	public double comisionDepositosExtr;
	public double comisionSeguro;
        
        //Comisiones personalizadas:
	public double comisionAdministracion;
        public double comision2;
        public double comision3;
        public double comision4;
        public double comision5;
        
	public double comisionLiquidacion;
	public double premioAlAhorro;
	public double saldoTotalRecibido;
	public double saldoEgresos;
	public double comisionRetiro;
        public double recuperacionDeComisionPorAdministracion;
        public double recuperacionDeComisionDeRetiro;
        
        public double porcentajeInt;
        public double porcentajeIntRecXPres;
        public double porcentajeTotal;

//	Variables para la clasificacion
	public String region;
	public String sucursal;
	public String nomina;
	public String contrato;
	public String tipoParticipante;
	public String puesto;

        public String segmento3;
        public String segmento4;
        public String segmento5;
        public String segmento6;

    public String clabe;
    public String banco;
    public String idParticipante;

/**
 * Los siguientes movimientos se han agregado papa poder tener préstamos por cada tipo de movimiento
 * y que se puedan realizar pagos por cada uno de ellos
 */

//Los Retiros de los Intereses
    //Agregando Retiros de Intereses e Inversion
    public double retiroIntEmpresa;
    public double retiroIntEmpleado;
    public double retiroIntEmpleadoVol;
    public double retiroIntPagoExcedido;
    public double retiroIntRecXPres;
    public double retiroIntRecXLiq;
    public double retiroPremioAlAhorro;
    public double retiroIntExtraordinaria;
    

//Los Préstamos de los movimientos Positivos
    public double prestamoEmpresa;
    public double prestamoEmpleado;
    public double prestamoVoluntaria;
    public double prestamoExtraordinaria;

//Los Intereses de Préstamo
    public double intPrestamoEmpresa;
    public double intPrestamoEmpleado;
    public double intPrestamoVoluntaria;
    public double intPrestamoExtraordinaria;

//Los Intereses Recibidos por Préstamo
    public double intRecPrestamoEmpresa;
    public double intRecPrestamoEmpleado;
    public double intRecPrestamoVoluntaria;
    public double intRecPrestamoExtraordinaria;

//Las comisiones de préstamos
    public double comisionPrestamoEmpresa;
    public double comisionPrestamoEmpleado;
    public double comisionPrestamoVoluntaria;
    public double comisionPrestamoExtraordinaria;

//Las comisiones de retiros
    public double comisionRetiroEmpresa;
    public double comisionRetiroEmpleado;
    public double comisionRetiroVoluntaria;
    public double comisionRetiroExtraordinaria;

//Los Prepagos
    public double prepagoCapitalEmpresa;
    public double prepagoInteresEmpresa;
    public double prepagoCapitalEmpleado;
    public double prepagoInteresEmpleado;
    public double prepagoCapitalVoluntaria;
    public double prepagoInteresVoluntaria;
    public double prepagoCapitalExtraordinaria;
    public double prepagoInteresExtraordinaria;

	public ObjSaldosMovimientosFA() {}

        public double getSaldosNetos(){
            return getSaldo();
        }

        public double getSaldosBrutosSimples(){
            return getSaldoAportaciones() - getSaldoRetiro();
        }

        public double getSaldosBrutos(){
            return getSaldoAportaciones() + getSaldoIntereses() - getSaldoRetiro();
        }

        public double getSaldosBrutosCompuestos(){
             return getSaldoAportaciones() + getSaldoIntereses() + getSaldoExcedido() - getSaldoRetiro() + getSubTotalIntRecPrestamos() + intRecPorDifLiquidacion + premioAlAhorro;
        }

	public double getAportaciones(){
		return getSaldoAportaciones()+getSaldoIntereses();
	}

	public double getSaldoPrestamos(){
		return getSubTotalPrestamos()
               + getSubTotalIntPrestamos()
               + getSubTotalComisiones()
               - getSaldoPrepago();
	}
        
        public double getSaldoNetoPrestamos(){
		return getSubTotalPrestamos()
               + getSubTotalIntPrestamos()
               - getSaldoPrepago();
	}

	public double getSaldoSinIntereses(){
		return getSaldo() - (getSaldoIntereses() + intPagoExcedido + getSubTotalIntRecPrestamos() + intRecPorDifLiquidacion);
	}
    
    /**
     * 
     * Se define la agrupación de los subtotales de movimientos para poderlos reportar en conjunto
     * Si antes se tenía intPrestamo, ahora será getSubTotalIntPrestamos() que ya involucra todos
     * los movimientos de ese tipo en su conjunto
     */

    public double getSubTotalPrestamos(){
        return prestamo + prestamoEmpresa + prestamoEmpleado + prestamoVoluntaria + prestamoExtraordinaria;
    }

    public double getSubTotalIntPrestamos(){
        return intPrestamo + intPrestamoEmpresa + intPrestamoEmpleado + intPrestamoVoluntaria + intPrestamoExtraordinaria;
    }

    public double getSubTotalComisiones(){
        return comision + comisionPrestamoEmpresa + comisionPrestamoEmpleado + comisionPrestamoVoluntaria + comisionPrestamoExtraordinaria;
    }

    public double getSubTotalIntRecPrestamos(){
        return intRecibidosPorPrestamo + intRecPrestamoEmpresa + intRecPrestamoEmpleado + intRecPrestamoVoluntaria + intRecPrestamoExtraordinaria;
    }

    public double getSubTotalComisionesRetiro(){
        return comisionRetiro + comisionRetiroEmpresa + comisionRetiroEmpleado + comisionRetiroVoluntaria + comisionRetiroExtraordinaria;
    }
    /**
     * 
     * Se agrupan los movimientos de la inversión
     */

	public double getSaldoAportaciones(){
		return apoEmpresa + apoEmpleado + apoVoluntaria + aportacionExtraordinaria;
	}
        
        public double getSaldoRetiros(){
		return retiroEmpresa + retiroParticipante + retiroParticipanteVol + retiroExtraordinarias;
	}

	public double getSaldoIntereses(){
		return intApoEmpresa + intApoEmpleado + intApoVoluntaria + intAportacionExtraordinaria;
	}

    public double getSaldoRetiro(){
		return retiroEmpresa    + getRetiroIntEmpresa() +
                + retiroParticipante    + getRetiroIntEmpleado()
                + retiroParticipanteVol + getRetiroIntEmpleadoVol()
                + retiroPagoExcedido    + getRetiroIntPagoExcedido() +
                + retiroExtraordinarias + getRetiroIntExtraordinaria()
                + getRetiroPremioAlAhorro() + getRetiroIntRecXPres() + getRetiroIntRecXLiq();
	}

    public double getSaldoExcedido(){
		return pagoExcedido + intPagoExcedido;
	}

    public double getSaldoComisiones(){
		return comisionDepositosExtr
                + comisionAdministracion
                + comisionLiquidacion
                + comisionSeguro + comisionRetiro
                + comision2 + comision3 + comision4 + comision5
                ;
	}

	public double getSaldoPrepago(){
		return prepagoCapital + prepagoIntereses;
	}

	public double getSaldoFondo(){
		return getSaldoAportaciones() + getSaldoIntereses();
	}

    /**
     *
     * Se agrupan los movimientos en tránsito
     */

    public double getSaldoTransito(){
		return movTransito + intMovTransito;
	}

   /**
     *
     * Especifica cual es el saldo total de la empresa
     */

    public double getSaldo(){
		return getAportaciones()-getSaldoPrestamos()
                - getSaldoRetiro()
                + getSaldoTransito()
                + getSaldoExcedido()
                + getSubTotalIntRecPrestamos()
                - ahorroDeLiquidaciones
                + intRecPorDifLiquidacion
                + recuperacionDePrestamosPorLiquidaciones
                + recuperacionDeRetirosPorLiquidaciones
                - getSaldoComisiones()
                + premioAlAhorro;
	}

	public double getSaldoSinPrestamos(){
		return getAportaciones()
                -getSaldoRetiro()
                +getSaldoTransito()
                +getSaldoExcedido()
                +getSubTotalIntRecPrestamos()
                -ahorroDeLiquidaciones
                +premioAlAhorro;
	}

	public double getSaldoSinInteresPrestamo(){
		return getAportaciones()-getSaldoPrestamos()
                -getSaldoRetiro()
                +getSaldoTransito()
                +getSaldoExcedido()
                +getSubTotalIntRecPrestamos()
                +getSubTotalIntPrestamos()
                +premioAlAhorro;
	}

	public double getSaldoTotalRecibido() {
		return saldoTotalRecibido;
	}

	public double getSaldoConLiquidacion(){
		return getSaldo();
	}
        
        public double getSaldoConLiquidacionActual(){
		return getSaldo() - liquidacion;
	}

	public double getTotalRecibido(){
		return getSubTotalIntRecPrestamos() + getSaldoExcedido() + intRecPorDifLiquidacion + premioAlAhorro;
	}

	public double getSaldoIngresos(){
		return getSaldoFondo() + getTotalRecibido();
	}

	public double getSaldoEgresos(){
		return getSaldoPrestamos() + getSaldoComisiones() + getSaldoRetiro() + liquidacion;
	}

	public double getSaldoTot(){
		return getSaldoIngresos() - getSaldoEgresos();
	}

	public double getSaldoDisponibleARetirar(){
		return apoEmpresa+intApoEmpresa+intRecibidosPorPrestamo+pagoExcedido+intPagoExcedido-getSaldoPrestamos()-retiroEmpresa;
	}

	public double getSaldoDisponibleARetirar(boolean usarComision){
            double saldoDisponible = getSaldoDisponibleARetirar();
            if(usarComision) saldoDisponible = saldoDisponible - comision;
            return saldoDisponible;
	}
    
	public void setSaldoTotalRecibido(double saldoTotalRecibido) {
		this.saldoTotalRecibido = saldoTotalRecibido;
	}

	public void setIdCuenta(int idCuenta) {
		this.idCuenta = idCuenta;
	}

    public int getIdCuenta() {
		return idCuenta;
	}

    /**
     * @return the retiroIntEmpresa
     */
    public double getRetiroIntEmpresa() {
        return retiroIntEmpresa;
    }

    /**
     * @param retiroIntEmpresa the retiroIntEmpresa to set
     */
    public void setRetiroIntEmpresa(double retiroIntEmpresa) {
        this.retiroIntEmpresa = retiroIntEmpresa;
    }

    /**
     * @return the retiroIntEmpleado
     */
    public double getRetiroIntEmpleado() {
        return retiroIntEmpleado;
    }

    /**
     * @param retiroIntEmpleado the retiroIntEmpleado to set
     */
    public void setRetiroIntEmpleado(double retiroIntEmpleado) {
        this.retiroIntEmpleado = retiroIntEmpleado;
    }

    /**
     * @return the retiroIntEmpleadoVol
     */
    public double getRetiroIntEmpleadoVol() {
        return retiroIntEmpleadoVol;
    }

    /**
     * @param retiroIntEmpleadoVol the retiroIntEmpleadoVol to set
     */
    public void setRetiroIntEmpleadoVol(double retiroIntEmpleadoVol) {
        this.retiroIntEmpleadoVol = retiroIntEmpleadoVol;
    }

    /**
     * @return the retiroIntPagoExcedido
     */
    public double getRetiroIntPagoExcedido() {
        return retiroIntPagoExcedido;
    }

    /**
     * @param retiroIntPagoExcedido the retiroIntPagoExcedido to set
     */
    public void setRetiroIntPagoExcedido(double retiroIntPagoExcedido) {
        this.retiroIntPagoExcedido = retiroIntPagoExcedido;
    }

    /**
     * @return the retiroIntRecXPres
     */
    public double getRetiroIntRecXPres() {
        return retiroIntRecXPres;
    }

    /**
     * @param retiroIntRecXPres the retiroIntRecXPres to set
     */
    public void setRetiroIntRecXPres(double retiroIntRecXPres) {
        this.retiroIntRecXPres = retiroIntRecXPres;
    }

    /**
     * @return the retiroIntRecXLiq
     */
    public double getRetiroIntRecXLiq() {
        return retiroIntRecXLiq;
    }

    /**
     * @param retiroIntRecXLiq the retiroIntRecXLiq to set
     */
    public void setRetiroIntRecXLiq(double retiroIntRecXLiq) {
        this.retiroIntRecXLiq = retiroIntRecXLiq;
    }

    /**
     * @return the retiroPremioAlAhorro
     */
    public double getRetiroPremioAlAhorro() {
        return retiroPremioAlAhorro;
    }

    /**
     * @param retiroPremioAlAhorro the retiroPremioAhorro to set
     */
    public void setRetiroPremioAlAhorro(double retiroPremioAlAhorro) {
        this.retiroPremioAlAhorro = retiroPremioAlAhorro;
    }

    /**
     * @return the retiroIntExtraordinaria
     */
    public double getRetiroIntExtraordinaria() {
        return retiroIntExtraordinaria;
    }

    /**
     * @param retiroIntExtraordinaria the retiroIntExtraordinaria to set
     */
    public void setRetiroIntExtraordinaria(double retiroIntExtraordinaria) {
        this.retiroIntExtraordinaria = retiroIntExtraordinaria;
    }
    
    public String getRegion() {
        if(region.equals("0")){
            return "";
        }else{
            return region;
        }
    }
    
    public String getSucursal() {
        if(sucursal.equals("0")){
            return "";
        }else{
            return sucursal;
        }
    }
    
    public String getNomina() {
        if(nomina.equals("0")){
            return "";
        }else{
            return nomina;
        }
    }
}
