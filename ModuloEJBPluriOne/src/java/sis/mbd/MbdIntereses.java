package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import sis.neg.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;
import sis.dat.DatIntereses;
import sis.dat.DatInteresesPensiones;

public class MbdIntereses extends Mbd {

    public MbdIntereses() throws SQLException {super();	}

    private class TotalSaldosPP{
        double totalEmprBas		= 0.0;
	double totalEmprAdi		= 0.0;
	double totalEmplBas		= 0.0;
	double totalEmplAdi		= 0.0;
	double totalEmplCom		= 0.0;
	double totalEmplComExc          = 0.0;
	double totalTransito            = 0.0;

	double interesApoEmprBas	= 0.0;
	double interesApoEmprAdi	= 0.0;
	double interesApoEmplBas	= 0.0;
	double interesApoEmplAdi	= 0.0;
	double interesApoEmplCom	= 0.0;
	double interesApoEmplComExc	= 0.0;
	double interesTransito		= 0.0;

        double totalCuentaVirtual       = 0.0;
        double totalFondoContingencia   = 0.0;
        
        double comisionPorAdministracion = 0.0;
    }

    private class TotalSaldosFA{
        double totalApoEmpr                 = 0.0;
	double totalApoEmpl                 = 0.0;
	double totalApoVol                  = 0.0;
	double totalApoExt                  = 0.0;
	double totalPagoExc                 = 0.0;
	double totalPrestamo                = 0.0;
	double totalTransito                = 0.0;
	double totalComision                = 0.0;
	double totalPremioAlAhorro          = 0.0;

	double interesApoEmpr               = 0.0;
	double interesApoEmpl               = 0.0;
	double interesApoVol                = 0.0;
	double interesApoExt                = 0.0;
	double interesPagoExc               = 0.0;
	double interesPrestamo              = 0.0;
	double interesTransito              = 0.0;
	double interesRecibidosPorPrestamo  = 0.0;
    }

    public String calcularInteresesFAPLSQL(int idGrupo, long fecha,Vector datosIntereses,int diferencia, String plan, String tempFondo,String divisor, String divisorAnterior) throws SQLException, RemoteException, NamingException {

        String result ="";
	try{
            getConexion();

            ocs = conn.prepareCall("{ ? = call PO_OPERACIONES_C.calcularInteresesFA(?,?,?,?,?,?,?,?) }");
            ocs.registerOutParameter(1, Types.VARCHAR);
            ocs.setInt(2, idGrupo);
            ocs.setLong(3, fecha);
            ocs.setInt(4, diferencia);
            ocs.setString(5, plan);
            ocs.setLong(6, System.currentTimeMillis());
            ocs.setString(7, tempFondo);
            ocs.setDouble(8,(Double.parseDouble(divisorAnterior) - Double.parseDouble(divisor)) );//Interes
            ocs.setDouble(9,Double.parseDouble(divisor));//Divisor
            ocs.execute();
            result = ocs.getString(1);
	}catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt,ocs);
	}
        return result;
    }

    public double obtenerSaldoConEspecificaciones(String parametroSeleccionado, ObjSaldosMovimientosFA osmfa){
        double resultado = 0;
        
        if(parametroSeleccionado.equals("0")){
            resultado = osmfa.getSaldosNetos();
        }else if(parametroSeleccionado.equals("1")){
            resultado = osmfa.getSaldosBrutosSimples();
        }else if(parametroSeleccionado.equals("2")){
            resultado = osmfa.getSaldosBrutos();
        }if(parametroSeleccionado.equals("3")){
            resultado = osmfa.getSaldosBrutosCompuestos();
        }
        return resultado;
    }

    public double obtenerTasaDiaria(String periodicidad, double tasaParametro, double diasPorAnio){
        double resultado = 0;

        if(periodicidad.equals("Anual")){
            resultado = (tasaParametro/100.0) / diasPorAnio;
        }else if(periodicidad.equals("Semanal")){
            resultado = (tasaParametro/100.0)/7.0;
        }else if(periodicidad.equals("Quincenal")){
            resultado = ((tasaParametro/100.0)*24)/diasPorAnio;
        }else if(periodicidad.equals("Mensual")){
            resultado = ((tasaParametro/100.0)*12)/diasPorAnio;
        }else if(periodicidad.equals("Bimestral")){
            resultado = ((tasaParametro/100.0)*6)/diasPorAnio;
        }
    return resultado;
    }

    public void calcularInteresesFA(int idGrupo, long fecha,Vector datosIntereses,int diferencia, String plan, String segmentarPrestamos) throws SQLException, NamingException {

        PreparedStatement ps2 = null;

	try{
            long fecha2 = fecha;

            /*Inicializacion de los EJB*/
            sis.ejb.EjbMovimientosRemote ejbMovimientosRemote   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            sis.ejb.EjbCuentasRemote ejbCuentasRemote           =  new sis.ejb.AccesoEJB().inicializaEjbCuentas();

            Hashtable saldosCuentas = ejbMovimientosRemote.obtieneSaldosCuentasFA(fecha,idGrupo,plan,null);

            Vector cuentasPositivas                 = (Vector) saldosCuentas.get("cuentasPositivas");
            double saldoTotalCuentasPositivas       = ((Double)saldosCuentas.get("saldoTotalCuentasPositivas")).doubleValue();
            double saldoTotalCuentasPositivasTempN  = ((Double)saldosCuentas.get("saldoTotalCuentasPositivasTemp")).doubleValue();
            double saldoTotalCuentasSinPrestamo     = ((Double)saldosCuentas.get("saldoTotalCuentasSinPrestamo")).doubleValue();
            double saldoAcumuladoSoloAportaciones   = ((Double)saldosCuentas.get("saldoAcumuladoSoloAportaciones")).doubleValue();

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            ObjSaldosMovimientosFA objSaldosMovimientosFA = null;

            //CALCULA INTERESES DE PRESTAMOS
            double divisor = 0.0;

            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("SELECT SUM(movimientos.monto) FROM cuentas,participantes,movimientos WHERE " +
										"participantes.estadoDeRegistro = 1 AND " +
										"participantes.idParticipante=cuentas.idParticipante AND " +
										"(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
										"AND cuentas.estadoDeRegistro = 1 " +
										"AND movimientos.idCuenta= ? " +
										"AND movimientos.idCuenta=cuentas.idCuenta " +
										"AND movimientos.tipo= ? AND movimientos.fecha >= ? AND movimientos.fecha <= ? " +
										"AND movimientos.estadoDeRegistro = 1");

            //Cobra y Reparte Intereses de Préstamos
            repartirInteresesDePrestamoFA(parametros,idGrupo,cuentasPositivas,fecha,fecha2,plan,saldoTotalCuentasPositivas,saldoTotalCuentasPositivasTempN,saldoTotalCuentasSinPrestamo,saldoAcumuladoSoloAportaciones,datosIntereses,diferencia,sis.neg.NegConstantes.mecanicaIntereses,ps,segmentarPrestamos);

            //Cobra los seguros
            if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                cobraSeguros(fecha,idGrupo,ejbCuentasRemote,plan);
            }

            objSaldosMovimientosFA = (ObjSaldosMovimientosFA)saldosCuentas.get("objSaldosMovimientosFA");
            divisor = obtenerSaldoConEspecificaciones((String)parametros.get("172"), objSaldosMovimientosFA);

            //Reparte los Intereses de Inversión
            for(int i=0; i<cuentasPositivas.size(); i++){
                ObjSaldosMovimientosFA osmfa =(ObjSaldosMovimientosFA)cuentasPositivas.elementAt(i);
		for(int j=0; j<datosIntereses.size(); j++){
                    ObjDetalleFondo detalleFondo =  (ObjDetalleFondo)datosIntereses.elementAt(j);
                    calculaInteresPorTipoMovimientoParaEsteFondoFA(ps,fecha2,"" + osmfa.identificador,detalleFondo,osmfa, divisor,parametros);
		}
            }
            
	}catch(Exception e){
            e.printStackTrace();
            String nomMet = "boolean calcularIntereses()";
            throw new SQLException("\nMet BD: " + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt);
            returnConexion(conn,ps2,rst,stmt);
	}
    }

    public void cobraSeguros(long fecha, int idGrupo,sis.ejb.EjbCuentasRemote ejbCuentasRemote, String plan) throws SQLException, NamingException, RemoteException{

        Vector vseg = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSegurosPorFormaDePago(1);
        for(int i=0; i<vseg.size(); i++){
            ObjSeguro objSeguros = (ObjSeguro)vseg.elementAt(i);

            double prima=objSeguros.getMonto();
            int numPeriodosAAplicar = obtenNumeroPrimasAAplicarPorFinDeMes(idGrupo, objSeguros.getIdCuenta(), Integer.parseInt(plan), fecha);
            if(numPeriodosAAplicar==0) prima = 0;
            else  prima*= numPeriodosAAplicar;
            if(prima >0.0){
                insertaMovimiento(ps, fecha, "" + objSeguros.getIdCuenta(),1031, prima, 0);
                boolean inserta = ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,1,prima, "Seguro de vida",fecha);
            }
            //Insertar la prima en comision para este participante  lo que traia mas esto
        }
    }

    public void repartirInteresesDePrestamoFA(Hashtable parametros, int idGrupo,Vector cuentasPositivas,long fecha,long fecha2,String plan, double saldoTotalCuentasPositivas, double saldoTotalCuentasPositivasTempN,double saldoTotalCuentasSinPrestamo,double saldoAcumuladoSoloAportaciones,Vector datosIntereses,int diferencia,String [] mecanicaIntereses, PreparedStatement ps,String segmentarPrestamos) throws SQLException, NamingException, RemoteException, Exception{

        sis.ejb.EjbCuentasRemote ejbCuentasRemote           = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
        sis.ejb.EjbMovimientosRemote ejbMovimientosRemote   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbPrestamosRemote ejbPrestamosRemote       = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();

        /*Se separa una sección de los intereses Recibidos por préstamos para el Fondo de Contingencia*/
        double interesesParaFondoDeContingencia = 0,totalIntPrestamosFondo = 0;
        double[] intPrestamosFondo= new double[datosIntereses.size()];
        
        if(HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String)parametros.get("34"))]),"insolutos")||HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")){
            Vector participantesConPrestamo = null;
            if(  HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")
               ||HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa fija por préstamo sobre saldos insolutos")
               ||HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa variable sobre saldos insolutos")){
                //Se verifica la segmentacion de prestamos
                if(segmentarPrestamos.equals("Si")){
                    participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitadosConRef(idGrupo,2,plan);
                }else{
                    participantesConPrestamo = ejbPrestamosRemote.listaObjPrestamosSolicitados(idGrupo,2,plan);
                }
            }else{
                participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitados(idGrupo,2,plan);
            }

            if(participantesConPrestamo.size()>=1){
                //System.out.println("Si hay acceso");
                for(int j=0; j<datosIntereses.size(); j++){
                    intPrestamosFondo[j] = calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFA(fecha,idGrupo,parametros,diferencia,mecanicaIntereses,participantesConPrestamo,plan);

                    if(Double.parseDouble((String)parametros.get("152")) > 0 ){
                        interesesParaFondoDeContingencia = intPrestamosFondo[j] * (Double.parseDouble((String)parametros.get("152"))/100.00) ;
                        intPrestamosFondo[j] -= interesesParaFondoDeContingencia;
                        new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo, 4, interesesParaFondoDeContingencia, "De Intereses recibidos por préstamos", fecha+j);
                    }
                    totalIntPrestamosFondo += intPrestamosFondo[j];
                }

                //System.out.println("totalIntPrestamosFondo: " + totalIntPrestamosFondo);
                fecha2 = ejbMovimientosRemote.obtieneMaximaFechaMovimientos(idGrupo,plan);

                double restoParaRepartirPAh = 0;
                double porcentaje = Double.parseDouble((String) parametros.get("84"))/100;

                if(((String) parametros.get("72")).equals("Si")){ //Repartir intereses al final del fondo
                    if(((String) parametros.get("83")).equals("Si")){ //si hay premio al ahorro
                        if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                            ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,totalIntPrestamosFondo*porcentaje,"Premio al Ahorro. Parametro se reparte al final del fondo.",fecha);
                            if((100.0-porcentaje) > 0 ){
                                totalIntPrestamosFondo = (1.0 - porcentaje) * totalIntPrestamosFondo;
                            }else{
                                totalIntPrestamosFondo = 0.0;
                            }
                        }
                    }
                    ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,2,totalIntPrestamosFondo,"Calculo de intereses SSI. Parametro interes de prestamo se reparte al final del fondo.",fecha);
                }else{
                    Vector cuentasSinPrestamo = new Vector();
                    /*PARTICIPANTES CON CUENTAS POSITIVAS*/
                    /*
                    Para el caso de las Empresas Multiplan, se excluye de la ponderacion de movimientos al
                    de las Aportaciones Patrimoniales 1001, para que no se les reparta interes de prestamo
                    */

                    double saldoTotalCuentasPositivasTemp = 0;
                    double saldoDivisorTemp = 0;

                    Vector participantesParaIntDePrestamos = new Vector();
                    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                        String tiposMovimientosAExcluir = "1001"; //Se eliminan las aportaciones patrimoniales
                        Hashtable saldosCuentasPrestamos = ejbMovimientosRemote.obtieneSaldosCuentasFA_2(fecha,idGrupo,plan,tiposMovimientosAExcluir);
                        participantesParaIntDePrestamos = (Vector) saldosCuentasPrestamos.get("cuentasPositivas");
                        saldoTotalCuentasPositivasTemp = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                        saldoDivisorTemp = saldoTotalCuentasPositivasTemp;
                    }else{
                        participantesParaIntDePrestamos = cuentasPositivas;
                        saldoDivisorTemp = saldoTotalCuentasPositivasTempN;
                    }

                    for(int i=0; i<participantesParaIntDePrestamos.size(); i++){
                        ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) participantesParaIntDePrestamos.elementAt(i);
                        if(osmfa.prestamo==0) cuentasSinPrestamo.addElement(osmfa);

                        double saldoTemporal = obtenerSaldoConEspecificaciones(((String)parametros.get("172")),osmfa);

                        for(int j=0; j<datosIntereses.size(); j++){
                            double totalIntRecPorPrestamos = 0;

                            if(((String) parametros.get("71")).equals("Si")){
                                totalIntRecPorPrestamos = intPrestamosFondo[j] / participantesParaIntDePrestamos.size();
                                if(totalIntRecPorPrestamos != 0.0){
                                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                        restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                        totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
                                    }
                                    insertaMovimiento(ps, fecha2,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                }
                            }else if(((String) parametros.get("76")).equals("Si")){
                                totalIntRecPorPrestamos = intPrestamosFondo[j] * saldoTemporal / (saldoDivisorTemp);
                                if(totalIntRecPorPrestamos > 0.0){
                                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                        restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                        totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
                                    }
                                    insertaMovimiento(ps, fecha2,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                }
                            }else{
                                totalIntRecPorPrestamos = intPrestamosFondo[j] * saldoTemporal / (saldoDivisorTemp);
                                if(totalIntRecPorPrestamos != 0.0){
                                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                        restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                        totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
                                    }
                                    insertaMovimiento(ps, fecha2,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                }
                            }
                        }
                    }

                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                        if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                            ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,restoParaRepartirPAh,"Premio al Ahorro. Parametro se reparte al final del fondo.",fecha);
                        }else{
                            //	Repartir de manera proporcional a los participantes que no han pedido prestamo
                            for(int i=0; i<cuentasSinPrestamo.size(); i++){
                                ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasSinPrestamo.elementAt(i);
                                double totalInteresParaRepartirPAh = restoParaRepartirPAh * osmfa.getSaldo() / (saldoTotalCuentasSinPrestamo);
                                if(totalInteresParaRepartirPAh != 0.0){
                                    insertaMovimiento(ps, fecha2,"" + osmfa.identificador,1025, totalInteresParaRepartirPAh,totalInteresParaRepartirPAh + osmfa.intRecibidosPorPrestamo);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private int obtenNumeroPrimasAAplicarPorFinDeMes(int idGrupo, int idCuenta, int idPlan, long fechaAplicacion) {
        // Busca la ultima fecha en que se le cobro comision a ese participante
	long fechaUltimoMovimientoPrima = 0;

	try{
            fechaUltimoMovimientoPrima = obtenUltimaFechaDeTipoMovimientoPorPlan(idGrupo, idCuenta, idPlan, fechaAplicacion, 1031);
        }catch(Exception e){
            e.printStackTrace();
	}

	boolean fechaComisionEsFinDeMes = HerramientasFecha.esFinDeMes(new java.util.Date(fechaUltimoMovimientoPrima));
	boolean fechaAplicacionEsFinDeMes = HerramientasFecha.esFinDeMes(new java.util.Date(fechaAplicacion));
	// Respecto a la fecha de aplicacion del movimiento verifica que ya hayan transcurrido n meses
	int periodos = HerramientasFecha.calculaNumeroMeses(new java.util.Date(fechaUltimoMovimientoPrima), new java.util.Date(fechaAplicacion));
        //Se calcula el ultimo dia del mes respecto a la fecha de aplicacion del movimiento
	java.util.Date ultimoDiaMes = HerramientasFecha.obtenUltimoDiaMes( new java.util.Date(fechaUltimoMovimientoPrima));
	//Si se calculan intereses el fin de mes y es igual a la fecha de aplicacion del ultimo movimiento,
	//se toma como un periodo mas para que se cobre la comision correspondiente
	if((periodos == 0) && (fechaComisionEsFinDeMes == false))
            if(HerramientasFecha.compararSinHora(ultimoDiaMes,new java.util.Date(fechaAplicacion)))
            return 1;
	//Si la fecha en que se cobro la ultima comision es fin de mes, y ademas la fecha
	//actual en que se calculan intereses no es fin de mes, se resta ese periodo
	if((fechaComisionEsFinDeMes == true)&&(fechaAplicacionEsFinDeMes == false))
            return periodos-1;
            return periodos;
    }

    public void calcularInteresesFADeLiquidacion(int idGrupo, long fecha,double interesARepartir,String plan, int tipo) throws SQLException, NamingException {

        PreparedStatement ps2 = null;

	try{
            long fecha2 = fecha;
            Hashtable saldosCuentas = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fecha,idGrupo,plan,null);
            Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            ObjSaldosMovimientosFA objSaldosMovimientosFA = null;

            //CALCULA INTERESES DE PRESTAMOS
            double divisor = 0.0;

            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("SELECT SUM(movimientos.monto) FROM cuentas,participantes,movimientos WHERE " +
										"participantes.estadoDeRegistro = 1 " +
										"AND participantes.idParticipante=cuentas.idParticipante " +
										"AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
										"AND cuentas.estadoDeRegistro = 1 " +
										"AND movimientos.idCuenta= ? " +
										"AND movimientos.idCuenta=cuentas.idCuenta " +
										"AND movimientos.tipo= ? AND movimientos.fecha >= ? AND movimientos.fecha <= ? " +
										"AND movimientos.estadoDeRegistro = 1");

            objSaldosMovimientosFA = (ObjSaldosMovimientosFA)saldosCuentas.get("objSaldosMovimientosFA");

            divisor = obtenerSaldoConEspecificaciones((String)parametros.get("172"), objSaldosMovimientosFA);

            for(int i=0; i<cuentasPositivas.size(); i++){
                ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasPositivas.elementAt(i);
		calculaInteresFALiquidacion(ps, fecha2, "" + osmfa.identificador,interesARepartir, osmfa, divisor, parametros,tipo);
            }

	}catch(Exception e){
            e.printStackTrace();
            String nomMet = "boolean calcularIntereses()";
            throw new SQLException("\nMet BD: " + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt);
            returnConexion(conn,ps2,rst,stmt);
	}
    }

    public void repartirInteresesDeUnParticipanteATodos(int idGrupo, int idCuenta, long fecha, double interesARepartir,String plan,int tipoOrigen, int tipoDestino) throws SQLException, NamingException {

        PreparedStatement ps2 = null;

	try{
            long fecha2 = fecha;
            Hashtable saldosCuentas = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA2(fecha,idGrupo,plan,idCuenta);
            Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            ObjSaldosMovimientosFA objSaldosMovimientosFA = null;

            //CALCULA INTERESES DE PRESTAMOS
            double divisor = 0.0;

            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("SELECT SUM(movimientos.monto) FROM cuentas,participantes,movimientos WHERE " +
										"participantes.estadoDeRegistro = 1 " +
										"AND participantes.idParticipante=cuentas.idParticipante " +
										"AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
										"AND cuentas.estadoDeRegistro = 1 " +
										"AND movimientos.idCuenta= ? " +
										"AND movimientos.idCuenta=cuentas.idCuenta " +
										"AND movimientos.tipo= ? AND movimientos.fecha >= ? AND movimientos.fecha <= ? " +
										"AND movimientos.estadoDeRegistro = 1");

            objSaldosMovimientosFA = (ObjSaldosMovimientosFA)saldosCuentas.get("objSaldosMovimientosFA");

            divisor = obtenerSaldoConEspecificaciones((String)parametros.get("72"),objSaldosMovimientosFA);

            for(int i=0; i<cuentasPositivas.size(); i++){
                ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasPositivas.elementAt(i);
		reparteInteresPorTipo(ps, fecha2, "" + osmfa.identificador,interesARepartir, osmfa, divisor, parametros,tipoDestino);
            }

            stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = " + idCuenta + " AND tipo = " + tipoOrigen );

	}catch (Exception e){
            e.printStackTrace();
            String nomMet = "boolean calcularIntereses()";
            throw new SQLException("\nMet BD: " + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt);
            returnConexion(conn,ps2,rst,stmt);
	}
    }

    public boolean calcularInteresesPP(int idGrupo, long fecha,Vector datosIntereses) throws SQLException, NamingException {
        PreparedStatement ps2 = null;
	try{
            Vector identificadoresDeCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos(idGrupo,"2");//PP
            getConexion();
            stmt = conn.createStatement();

            //CALCULA INTERESES
            ps = conn.prepareStatement("SELECT SUM(movimientos.monto) FROM cuentas,participantes,movimientos WHERE " +
									   "participantes.estadoDeRegistro = 1 " +
									   "AND participantes.idParticipante=cuentas.idParticipante " +
									   "AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
									   "AND cuentas.estadoDeRegistro = 1 " +
									   "AND movimientos.idCuenta= ? " +
									   "AND movimientos.idCuenta=cuentas.idCuenta " +
									   "AND movimientos.tipo= ? AND movimientos.fecha >= ? AND movimientos.fecha <= ? " +
									   "AND movimientos.estadoDeRegistro = 1");


            ps2 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

            for(int i=0; i<identificadoresDeCuentas.size(); i++){
                String idCuenta = (String)identificadoresDeCuentas.elementAt(i);
		ObjSaldosMovimientosPP saldosParticipante = new ObjSaldosMovimientosPP();
		saldosParticipante.apoEmprBas                       = obtenSaldoParcial(rst,ps,idCuenta, 1,0,fecha);
		saldosParticipante.apoEmprAdi                       = obtenSaldoParcial(rst,ps,idCuenta, 2,0,fecha);
		saldosParticipante.apoEmplBas                       = obtenSaldoParcial(rst,ps,idCuenta, 3,0,fecha);
		saldosParticipante.apoEmplAdi                       = obtenSaldoParcial(rst,ps,idCuenta, 4,0,fecha);
		saldosParticipante.apoEmplCom                       = obtenSaldoParcial(rst,ps,idCuenta, 5,0,fecha);
		saldosParticipante.intApoEmprBas                    = obtenSaldoParcial(rst,ps,idCuenta, 6,0,fecha);
		saldosParticipante.intApoEmprAdi                    = obtenSaldoParcial(rst,ps,idCuenta, 7,0,fecha);
		saldosParticipante.intApoEmplBas                    = obtenSaldoParcial(rst,ps,idCuenta, 8,0,fecha);
		saldosParticipante.intApoEmplAdi                    = obtenSaldoParcial(rst,ps,idCuenta, 9,0,fecha);
		saldosParticipante.intApoEmplCom                    = obtenSaldoParcial(rst,ps,idCuenta, 10,0,fecha);
		saldosParticipante.apoEmplComExc                    = obtenSaldoParcial(rst,ps,idCuenta, 13,0,fecha);
		saldosParticipante.intApoEmplComExc                 = obtenSaldoParcial(rst,ps,idCuenta, 16,0,fecha);
		saldosParticipante.transito                         = obtenSaldoParcial(rst,ps,idCuenta, 17,0,fecha);
		saldosParticipante.intTransito                      = obtenSaldoParcial(rst,ps,idCuenta, 18,0,fecha);
		saldosParticipante.liquidacionEmpleado              = obtenSaldoParcial(rst,ps,idCuenta, 19,0,fecha);
                saldosParticipante.liquidacionEmpresaBasica         = obtenSaldoParcial(rst,ps,idCuenta, 20,0,fecha);
                saldosParticipante.liquidacionEmpresaAdicional      = obtenSaldoParcial(rst,ps,idCuenta, 21,0,fecha);
                saldosParticipante.intliquidacionEmpresaBasica      = obtenSaldoParcial(rst,ps,idCuenta, 22,0,fecha);
                saldosParticipante.intliquidacionEmpresaAdicional   = obtenSaldoParcial(rst,ps,idCuenta, 23,0,fecha);

		for(int j=0; j<datosIntereses.size(); j++){
                    ObjDetalleFondo detalleFondo =  (ObjDetalleFondo)datosIntereses.elementAt(j);
                    calculaInteresPorTipoMovimientoParaEsteFondoPP(ps2,fecha,idCuenta,detalleFondo,saldosParticipante);
		}
            }
        }catch(Exception e){
            e.printStackTrace();
            String nomMet = "boolean calcularIntereses()";
            throw new SQLException("\nMet BD: " + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt);
            returnConexion(conn,ps2,rst,stmt);
	}
        return false;
    }

    public void calculaInteresPorTipoMovimientoParaEsteFondoFA(PreparedStatement ps, long fecha, String idCuenta, ObjDetalleFondo detalleFondo, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros) throws SQLException, NamingException {

        TotalSaldosFA tspa = new TotalSaldosFA();
	double interesParticipante = 0.0;

	tspa.totalApoEmpr	= saldosParticipante.apoEmpresa + saldosParticipante.intApoEmpresa - saldosParticipante.retiroEmpresa;
	tspa.totalApoExt	= saldosParticipante.aportacionExtraordinaria + saldosParticipante.intAportacionExtraordinaria - saldosParticipante.retiroExtraordinarias ;
	tspa.totalApoEmpl	= saldosParticipante.apoEmpleado + saldosParticipante.intApoEmpleado - saldosParticipante.retiroParticipante;
	tspa.totalApoVol	= saldosParticipante.apoVoluntaria + saldosParticipante.intApoVoluntaria - saldosParticipante.retiroParticipanteVol;
	tspa.totalTransito	= saldosParticipante.movTransito + saldosParticipante.intMovTransito;
	tspa.totalPagoExc	= saldosParticipante.pagoExcedido + saldosParticipante.intPagoExcedido - saldosParticipante.retiroPagoExcedido;

	double interes = (detalleFondo.totalActual-detalleFondo.totalAnterior);
	if(Double.parseDouble((String)parametros.get("74"))>0.0){
            interes = interes * ((100.0 - Double.parseDouble((String)parametros.get("74")))/100.0);
	}

	double divisorSaldoPrestamos = 0;
        if(tspa.totalApoEmpr >0){ divisorSaldoPrestamos += tspa.totalApoEmpr;}
        if(tspa.totalApoEmpl >0){ divisorSaldoPrestamos += tspa.totalApoEmpl;}
        if(tspa.totalApoVol >0){ divisorSaldoPrestamos += tspa.totalApoVol;}
        if(tspa.totalApoExt >0){ divisorSaldoPrestamos += tspa.totalApoExt;}
        if(tspa.totalTransito >0){ divisorSaldoPrestamos += tspa.totalTransito;}
        if(tspa.totalPagoExc >0){ divisorSaldoPrestamos += tspa.totalPagoExc;}

        interesParticipante = (interes * obtenerSaldoConEspecificaciones((String)parametros.get("172"), saldosParticipante))/divisor;
        for(int i=0; i<detalleFondo.movimientosAsociados.size(); i++){
            ObjFondoMovimiento fondoMovimiento = (ObjFondoMovimiento)detalleFondo.movimientosAsociados.elementAt(i);
            int tipo = fondoMovimiento.objTipoMovimiento.getIdTipoMovimiento();

            if(tipo == 1001 && tspa.totalApoEmpr > 0.0){	//"Aportacion de la Empresa"
                tspa.interesApoEmpr = (interesParticipante * tspa.totalApoEmpr) /divisorSaldoPrestamos;
                insertaMovimiento( ps, fecha, idCuenta, 1004, tspa.interesApoEmpr, tspa.interesApoEmpr + saldosParticipante.intApoEmpresa);
            }
            if(tipo == 1002 && tspa.totalApoEmpl > 0.0){	//"Aportacion del Empleado"
                tspa.interesApoEmpl = (interesParticipante * tspa.totalApoEmpl) /divisorSaldoPrestamos;
                insertaMovimiento( ps, fecha, idCuenta, 1005, tspa.interesApoEmpl, tspa.interesApoEmpl + saldosParticipante.intApoEmpleado);
            }
            if(tipo == 1003 && tspa.totalApoVol > 0.0){	//"Aportacion Voluntaria"
                tspa.interesApoVol = (interesParticipante * tspa.totalApoVol) /divisorSaldoPrestamos;
                insertaMovimiento( ps, fecha, idCuenta, 1006, tspa.interesApoVol, tspa.interesApoVol + saldosParticipante.intApoVoluntaria);
            }
            if(tipo == 1026 && tspa.totalApoExt > 0.0){	//"Aportacion Extraordinaria"
                tspa.interesApoExt = (interesParticipante * tspa.totalApoExt) /divisorSaldoPrestamos;
                insertaMovimiento( ps, fecha, idCuenta, 1027, tspa.interesApoExt, tspa.interesApoExt + saldosParticipante.intAportacionExtraordinaria);
            }
            if(tipo == 1020 && tspa.totalPagoExc > 0.0){	//"Pago Excedido"
                tspa.interesPagoExc = (interesParticipante * tspa.totalPagoExc) /divisorSaldoPrestamos;
                insertaMovimiento( ps, fecha, idCuenta, 1021, tspa.interesPagoExc, tspa.interesPagoExc + saldosParticipante.intPagoExcedido);
            }
            if(tipo == 1011 && tspa.totalTransito > 0.0){	//"Movimientos en Transito"
                tspa.interesTransito = (interesParticipante * tspa.totalTransito) /divisorSaldoPrestamos;
                insertaMovimiento( ps, fecha, idCuenta, 1012, tspa.interesTransito, tspa.interesTransito + saldosParticipante.intMovTransito);
            }
        }
    }

    public void calculaInteresFALiquidacion(PreparedStatement ps, long fecha, String idCuenta, double interes, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros, int tipo) throws SQLException, NamingException {

        double interesParticipante = 0.0;

	if(Double.parseDouble((String) parametros.get("74")) > 0.0){
            interes = interes * ((100.0 - Double.parseDouble((String) parametros.get("74"))) / 100.0);
	}

        interesParticipante = (interes * obtenerSaldoConEspecificaciones((String) parametros.get("172"),saldosParticipante))/divisor;
        insertaMovimiento(ps, fecha, idCuenta, tipo, interesParticipante, 0);
    }

    public void reparteInteresPorTipo(PreparedStatement ps, long fecha, String idCuenta, double interes, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros, int tipo) throws SQLException, NamingException {

        double interesParticipante = 0.0;

	if(Double.parseDouble((String) parametros.get("74")) > 0.0){
            interes = interes * ((100.0 - Double.parseDouble((String) parametros.get("74"))) / 100.0);
	}

        interesParticipante = (interes * obtenerSaldoConEspecificaciones((String) parametros.get("172"),saldosParticipante))/divisor;
        insertaMovimiento(ps, fecha, idCuenta, tipo, interesParticipante, 0);
    }
/*
	public void reparteInteresPorTipo(PreparedStatement ps, long fecha, String idCuenta, double interes, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros, int tipo) throws SQLException, NamingException {

		double interesParticipante = 0.0;

		if (Double.parseDouble((String) parametros.get("74")) > 0.0) {
			interes = interes * ((100.0 - Double.parseDouble((String) parametros.get("74"))) / 100.0);
		}

		if (((String) parametros.get("172")).equals("0")) {
				interesParticipante = (interes * saldosParticipante.getSaldosNetos()) / divisor;
				insertaMovimiento(ps, fecha, idCuenta, tipo, interesParticipante, 0);
		} else if (((String) parametros.get("172")).equals("1")) {
				interesParticipante = (interes * saldosParticipante.getSaldosBrutosSimples()) / divisor;
				insertaMovimiento(ps, fecha, idCuenta, tipo, interesParticipante, 0);
		} else if (((String) parametros.get("172")).equals("2")) {
				interesParticipante = (interes * saldosParticipante.getSaldosBrutos()) / divisor;
				insertaMovimiento(ps, fecha, idCuenta, tipo, interesParticipante, 0);
		} else if (((String) parametros.get("172")).equals("3")) {
				interesParticipante = (interes * saldosParticipante.getSaldosBrutosCompuestos()) / divisor;
				insertaMovimiento(ps, fecha, idCuenta, tipo, interesParticipante, 0);
		}
	}
    */
    public double calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFA(long fecha,int idGrupo, Hashtable parametros, int diferencia,String []mecanicaIntereses, Vector participantesConPrestamo,String plan) throws SQLException, NamingException, RemoteException {

        double saldoInteresesPrestamos = 0.0;
        double tasaParametro = Double.parseDouble((String)parametros.get("8"));
        double tasaDiaria = 0;
        double tasaAnual = 0;
        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));

        tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"), tasaParametro, diasPorAnio);
        
	PreparedStatement ps = null;
	PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        PreparedStatement ps4 = null;

        ResultSet rst2 = null;

	boolean fueNueva=false;
	try{
            if(conn == null){
                getConexion();
		fueNueva =true;
            }

            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("SELECT SUM(movimientos.monto) FROM cuentas,participantes,movimientos WHERE " +
									" participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante=cuentas.idParticipante " +
									" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND movimientos.idCuenta= ? " +
									" AND movimientos.idCuenta = cuentas.idCuenta " +
									" AND movimientos.tipo = ? AND movimientos.fecha >= ? AND movimientos.fecha <= ? " +
									" AND movimientos.estadoDeRegistro = 1");

            ps3 = conn.prepareStatement("SELECT SUM(monto) monto,tipo FROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 " +
                                        " group by tipo");

            ps4 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,4,?)");

            double interesPrestamoIndividual = 0, interesAnualizado = 0;
                
            if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                // En caso de que se tenga definido la TIIE, se ontiene su valor actual
                if(((String)parametros.get("49")).equals("Tasa TIIE Anualizada mas N puntos")){
                    
                    try{
                        double[] valores = new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenUltimosIndices();
                        interesAnualizado = valores[sis.neg.NegConstantes.INDICES_VALORES.TIIE.getValor()];
                    }catch(Exception e){

                    }
                    //System.out.println("interesAnualizado " + random + " : " + interesAnualizado);
                    
                }else{
                    
                    interesAnualizado = new sis.ejb.AccesoEJB().inicializaEjbIntereses().traerUltimoMontoIntereses(idGrupo, plan);
                
                }
            }

            sis.ejb.EjbMovimientosRemote ejBMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

            for(int i=0; i<participantesConPrestamo.size(); i++){
                double diferenciaDias = diferencia;

		ObjPrestamo objPrestamo = (ObjPrestamo)participantesConPrestamo.elementAt(i);

                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                if(((String)(parametros.get("168"))).equals("Si")){
                    osmfa = ejBMovimientosRemote.obtenTotalesParticipanteConRefPrestamo(objPrestamo.getIdCuenta(),objPrestamo.getIdPrestamo());
                }else{
                    osmfa = ejBMovimientosRemote.obtenTotalesParticipante(objPrestamo.getIdCuenta());
                }

		if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija")){
                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija por préstamo")){
                        tasaAnual = objPrestamo.getTasa();
                        tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"), tasaAnual, diasPorAnio);
                        //Si se capitalizan intereses
                        if(((String)(parametros.get("191"))).equals("Si")){
                            interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses) + osmfa.intPrestamo) * (tasaDiaria * (double)(diferenciaDias));
                        }else{
                            interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses)) * (tasaDiaria * (double)(diferenciaDias));
                        }
                    }else{
                         if(((String)(parametros.get("191"))).equals("Si")){
                             interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses) + osmfa.intPrestamo) * (tasaDiaria * (double)(diferenciaDias));
                         }else{
                            interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses)) * (tasaDiaria * (double)(diferenciaDias));
                         }
                    }
		}else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")){
                    
                    if(((String)(parametros.get("191"))).equals("Si")){
                        interesPrestamoIndividual = (osmfa.prestamo +  osmfa.intPrestamo)  * (Double.parseDouble((String)parametros.get("8"))/100.0);
                    }else{
                        interesPrestamoIndividual = osmfa.prestamo * (Double.parseDouble((String)parametros.get("8"))/100.0);
                    }
                    
                    int numPeriodosAAplicar = obtenNumeroPeriodosAAplicar(idGrupo, objPrestamo.getIdCuenta(), Integer.parseInt(plan), fecha, objPrestamo.getFecha(), parametros);
                    if(numPeriodosAAplicar==0) interesPrestamoIndividual = 0;
                    else interesPrestamoIndividual*= numPeriodosAAplicar;
		}else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                    double interesTotalAnualizado = interesAnualizado + (Double.parseDouble((String)parametros.get("8"))/100);
                    
                    if(((String)parametros.get("49")).equals("Tasa TIIE Anualizada mas N puntos")){
                        
                        try{
                            interesTotalAnualizado = (interesAnualizado + objPrestamo.getTasa())/100;
                        }catch(Exception e){
                            interesTotalAnualizado = interesAnualizado/100;
                        }
                        tasaDiaria = interesTotalAnualizado / diasPorAnio;
                        //System.out.println("tasaDiaria " + random + " : " + tasaDiaria);
                    
                        double saldosParticipantePrestamo = osmfa.prestamo - osmfa.prepagoCapital;
                        //System.out.println("saldosParticipantePrestamo " + random + " : " + saldosParticipantePrestamo);

                        interesPrestamoIndividual = (saldosParticipantePrestamo * (tasaDiaria * (double)(diferenciaDias)));
                        //System.out.println("interesPrestamoIndividual " + random + " : " + interesPrestamoIndividual);
                        
                        
                    }else{
                        double saldosParticipantePrestamo = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses));

                        if(((String)(parametros.get("191"))).equals("Si")){
                            interesPrestamoIndividual = (saldosParticipantePrestamo + osmfa.intPrestamo) * (tasaDiaria * (double)(diferenciaDias));
                        }else{
                            interesPrestamoIndividual = saldosParticipantePrestamo * (tasaDiaria * (double)(diferenciaDias));
                        }
                    }
                    
                    
		}
                if(interesPrestamoIndividual > 0){
                    insertaMovimientoConId(ps, fecha+i,""+objPrestamo.getIdCuenta(), 1008, interesPrestamoIndividual, objPrestamo.getIdPrestamo());
                    if(((String)parametros.get("184")).equals("Si")){
                        insertaMovimientoConIdH(ps4, fecha+i+1,""+objPrestamo.getIdCuenta(), 1008, interesPrestamoIndividual, objPrestamo.getIdPrestamo());
                    }
                    saldoInteresesPrestamos += interesPrestamoIndividual;
                }
            }
	}catch(Exception e){
            e.printStackTrace();
	}finally{
            if(fueNueva){
                returnConexion(conn, ps, rst, stmt);
		returnConexion(conn, ps2, rst, stmt);
                returnConexion(conn, ps3, rst2, stmt);
                returnConexion(conn, ps4, rst2, stmt);
            }
	}
	return saldoInteresesPrestamos;
    }

    public double calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF(long fecha,int idGrupo, Hashtable parametros, int diferencia,String []mecanicaIntereses, Vector participantesConPrestamo,String plan) throws SQLException, NamingException, RemoteException {

        double saldoInteresesPrestamos = 0.0;
        double tasaParametro = Double.parseDouble((String)parametros.get("8"));
        double tasaDiaria = 0;
        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));

        tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"),tasaParametro,diasPorAnio);

        PreparedStatement ps = null;
	PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        ResultSet rst2 = null;

        boolean fueNueva=false;

        try{
            if(conn == null){
                getConexion();
		fueNueva =true;
            }

            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("SELECT SUM(movimientos.monto) FROM cuentas,participantes,movimientos WHERE " +
									" participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante=cuentas.idParticipante " +
									" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND movimientos.idCuenta= ? " +
									" AND movimientos.idCuenta = cuentas.idCuenta " +
									" AND movimientos.tipo = ? AND movimientos.fecha >= ? AND movimientos.fecha <= ? " +
									" AND movimientos.estadoDeRegistro = 1");

            ps3 = conn.prepareStatement("SELECT SUM(monto) monto,tipo FROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 " +
                                        " group by tipo");


            double interesPrestamoIndividual = 0, interesAnualizado = 0;

            if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                interesAnualizado = new sis.ejb.AccesoEJB().inicializaEjbIntereses().traerUltimoMontoIntereses(idGrupo, plan);
            }

            sis.ejb.EjbMovimientosRemote ejBMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

            double tasaTemporalInfonavit = Double.parseDouble((String)parametros.get("8"));

            if(((String)(parametros.get("177"))).equals("Si")){//Caso infonavit
                if(((String)parametros.get("69")).equals("Anual")){
                    tasaTemporalInfonavit = tasaTemporalInfonavit / 6.0;
                }
            }

            for(int i=0; i< participantesConPrestamo.size(); i++){
                double diferenciaDias = diferencia;

		ObjPrestamo objPrestamo = (ObjPrestamo)participantesConPrestamo.elementAt(i);

                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                if(((String)(parametros.get("168"))).equals("Si")){
                    osmfa = ejBMovimientosRemote.obtenTotalesParticipanteConRefPrestamoYF(objPrestamo.getIdCuenta(),objPrestamo.getIdPrestamo(),fecha);
                }else{
                    osmfa = ejBMovimientosRemote.obtenTotalesParticipanteYF(objPrestamo.getIdCuenta(),fecha);
                }

		if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija")){
                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija por préstamo")){
                        tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"),objPrestamo.getTasa(),diasPorAnio);
			interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses)) * (tasaDiaria * (double)(diferenciaDias));
                    }else{
                        interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses)) * (tasaDiaria * (double)(diferenciaDias));
                    }
		}else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")){
                    interesPrestamoIndividual = osmfa.prestamo * (Double.parseDouble((String)parametros.get("8"))/100.0);
                    int numPeriodosAAplicar = obtenNumeroPeriodosAAplicar(idGrupo, objPrestamo.getIdCuenta(), Integer.parseInt(plan), fecha, objPrestamo.getFecha(), parametros);
                    if(numPeriodosAAplicar==0) interesPrestamoIndividual = 0;
                    else interesPrestamoIndividual*= numPeriodosAAplicar;
		}else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                    double interesTotalAnualizado = interesAnualizado + (Double.parseDouble((String)parametros.get("8"))/100);
                    tasaDiaria = interesTotalAnualizado / diasPorAnio;
                    double saldosParticipantePrestamo = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses));
                    interesPrestamoIndividual = saldosParticipantePrestamo * (tasaDiaria * (double)(diferenciaDias));
		}

                stmt = conn.createStatement();

                boolean insertar = true;
                int contTemp = 0;
                        
                try{
                    if(interesPrestamoIndividual>0){
                        insertaMovimientoConId(ps, fecha+i+contTemp,""+objPrestamo.getIdCuenta(), 1008, interesPrestamoIndividual, objPrestamo.getIdPrestamo());
                    }
                }catch(Exception e){
                    do{
                        contTemp++;
                        insertaMovimientoConId(ps, fecha+i+contTemp,""+objPrestamo.getIdCuenta(), 1008, interesPrestamoIndividual, objPrestamo.getIdPrestamo());
                        insertar = false;
                    }while(insertar);
                }
                saldoInteresesPrestamos += interesPrestamoIndividual;
            }
	}catch(Exception e){
            e.printStackTrace();
	}finally{
            if(fueNueva){
                returnConexion(conn, ps, rst, stmt);
		returnConexion(conn, ps2, rst, stmt);
                returnConexion(conn, ps3, rst2, stmt);
            }
	}
        return saldoInteresesPrestamos;
    }

    private int obtenNumeroPrimasAAplicar(int idGrupo, int idCuenta, int idPlan, long fechaAplicacion) throws SQLException, NamingException, RemoteException{
        // Busca el ultimo calculo de intereses de prestamo que tuvo este participante
        String parametro181 = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo,181);
        double diasPorAnio = Double.parseDouble(parametro181);
	long fechaUltimoMovimientoPrima = 0;

        try{
            fechaUltimoMovimientoPrima = obtenUltimaFechaDeTipoMovimientoPorPlan(idGrupo, idCuenta, idPlan,fechaAplicacion,1009);
	}catch(Exception e){
            e.printStackTrace();
        }

        // Respecto a la fecha de aplicacion del movimiento verifica que ya hayan transcurrido n dias (segun si la seleccion de la aplicacion de la tasa es semanal, catorcenal, quinenal o mensual)
        int dias = HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaUltimoMovimientoPrima), new java.util.Date(fechaAplicacion));
        // Si ya pasaron regresa un true de lo contrario un false
        if(dias >= numeroDias("Mensual",diasPorAnio))
            return dias/numeroDias("Mensual",diasPorAnio);
        else return 0;
    }

    private int obtenNumeroPeriodosAAplicar(int idGrupo, int idCuenta, int idPlan, long fechaAplicacion, long fechaPrestamo, Hashtable parametros){
        // Busca el ultimo calculo de intereses de prestamo que tuvo este participante
	long fechaUltimoMovimientoInteresesDePrestamo = fechaPrestamo;
        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));

        try{
            fechaUltimoMovimientoInteresesDePrestamo = obtenUltimaFechaDeTipoMovimientoPorPlan(idGrupo, idCuenta, idPlan,fechaPrestamo,1008);
	}catch(Exception e){
            e.printStackTrace();
        }
        // Respecto a la fecha de aplicacion del movimiento verifica que ya hayan transcurrido n dias (segun si la seleccion de la aplicacion de la tasa es semanal, catorcenal, quinenal o mensual)
        int dias = HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaUltimoMovimientoInteresesDePrestamo ), new java.util.Date(fechaAplicacion));
        // Si ya pasaron regresa un true de lo contrario un false
        if(dias >= numeroDias((String)parametros.get("69"),diasPorAnio))
            return dias/numeroDias((String)parametros.get("69"),diasPorAnio);
        else return 0;
    }

    public int numeroDias(String periodicidad, double diasPorAnio) {
        if(periodicidad.equals("Semanal")) return 7;
	else if(periodicidad.equals("Catorcenal")) return 14;
	else if(periodicidad.equals("Quincenal")) return 15;
	else if(periodicidad.equals("Mensual")) return 30;
        else if(periodicidad.equals("Bimestral")) return 60;
	else return (int)diasPorAnio;
    }

    private long obtenUltimaFechaDeTipoMovimientoPorPlan(int idGrupo,int idCuenta, int plan, long fechaMovimiento, int tipoMovimiento) throws SQLException, NamingException {

        long fecha = fechaMovimiento;
	//Conexion de la base de datos
	try{
            getConexion();
            stmt = conn.createStatement();
            if(plan==1||plan==3){
                rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) FROM cuentas,participantes,movimientos WHERE " +
										"participantes.estadoDeRegistro = 1 " +
										"AND participantes.idParticipante=cuentas.idParticipante " +
										"AND cuentas.plan=" + plan + " AND " +
										"cuentas.idCuenta=" + idCuenta + " AND " +
										"cuentas.estadoDeRegistro = 1 " +
										"AND participantes.idGrupo=" + idGrupo + " AND " +
										"cuentas.idCuenta=movimientos.idCuenta AND " +
										"movimientos.tipo="+tipoMovimiento+" AND " +
										"movimientos.monto<>0 " +
										"AND movimientos.estadoDeRegistro = 1");

                if(rst.next()){
                    fecha = rst.getLong(1);
                    if(fecha==0) fecha = fechaMovimiento;
		}
            }
	}catch (SQLException ex){
            ex.printStackTrace();
            returnConexion(conn, null, rst, stmt);
            throw new SQLException("\nMet BD: " + ex.getMessage());
	}finally{
            returnConexion(conn,null,rst,stmt);
        }
	return fecha;
    }

    public void calculaInteresPorTipoMovimientoParaEsteFondoPP(PreparedStatement ps2,long fecha, String idCuenta, ObjDetalleFondo detalleFondo, ObjSaldosMovimientosPP saldosParticipante) throws SQLException, NamingException {
        try{
            TotalSaldosPP tspa = new TotalSaldosPP();

            tspa.totalEmprBas		= saldosParticipante.apoEmprBas + saldosParticipante.intApoEmprBas;
            tspa.totalEmprAdi		= saldosParticipante.apoEmprAdi + saldosParticipante.intApoEmprAdi;
            tspa.totalEmplBas		= saldosParticipante.apoEmplBas + saldosParticipante.intApoEmplBas;
            tspa.totalEmplAdi		= saldosParticipante.apoEmplAdi + saldosParticipante.intApoEmplAdi;
            tspa.totalEmplCom		= saldosParticipante.apoEmplCom + saldosParticipante.intApoEmplCom;
            tspa.totalEmplComExc	= saldosParticipante.apoEmplComExc + saldosParticipante.intApoEmplComExc;
            tspa.totalTransito		= saldosParticipante.transito + saldosParticipante.intTransito;

            double interes = detalleFondo.totalActual - detalleFondo.totalAnterior;

            for(int i=0; i<detalleFondo.movimientosAsociados.size(); i++){
                ObjFondoMovimiento fondoMovimiento = (ObjFondoMovimiento)detalleFondo.movimientosAsociados.elementAt(i);
		int tipo = fondoMovimiento.objTipoMovimiento.getIdTipoMovimiento();

		if(tipo == 1 && tspa.totalEmprBas != 0.0){	//"Aportacion de la Empresa Basica"
                    tspa.interesApoEmprBas = interes * tspa.totalEmprBas / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 6, tspa.interesApoEmprBas, tspa.interesApoEmprBas + saldosParticipante.intApoEmprBas);
		}
		if(tipo == 2 && tspa.totalEmprAdi != 0){	//"Aportacion de la Empresa Adicional"
                    tspa.interesApoEmprAdi = interes * tspa.totalEmprAdi / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 7, tspa.interesApoEmprAdi, tspa.interesApoEmprAdi + saldosParticipante.intApoEmprAdi);
		}
		if(tipo == 3 && tspa.totalEmplBas != 0){	//"Aportacion del Empleado Basica"
                    tspa.interesApoEmplBas = interes * tspa.totalEmplBas / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 8, tspa.interesApoEmplBas, tspa.interesApoEmplBas + saldosParticipante.intApoEmplBas);
		}
		if(tipo == 4 && tspa.totalEmplAdi != 0){	//"Aportacion del Empleado Adicional"
                    tspa.interesApoEmplAdi = interes * tspa.totalEmplAdi / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 9, tspa.interesApoEmplAdi, tspa.interesApoEmplAdi + saldosParticipante.intApoEmplAdi);
		}
		if(tipo == 5 && tspa.totalEmplCom != 0){	//"Aportacion del Empleado Complementaria"
                    tspa.interesApoEmplCom = interes * tspa.totalEmplCom / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 10, tspa.interesApoEmplCom, tspa.interesApoEmplCom + saldosParticipante.intApoEmplCom);
		}
		if(tipo == 13 && tspa.totalEmplComExc != 0){	//"Aportacion del Empleado Complementaria Excedida"
                    tspa.interesApoEmplComExc = interes * tspa.totalEmplComExc / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 16, tspa.interesApoEmplComExc, tspa.interesApoEmplComExc + saldosParticipante.intApoEmplComExc);
		}
		if(tipo == 17 && tspa.totalTransito != 0){	//"Saldo en Transito"
                    tspa.interesTransito = interes * tspa.totalTransito / detalleFondo.totalAnterior;
                    insertaMovimiento(ps2, fecha, idCuenta, 18, tspa.interesTransito, tspa.interesTransito + tspa.totalTransito);
		}
            }
	}catch(Exception e){
            e.printStackTrace();
	}
    }

    public long obtenUltimaFechaDeCalculoDeIntereses(int idGrupo,String plan) throws SQLException, NamingException {

        long fecha = 0;
	//Conexion de la base de datos
	try{
            getConexion();
            stmt = conn.createStatement();

            if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
                rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ MAX(movimientos.fecha) \nFROM cuentas,participantes,movimientos WHERE " +
										"participantes.estadoDeRegistro = 1 " +
										"AND participantes.idParticipante=cuentas.idParticipante " +
										"AND cuentas.plan=" + plan + " AND " +
										"participantes.idGrupo=" + idGrupo + " AND " +
										"cuentas.idCuenta=movimientos.idCuenta " +
										"AND cuentas.estadoDeRegistro = 1 AND (" +
										"movimientos.tipo=1004 OR " +
										"movimientos.tipo=1005 OR " +
										"movimientos.tipo=1006 OR " +
										"movimientos.tipo=1021 OR " +
										"movimientos.tipo=1027) " +
										"AND movimientos.estadoDeRegistro = 1");

                if(rst.next()){
                    fecha = rst.getLong(1);
		}else{
                    fecha = 0;
		}
            }
            if(plan.equals("2")){
                rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ MAX(movimientos.fecha) \nFROM cuentas,participantes,movimientos WHERE " +
										"participantes.estadoDeRegistro = 1 " +
										"AND participantes.idParticipante=cuentas.idParticipante AND " +
										"cuentas.plan=" + plan + " AND " +
										"participantes.idGrupo=" + idGrupo + " AND " +
										"cuentas.idCuenta=movimientos.idCuenta " +
										"AND cuentas.estadoDeRegistro = 1 AND (" +
										"movimientos.tipo=6 OR " +
										"movimientos.tipo=7 OR " +
										"movimientos.tipo=8 OR " +
										"movimientos.tipo=9 OR " +
										"movimientos.tipo=10 OR " +
										"movimientos.tipo=14 OR " +
										"movimientos.tipo=15 OR " +
										"movimientos.tipo=16 OR " +
										"movimientos.tipo=18) " +
										"AND movimientos.estadoDeRegistro = 1");

                if(rst.next()){
                    fecha = rst.getLong(1);
		}else{
                    fecha = 0;
		}
            }
	}catch(SQLException ex){
            ex.printStackTrace();
            returnConexion(conn, ps, rst, stmt);
            throw new SQLException("\nMet BD: " + ex.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return fecha;
    }

    public long obtenFechaAnteriorDeCalculoDeIntereses(int idGrupo,String plan,long fecha) throws SQLException, NamingException {
        //Conexion de la base de datos
	try{
            getConexion();
            stmt = conn.createStatement();

            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 " +
				"AND participantes.idParticipante=cuentas.idParticipante " +
				"AND cuentas.plan="+plan+" AND " +
				"participantes.idGrupo=" + idGrupo + " AND " +
				"cuentas.idCuenta=movimientos.idCuenta " +
				"AND cuentas.estadoDeRegistro = 1 AND (" +
				"movimientos.tipo=1004 OR " +
				"movimientos.tipo=1005 OR " +
				"movimientos.tipo=1006 OR " +
				"movimientos.tipo=1027 OR " +
				"movimientos.tipo=1021) " +
				"AND movimientos.estadoDeRegistro = 1 " +
				"AND movimientos.fecha < " + fecha);

            if(rst.next()){
                fecha = rst.getLong(1);
            }else{
                fecha = 0;
            }
	}catch(SQLException ex){
            ex.printStackTrace();
            returnConexion(conn,ps,rst,stmt);
            throw new SQLException("\nMet BD: " + ex.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return fecha;
    }

    public long obtenUltimaFechaDeMovimientos(int idGrupo) throws SQLException, NamingException {
        //Conexion de la base de datos
        try{
            getConexion();
            stmt = conn.createStatement();

            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 " +
				"AND participantes.idParticipante=cuentas.idParticipante " +
				"AND participantes.idGrupo=" + idGrupo + " AND " +
				"cuentas.idCuenta=movimientos.idCuenta " +
				"AND cuentas.estadoDeRegistro = 1 " +
				"AND movimientos.estadoDeRegistro = 1");

            if(rst.next()){
                return rst.getLong(1);
            }
	}catch (SQLException ex){
            ex.printStackTrace();
            returnConexion(conn,ps,rst,stmt);
            throw new SQLException("\nMet BD: " + ex.getMessage());
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return -1;
    }

    public void interesesPorCSV(int idGrupo, Vector elementoInteresesTemp, long fecha, String plan) throws SQLException, NamingException, RemoteException {
        getConexion();

        PreparedStatement ps2 = null;

        try{

            stmt = conn.createStatement();

            /*Inicializacion de los EJB*/
            sis.ejb.EjbParametrosRemote ejbParametrosRemote = new sis.ejb.AccesoEJB().inicializaEjbParametros();

            Hashtable parametros = ejbParametrosRemote.obtenerParametrosDeGrupo(idGrupo);
            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,4,?)");
            int idCuenta = 0;
            double interesARepartir = 0;
            String numeroEmpleado	= ejbParametrosRemote.obtenParametroComercial(idGrupo,82);

            for(int i=0;i<elementoInteresesTemp.size();i++){
                DatIntereses datIntereses = (DatIntereses)elementoInteresesTemp.elementAt(i);

		if (numeroEmpleado.equals("idParticipante")) {
                    consultaSQL = "SELECT c.idCuenta FROM participantes p JOIN cuentas c"
                            + " ON p.idParticipante = c.idParticipante"
                            + " WHERE p.estadoDeRegistro = 1"
                            + " AND p.idParticipante = '" + datIntereses.getIdParticipante() + "'"
                            + " AND p.idGrupo = " + idGrupo
                            + " AND (c.estatus = 1 OR c.estatus = 2)"
                            + " AND c.estadoDeRegistro = 1"
                            + " AND c.plan = '" + plan + "'";
                } else {
                    consultaSQL = "SELECT c.idCuenta FROM participantes p JOIN cuentas c"
                            + " ON p.idParticipante = c.idParticipante"
                            + " WHERE p.estadoDeRegistro = 1"
                            + " AND p.claveParticipante = '" + datIntereses.getIdParticipante() + "'"
                            + " AND p.idGrupo = " + idGrupo
                            + " AND (c.estatus = 1 OR c.estatus = 2)"
                            + " AND c.estadoDeRegistro = 1"
                            + " AND c.plan = '" + plan + "'";
                }

		rst = stmt.executeQuery(consultaSQL);

		if(rst.next()){
                    idCuenta = rst.getInt(1);
                }

		//INTERES DE LA EMPRESA
		if(datIntereses.getMontoEmpresa() != 0.0){
                    insertaMovimiento(ps,fecha,""+idCuenta,1004,datIntereses.getMontoEmpresa(),0);
		}
		//INTERES DEL EMPLEADO
		if(datIntereses.getMontoParticipante() != 0.0){
                    insertaMovimiento(ps,fecha, ""+idCuenta, 1005, datIntereses.getMontoParticipante(), 0);
		}
		//INTERES EMPLEADO VOLUNTARIA
		if(datIntereses.getMontoParticipanteVoluntaria() != 0.0){
                    insertaMovimiento(ps,fecha, ""+idCuenta, 1006, datIntereses.getMontoParticipanteVoluntaria(), 0);
		}
		//INTERES PRESTAMO POR REPARTIR
		if(datIntereses.getMontoPrestamos() != 0.0){
                    interesARepartir += datIntereses.getMontoPrestamos();
                    insertaMovimientoConId(ps,fecha, ""+idCuenta, 1008, datIntereses.getMontoPrestamos(), datIntereses.getIdPrestamo());
                    if(((String)parametros.get("184")).equals("Si")){
                        insertaMovimientoConIdH(ps2,fecha+1, ""+idCuenta, 1008, datIntereses.getMontoPrestamos(), datIntereses.getIdPrestamo());
                    }
		}
		//INTERES RECIBIDOS POR PRESTAMO
		if(datIntereses.getMontoIntRepartidosPrestamos() != 0.0){
                    insertaMovimiento(ps,fecha, ""+idCuenta, 1022, datIntereses.getMontoIntRepartidosPrestamos(), 0);
		}
		//INTERES PRESTAMO SIN REPARTIR
		if(datIntereses.getMontoPrestamosSinRepartir() != 0.0){
                    insertaMovimientoConId(ps,fecha+1, ""+idCuenta, 1008, datIntereses.getMontoPrestamosSinRepartir(), datIntereses.getIdPrestamo());
		}
            }

            //En caso de que el parámetro Repartir Intereses por Anticipado sea Si
            if(((String)parametros.get("86")).equals("Si")){
                Hashtable saldosParticipantes = new Hashtable();

                if(((String)parametros.get("172")).equals("0")){//Si son saldos netos
                    saldosParticipantes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fecha, idGrupo, plan,"");
                }else{
                    saldosParticipantes =  new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha, idGrupo, plan,null);
                }
                
                new sis.ejb.AccesoEJB().inicializaEjbPrestamos().reparteInteresDePrestamosFA(interesARepartir,fecha,idGrupo,plan,saldosParticipantes);
            }
        }catch(Exception e){
            e.printStackTrace();
            System.out.println("Error Consulta : "+ consultaSQL );
	}finally{
            returnConexion(conn,ps,rst,stmt);
            returnConexion(conn,ps2,rst,stmt);
	}
    }
    
	public void interesesPorCSVPP(int idGrupo, Vector elementoInteresesTemp, long fecha) throws SQLException, NamingException, RemoteException {

		try{
			getConexion();
			stmt = conn.createStatement();
			/*Inicializacion de los EJB*/
			sis.ejb.EjbParametrosRemote ejbParametrosRemote = new sis.ejb.AccesoEJB().inicializaEjbParametros();

			Hashtable parametros = ejbParametrosRemote.obtenerParametrosDeGrupo(idGrupo);
			ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
			int idCuenta = 0;
			double interesARepartir = 0;
			String numeroEmpleado	= ejbParametrosRemote.obtenParametroComercial(idGrupo,82);
			String tipoArchivoApo	= ejbParametrosRemote.obtenParametroComercial(idGrupo,59);


                    for(int i=0;i<elementoInteresesTemp.size();i++){
				DatInteresesPensiones datIntereses = (DatInteresesPensiones)elementoInteresesTemp.elementAt(i);

				if(numeroEmpleado.equals("idParticipante")){
					consultaSQL = "SELECT cuentas.idCuenta FROM participantes,cuentas" +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.idParticipante = '" + datIntereses.getIdParticipante() + "'" +
								  " AND participantes.idGrupo = " + idGrupo +
								  " AND participantes.idParticipante = cuentas.idParticipante" +
								  " AND participantes.estadoDeRegistro = 1" +
								  " AND (cuentas.estatus = 1 OR cuentas.estatus = 2)" +
								  " AND cuentas.estadoDeRegistro = 1" +
								  " AND cuentas.plan = 2";
				}else{
                                    //System.out.println("Ok");
					consultaSQL = "SELECT cuentas.idCuenta FROM participantes,cuentas" +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.claveParticipante = '" + datIntereses.getIdParticipante() + "'" +
								  " AND participantes.idGrupo = " + idGrupo +
								  " AND participantes.idParticipante = cuentas.idParticipante" +
								  " AND participantes.estadoDeRegistro = 1" +
								  " AND (cuentas.estatus = 1 OR cuentas.estatus = 2)" +
								  " AND cuentas.estadoDeRegistro = 1" +
								  " AND cuentas.plan = 2";
				}

				rst = stmt.executeQuery(consultaSQL);

				if(rst.next()){ idCuenta = rst.getInt(1); }

                                if(datIntereses.getEmpresaBasica() != 0.0){
					insertaMovimiento(ps,fecha,""+idCuenta,sis.neg.NegConstantes.movimientosPP.INTERES_EMPRESA_BASICA,datIntereses.getEmpresaBasica(),0);
				}
				if(datIntereses.getEmpresAdicional() != 0.0){
					insertaMovimiento(ps,fecha, ""+idCuenta, sis.neg.NegConstantes.movimientosPP.INTERES_EMPRESA_ADICIONAL, datIntereses.getEmpresAdicional(), 0);
				}
				if(datIntereses.getEmpleadoBasica() != 0.0){
					insertaMovimiento(ps,fecha, ""+idCuenta, sis.neg.NegConstantes.movimientosPP.INTERES_EMPLEADO_BASICA, datIntereses.getEmpleadoBasica(), 0);
				}
				if(datIntereses.getEmpleadoAdicional() != 0.0){
					insertaMovimiento(ps,fecha, ""+idCuenta, sis.neg.NegConstantes.movimientosPP.INTERES_EMPLEADO_ADICIONAL, datIntereses.getEmpleadoAdicional(), 0);
				}
				if(datIntereses.getEmpleadoComplementaria() != 0.0){
					insertaMovimiento(ps,fecha, ""+idCuenta, sis.neg.NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA, datIntereses.getEmpleadoComplementaria(), 0);
				}
				if(datIntereses.getEmpleadoComplementariaExcedida() != 0.0){
					insertaMovimiento(ps,fecha+1, ""+idCuenta, sis.neg.NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA_EXCEDIDA, datIntereses.getEmpleadoComplementariaExcedida(), 0);
				}
			}

		}catch(Exception e){
			e.printStackTrace();
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
	}

    

    /*El tercer parametro Ajuste, aplica en 1 cuando se requiera la cantidad que existio de diferencia ente la liquidacion
     y el saldo del participante, en otro caso, es O*/
    public Vector obtenTotalesFondoFA(int idGrupo,String plan, int ajuste) throws SQLException, RemoteException, NamingException {
        Vector fondos = new Vector();

	try{
            getConexion();
            stmt = conn.createStatement();

            //CALCULA TOTALES DE GRUPO POR TIPO DE MOVIMIENTO
            ObjSaldosMovimientosFA saldosGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoFA(idGrupo);

            TotalSaldosFA totalSaldosAnterioresGrupo        = new TotalSaldosFA();
            totalSaldosAnterioresGrupo.totalApoEmpr         = saldosGrupo.apoEmpresa + saldosGrupo.intApoEmpresa;
            totalSaldosAnterioresGrupo.totalApoEmpl         = saldosGrupo.apoEmpleado + saldosGrupo.intApoEmpleado;
            totalSaldosAnterioresGrupo.totalApoVol          = saldosGrupo.apoVoluntaria + saldosGrupo.intApoVoluntaria;
            totalSaldosAnterioresGrupo.totalApoExt          = saldosGrupo.aportacionExtraordinaria + saldosGrupo.intAportacionExtraordinaria;
            totalSaldosAnterioresGrupo.totalPagoExc         = saldosGrupo.pagoExcedido + saldosGrupo.intPagoExcedido;
            totalSaldosAnterioresGrupo.totalPrestamo        = saldosGrupo.prestamo + saldosGrupo.intPrestamo;
            totalSaldosAnterioresGrupo.totalTransito        = saldosGrupo.movTransito + saldosGrupo.intMovTransito;
            totalSaldosAnterioresGrupo.totalComision        = saldosGrupo.comision + saldosGrupo.comisionDepositosExtr + saldosGrupo.comisionSeguro + saldosGrupo.comisionAdministracion + saldosGrupo.comision2 + saldosGrupo.comision3 + saldosGrupo.comision4 + saldosGrupo.comision5 + saldosGrupo.comisionLiquidacion + saldosGrupo.comisionRetiro;
            totalSaldosAnterioresGrupo.totalPremioAlAhorro  = saldosGrupo.premioAlAhorro;

            //Conexion de la base de datos
            rst = stmt.executeQuery("SELECT * FROM fondos WHERE estadoDeRegistro = 1 AND idGrupo=" + idGrupo + " AND plan = " + plan);
            while(rst.next()){
                ObjDetalleFondo detalleFondo = new ObjDetalleFondo();
		detalleFondo.objFondo.setIdFondo(rst.getInt(1));
		detalleFondo.objFondo.setIdGrupo(rst.getInt(2));
		detalleFondo.objFondo.setDetalleFondo(rst.getString(3));
		fondos.addElement(detalleFondo);
            }

            for(int i=0; i<fondos.size(); i++){
                ObjDetalleFondo detalleFondo = (ObjDetalleFondo) fondos.elementAt(i);
		rst = stmt.executeQuery("SELECT relacionFondos.idFondo, relacionFondos.idMovimiento, tipoMovimiento.idTipoMovimiento, tipoMovimiento.tipoMovimiento FROM relacionFondos,tipoMovimiento WHERE " +
                        		"relacionFondos.estadoDeRegistro = 1 AND " +
					"relacionFondos.idMovimiento=tipoMovimiento.idTipoMovimiento AND relacionFondos.idFondo=" + detalleFondo.objFondo.getIdFondo() +
					" AND tipoMovimiento.estadoDeRegistro = 1");

                while(rst.next()){
                    ObjFondoMovimiento fondoMovimiento = new ObjFondoMovimiento();
                    fondoMovimiento.objRelacionFondo.setIdFondo(rst.getInt(1));
                    fondoMovimiento.objRelacionFondo.setIdMovimiento(rst.getInt(2));
                    fondoMovimiento.objTipoMovimiento.setIdTipoMovimiento(rst.getInt(3));
                    fondoMovimiento.objTipoMovimiento.setTipoMovimiento(rst.getString(4));
                    detalleFondo.movimientosAsociados.addElement(fondoMovimiento);
		}
            }
            for(int i=0; i<fondos.size(); i++){
                ObjDetalleFondo detalleFondo =  (ObjDetalleFondo)fondos.elementAt(i);
		detalleFondo.totalAnterior = 0.0;
		for(int j=0;j<detalleFondo.movimientosAsociados.size();j++){
                    ObjFondoMovimiento fondoMovimiento = (ObjFondoMovimiento)detalleFondo.movimientosAsociados.elementAt(j);
                    int tipo = fondoMovimiento.objTipoMovimiento.getIdTipoMovimiento();
                    //"Aportacion de la Empresa" con interes
                    if(tipo == 1001){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalApoEmpr; }
                    //"Aportacion del Empleado" con interes
                    if(tipo == 1002){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalApoEmpl; }
                    //"Aportacion Voluntaria" con interes
                    if(tipo == 1003){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalApoVol; }
                    //"Aportacion Extraordinaria
                    if(tipo == 1026){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalApoExt; }
                    //"Prestamo" con interes
                    if(tipo == 1007){ detalleFondo.totalAnterior -= totalSaldosAnterioresGrupo.totalPrestamo; }
                    //"Prestamo" con interes
                    if(tipo == 1009){ detalleFondo.totalAnterior -= saldosGrupo.comision; }
                    //Las comisiones
                    if(tipo == 1030){ detalleFondo.totalAnterior -= saldosGrupo.comisionDepositosExtr; }
                    if(tipo == 1031){ detalleFondo.totalAnterior -= saldosGrupo.comisionSeguro; }
                    if(tipo == 1032){ detalleFondo.totalAnterior -= saldosGrupo.comisionAdministracion; }
                    if(tipo == 1043){ detalleFondo.totalAnterior -= saldosGrupo.comision2; }
                    if(tipo == 1044){ detalleFondo.totalAnterior -= saldosGrupo.comision3; }
                    if(tipo == 1045){ detalleFondo.totalAnterior -= saldosGrupo.comision4; }
                    if(tipo == 1046){ detalleFondo.totalAnterior -= saldosGrupo.comision5; }
                    if(tipo == 1034){ detalleFondo.totalAnterior -= saldosGrupo.comisionRetiro; }
                    //"Movimientos en Transito"
                    if(tipo == 1011){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalTransito; }
                    //"Retiro Empresa"
                    if(tipo == 1016){ detalleFondo.totalAnterior -= saldosGrupo.retiroEmpresa; }
                    //"Retiro Participante"
                    if(tipo == 1017){ detalleFondo.totalAnterior -= saldosGrupo.retiroParticipante; }
                    //"Retiro Participante Voluntaria"
                    if(tipo == 1023){ detalleFondo.totalAnterior -= saldosGrupo.retiroParticipanteVol; }
                    //"Retiro Participante Voluntaria"
                    if(tipo == 1024){ detalleFondo.totalAnterior -= saldosGrupo.retiroPagoExcedido; }
                    //"Retiro Participante Extraordinaria"
                    if(tipo == 1029){ detalleFondo.totalAnterior -= saldosGrupo.retiroExtraordinarias; }
                    //"Prepago Capital
                    if(tipo == 1018){ detalleFondo.totalAnterior += saldosGrupo.prepagoCapital; }
                    //"Prepago Intereses
                    if(tipo == 1019){ detalleFondo.totalAnterior += saldosGrupo.prepagoIntereses; }
                    //"Prepago Excedido
                    if(tipo == 1020){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalPagoExc; }
                    //"Intereses Recibidos por Prestamo
                    if(tipo == 1022){ detalleFondo.totalAnterior += saldosGrupo.intRecibidosPorPrestamo; }
                    if(tipo == 1025){ detalleFondo.totalAnterior += saldosGrupo.premioAlAhorro; }
                    
                    if(tipo == 1035){ detalleFondo.totalAnterior -= saldosGrupo.retiroIntEmpresa; }
                    if(tipo == 1036){ detalleFondo.totalAnterior -= saldosGrupo.retiroIntEmpleado; }
                    if(tipo == 1037){ detalleFondo.totalAnterior -= saldosGrupo.retiroIntEmpleadoVol; }
                    if(tipo == 1038){ detalleFondo.totalAnterior -= saldosGrupo.retiroIntPagoExcedido; }
                    if(tipo == 1039){ detalleFondo.totalAnterior -= saldosGrupo.retiroIntRecXPres; }
                    if(tipo == 1040){ detalleFondo.totalAnterior -= saldosGrupo.retiroIntRecXLiq; }
                    if(tipo == 1041){ detalleFondo.totalAnterior -= saldosGrupo.retiroPremioAlAhorro; }
                }
		detalleFondo.totalAnterior += saldosGrupo.intRecPorDifLiquidacion;
            }
	}catch (SQLException ex){
            ex.printStackTrace();
            String nomMet = "Vector obtenerEmpresas()";
            throw new SQLException("\nMet BD: " + consultaSQL + "\n" + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt,ocs);
	}
	return fondos;
    }

	public Vector obtenTotalesFondoPP(int idGrupo, String plan) throws SQLException, RemoteException, NamingException {
		Vector fondos = new Vector();

		try {
		getConexion();

		stmt = conn.createStatement();

		//CALCULA TOTALES DE GRUPO POR TIPO DE MOVIMIENTO
		ObjSaldosMovimientosPP saldosGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(idGrupo);
		TotalSaldosPP totalSaldosAnterioresGrupo = new TotalSaldosPP();
		totalSaldosAnterioresGrupo.totalEmprBas                 = saldosGrupo.apoEmprBas + saldosGrupo.intApoEmprBas;
		totalSaldosAnterioresGrupo.totalEmprAdi                 = saldosGrupo.apoEmprAdi + saldosGrupo.intApoEmprAdi;
		totalSaldosAnterioresGrupo.totalEmplBas                 = saldosGrupo.apoEmplBas + saldosGrupo.intApoEmplBas;
		totalSaldosAnterioresGrupo.totalEmplAdi                 = saldosGrupo.apoEmplAdi + saldosGrupo.intApoEmplAdi;
		totalSaldosAnterioresGrupo.totalEmplCom                 = saldosGrupo.apoEmplCom + saldosGrupo.intApoEmplCom;
		totalSaldosAnterioresGrupo.totalEmplComExc              = saldosGrupo.apoEmplComExc + saldosGrupo.intApoEmplComExc;
		totalSaldosAnterioresGrupo.totalTransito                = saldosGrupo.transito + saldosGrupo.intTransito;
                totalSaldosAnterioresGrupo.comisionPorAdministracion    = saldosGrupo.comisionPorAdministracion;
                
//                System.out.println("---------------------------------------------------");
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalEmprBas);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalEmprAdi);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalEmplBas);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalEmplAdi);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalEmplCom);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalEmplComExc);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.totalTransito);
//                System.out.println("obtenTotalesFondoPP : " + totalSaldosAnterioresGrupo.comisionPorAdministracion);

        Hashtable saldosCuentaEmpresa = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtenerSaldosCuentasEmpresa(idGrupo);

        if((ObjCuentaEmpresa) saldosCuentaEmpresa.get("1") != null){
             totalSaldosAnterioresGrupo.totalCuentaVirtual       = ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("1")).getMonto();
        }
        if((ObjCuentaEmpresa) saldosCuentaEmpresa.get("6") != null){
             totalSaldosAnterioresGrupo.totalCuentaVirtual       += ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("6")).getMonto();
        }
        if((ObjCuentaEmpresa) saldosCuentaEmpresa.get("4") != null){
            totalSaldosAnterioresGrupo.totalFondoContingencia   = ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("4")).getMonto();
        }
        if((ObjCuentaEmpresa) saldosCuentaEmpresa.get("7") != null){
            totalSaldosAnterioresGrupo.totalFondoContingencia   += ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("7")).getMonto();
        }

		 //Conexion de la base de datos
			rst = stmt.executeQuery("SELECT * FROM fondos WHERE estadoDeRegistro = 1 AND idGrupo=" + idGrupo + " AND plan=" + plan);
			while (rst.next()) {
				ObjDetalleFondo detalleFondo = new ObjDetalleFondo();
				detalleFondo.objFondo.setIdFondo(rst.getInt(1));
				detalleFondo.objFondo.setIdGrupo(rst.getInt(2));
				detalleFondo.objFondo.setDetalleFondo(rst.getString(3));
				fondos.addElement(detalleFondo);
			}

			for (int i = 0; i < fondos.size(); i++) {
				ObjDetalleFondo detalleFondo = (ObjDetalleFondo) fondos.elementAt(i);
				rst = stmt.executeQuery("SELECT relacionFondos.idFondo, relacionFondos.idMovimiento, tipoMovimiento.idTipoMovimiento, tipoMovimiento.tipoMovimiento FROM relacionFondos,tipoMovimiento WHERE " +
					"relacionFondos.estadoDeRegistro = 1 AND " +
					"relacionFondos.idMovimiento=tipoMovimiento.idTipoMovimiento AND relacionFondos.idFondo=" + detalleFondo.objFondo.getIdFondo() +
					" AND tipoMovimiento.estadoDeRegistro = 1");
				while (rst.next()) {
					ObjFondoMovimiento fondoMovimiento = new ObjFondoMovimiento();
					fondoMovimiento.objRelacionFondo.setIdFondo(rst.getInt(1));
					fondoMovimiento.objRelacionFondo.setIdMovimiento(rst.getInt(2));
					fondoMovimiento.objTipoMovimiento.setIdTipoMovimiento(rst.getInt(3));
					fondoMovimiento.objTipoMovimiento.setTipoMovimiento(rst.getString(4));
					detalleFondo.movimientosAsociados.addElement(fondoMovimiento);
				}
			}

			for (int i = 0; i < fondos.size(); i++) {
				ObjDetalleFondo detalleFondo =  (ObjDetalleFondo)fondos.elementAt(i);
				detalleFondo.totalAnterior = 0.0;
				for(int j=0;j<detalleFondo.movimientosAsociados.size();j++){
					ObjFondoMovimiento fondoMovimiento = (ObjFondoMovimiento)detalleFondo.movimientosAsociados.elementAt(j);
					int tipo = fondoMovimiento.objTipoMovimiento.getIdTipoMovimiento();
					//"Aportacion de la Empresa Basica" con interes
					if(tipo == 1){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalEmprBas;	}
					//"Aportacion de la Empresa Adicional" con interes
					if(tipo == 2){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalEmprAdi; }
					//"Aportacion del Empleado Basica" con interes
					if(tipo == 3){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalEmplBas; }
					//"Aportacion del Empleado Adicional" con interes
					if(tipo == 4){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalEmplAdi; }
					//"Aportacion del Empleado Complementaria" con interes
					if(tipo == 5){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalEmplCom; }
					//"Aportacion del Empleado Complementaria Excedida" con interes
					if(tipo == 13){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalEmplComExc; }
					//"Saldo en Transito" con interes
					if(tipo == 17){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalTransito; }
                    //"Saldo en Cuenta Virtual" con interes
					if(tipo == 26){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalCuentaVirtual; }
                    //"Saldo en Fondo de Contingencia" con interes
					if(tipo == 27){ detalleFondo.totalAnterior += totalSaldosAnterioresGrupo.totalFondoContingencia ; }
                                        
                                        if(tipo == 25){ detalleFondo.totalAnterior -= totalSaldosAnterioresGrupo.comisionPorAdministracion ;	}
					//"Aportacion de la Empresa Adicional" con interes
				}
			}

		} catch (SQLException ex) {
			ex.printStackTrace();
			String nomMet = "Vector obtenerEmpresas()";
			throw new SQLException("\nMet BD: " + consultaSQL + "\n" + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return fondos;
	}

    public double obtenTotalTotal(int idGrupo,String plan) throws SQLException, RemoteException, NamingException {
        double total = 0.0;
	Vector fondos = null;

        if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
            fondos = obtenTotalesFondoFA(idGrupo,plan,1);
	}else{
            fondos = obtenTotalesFondoPP(idGrupo,plan);
	}
	for(int i = 0; i < fondos.size(); i++){
            ObjDetalleFondo detalleFondo = (ObjDetalleFondo) fondos.elementAt(i);
            total += detalleFondo.totalAnterior;
	}

	return total;
    }

    public double obtenSaldoParcial(ResultSet rst, PreparedStatement ps, String idCuenta, int tipo,long fechaInicio,long fechaFin) throws SQLException, NamingException {
        double saldo = 0.0;
	ps.setString(1,idCuenta);
	ps.setInt(2,tipo);
	ps.setLong(3,fechaInicio);
	ps.setLong(4,fechaFin);
	rst = ps.executeQuery();

        if(rst.next()){
            return rst.getDouble(1);
	}
	return saldo;
    }

    public void insertaMovimiento(PreparedStatement ps, long fecha,String idCuenta,int idTipoMovimiento,double monto,double saldo) throws SQLException{
        ps.setLong(1,fecha);
	ps.setString(2,idCuenta);
	ps.setInt(3,idTipoMovimiento);
	ps.setDouble(4,monto);
	ps.setDouble(5,0);
        ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
	ps.executeUpdate();
    }

    public void insertaMovimientoConId(PreparedStatement ps, long fecha,String idCuenta,int idTipoMovimiento,double monto,double idReferencia) throws SQLException{
        ps.setLong(1,fecha);
	ps.setString(2,idCuenta);
	ps.setInt(3,idTipoMovimiento);
	ps.setDouble(4,monto);
	ps.setDouble(5,idReferencia);
        ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
	ps.executeUpdate();
    }

    public void insertaMovimientoConIdH(PreparedStatement ps, long fecha,String idCuenta,int idTipoMovimiento,double monto,double idReferencia) throws SQLException{
        ps.setLong(1,fecha);
	ps.setString(2,idCuenta);
	ps.setInt(3,idTipoMovimiento);
	ps.setDouble(4,monto);
	ps.setDouble(5,idReferencia);
        ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
	ps.executeUpdate();
    }

    public double obtenUltimoSaldoPorMovimiento(ResultSet rst, Statement stmt, int idCuenta, int tipo) throws SQLException {
        long ultimaFecha = 0;
	double saldo = 0.0;
	rst = stmt.executeQuery("SELECT MAX(fecha) FROM movimientos WHERE estadoDeRegistro = 1 AND idCuenta = " + idCuenta + " AND tipo = " + tipo);
	if(rst.next()){
            ultimaFecha = rst.getLong(1);
        }
	rst = stmt.executeQuery("SELECT saldo FROM movimientos WHERE estadoDeRegistro = 1 AND idCuenta = " + idCuenta + " AND fecha = " + ultimaFecha);
        if(rst.next()){
            saldo = rst.getDouble(1);
        }
	return saldo;
    }

    public void insertaMontoIntereses(Statement stmt, int idGrupo, String plan, long fecha, double monto) throws SQLException {
        try{
             //Conexion de la base de datos
            stmt.executeUpdate("INSERT INTO intereses (fecha, idGrupo, plan, monto, estadoDeRegistro) VALUES" +
				" ( '" + fecha + "'," +
				idGrupo + "," +
				"'" + plan + "'," +
				monto + ",1)");
	}catch (Exception ex){
            ex.printStackTrace();
            throw new SQLException("\nMet BD: " + consultaSQL + "\n" +
                "Problema con la base de datos de intereses, no es posible obtener datos (BD).");
        }
    }

    public void insertaMontoIntereses(int idGrupo, String plan, long fecha, double monto) throws SQLException, NamingException {
        try{
            getConexion();
            stmt = conn.createStatement();

            //Conexion de la base de datos
            stmt.executeUpdate("INSERT INTO intereses (fecha, idGrupo, plan, monto, estadoDeRegistro) VALUES" +
				" ( '" + fecha + "'," +
				idGrupo + "," +
				"'" + plan + "'," +
				monto + ",1)");
	}catch(Exception ex){
            ex.printStackTrace();
            throw new SQLException("\nMet BD: " + consultaSQL + "\n" +
								   "Problema con la base de datos de intereses, no es posible obtener datos (BD).");
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    public double traerUltimoMontoIntereses(int idGrupo, String plan) throws SQLException, NamingException {
        double monto = 0.0;

	try{
            getConexion();
            stmt = conn.createStatement();

            String fecha = null;

            rst = stmt.executeQuery("SELECT max(fecha) FROM intereses WHERE estadoDeRegistro = 1 AND idGrupo = " + idGrupo +
						  " AND plan = '" + plan + "' AND monto > 0");
            if(rst.next()){
                fecha = rst.getString(1);
            }

            if(fecha != null){
                rst = stmt.executeQuery("SELECT monto FROM intereses WHERE estadoDeRegistro = 1 AND fecha = '" + fecha + "' AND idGrupo = " + idGrupo);
                if(rst.next()){
                    monto = Double.parseDouble(rst.getString(1));
		}
            }
        }catch (SQLException e){
            System.out.println("Error en sql: " );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
        }
	return monto;
    }

    public String calcularInteresesPPPLSQL(int idGrupo, long fecha, List totalesFondo, String plan,double comisionAdministracion) throws SQLException, RemoteException, NamingException{
        String resultado = null;

        StringBuffer sbIdsFondos         = new StringBuffer();
        StringBuffer sbTotalesActuales   = new StringBuffer();
        StringBuffer sbTotalesAnteriores = new StringBuffer();

        try{

            sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

            for(int i=0; i<totalesFondo.size(); i++){
                ObjDetalleFondo detalleFondo = (ObjDetalleFondo) totalesFondo.get(i);

                sbIdsFondos.append(detalleFondo.objFondo.getIdFondo());
                sbIdsFondos.append(",");
            
                Vector movimientosAsociados = detalleFondo.movimientosAsociados;

                /*Se obtienen los saldos de las cuentas empresa*/
                Hashtable saldosCuentaEmpresa =  rcr.obtenerSaldosCuentasEmpresa(idGrupo);

                double saldoCuentaVirtual       = 0, cvTemp = 0;
                double saldoFondoContingencia   = 0, fcTemp = 0;

                //Se verificara si este fondo tiene asignada una Cuenta de Empresa para no enviar todo a
                //repartir a los participantes y que se destine el porcentaje necesario para esta cuenta de empresa
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("1") != null){
                    saldoCuentaVirtual      = ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("1")).getMonto();
                    //System.out.println("11: " + ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("1")).getMonto());
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("6") != null){
                    saldoCuentaVirtual      += ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("6")).getMonto();
                    //System.out.println("66: " + ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("6")).getMonto());
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4") != null){
                    saldoFondoContingencia  = ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("4")).getMonto();
                    //System.out.println("44: " + ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("4")).getMonto());
                }
                if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("7") != null){
                    saldoFondoContingencia  += ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("7")).getMonto();
                    //System.out.println("77: " + ((ObjCuentaEmpresa) saldosCuentaEmpresa.get("7")).getMonto());
                }

                //System.out.println("saldoCuentaVirtual : " + saldoCuentaVirtual);
                //System.out.println("saldoFondoContingencia : " + saldoFondoContingencia);

                if(saldoCuentaVirtual > 0 | saldoFondoContingencia > 0 | comisionAdministracion > 0){
                    
                    

                    
                double interesARepartir     = detalleFondo.totalActual - detalleFondo.totalAnterior;
                double intCuentaVirtual     = 0;
                double intFondoContingencia = 0;
                
                //System.out.println("interesARepartir :: " + interesARepartir);

                //intCuentaVirtual = (interesARepartir * saldoCuentaVirtual) / detalleFondo.totalAnterior;
                //intFondoContingencia = (interesARepartir * saldoFondoContingencia) / detalleFondo.totalAnterior;

                //if(intCuentaVirtual!=0){
                //    rcr.insertarMovimientoCuentaEmpresa(idGrupo, 6, intCuentaVirtual, "Intereses",fecha);
                //}
                //if(intFondoContingencia!=0){
                //    rcr.insertarMovimientoCuentaEmpresa(idGrupo, 7, intFondoContingencia, "Intereses",fecha);
               // }

                //double totalActual = detalleFondo.totalActual - intCuentaVirtual - intFondoContingencia;


                double totalActual = detalleFondo.totalActual - saldoCuentaVirtual - saldoFondoContingencia + comisionAdministracion;
                double totalAnterior = detalleFondo.totalAnterior  - saldoCuentaVirtual - saldoFondoContingencia + comisionAdministracion;


                //System.out.println("Anterior :: " + totalAnterior);
                //System.out.println("Actual :: " + totalActual);
                
                
                sbTotalesActuales.append(totalActual);
                sbTotalesActuales.append(",");
                sbTotalesAnteriores.append(totalAnterior);
                sbTotalesAnteriores.append(",");
            }else{
                sbTotalesActuales.append(detalleFondo.totalActual );
                sbTotalesActuales.append(",");
                sbTotalesAnteriores.append(detalleFondo.totalAnterior );
                sbTotalesAnteriores.append(",");
            }
        }

        sbIdsFondos.delete(sbIdsFondos.length() - 1, sbIdsFondos.length());
        sbTotalesActuales.delete(sbTotalesActuales.length() - 1, sbTotalesActuales.length());
        sbTotalesAnteriores.delete(sbTotalesAnteriores.length() - 1, sbTotalesAnteriores.length());


            getConexion();

            CallableStatement cs = conn.prepareCall("{? = call PO_INTERESES_PP.F_CALCULA_INTERESES_PP(?,?,?,?,?,?,?) }");
            
//            System.out.println("idGrupo : " + idGrupo);
//            System.out.println("plan : " + Integer.parseInt(plan));
//            System.out.println("fecha : " + fecha);
//            System.out.println("sbIdsFondos : " + sbIdsFondos.toString());
//            System.out.println("sbTotalesAnteriores : " + sbTotalesAnteriores.toString());
//            System.out.println("sbTotalesActuales : " + sbTotalesActuales.toString());
            
            cs.registerOutParameter(1, Types.VARCHAR);
            cs.setInt(2, idGrupo);
            cs.setInt(3, Integer.parseInt(plan));
            cs.setLong(4, fecha);
            cs.setString(5, sbIdsFondos.toString());
            cs.setString(6, sbTotalesAnteriores.toString());
            cs.setString(7, sbTotalesActuales.toString());
            cs.setLong(8, new java.util.Date().getTime());

            cs.execute();

            resultado = cs.getString(1);
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }

        return resultado;
    }

    public double obtenerSaldoFechaVW_FAHO_SALDO(long fecha, String contrato) throws SQLException, NamingException {

        double saldo = -1;
        java.sql.Date fechaDate = new java.sql.Date(fecha);

        try{
            getConexion();
            stmt = conn.createStatement();

            String query = "SELECT SDO_EFECTIVO FROM VW_FAHO_SALDO WHERE F_OPERACION = TO_DATE('" + fechaDate + "','YY-MM-DD') AND REF_NUM_CONTRATO = '"+ contrato +"'";
            rst = stmt.executeQuery(query);

            if(rst.next()){
                saldo = rst.getDouble("SDO_EFECTIVO");
            }

	}catch(Exception e){
            e.printStackTrace();
            String metodo = "double obtenerSaldoFechaVW_FAHO_SALDO(" + fecha + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return saldo;
    }

    /*
    Se eliminan todos los movimientos de Intereses de Préstamo y sus correspondientes Recibidos por
    * préstamos por completo de una empresa.
    */

    public void quitarInteresesDePrestamoYSusRecibidos(int idGrupo, String plan) throws SQLException, NamingException {

        try{
            getConexion();
            stmt = conn.createStatement();

            String query = "UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.tipo IN(1008,1022) AND " +
                    " movimientos.idCuenta IN(SELECT cuentas.idcuenta FROM participantes,cuentas WHERE " +
                    " participantes.estadoderegistro = 1 AND " +
                    " participantes.idgrupo = " + idGrupo + " AND " +
                    " participantes.idparticipante = cuentas.idparticipante AND " +
                    " cuentas.estadoderegistro = 1 AND " +
                    " cuentas.estatus = 1 AND " +
                    " cuentas.plan = '" + plan + "') " +
                    " AND movimientos.estadoDeRegistro = 1";
            stmt.executeUpdate(query);

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    }

    public void quitarPrepagos(int idGrupo, String plan) throws SQLException, NamingException {

        try{
            getConexion();
            stmt = conn.createStatement();

            String query = "UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.tipo IN(1018,1019) AND " +
                    " movimientos.idCuenta IN(SELECT cuentas.idcuenta FROM participantes,cuentas WHERE " +
                    " participantes.estadoderegistro = 1 AND " +
                    " participantes.idgrupo = " + idGrupo + " AND " +
                    " participantes.idparticipante = cuentas.idparticipante AND " +
                    " cuentas.estadoderegistro = 1 AND " +
                    " cuentas.estatus = 1 AND " +
                    " cuentas.plan = '" + plan + "') " +
                    " AND movimientos.estadoDeRegistro = 1";
            stmt.executeUpdate(query);

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    }

    public void reconstruirIntDePrestyRexXPres(int idGrupo, String plan) throws SQLException, NamingException {

        try{
            getConexion();
            stmt = conn.createStatement();

            String query = "UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.tipo IN(1018,1019) AND " +
                    " movimientos.idCuenta IN(SELECT cuentas.idcuenta FROM participantes,cuentas WHERE " +
                    " participantes.estadoderegistro = 1 AND " +
                    " participantes.idgrupo = " + idGrupo + " AND " +
                    " participantes.idparticipante = cuentas.idparticipante AND " +
                    " cuentas.estadoderegistro = 1 AND " +
                    " cuentas.estatus = 1 AND " +
                    " cuentas.plan = '" + plan + "') " +
                    " AND movimientos.estadoDeRegistro = 1";
            stmt.executeUpdate(query);

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    }

    public void recalcularInteresesDePrestamo(int idGrupo, String plan, String periodicidad, int intento, long fechaLimite, long fechaInicial) throws SQLException, NamingException {

        ResultSet rst2 =  null;
	Statement stmt2 =  null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;

        try{
            getConexion();
            stmt = conn.createStatement();

            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
            ps2 = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 " +
                                         " AND fecha >= 0 AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaLimite) +
                                        " group by tipo");

            /*
            ps3 = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 AND saldo = ? " +
                                        " AND fecha >= 0 AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaLimite) +
                                        " group by tipo");
             * 
             */

            ps3 = conn.prepareStatement("SELECT SUM(monto),tipo FROM movimientos WHERE " +
                                       " idCuenta = ? AND estadoDeRegistro = 1 " +
                                        " AND fecha >= 0 AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaLimite) +
                                        " group by tipo");


            sis.ejb.EjbPrepagosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrepagos();
            sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            sis.ejb.EjbPrestamosRemote ejbPrestamosRemote = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();

            Hashtable parametros        = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            double diasPorAnio = Double.parseDouble((String)parametros.get("181"));


            double tasaParametro = Double.parseDouble((String)parametros.get("8"));
            double tasaDiaria = 0;
            tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"),tasaParametro,diasPorAnio);

            double interesPrestamoIndividual = 0;
            int diferencia = 0;
            double montoARepartir = 0;
            java.util.Date fechaActual = new java.util.Date();
            java.util.Date fechaAnterior = new java.util.Date();
            //Obtener fecha de ultimo movimiento
            long fechaUltimaOperacion = sis.neg.HerramientasFecha.obtenFinDia(fechaInicial) ;

            //Primero se obtienen a cada uno de los participantes para ir verificando
            //de cada uno de ellos en base a su IdPrestamo, sus movimientos antes de cada Prepago y
            //antes de finalizar cada mes
            String query = "SELECT cuentas.idcuenta, prestamos.fecha, " +
            " prestamos.monto,prestamos.tasa,prestamos.id FROM participantes,cuentas,prestamos WHERE " +
            " participantes.estadoderegistro = 1 AND " +
            " participantes.idgrupo = " + idGrupo + " AND " +
            " participantes.idparticipante = cuentas.idparticipante AND " +
            " cuentas.estadoderegistro = 1 AND " +
            " cuentas.estatus = 1 AND " +
            " cuentas.plan = '" + plan + "' AND " +
            " cuentas.idcuenta = prestamos.idcuenta AND " +
            " prestamos.estadoderegistro = 1 AND " +
            " prestamos.estatus = 2 AND prestamos.fecha >= 0 AND prestamos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaLimite) + " order by participantes.nombreparticipante ASC";
            rst = stmt.executeQuery(query);
            int ff=1;

            while(rst.next()){
                ObjPrestamo op = new ObjPrestamo();
                op.setIdCuenta(rst.getInt("idCuenta"));
                op.setFecha(rst.getLong("fecha"));
                op.setMonto(rst.getDouble("monto"));
                op.setTasa(rst.getDouble("tasa"));
                op.setIdPrestamo(rst.getInt("id"));

                Set fechas = new TreeSet();

                fechas.add(""+(sis.neg.HerramientasFecha.obtenFinDia(fechaLimite)));
                java.util.Date fechaVariable = new java.util.Date(op.getFecha());

                String tipo = "";

                if(op.getFecha() > fechaInicial){
                    diferencia = ( sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(op.getFecha()), new java.util.Date(fechaLimite)) );
                    //Anteriormente había un -1 en el rengón anterior - por alguna razon, pero no debe ir - verificar
                    if(op.getIdCuenta() == 1614371){
                        System.out.println("Dif1: " + diferencia);
                        System.out.println("op.getFecha(): " + op.getFecha());
                        System.out.println("fechaInicial: " + fechaInicial);
                    }
                }else{
                    diferencia = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaInicial), new java.util.Date(fechaLimite));
                    if(op.getIdCuenta() == 1614371){
                        System.out.println("Dif2: " + diferencia);
                        System.out.println("op.getFecha(): " + op.getFecha());
                        System.out.println("fechaInicial: " + fechaInicial);
                    }
                }

                ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

                ps2.setInt(1, op.getIdCuenta());
                rst2 = ps2.executeQuery();
                objSaldosMovimientosFA.identificador = op.getIdCuenta();

                while(rst2.next()){
                    tipo = rst2.getString("tipo");

                    if(tipo.equals("1001")){
                        objSaldosMovimientosFA.apoEmpresa                   = rst2.getDouble(1);
                    }else if(tipo.equals("1002")){
                        objSaldosMovimientosFA.apoEmpleado                  = rst2.getDouble(1);
                    }else if(tipo.equals("1003")){
                        objSaldosMovimientosFA.apoVoluntaria                = rst2.getDouble(1);
                    }else if(tipo.equals("1004")){
                        objSaldosMovimientosFA.intApoEmpresa                = rst2.getDouble(1);
                    }else if(tipo.equals("1005")){
                        objSaldosMovimientosFA.intApoEmpleado               = rst2.getDouble(1);
                    }else if(tipo.equals("1006")){
                        objSaldosMovimientosFA.intApoVoluntaria             = rst2.getDouble(1);
                    }else if(tipo.equals("1012")){
                        objSaldosMovimientosFA.intMovTransito               = rst2.getDouble(1);
                    }else if(tipo.equals("1021")){
                        objSaldosMovimientosFA.intPagoExcedido              = rst2.getDouble(1);
                    }else if(tipo.equals("1022")){
                        objSaldosMovimientosFA.intRecibidosPorPrestamo      = rst2.getDouble(1);
                    }else if(tipo.equals("1009")){
                        objSaldosMovimientosFA.comision                     = rst2.getDouble(1);
                    }else if(tipo.equals("1011")){
                        objSaldosMovimientosFA.movTransito                  = rst2.getDouble(1);
                    }else if(tipo.equals("1014")){
                        objSaldosMovimientosFA.liquidacion                  = rst2.getDouble(1);
                    }else if(tipo.equals("1033")){
                        objSaldosMovimientosFA.comisionLiquidacion          = rst2.getDouble(1);
                    }else if(tipo.equals("1016")){
                        objSaldosMovimientosFA.retiroEmpresa                = rst2.getDouble(1);
                    }else if(tipo.equals("1017")){
                        objSaldosMovimientosFA.retiroParticipante           = rst2.getDouble(1);
                    }else if(tipo.equals("1023")){
                        objSaldosMovimientosFA.retiroParticipanteVol        = rst2.getDouble(1);
                    }else if(tipo.equals("1029")){
                        objSaldosMovimientosFA.retiroExtraordinarias        = rst2.getDouble(1);
                    }else if(tipo.equals("1020")){
                        objSaldosMovimientosFA.pagoExcedido                 = rst2.getDouble(1);
                    }else if(tipo.equals("1024")){
                        objSaldosMovimientosFA.retiroPagoExcedido           = rst2.getDouble(1);
                    }else if(tipo.equals("1026")){
                        objSaldosMovimientosFA.aportacionExtraordinaria     = rst2.getDouble(1);
                    }else if(tipo.equals("1027")){
                        objSaldosMovimientosFA.intAportacionExtraordinaria  = rst2.getDouble(1);
                    }else if(tipo.equals("1028")){
                        objSaldosMovimientosFA.intRecPorDifLiquidacion      = rst2.getDouble(1);
                    }else if(tipo.equals("1030")){
                        objSaldosMovimientosFA.comisionDepositosExtr        = rst2.getDouble(1);
                    }else if(tipo.equals("1031")){
                        objSaldosMovimientosFA.comisionSeguro               = rst2.getDouble(1);
                    }else if(tipo.equals("1032")){
                        objSaldosMovimientosFA.comisionAdministracion       = rst2.getDouble(1);
                    }else if(tipo.equals("1043")){
                        objSaldosMovimientosFA.comision2       = rst2.getDouble(1);
                    }else if(tipo.equals("1044")){
                        objSaldosMovimientosFA.comision3       = rst2.getDouble(1);
                    }else if(tipo.equals("1045")){
                        objSaldosMovimientosFA.comision4       = rst2.getDouble(1);
                    }else if(tipo.equals("1046")){
                        objSaldosMovimientosFA.comision5       = rst2.getDouble(1);
                    }else if(tipo.equals("1034")){
                        objSaldosMovimientosFA.comisionRetiro               = rst2.getDouble(1);
                    }else if(tipo.equals("1025")){
                        objSaldosMovimientosFA.premioAlAhorro               = rst2.getDouble(1);
                    }



                    else if(tipo.equals("1007")){
                    objSaldosMovimientosFA.prestamo 			= rst2.getDouble(1);
		}else if(tipo.equals("1008")){
                    objSaldosMovimientosFA.intPrestamo 			= rst2.getDouble(1);
		}else if(tipo.equals("1018")){
                    objSaldosMovimientosFA.prepagoCapital 		= rst2.getDouble(1);
		}else if(tipo.equals("1019")){
                    objSaldosMovimientosFA.prepagoIntereses 		= rst2.getDouble(1);
		}
            }

            ps2.clearParameters();

            //////////ps3.setInt(1, op.getIdCuenta());
            //ps3.setInt(2, op.getIdPrestamo());
            //////////rst2 = ps3.executeQuery();

            /*
            while(rst2.next()){
                tipo = rst2.getString("tipo");

                if(tipo.equals("1007")){
                    objSaldosMovimientosFA.prestamo 			= rst2.getDouble(1);
		}else if(tipo.equals("1008")){
                    objSaldosMovimientosFA.intPrestamo 			= rst2.getDouble(1);
		}else if(tipo.equals("1018")){
                    objSaldosMovimientosFA.prepagoCapital 		= rst2.getDouble(1);
		}else if(tipo.equals("1019")){
                    objSaldosMovimientosFA.prepagoIntereses 		= rst2.getDouble(1);
		}
            }
             *
             */
            if(op.getIdCuenta() ==1616841){
                if(objSaldosMovimientosFA.prepagoCapital > 0) System.out.println("objSaldosMovimientosFA.prepagoCapital: " + objSaldosMovimientosFA.prepagoCapital);
            }

            // interesPrestamoIndividual = (objSaldosMovimientosFA.prestamo - (objSaldosMovimientosFA.prepagoCapital + objSaldosMovimientosFA.prepagoIntereses))
										//		* (Math.pow(1+(Math.pow(1.0+ op.getTasa() /100.0,NegPrestamos.numeroPeriodos(periodicidad)))-1,(double)(diferencia)/diasPorAnio)-1);

             interesPrestamoIndividual = (objSaldosMovimientosFA.prestamo - (objSaldosMovimientosFA.prepagoCapital + objSaldosMovimientosFA.prepagoIntereses)) * (tasaDiaria * (double)(diferencia));

            //INTERES PRESTAMO SIN REPARTIR
            if(interesPrestamoIndividual>0){
                intento -= ff;
                insertaMovimientoConId(ps,fechaLimite-intento ,""+op.getIdCuenta(),1008,interesPrestamoIndividual,op.getIdPrestamo());
                montoARepartir += interesPrestamoIndividual;
            }
            fechaAnterior = fechaActual;
                ff++;
            }

            //INGRESAR LOS INTERESES RECIBIDOS POR PRESTAMOS
            if(montoARepartir > 0){
                Hashtable saldosParticipantes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fechaLimite, idGrupo, plan,null);
                ejbPrestamosRemote.reparteInteresDePrestamosFA(montoARepartir,fechaLimite-intento,idGrupo,plan,saldosParticipantes);
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst2, stmt2);
            returnConexion(conn, ps3, rst2, stmt2);
	}
    }

    public Vector corregirInteresesTasaFijaSobreSaldosInsolutos(int idGrupo, String plan, long fechaInicial,long fechaFinal) throws SQLException, NamingException {

        Vector cuentasACorregir = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT fecha,monto FROM movimientos WHERE idCuenta = ? AND estadoDeRegistro = 1 AND tipo = 1008 AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial) + " AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaFinal));

            //Se detectan cuales son los participantes que tienen más de 2 prestamos concedidos

            String query = "SELECT count(prestamos.tasa), prestamos.idCuenta FROM prestamos,cuentas,participantes WHERE " +
            " prestamos.estatus = 2 AND prestamos.estadoDeRegistro = 1 " +
            " AND prestamos.idCuenta = cuentas.idCuenta " +
            " AND cuentas.estadoDeRegistro = 1 " +
            " AND cuentas.plan = '" + plan + "' AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
            " AND participantes.estadoDeRegistro = 1 " +
            " AND cuentas.idParticipante = participantes.idParticipante " +
            " AND participantes.idGrupo = " + idGrupo + " group by prestamos.idcuenta";

            rst = stmt.executeQuery(query);

            double divisor = 0;

            Hashtable info = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerClaverPorIdCuenta(idGrupo,plan);

            while(rst.next()){
                divisor = rst.getDouble(1);
                if(divisor > 1){
                    ObjNumeroDePrestamosPorCuenta on = new ObjNumeroDePrestamosPorCuenta();
                    on.setIdCuenta(rst.getInt(2));
                    on.setNumeroDePrestamos(divisor);
                    cuentasACorregir.addElement(on);
                }
            }

            for(int i=0; i<cuentasACorregir.size(); i++){
                Vector fechas = new Vector();
                Vector montos = new Vector();

                ObjNumeroDePrestamosPorCuenta on = (ObjNumeroDePrestamosPorCuenta)cuentasACorregir.elementAt(i);
                ps.setInt(1, on.getIdCuenta());

                rst = ps.executeQuery();
                while(rst.next()){
                    fechas.addElement("" + rst.getString(1));
                    montos.addElement("" + rst.getString(2));
                    on.setFechas(fechas);
                    on.setMontos(montos);
                    on.setClave((String)info.get(""+on.getIdCuenta()));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return cuentasACorregir;
    }

    public void recalcularInteresesParticipante(int idParticipante,int idGrupo, Vector fechasACalcular,String plan) throws SQLException, NamingException {

        Vector cuentasACorregir = new Vector();
        try{
            getConexion();
            stmt = conn.createStatement();

            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String periodic = (String)parametros.get("69");
            String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

            ///////NUEVA FORMULA DE TASAS///////
            double tasaParametro = Double.parseDouble((String)parametros.get("8"));
            double interesPrestamoIndividual = 0, interesAnualizado = 0;
            double tasaDiaria = 0;
            double tasaAnual = 0;
            double diasPorAnio = Double.parseDouble((String)parametros.get("181"));
            boolean interesModoInicial = false;

            tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"), tasaParametro, diasPorAnio);

            long fechaInicial = 0, fechasiguiente = 0;
            int diferenciaDias = 0;

            //Obtener la ultima fecha de cálculo de Intereses de Préstamo
            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.tipo = 1008 AND movimientos.estadoDeRegistro = 1");

            if(rst.next()){
                fechaInicial = rst.getLong("fecha");
            }else{
                //Si no se habian calculado intereses de préstamo, se verifica cuando se solicitó el préstamo
                rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.tipo = 1007 "
                    );
                if(rst.next()){
                    fechaInicial = rst.getLong("fecha");
                }
            }

            for(int i=0; i<fechasACalcular.size(); i++){
                fechasiguiente = Long.parseLong((String)fechasACalcular.get(i));
                diferenciaDias = sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fechaInicial,fechasiguiente);
               
                Vector prestamosParticipante = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfPrestamoParticipante(idGrupo, idParticipante, 2);

                for(int j=0; j<prestamosParticipante.size(); j++){
                     ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamosParticipante.get(j);
                

                if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                    interesAnualizado = new sis.ejb.AccesoEJB().inicializaEjbIntereses().traerUltimoMontoIntereses(idGrupo, plan);
		}

		sis.ejb.EjbMovimientosRemote ejBMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

                double tasaTemporalInfonavit = Double.parseDouble((String)parametros.get("8"));
                if(((String)(parametros.get("177"))).equals("Si")){//Caso infonavit
                    if(((String)parametros.get("69")).equals("Anual")){
                        periodic = "Bimestral";
                        tasaTemporalInfonavit = tasaTemporalInfonavit / 6.0;
                    }
                }

                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                osmfa = ejBMovimientosRemote.obtenTotalesParticipanteCFecha(oip.getIdCuenta(),0,fechasiguiente);

                if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija")){

                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija por préstamo")){

                        tasaAnual = Double.parseDouble(oip.getTasa());
                        tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"), tasaAnual, diasPorAnio);

			interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses))
												* (tasaDiaria * (double)(diferenciaDias));

                    }else{
                         interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses))
												* (tasaDiaria * (double)(diferenciaDias));
                    }
		}else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                    double interesTotalAnualizado = interesAnualizado + (Double.parseDouble((String)parametros.get("8"))/100);
                    tasaDiaria = interesTotalAnualizado / diasPorAnio;
		    double saldosParticipantePrestamo = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses));
                    interesPrestamoIndividual = saldosParticipantePrestamo * (tasaDiaria * (double)(diferenciaDias));
		}

                int cont = 1;
                boolean rev = true;

                do{
                    try{
                        insertaMovimientoConId(ps, (fechasiguiente+cont),""+oip.getIdCuenta(), 1008, interesPrestamoIndividual, 0);
                        rev = false;
                   }catch(Exception e){
                    cont++;
                   }
                }while(rev);
            }
                fechaInicial = fechasiguiente;
            }
        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    }

    public void recalcularInteresesParticipanteCSV(Vector participantes,int idGrupo, String plan,Vector fechasACalcular) throws SQLException, NamingException {

        Vector cuentasACorregir = new Vector();
        sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbInteresesRemote eir = new sis.ejb.AccesoEJB().inicializaEjbIntereses();

        try{
            getConexion();
            stmt = conn.createStatement();

            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String periodic = (String)parametros.get("69");
            String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

            ///////NUEVA FORMULA DE TASAS///////
            double tasaParametro = Double.parseDouble((String)parametros.get("8"));
            double interesPrestamoIndividual = 0, interesAnualizado = 0;
            double tasaDiaria = 0;
            double tasaAnual = 0;
            double diasPorAnio = Double.parseDouble((String)parametros.get("181"));
            boolean interesModoInicial = false;

            tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"), tasaParametro, diasPorAnio);

            long fechaInicial = 0, fechasiguiente = 0;
            int diferenciaDias = 0;
            ////////////////////////////////////////////////////////////////////
            for(int h=0; h<participantes.size(); h++){
                //System.out.println("B " + h);

                ObjPrepago objPrepago = (ObjPrepago)participantes.get(h);

                fechaInicial = Long.parseLong((String)fechasACalcular.get(0));
                //System.out.println("Primero: "+fechaInicial);
                
            //Obtener la ultima fecha de cálculo de Intereses de Préstamo
            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM movimientos WHERE " +
                    " movimientos.idCuenta = " + objPrepago.getIdCuenta()  +
                    " AND movimientos.tipo = 1008 AND movimientos.estadoDeRegistro = 1 " +
                    " AND movimientos.fecha < " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial));

            if(rst.next()){
                fechaInicial = rst.getLong("fecha");
                //System.out.println("OK1");
                //System.out.println("Es: " + fechaInicial);
                if(fechaInicial == 0){
                                    //Si no se habian calculado intereses de préstamo, se verifica cuando se solicitó el préstamo
                rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM movimientos WHERE " +
                    " movimientos.idCuenta = " + objPrepago.getIdCuenta()  +
                    " AND movimientos.tipo = 1007 "
                    );
                if(rst.next()){
                    fechaInicial = rst.getLong("fecha");
                }
                //System.out.println("OK2");
                }
            }

            Vector prestamosParticipante = epr.obtenerInfPrestamoParticipanteCuenta(idGrupo, objPrepago.getIdCuenta() , 2);


            //System.out.println("fechaInicial: "+sis.neg.HerramientasFecha.convierteLongACadenaMedia(fechaInicial));
            for(int i=0; i<fechasACalcular.size(); i++){
                //System.out.println("f " + i);

                fechasiguiente = Long.parseLong((String)fechasACalcular.get(i));
                //System.out.println("fechasiguiente: "+sis.neg.HerramientasFecha.convierteLongACadenaMedia(fechasiguiente));
                diferenciaDias = sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fechaInicial,fechasiguiente);

                //////////Vector prestamosParticipante = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfPrestamoParticipanteCuenta(idGrupo, objPrepago.getIdCuenta() , 2);

                for(int j=0; j<prestamosParticipante.size(); j++){
                    //System.out.println("j " + j);
                     ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamosParticipante.get(j);


                if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                    interesAnualizado = eir.traerUltimoMontoIntereses(idGrupo, plan);
		}


                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                osmfa = emr.obtenTotalesParticipanteCFecha(oip.getIdCuenta(),0,fechasiguiente);

                if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija")){

                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"fija por préstamo")){

                        tasaAnual = Double.parseDouble(oip.getTasa());
                        tasaDiaria = obtenerTasaDiaria((String)parametros.get("69"), tasaAnual, diasPorAnio);

			interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses))
												* (tasaDiaria * (double)(diferenciaDias));

                    }else{
                         interesPrestamoIndividual = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses))
												* (tasaDiaria * (double)(diferenciaDias));
                         //System.out.println("tasaDiaria: " + tasaDiaria);
                         //System.out.println("interesPrestamoIndividual: " + interesPrestamoIndividual);
                         //System.out.println("diferenciaDias: "+diferenciaDias);
                    }
		}else if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"variable")){
                    double interesTotalAnualizado = interesAnualizado + (Double.parseDouble((String)parametros.get("8"))/100);
                    tasaDiaria = interesTotalAnualizado / diasPorAnio;
		    double saldosParticipantePrestamo = (osmfa.prestamo - (osmfa.prepagoCapital + osmfa.prepagoIntereses));
                    interesPrestamoIndividual = saldosParticipantePrestamo * (tasaDiaria * (double)(diferenciaDias));
		}

                int cont = 1;
                boolean rev = true;

                do{
                    try{
                        insertaMovimientoConId(ps, (fechasiguiente+cont),""+oip.getIdCuenta(), 1008, interesPrestamoIndividual, 0);
                        rev = false;
                        //System.out.println("BB " + cont);

                   }catch(Exception e){
                    cont++;
                   }
                }while(rev);
            }
                fechaInicial = fechasiguiente;
            }
            
            }
            /*
            //Obtener el valor Anterior de intereses y obtener la diferencia a repartir
            double enHistoricoIntereses = 0;
            double realIntereses = 0;

            for(int i=0; i<fechasACalcular.size(); i++){
                enHistoricoIntereses += emr.obtenerSaldoHistoricosaGrupo(Long.parseLong((String)fechasACalcular.get(i)),idGrupo,4);
                realIntereses = emr.obtenerSaldoHistoricosaGrupo(Long.parseLong((String)fechasACalcular.get(i)),idGrupo,1);

                Hashtable saldosParticipantes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(Long.parseLong((String)fechasACalcular.get(i)), idGrupo, plan,null);
		epr.reparteInteresDePrestamosFA((enHistoricoIntereses - realIntereses),Long.parseLong((String)fechasACalcular.get(i))+10,idGrupo,plan,saldosParticipantes);
            }
             * 
             */

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    }


    public void recalcularInteresesEmpresa(int idGrupo, long fechaRecalculo, String plan) throws SQLException, NamingException {

        getConexion();
        stmt = conn.createStatement();
        PreparedStatement ps5 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

        try{
            long fechaRecalculoIni = 0, fechaAnterior = 0, fechaTemporal = 0, fecha2 = 0;
            int diferenciaDeDias = 0;
            double totalIntRecPorPrestamos = 0, interesDePrestamo = 0, intPrestamosFondo = 0, totalIntPrestamosFondo = 0;

            TreeMap fechasIntereses = new TreeMap();

            fechaRecalculoIni = HerramientasFecha.obtenInicioDia(fechaRecalculo);

            //Obtener la ultima fecha de Interés de Préstamo antes de la fecha a modificar
            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo = 1008 AND " +
                                    " movimientos.monto > 0 AND " +
                                    " movimientos.fecha < " + fechaRecalculoIni);
            
            if(rst.next()){
                fechaAnterior = rst.getLong("fecha");
                if(fechaAnterior > 0){
                    fechasIntereses.put(""+fechaAnterior,""+fechaAnterior);
                }
            }
            if(fechaAnterior == 0){
                rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo IN (1004,1005,1006) AND " +
                                    " movimientos.monto > 0 AND " +
                                    " movimientos.fecha < " + fechaRecalculoIni);
                    if(rst.next()){
                        fechaAnterior = rst.getLong("fecha");
                        if(fechaAnterior > 0){
                           fechasIntereses.put(""+fechaAnterior,""+fechaAnterior);
                        }
                    }
            }

            //Añadir la fecha actual
            fechasIntereses.put(""+fechaRecalculoIni,""+fechaRecalculoIni);

            //Obtener las fechas en las que se calcularon intereses de préstamo
            rst = stmt.executeQuery("SELECT DISTINCT(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE" +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo = 1008 AND " +
                                    " movimientos.fecha >= " + fechaRecalculoIni);
            while(rst.next()){
                fechaTemporal = HerramientasFecha.obtenInicioDia(rst.getLong("fecha"));
                fechasIntereses.put(""+fechaTemporal,""+fechaTemporal);
            }

            Set entries = fechasIntereses.entrySet();
            Iterator it = entries.iterator();

            //Eliminar los movimientos de Interés de Prestamo a partir de la fecha actual.
            int num = stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.idCuenta IN(" +
                                " SELECT DISTINCT(idCuenta) FROM participantes,cuentas WHERE " +
                                " participantes.idgrupo = " + idGrupo + " AND " +
                                " participantes.estadoderegistro = 1 AND  " +
                                " participantes.idparticipante = cuentas.idparticipante AND " +
                                " cuentas.estadoderegistro = 1 AND " +
                                " cuentas.estatus = 1) AND estadoDeRegistro = 1 AND tipo IN(1008,1022) AND fecha >= " + fechaRecalculoIni);
            
            //Ingresar los nuevos Intereses para todos los préstamos de todos los participantes

            String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String segmentarPrestamos = (String)parametros.get("168");

            sis.ejb.EjbPrestamosRemote ejbPrestamosRemote = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
            sis.ejb.EjbCuentasRemote ejbCuentasRemote =  new sis.ejb.AccesoEJB().inicializaEjbCuentas();
            sis.ejb.EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

            Vector participantesConPrestamo = null;

            int iMap = 0;
            long fechaAnteriorT = 0, fechaActualT = 0;

            while(it.hasNext()){
                Map.Entry entry = (Map.Entry) it.next();
                fechaActualT = Long.parseLong((String)entry.getValue());

                if(iMap>0){
                    diferenciaDeDias = HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaAnteriorT), new java.util.Date(fechaActualT));

                if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) 	parametros.get("34"))]),"insolutos")||HerramientasStrings.contains(( 		mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")) {
                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")||HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa fija por préstamo sobre saldos insolutos")){
                        //Se verifica la segmentacion de prestamos
                        if(segmentarPrestamos.equals("Si")){
                            participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitadosConRef(idGrupo,2,plan);
                        }else{
                            participantesConPrestamo = ejbPrestamosRemote.listaObjPrestamosSolicitados(idGrupo,2,plan);
                        }
                    }else{
                        participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitados(idGrupo,2,plan);
                    }
                }

                if(participantesConPrestamo.size()>=1){

                    /*Se separa una sección de los intereses Recibidos por préstamos para el Fondo de Contingencia*/
                    double interesesParaFondoDeContingencia = 0;

                    intPrestamosFondo = calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF(fechaActualT,idGrupo,parametros,diferenciaDeDias,mecanicaIntereses,participantesConPrestamo,plan);

                    if(Double.parseDouble((String)parametros.get("152")) > 0){
                        interesesParaFondoDeContingencia = intPrestamosFondo * (Double.parseDouble((String)parametros.get("152"))/100.00) ;
                        intPrestamosFondo -= interesesParaFondoDeContingencia;
                        new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo, 4, interesesParaFondoDeContingencia, "De Intereses recibidos por préstamos", fechaActualT);
                    }
                    totalIntPrestamosFondo += intPrestamosFondo;
                    fecha2 = ejbMovimientosRemote.obtieneMaximaFechaMovimientos(idGrupo,plan);

                    double restoParaRepartirPAh = 0;
                    double porcentaje = Double.parseDouble((String) parametros.get("84"))/100;

                    if(((String) parametros.get("72")).equals("Si")){ //Repartir intereses al final del fondo
                        if(((String) parametros.get("83")).equals("Si")){ //si hay premio al ahorro
                            if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                                ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,totalIntPrestamosFondo*porcentaje,"Premio al Ahorro. Parametro se reparte al final del fondo.",fechaActualT);
				if((100.0-porcentaje) > 0 ){
                                    totalIntPrestamosFondo = (1.0 - porcentaje) * totalIntPrestamosFondo;
				}else{
                                    totalIntPrestamosFondo = 0.0;
				}
                            }
			}
			ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,2,totalIntPrestamosFondo,"Calculo de intereses SSI. Parametro interes de prestamo se reparte al final del fondo.",fechaActualT);
                    }else{
                        Vector cuentasSinPrestamo = new Vector();
			/*PARTICIPANTES CON CUENTAS POSITIVAS*/

			/*
			Para el caso de las Empresas Multiplan, se excluye de la ponderacion de movimientos al
			de las Aportaciones Patrimoniales 1001, para que no se les reparta interes de prestamo
			*/

                        Hashtable saldosCuentas = ejbMovimientosRemote.obtieneSaldosCuentasFA(fechaActualT,idGrupo,plan,null);
			Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
			double saldoTotalCuentasPositivas = ((Double)saldosCuentas.get("saldoTotalCuentasPositivas")).doubleValue();
                        double saldoTotalCuentasPositivasTempN = ((Double)saldosCuentas.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                        double saldoTotalCuentasSinPrestamo = ((Double)saldosCuentas.get("saldoTotalCuentasSinPrestamo")).doubleValue();
			double saldoAcumuladoSoloAportaciones = ((Double)saldosCuentas.get("saldoAcumuladoSoloAportaciones")).doubleValue();

			Vector cuentasPositivasP = null;
    			double saldoTotalCuentasPositivasP = 0.0;
			double saldoTotalCuentasSinPrestamoP = 0.0;
			double saldoAcumuladoSoloAportacionesP = 0.0;
                        double saldoTotalCuentasPositivasTemp = 0;
                        double saldoDivisorTemp = 0;

			Vector participantesParaIntDePrestamos = new Vector();
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                            String tiposMovimientosAExcluir = "1001"; //Se eliminan las aportaciones patrimoniales
                            Hashtable saldosCuentasPrestamos = ejbMovimientosRemote.obtieneSaldosCuentasFA_2(fechaActualT,idGrupo,plan,tiposMovimientosAExcluir);
                            participantesParaIntDePrestamos = (Vector) saldosCuentasPrestamos.get("cuentasPositivas");
                            saldoTotalCuentasPositivasP = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivas")).doubleValue();
                            saldoTotalCuentasPositivasTemp = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                            saldoDivisorTemp = saldoTotalCuentasPositivasTemp;
                            saldoTotalCuentasSinPrestamoP = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasSinPrestamo")).doubleValue();
                            saldoAcumuladoSoloAportacionesP = ((Double)saldosCuentasPrestamos.get("saldoAcumuladoSoloAportaciones")).doubleValue();
			}else{
                            participantesParaIntDePrestamos = cuentasPositivas;
                            saldoTotalCuentasPositivasP = saldoTotalCuentasPositivas;
                            saldoDivisorTemp = saldoTotalCuentasPositivasTempN;
                            saldoTotalCuentasSinPrestamoP = saldoTotalCuentasSinPrestamo;
                            saldoAcumuladoSoloAportacionesP = saldoAcumuladoSoloAportaciones;
			}
			
			for(int i = 0; i < participantesParaIntDePrestamos.size(); i++){
                            ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) participantesParaIntDePrestamos.elementAt(i);
                            if(osmfa.prestamo==0) cuentasSinPrestamo.addElement(osmfa);

                            double saldoTemporal = obtenerSaldoConEspecificaciones((String)parametros.get("172"), osmfa);

                            if(((String) parametros.get("71")).equals("Si")){
                                totalIntRecPorPrestamos = intPrestamosFondo / participantesParaIntDePrestamos.size();
				if(totalIntRecPorPrestamos != 0.0){
                                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                        restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
					totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
                                    }

                                    boolean insertar = true;
                                    int contTemp = 0;
                                    do{
                                        try{
                                            if(totalIntRecPorPrestamos>0){
                                                insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                                insertar = false;
                                            }
                                        }catch(Exception e){
                                            contTemp++;
                                        }
                                    }while(insertar);
                               }
                            }else if(((String) parametros.get("76")).equals("Si")){
                                totalIntRecPorPrestamos = intPrestamosFondo * saldoTemporal / (saldoDivisorTemp);
                                if(totalIntRecPorPrestamos > 0.0){
                                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                        restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
					totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
                                    }

                                    boolean insertar = true;
                                    int contTemp = 0;
                                    do{
                                        try{
                                            if(totalIntRecPorPrestamos>0){
                                                insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                                insertar = false;
                                            }
                                        }catch(Exception e){
                                            contTemp++;
                                       }
                                   }while(insertar);
                               }
                            }else{
                                totalIntRecPorPrestamos = intPrestamosFondo * saldoTemporal / (saldoDivisorTemp);
				if(totalIntRecPorPrestamos != 0.0){
                                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                        restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
					totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
                                    }

                                    boolean insertar = true;
                                    int contTemp = 0;
                                    do{
                                        try{
                                            if(totalIntRecPorPrestamos>0){
                                                insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                                insertar = false;
                                            }
                                        }catch(Exception e){
                                            contTemp++;
                                        }
                                    }while(insertar);
                                 }
                            }
			}

			if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                            if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                                ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,restoParaRepartirPAh,"Premio al Ahorro. Parametro se reparte al final del fondo.",fechaActualT);
                            }else{
                                //	Repartir de manera proporcional a los participantes que no han pedido prestamo
                                for(int i = 0; i < cuentasSinPrestamo.size(); i++){
                                    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasSinPrestamo.elementAt(i);

                                    double totalInteresParaRepartirPAh = restoParaRepartirPAh * osmfa.getSaldo() / (saldoTotalCuentasSinPrestamo);
                                    if(totalInteresParaRepartirPAh != 0.0){
                                        boolean insertar = true;
                                        int contTemp = 0;
                                        do{
                                            try{
                                                if(totalIntRecPorPrestamos>0){
                                                    insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1025, totalInteresParaRepartirPAh,totalInteresParaRepartirPAh + osmfa.intRecibidosPorPrestamo);
                                                    insertar = false;
                                                }
                                            }catch(Exception e){
                                                contTemp++;
                                            }
                                        }while(insertar);
                                    }
                                }
                            }
        		}
                    }
                }

                }
                fechaAnteriorT = Long.parseLong((String)entry.getValue());
                iMap++;
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps5, rst, stmt);
	}
    }

    public void recalcularInteresesEmpresaPorDia(int idGrupo, long fechaRecalculo, String plan) throws SQLException, NamingException {

        getConexion();
        stmt = conn.createStatement();
        PreparedStatement ps5 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

        try{
            long fechaRecalculoIni = 0, fechaRecalculoFin = 0, fechaAnterior = 0, fechaTemporal = 0, fecha2 = 0;
            int diferenciaDeDias = 0;
            double totalIntRecPorPrestamos = 0, interesDePrestamo = 0, intPrestamosFondo = 0, totalIntPrestamosFondo = 0;

            //HashMap fechasIntereses = new HashMap();
            TreeMap fechasIntereses = new TreeMap();

            fechaRecalculoIni = HerramientasFecha.obtenInicioDia(fechaRecalculo);
            fechaRecalculoFin = HerramientasFecha.obtenFinDia(fechaRecalculo);

            //Obtener la ultima fecha de Interés de Préstamo antes de la fecha a modificar
            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo = 1008 AND " +
                                    " movimientos.monto > 0 AND " +
                                    " movimientos.fecha < " + fechaRecalculoIni);
            /////System.out.println("okaaa");
            if(rst.next()){
                fechaAnterior = rst.getLong("fecha");
                if(fechaAnterior > 0){
                    /////System.out.println("ok1");
                    fechasIntereses.put(""+fechaAnterior,""+fechaAnterior);
                }
            }
            if(fechaAnterior == 0){
                rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo IN (1004,1005,1006) AND " +
                                    " movimientos.monto > 0 AND " +
                                    " movimientos.fecha < " + fechaRecalculoIni);
                /////System.out.println("okbbb");
                if(rst.next()){
                    fechaAnterior = rst.getLong("fecha");
                    if(fechaAnterior > 0){
                        /////System.out.println("ok2");
                        fechasIntereses.put(""+fechaAnterior,""+fechaAnterior);
                    }
                }
            }

            //Añadir la fecha actual
            fechasIntereses.put(""+fechaRecalculoIni,""+fechaRecalculoIni);

            Set entries = fechasIntereses.entrySet();
            Iterator it = entries.iterator();

            //Eliminar los movimientos de Interés de Prestamo a partir de la fecha actual.
            int num = stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.idCuenta IN(" +
                                " SELECT DISTINCT(idCuenta) FROM participantes,cuentas WHERE " +
                                " participantes.idgrupo = " + idGrupo + " AND " +
                                " participantes.estadoderegistro = 1 AND  " +
                                " participantes.idparticipante = cuentas.idparticipante AND " +
                                " cuentas.estadoderegistro = 1 AND " +
                                " cuentas.estatus = 1) AND estadoDeRegistro = 1 AND tipo IN(1008,1022) AND fecha >= " + fechaRecalculoIni + " AND fecha <= " + fechaRecalculoFin);
            /////System.out.println("num: " + num);

            //Ingresar los nuevos Intereses para todos los préstamos de todos los participantes

            String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String segmentarPrestamos = (String)parametros.get("168");

            sis.ejb.EjbPrestamosRemote ejbPrestamosRemote = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
            sis.ejb.EjbCuentasRemote ejbCuentasRemote =  new sis.ejb.AccesoEJB().inicializaEjbCuentas();
            sis.ejb.EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

            Vector participantesConPrestamo = null;

            int iMap = 0;
            long fechaAnteriorT = 0, fechaActualT = 0;

            while(it.hasNext()){
                Map.Entry entry = (Map.Entry) it.next();
                /////System.out.println(" Fecha -->" + HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)entry.getValue())));

                fechaActualT = Long.parseLong((String)entry.getValue());

                if(iMap>0){
                    diferenciaDeDias = HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaAnteriorT), new java.util.Date(fechaActualT));
                    /////System.out.println("diferenciaDeDias: " + diferenciaDeDias);

                    if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) 	parametros.get("34"))]),"insolutos")||HerramientasStrings.contains(( 		mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")) {
                        if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")||HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa fija por préstamo sobre saldos insolutos")){
                            //Se verifica la segmentacion de prestamos
                            if(segmentarPrestamos.equals("Si")){
                                participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitadosConRef(idGrupo,2,plan);
                            }else{
                                participantesConPrestamo = ejbPrestamosRemote.listaObjPrestamosSolicitados(idGrupo,2,plan);
                            }
                        }else{
                            participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitados(idGrupo,2,plan);
                        }
                    }

                    /////System.out.println("participantesConPrestamo: " + participantesConPrestamo.size());
                    ////////////////////////////////////////////////////////////////////
                    if(participantesConPrestamo.size()>=1){

                        /*Se separa una sección de los intereses Recibidos por préstamos para el Fondo de Contingencia*/
                        double interesesParaFondoDeContingencia = 0;

                        intPrestamosFondo = calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF(fechaActualT,idGrupo,parametros,diferenciaDeDias,mecanicaIntereses,participantesConPrestamo,plan);
                        /////System.out.println("intPrestamosFondoXXX: " + intPrestamosFondo);

                        if(Double.parseDouble((String)parametros.get("152")) > 0){
                            interesesParaFondoDeContingencia = intPrestamosFondo * (Double.parseDouble((String)parametros.get("152"))/100.00) ;
                            intPrestamosFondo -= interesesParaFondoDeContingencia;
                            new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo, 4, interesesParaFondoDeContingencia, "De Intereses recibidos por préstamos", fechaActualT);
                        }
                        totalIntPrestamosFondo += intPrestamosFondo;

                        fecha2 = ejbMovimientosRemote.obtieneMaximaFechaMovimientos(idGrupo,plan);

			double restoParaRepartirPAh = 0;
			double porcentaje = Double.parseDouble((String) parametros.get("84"))/100;

			if(((String) parametros.get("72")).equals("Si")){ //Repartir intereses al final del fondo
                            if(((String) parametros.get("83")).equals("Si")){ //si hay premio al ahorro
                                if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                                    ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,totalIntPrestamosFondo*porcentaje,"Premio al Ahorro. Parametro se reparte al final del fondo.",fechaActualT);
                                    if((100.0-porcentaje) > 0 ){
                                        totalIntPrestamosFondo = (1.0 - porcentaje) * totalIntPrestamosFondo;
                                    }else{
                                        totalIntPrestamosFondo = 0.0;
                                    }
				}
                            }
                            ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,2,totalIntPrestamosFondo,"Calculo de intereses SSI. Parametro interes de prestamo se reparte al final del fondo.",fechaActualT);
			}else{
                            Vector cuentasSinPrestamo = new Vector();
                            /*PARTICIPANTES CON CUENTAS POSITIVAS*/
                            /*
                             Para el caso de las Empresas Multiplan, se excluye de la ponderacion de movimientos al
                             de las Aportaciones Patrimoniales 1001, para que no se les reparta interes de prestamo
                             */

                            Hashtable saldosCuentas = ejbMovimientosRemote.obtieneSaldosCuentasFA(fechaActualT,idGrupo,plan,null);
                            Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
                            double saldoTotalCuentasPositivas = ((Double)saldosCuentas.get("saldoTotalCuentasPositivas")).doubleValue();
                            double saldoTotalCuentasPositivasTempN = ((Double)saldosCuentas.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                            double saldoTotalCuentasSinPrestamo = ((Double)saldosCuentas.get("saldoTotalCuentasSinPrestamo")).doubleValue();
                            double saldoAcumuladoSoloAportaciones = ((Double)saldosCuentas.get("saldoAcumuladoSoloAportaciones")).doubleValue();

                            Vector cuentasPositivasP = null;
                            double saldoTotalCuentasPositivasP = 0.0;
                            double saldoTotalCuentasSinPrestamoP = 0.0;
                            double saldoAcumuladoSoloAportacionesP = 0.0;
                            double saldoTotalCuentasPositivasTemp = 0;

                            double saldoDivisorTemp = 0;

                            Vector participantesParaIntDePrestamos = new Vector();
                            if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                                String tiposMovimientosAExcluir = "1001"; //Se eliminan las aportaciones patrimoniales
				Hashtable saldosCuentasPrestamos = ejbMovimientosRemote.obtieneSaldosCuentasFA_2(fechaActualT,idGrupo,plan,tiposMovimientosAExcluir);
				participantesParaIntDePrestamos = (Vector) saldosCuentasPrestamos.get("cuentasPositivas");
				saldoTotalCuentasPositivasP = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivas")).doubleValue();
				saldoTotalCuentasPositivasTemp = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                                saldoDivisorTemp = saldoTotalCuentasPositivasTemp;
                                saldoTotalCuentasSinPrestamoP = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasSinPrestamo")).doubleValue();
				saldoAcumuladoSoloAportacionesP = ((Double)saldosCuentasPrestamos.get("saldoAcumuladoSoloAportaciones")).doubleValue();
                            }else{
                                participantesParaIntDePrestamos = cuentasPositivas;
				saldoTotalCuentasPositivasP = saldoTotalCuentasPositivas;
                                saldoDivisorTemp = saldoTotalCuentasPositivasTempN;
				saldoTotalCuentasSinPrestamoP = saldoTotalCuentasSinPrestamo;
				saldoAcumuladoSoloAportacionesP = saldoAcumuladoSoloAportaciones;
                            }

                            for(int i = 0; i < participantesParaIntDePrestamos.size(); i++){
				ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) participantesParaIntDePrestamos.elementAt(i);
				if(osmfa.prestamo==0) cuentasSinPrestamo.addElement(osmfa);

                                double saldoTemporal = obtenerSaldoConEspecificaciones((String)parametros.get("172"), osmfa);
				if(((String) parametros.get("71")).equals("Si")){
                                    totalIntRecPorPrestamos = intPrestamosFondo / participantesParaIntDePrestamos.size();
                                    if(totalIntRecPorPrestamos != 0.0){
                                        if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                            restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                            totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
					}
                                        boolean insertar = true;
                                        int contTemp = 0;
                                        do{
                                            try{
                                                if(totalIntRecPorPrestamos>0){
                                                    insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                                    insertar = false;
                                                }
                                            }catch(Exception e){
                                                contTemp++;
                                            }
                                        }while(insertar);
                                    }
				}else if(((String) parametros.get("76")).equals("Si")){
                                    totalIntRecPorPrestamos = intPrestamosFondo * saldoTemporal / (saldoDivisorTemp);
                                    if(totalIntRecPorPrestamos > 0.0){
                                        if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                            restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                            totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
					}
                                        boolean insertar = true;
                                        int contTemp = 0;
                                        do{
                                            try{
                                                if(totalIntRecPorPrestamos>0){
                                                    insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                                    insertar = false;
                                                }
                                            }catch(Exception e){
                                                contTemp++;
                                            }
                                        }while(insertar);
                                    }
				}else{
                                    totalIntRecPorPrestamos = intPrestamosFondo * saldoTemporal / (saldoDivisorTemp);
                                    if(totalIntRecPorPrestamos != 0.0){
                                        if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                            restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                            totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
					}
                                        boolean insertar = true;
                                        int contTemp = 0;
                                        do{
                                            try{
                                                if(totalIntRecPorPrestamos>0){
                                                    insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                                    insertar = false;
                                                }
                                            }catch(Exception e){
                                                contTemp++;
                                            }
                                        }while(insertar);
                                    }
				}
                            }

                            if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                                    ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,restoParaRepartirPAh,"Premio al Ahorro. Parametro se reparte al final del fondo.",fechaActualT);
                                }else{
                                    //	Repartir de manera proporcional a los participantes que no han pedido prestamo
                                    for(int i = 0; i < cuentasSinPrestamo.size(); i++){
                                        ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasSinPrestamo.elementAt(i);
					double totalInteresParaRepartirPAh = restoParaRepartirPAh * osmfa.getSaldo() / (saldoTotalCuentasSinPrestamo);
                                        if(totalInteresParaRepartirPAh != 0.0){
                                            boolean insertar = true;
                                            int contTemp = 0;
                                            do{
                                                try{
                                                    if(totalIntRecPorPrestamos>0){
                                                        insertaMovimiento(ps5, fechaActualT+contTemp,"" + osmfa.identificador,1025, totalInteresParaRepartirPAh,totalInteresParaRepartirPAh + osmfa.intRecibidosPorPrestamo);
                                                        insertar = false;
                                                    }
                                                }catch(Exception e){
                                                    contTemp++;
                                                }
                                            }while(insertar);
					}
                                    }
				}
                            }
			}
                    }
                }
                fechaAnteriorT = Long.parseLong((String)entry.getValue());
                iMap++;
            }
        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps5, rst, stmt);
	}
    }

    public boolean recalcularInteresesEmpresaDiarios(int idGrupo, long fechaRecalculo, String plan) throws SQLException, NamingException {

        boolean resultado = true;
        getConexion();
        stmt = conn.createStatement();
        PreparedStatement ps5 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

        try{
            long fechaRecalculoIni = 0, fechaRecalculoFin = 0, fechaAnterior = 0, fechaTemporal = 0, fecha2 = 0;
            int diferenciaDeDias = 0;
            double totalIntRecPorPrestamos = 0, interesDePrestamo = 0, intPrestamosFondo = 0, totalIntPrestamosFondo = 0;

            //HashMap fechasIntereses = new HashMap();
            TreeMap fechasIntereses = new TreeMap();

            fechaRecalculoIni = HerramientasFecha.obtenInicioDia(fechaRecalculo);
            fechaRecalculoFin = HerramientasFecha.obtenFinDia(fechaRecalculo);

            /////System.out.println("--------------------------------");
            /////System.out.println("fechaRecalculoIni: " + fechaRecalculoIni);
            /////System.out.println("fechaRecalculoIni___: " + HerramientasFecha.convierteLongACadenaCorta(fechaRecalculoIni));

            //Obtener la ultima fecha de Interés de Préstamo antes de la fecha a modificar
            rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo = 1008 AND " +
                                    " movimientos.monto > 0 AND " +
                                    " movimientos.fecha < " + fechaRecalculoIni);
            /////System.out.println("okaaa");
            if(rst.next()){
                fechaAnterior = rst.getLong("fecha");
                if(fechaAnterior > 0){
                    /////System.out.println("ok1");
                    fechasIntereses.put(""+fechaAnterior,""+fechaAnterior);
                }
            }
            if(fechaAnterior == 0){
                rst = stmt.executeQuery("SELECT MAX(movimientos.fecha) AS fecha FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.idgrupo = " + idGrupo + " AND " +
                                    " participantes.estadoderegistro = 1 AND " +
                                    " participantes.idparticipante = cuentas.idparticipante AND " +
                                    " cuentas.estadoderegistro = 1 AND " +
                                    " cuentas.estatus = 1 AND " +
                                    " cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo IN (1004,1005,1006) AND " +
                                    " movimientos.monto > 0 AND " +
                                    " movimientos.fecha < " + fechaRecalculoIni);
                    /////System.out.println("okbbb");
                    if(rst.next()){
                        fechaAnterior = rst.getLong("fecha");
                        if(fechaAnterior > 0){
                            /////System.out.println("ok2");
                           fechasIntereses.put(""+fechaAnterior,""+fechaAnterior);
                        }
                    }
            }

            //++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
            //Eliminar los movimientos de Interés de Prestamo a partir de la fecha actual.
            int num = stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.idCuenta IN(" +
                                " SELECT DISTINCT(idCuenta) FROM participantes,cuentas WHERE " +
                                " participantes.idgrupo = " + idGrupo + " AND " +
                                " participantes.estadoderegistro = 1 AND  " +
                                " participantes.idparticipante = cuentas.idparticipante AND " +
                                " cuentas.estadoderegistro = 1 AND " +
                                " cuentas.estatus = 1) AND estadoDeRegistro = 1 AND tipo IN(1008,1022) AND fecha >= " + fechaRecalculoIni + " AND fecha <= " + fechaRecalculoFin);
            //++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
            //System.out.println("num: " + num);

            //Ingresar los nuevos Intereses para todos los préstamos de todos los participantes

            String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String segmentarPrestamos = (String)parametros.get("168");

            sis.ejb.EjbPrestamosRemote ejbPrestamosRemote = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
            sis.ejb.EjbCuentasRemote ejbCuentasRemote =  new sis.ejb.AccesoEJB().inicializaEjbCuentas();
            sis.ejb.EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

            Vector participantesConPrestamo = null;

            diferenciaDeDias = HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(fechaRecalculo), new java.util.Date(fechaAnterior));
            /////System.out.println("diferenciaDeDias: " + diferenciaDeDias);

            //??????????????????????????????????????????????????????????
            if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"insolutos")||HerramientasStrings.contains(( 		mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")) {
		if(HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Lineal Global")||HerramientasStrings.contains((mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa fija por préstamo sobre saldos insolutos")){
                    //Se verifica la segmentacion de prestamos
                    if(segmentarPrestamos.equals("Si")){
                        participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitadosConRef(idGrupo,2,plan);
                    }else{
                        participantesConPrestamo = ejbPrestamosRemote.listaObjPrestamosSolicitados(idGrupo,2,plan);
                    }
		}else{
                    participantesConPrestamo = ejbPrestamosRemote.listaPrestamosSolicitados(idGrupo,2,plan);
		}
            }

            /////System.out.println("participantesConPrestamo: " + participantesConPrestamo.size());
            ////////////////////////////////////////////////////////////////////
            if(participantesConPrestamo.size()>=1){
                /*Se separa una sección de los intereses Recibidos por préstamos para el Fondo de Contingencia*/
                double interesesParaFondoDeContingencia = 0;

                //----------------------------------------------------------
                intPrestamosFondo = calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF(fechaRecalculo,idGrupo,parametros,diferenciaDeDias,mecanicaIntereses,participantesConPrestamo,plan);
                //System.out.println("intPrestamosFondoXXX: " + intPrestamosFondo);

                if(Double.parseDouble((String)parametros.get("152")) > 0){
                    interesesParaFondoDeContingencia = intPrestamosFondo * (Double.parseDouble((String)parametros.get("152"))/100.00) ;
                    intPrestamosFondo -= interesesParaFondoDeContingencia;
                    new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo, 4, interesesParaFondoDeContingencia, "De Intereses recibidos por préstamos", fechaRecalculo);
                }
                totalIntPrestamosFondo += intPrestamosFondo;
                //----------------------------------------------------------
                fecha2 = ejbMovimientosRemote.obtieneMaximaFechaMovimientos(idGrupo,plan);

		double restoParaRepartirPAh = 0;
		double porcentaje = Double.parseDouble((String) parametros.get("84"))/100;

		if(((String) parametros.get("72")).equals("Si")){ //Repartir intereses al final del fondo
                    if(((String) parametros.get("83")).equals("Si")){ //si hay premio al ahorro
                        if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                            ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,totalIntPrestamosFondo*porcentaje,"Premio al Ahorro. Parametro se reparte al final del fondo.",fechaRecalculo);
                            if((100.0-porcentaje) > 0 ){
                                totalIntPrestamosFondo = (1.0 - porcentaje) * totalIntPrestamosFondo;
                            }else{
                                totalIntPrestamosFondo = 0.0;
                            }
			}
                    }
                    ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,2,totalIntPrestamosFondo,"Calculo de intereses SSI. Parametro interes de prestamo se reparte al final del fondo.",fechaRecalculo);
		}else{
                    Vector cuentasSinPrestamo = new Vector();
                    /*PARTICIPANTES CON CUENTAS POSITIVAS*/

                    /*
                    Para el caso de las Empresas Multiplan, se excluye de la ponderacion de movimientos al
                    de las Aportaciones Patrimoniales 1001, para que no se les reparta interes de prestamo
                    */

                    Hashtable saldosCuentas = ejbMovimientosRemote.obtieneSaldosCuentasFA(fechaRecalculo,idGrupo,plan,null);
                    Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
                    double saldoTotalCuentasPositivas = ((Double)saldosCuentas.get("saldoTotalCuentasPositivas")).doubleValue();
                    double saldoTotalCuentasPositivasTempN = ((Double)saldosCuentas.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                    double saldoTotalCuentasSinPrestamo = ((Double)saldosCuentas.get("saldoTotalCuentasSinPrestamo")).doubleValue();
                    double saldoAcumuladoSoloAportaciones = ((Double)saldosCuentas.get("saldoAcumuladoSoloAportaciones")).doubleValue();

                    Vector cuentasPositivasP = null;
                    double saldoTotalCuentasPositivasP = 0.0;
                    double saldoTotalCuentasSinPrestamoP = 0.0;
                    double saldoAcumuladoSoloAportacionesP = 0.0;
                    double saldoTotalCuentasPositivasTemp = 0;
                    double saldoDivisorTemp = 0;

                    Vector participantesParaIntDePrestamos = new Vector();
                    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                        String tiposMovimientosAExcluir = "1001"; //Se eliminan las aportaciones patrimoniales
			Hashtable saldosCuentasPrestamos = ejbMovimientosRemote.obtieneSaldosCuentasFA_2(fechaRecalculo,idGrupo,plan,tiposMovimientosAExcluir);
			participantesParaIntDePrestamos = (Vector) saldosCuentasPrestamos.get("cuentasPositivas");
			saldoTotalCuentasPositivasP = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivas")).doubleValue();
			saldoTotalCuentasPositivasTemp = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasPositivasTemp")).doubleValue();
                        saldoDivisorTemp = saldoTotalCuentasPositivasTemp;
                        saldoTotalCuentasSinPrestamoP = ((Double)saldosCuentasPrestamos.get("saldoTotalCuentasSinPrestamo")).doubleValue();
			saldoAcumuladoSoloAportacionesP = ((Double)saldosCuentasPrestamos.get("saldoAcumuladoSoloAportaciones")).doubleValue();
                    }else{
                        participantesParaIntDePrestamos = cuentasPositivas;
			saldoTotalCuentasPositivasP = saldoTotalCuentasPositivas;
                        saldoDivisorTemp = saldoTotalCuentasPositivasTempN;
			saldoTotalCuentasSinPrestamoP = saldoTotalCuentasSinPrestamo;
			saldoAcumuladoSoloAportacionesP = saldoAcumuladoSoloAportaciones;
                    }

                    //System.out.println("participantesParaIntDePrestamos.size(): " + participantesParaIntDePrestamos.size());
                    //System.out.println("Antes de repartir: ");
                    for(int i = 0; i < participantesParaIntDePrestamos.size(); i++){
                        ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) participantesParaIntDePrestamos.elementAt(i);
			if(osmfa.prestamo==0) cuentasSinPrestamo.addElement(osmfa);

                        double saldoTemporal =  obtenerSaldoConEspecificaciones((String)parametros.get("172"), osmfa);
			//for (int j = 0; j < datosIntereses.size(); j++) {
			//double totalIntRecPorPrestamos = 0;
			if(((String) parametros.get("71")).equals("Si")){
                            totalIntRecPorPrestamos = intPrestamosFondo / participantesParaIntDePrestamos.size();
                            if(totalIntRecPorPrestamos != 0.0){
                                if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                    restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                    totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
				}
                                boolean insertar = true;
                                int contTemp = 0;
                                do{
                                    try{
                                        if(totalIntRecPorPrestamos>0){
                                            insertaMovimiento(ps5, fechaRecalculo+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                            insertar = false;
                                        }
                                    }catch(Exception e){
                                        contTemp++;
                                    }
                                }while(insertar);
                            }
			}else if(((String) parametros.get("76")).equals("Si")){
                            totalIntRecPorPrestamos = intPrestamosFondo * saldoTemporal / (saldoDivisorTemp);
                            if(totalIntRecPorPrestamos > 0.0){
                                if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                    restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                    totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
				}
                                boolean insertar = true;
                                int contTemp = 0;
                                do{
                                    try{
                                        if(totalIntRecPorPrestamos>0){
                                            insertaMovimiento(ps5, fechaRecalculo+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                            insertar = false;
                                        }
                                    }catch(Exception e){
                                        contTemp++;
                                    }
                                }while(insertar);
                            }
			}else{
                            totalIntRecPorPrestamos = intPrestamosFondo * saldoTemporal / (saldoDivisorTemp);
                            if(totalIntRecPorPrestamos != 0.0){
                                if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                                    restoParaRepartirPAh+=porcentaje*totalIntRecPorPrestamos;
                                    totalIntRecPorPrestamos=(1-porcentaje)*totalIntRecPorPrestamos;
				}
                                boolean insertar = true;
                                int contTemp = 0;
                                do{
                                    try{
                                        if(totalIntRecPorPrestamos>0){
                                            insertaMovimiento(ps5, fechaRecalculo+contTemp,"" + osmfa.identificador,1022, totalIntRecPorPrestamos,totalIntRecPorPrestamos + osmfa.intRecibidosPorPrestamo);
                                            insertar = false;
                                        }
                                    }catch(Exception e){
                                        contTemp++;
                                    }
                                }while(insertar);
                            }
			}
                    }

                    if(((String) parametros.get("83")).equals("Si")){//si hay premio al ahorro
                        if(((String) parametros.get("85")).equals("Al final del fondo")){ //si es al final de fondo
                            ejbCuentasRemote.insertarMovimientoCuentaEmpresa(idGrupo,5,restoParaRepartirPAh,"Premio al Ahorro. Parametro se reparte al final del fondo.",fechaRecalculo);
			}else{
                            //	Repartir de manera proporcional a los participantes que no han pedido prestamo
                            for(int i = 0; i < cuentasSinPrestamo.size(); i++){
                                ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasSinPrestamo.elementAt(i);
				double totalInteresParaRepartirPAh =
				restoParaRepartirPAh * osmfa.getSaldo() / (saldoTotalCuentasSinPrestamo);
				if(totalInteresParaRepartirPAh != 0.0){
                                    boolean insertar = true;
                                    int contTemp = 0;
                                    do{
                                        try{
                                            if(totalIntRecPorPrestamos>0){
                                                insertaMovimiento(ps5, fechaRecalculo+contTemp,"" + osmfa.identificador,1025, totalInteresParaRepartirPAh,totalInteresParaRepartirPAh + osmfa.intRecibidosPorPrestamo);
                                                insertar = false;
                                            }
                                        }catch(Exception e){
                                            contTemp++;
                                        }
                                    }while(insertar);
				}
                            }
			}
                    }
                }
            }
        }catch(Exception e){
            resultado = false;
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps5, rst, stmt);
            return resultado;
	}
    }

    public void calcularInteresesFADev(int idGrupo, long fecha,double interes,String plan) throws SQLException, NamingException {

		PreparedStatement ps2 = null;

		try{
			long fecha2 = fecha;
                        sis.ejb.EjbIndicesRemote ejbIndicesRemote = new sis.ejb.AccesoEJB().inicializaEjbIndices();
                        double []indices = ejbIndicesRemote.obtenUltimosIndices();
                        double totalDeEmpleado = 0, totalDeVoluntaria = 0;

                        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			/*Inicializacion de los EJB*/
			sis.ejb.EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
			sis.ejb.EjbPrestamosRemote ejbPrestamosRemote = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
			sis.ejb.EjbCuentasRemote ejbCuentasRemote =  new sis.ejb.AccesoEJB().inicializaEjbCuentas();


                        getConexion();
			stmt = conn.createStatement();
			ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");


                        Hashtable saldosCuentasDev = ejbMovimientosRemote.obtieneSaldosCuentasFADev(fecha,idGrupo,plan,null);
			Vector cuentasPositivasDev = (Vector) saldosCuentasDev.get("cuentasPositivas");
			double saldoTotalCuentasPositivasDev = ((Double)saldosCuentasDev.get("saldoTotalCuentasPositivas")).doubleValue();
			double saldoTotalCuentasSinPrestamoDev = ((Double)saldosCuentasDev.get("saldoTotalCuentasSinPrestamo")).doubleValue();
			double saldoAcumuladoSoloAportacionesDev = ((Double)saldosCuentasDev.get("saldoAcumuladoSoloAportaciones")).doubleValue();


			ObjSaldosMovimientosFA objSaldosMovimientosFA = (ObjSaldosMovimientosFA)saldosCuentasDev.get("objSaldosMovimientosFA");
                        double divisor = 0;


			if(((String)parametros.get("65")).equals("No")){
				divisor = objSaldosMovimientosFA.getSaldo();
			}else{
				divisor = objSaldosMovimientosFA.getSaldo() + objSaldosMovimientosFA.getSaldoPrestamos()-objSaldosMovimientosFA.intRecibidosPorPrestamo;
			}

			for (int i = 0; i < cuentasPositivasDev.size(); i++) {
				ObjSaldosMovimientosFA osmfa =(ObjSaldosMovimientosFA)cuentasPositivasDev.elementAt(i);
                                    //calculaInteresPorTipoMovimientoParaEsteFondoFA(ps,fecha2,"" + osmfa.identificador,detalleFondo,osmfa, divisor,parametros);
                                     calculaInteresPorTipoMovimientoParaEsteFondoFADev(ps,fecha2,"" + osmfa.identificador,interes,osmfa,divisor,parametros);

			}
		}catch(Exception e){
			e.printStackTrace();
			String nomMet = "boolean calcularIntereses()";
			throw new SQLException("\nMet BD: " + nomMet + "\nProblema con la base de datos de grupos, no es posible obtener datos (BD).");
		}finally{
			returnConexion(conn,ps,rst,stmt);
			returnConexion(conn,ps2,rst,stmt);
		}
	}

    	public void calculaInteresPorTipoMovimientoParaEsteFondoFADev(PreparedStatement ps, long fecha, String idCuenta, double interes, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros) throws SQLException, NamingException {

		TotalSaldosFA tspa = new TotalSaldosFA();
		double interesParticipante = 0.0;

		tspa.totalApoEmpr	= saldosParticipante.apoEmpresa + saldosParticipante.intApoEmpresa - saldosParticipante.retiroEmpresa;
		tspa.totalApoExt	= saldosParticipante.aportacionExtraordinaria + saldosParticipante.intAportacionExtraordinaria - saldosParticipante.retiroExtraordinarias ;
		tspa.totalApoEmpl	= saldosParticipante.apoEmpleado + saldosParticipante.intApoEmpleado - saldosParticipante.retiroParticipante;
		tspa.totalApoVol	= saldosParticipante.apoVoluntaria + saldosParticipante.intApoVoluntaria - saldosParticipante.retiroParticipanteVol;
		//tspa.totalTransito	= saldosParticipante.movTransito + saldosParticipante.intMovTransito;
		//tspa.totalPagoExc	= saldosParticipante.pagoExcedido + saldosParticipante.intPagoExcedido - saldosParticipante.retiroPagoExcedido;

		if(Double.parseDouble((String)parametros.get("74"))>0.0){
			interes = interes * ((100.0 - Double.parseDouble((String)parametros.get("74")))/100.0);
		}

		double divisorSaldoPrestamos = tspa.totalApoEmpr + tspa.totalApoEmpl + tspa.totalApoVol + tspa.totalApoExt;



		if(((String)parametros.get("65")).equals("No")){

			interesParticipante = (interes * saldosParticipante.getSaldo()) / divisor;

				if (tspa.totalApoEmpr != 0.0) {	//"Aportacion de la Empresa"
					tspa.interesApoEmpr = (interesParticipante * tspa.totalApoEmpr) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1004, tspa.interesApoEmpr, tspa.interesApoEmpr + saldosParticipante.intApoEmpresa);
				}
				if (tspa.totalApoEmpl != 0.0) {	//"Aportacion del Empleado"
					tspa.interesApoEmpl = (interesParticipante * tspa.totalApoEmpl) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1005, tspa.interesApoEmpl, tspa.interesApoEmpl + saldosParticipante.intApoEmpleado);
				}
				if (tspa.totalApoVol != 0.0) {	//"Aportacion Voluntaria"
					tspa.interesApoVol = (interesParticipante * tspa.totalApoVol) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1006, tspa.interesApoVol, tspa.interesApoVol + saldosParticipante.intApoVoluntaria);
				}
				if (tspa.totalApoExt != 0.0) {	//"Aportacion Extraordinaria"
					tspa.interesApoExt = (interesParticipante * tspa.totalApoExt) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1027, tspa.interesApoExt, tspa.interesApoExt + saldosParticipante.intAportacionExtraordinaria);
				}
                                /*
				if (tspa.totalPagoExc != 0.0) {	//"Pago Excedido"
					tspa.interesPagoExc = (interesParticipante * tspa.totalPagoExc) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1021, tspa.interesPagoExc, tspa.interesPagoExc + saldosParticipante.intPagoExcedido);
				}
				if (tspa.totalTransito != 0.0) {	//"Movimientos en Transito"
					tspa.interesTransito = (interesParticipante * tspa.totalTransito) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1012, tspa.interesTransito, tspa.interesTransito + saldosParticipante.intMovTransito);
				}
                                 *
                                 */

		}else{

			interesParticipante = (interes * (saldosParticipante.getSaldo()+saldosParticipante.getSaldoPrestamos()-saldosParticipante.intRecibidosPorPrestamo)) / divisor;

				if (tspa.totalApoEmpr != 0.0) {	//"Aportacion de la Empresa"
					tspa.interesApoEmpr = interesParticipante * tspa.totalApoEmpr /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1004, tspa.interesApoEmpr, tspa.interesApoEmpr + saldosParticipante.intApoEmpresa);
				}
				if (tspa.totalApoEmpl != 0.0) {	//"Aportacion del Empleado"
					tspa.interesApoEmpl = interesParticipante * tspa.totalApoEmpl / divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1005, tspa.interesApoEmpl, tspa.interesApoEmpl + saldosParticipante.intApoEmpleado);
				}
				if (tspa.totalApoVol != 0.0) {	//"Aportacon Voluntaria"
					tspa.interesApoVol = interesParticipante * tspa.totalApoVol / divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1006, tspa.interesApoVol, tspa.interesApoVol + saldosParticipante.intApoVoluntaria);
				}
				if (tspa.totalApoExt != 0.0) {	//"Aportacion Extraordinaria"
					tspa.interesApoExt = (interesParticipante * tspa.totalApoExt) /divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1027, tspa.interesApoExt, tspa.interesApoExt + saldosParticipante.intAportacionExtraordinaria);
				}
                                /*
				if (tspa.totalPagoExc != 0.0) {	//"Pago Excedido"
					tspa.interesPagoExc = interesParticipante * tspa.totalPagoExc / divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1021, tspa.interesPagoExc, tspa.interesPagoExc + saldosParticipante.intPagoExcedido);
				}
				if (tspa.totalTransito != 0.0) {	//"Movimientos en Transito"
					tspa.interesTransito = interesParticipante * tspa.totalTransito / divisorSaldoPrestamos;
					insertaMovimiento( ps, fecha, idCuenta, 1012, tspa.interesTransito, tspa.interesTransito + saldosParticipante.intMovTransito);
				}
                                 *
                                 */

		}
	}
        
    public boolean verificacionDispersionIntereses(int idGrupo, String plan, long fecha)throws SQLException, NamingException{
        boolean resultado = false;
        
        getConexion();
        stmt = conn.createStatement();
        try{
        
        //Obtener la fecha de ultimo movimiento
            
            
        }catch(Exception e){
            e.printStackTrace();
            String nomMet = "boolean verificacionDispersionIntereses()";
            throw new SQLException("\nMet BD: " + nomMet);
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }
    
    public String interesesPorCSV_PlSQL(int idGrupo, String nombreArchivo, long fecha, String plan) throws SQLException, NamingException, RemoteException {
        String result ="";
	try{
            getConexion();

            ocs = conn.prepareCall("{ ? = call P_INTERESES.calcularInteresesFA(?,?,?,?) }");
            ocs.registerOutParameter(1, Types.VARCHAR);
            ocs.setInt(2, idGrupo);
            ocs.setString(3, nombreArchivo);
            ocs.setLong(4, fecha);
            ocs.setString(5, plan);
            ocs.execute();
            result = ocs.getString(1);
	}catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt,ocs);
	}
        return result;
    }
}