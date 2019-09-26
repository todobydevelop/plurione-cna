package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;
import java.io.BufferedReader;
import java.io.InputStreamReader;

public class MbdReporteFiniquito extends Mbd {
	public MbdReporteFiniquito() {
		super();
	}

	public Hashtable obtenSaldosParticipanteAFecha(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, String cadFechaInicio, String cadFechaFin,String segmentacion) throws NamingException, NumberFormatException, SQLException, RemoteException {
		getConexion();
		Hashtable totales = new Hashtable();
		stmt = conn.createStatement();
		try {

			ocs = conn.prepareCall("{ ? = call P_REPORTES.obtenSaldosParticipanteAFecha(?,?,?,?,?,?,?) }");

                        /*
                        System.out.println("fecha:" + fecha);
                        System.out.println("idGrupo:" + idGrupo);
                        System.out.println("tipoUsuario:" + tipoUsuario);
                        System.out.println("cadFechaInicio:" + cadFechaInicio);
                        System.out.println("cadFechaFin:" + cadFechaFin);
                        */

                        ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setLong(2, fecha);
			ocs.setInt(3, idGrupo);
			ocs.setString(4, plan);
			ocs.setInt(5, tipoUsuario);
                        ocs.setString(6, cadFechaInicio);
                        ocs.setString(7, cadFechaFin);
                        ocs.setString(8, segmentacion);
			ocs.execute();
			String cad = ocs.getString(1);

			//System.out.println("R1 Fin");

			String [] archivos = cad.split(",");

			Vector cuentasActivas	= obtenSaldosParticipantesArchivoReporteFA(archivos[0]);
			Vector cuentasInactivas	= obtenSaldosParticipantesArchivoReporteFA(archivos[2]);
			ObjSaldosMovimientosFA totalesActivos = obtenTotalesParticipantesArchivoReporteFA(archivos[1]);
			ObjSaldosMovimientosFA totalesInactivos = obtenTotalesParticipantesArchivoReporteFA(archivos[3]);

			totales.put("cuentasActivas", cuentasActivas);
			totales.put("cuentasInactivas", cuentasInactivas);
			totales.put("totalesActivos", totalesActivos);
			totales.put("totalesInactivos", totalesInactivos);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt,ocs);
		}
		return totales;
	}

	public Hashtable obtenSaldosParticipanteInfo(long fecha,long fechaIni, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, String cadFechaInicio, String cadFechaFin) throws NamingException, NumberFormatException, SQLException, RemoteException {
		getConexion();
		Hashtable totales = new Hashtable();
		stmt = conn.createStatement();
		try {

			ocs = conn.prepareCall("{ ? = call P_REPORTES.obtenSaldosParticipanteInfo(?,?,?,?,?,?,?) }");

                        
                        //System.out.println("fecha:" + fecha);
                        //System.out.println("fechaIni:" + fechaIni);
                        //System.out.println("idGrupo:" + idGrupo);
                        //System.out.println("tipoUsuario:" + tipoUsuario);
                        //System.out.println("cadFechaInicio:" + cadFechaInicio);
                        //System.out.println("cadFechaFin:" + cadFechaFin);
                        

                        ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setLong(2, fecha);
                        ocs.setLong(3, fechaIni);
			ocs.setInt(4, idGrupo);
			ocs.setString(5, plan);
			ocs.setInt(6, tipoUsuario);
                        ocs.setString(7, cadFechaInicio);
                        ocs.setString(8, cadFechaFin);
			ocs.execute();
			String cad = ocs.getString(1);

			//System.out.println("R1 Fin");

			String [] archivos = cad.split(",");

			Vector cuentasActivas	= obtenSaldosParticipantesArchivoReporteFA(archivos[0]);
			Vector cuentasInactivas	= obtenSaldosParticipantesArchivoReporteFA(archivos[2]);
			ObjSaldosMovimientosFA totalesActivos = obtenTotalesParticipantesArchivoReporteFA(archivos[1]);
			ObjSaldosMovimientosFA totalesInactivos = obtenTotalesParticipantesArchivoReporteFA(archivos[3]);

			totales.put("cuentasActivas", cuentasActivas);
			totales.put("cuentasInactivas", cuentasInactivas);
			totales.put("totalesActivos", totalesActivos);
			totales.put("totalesInactivos", totalesInactivos);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt,ocs);
		}
		return totales;
	}


        public String obtenerRendimientoParticipante(int idGrupo, int idCuenta, String cadFechaInicio, String cadFechaFin) throws NamingException, NumberFormatException, SQLException, RemoteException {
		getConexion();
		String resultado = "";
		stmt = conn.createStatement();
		try {

			ocs = conn.prepareCall("{ ? = call P_REPORTES.obtenerRendimientoPart(?,?,?,?) }");

                        /*
                        System.out.println("idGrupoP: " + idGrupo);
                        System.out.println("idCuentaP: " + idCuenta);
                        System.out.println("cadFechaInicioP: " + cadFechaInicio);
                        System.out.println("cadFechaFinP: " + cadFechaFin);
                         *
                         */
			ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setInt(2, idGrupo);
			ocs.setInt(3, idCuenta);
			ocs.setString(4, cadFechaInicio);
			ocs.setString(5, cadFechaFin);
			ocs.execute();
			resultado = ocs.getString(1);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt,ocs);
		}
		return resultado;
	}

    public Hashtable obtenSaldosParticipanteAFechaPP(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, Vector tipoDeMovimientos) throws NamingException, NumberFormatException, SQLException, RemoteException {
		getConexion();
		Hashtable totales = new Hashtable();
		stmt = conn.createStatement();
		try {

			String tipoMovimientos = "";
			for(int i=0; i< tipoDeMovimientos.size(); i++){
				if(i==(tipoDeMovimientos.size()-1)){
					tipoMovimientos += (String)tipoDeMovimientos.elementAt(i);
				}else{
					tipoMovimientos += (String) tipoDeMovimientos.elementAt(i) + ",";
				}
			}

			ocs = conn.prepareCall("{ ? = call P_REPORTES.obtenSaldosParticipantePP(?,?,?,?,?) }");

			ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setLong(2, fecha);
			ocs.setInt(3, idGrupo);
			ocs.setString(4, plan);
			ocs.setInt(5, tipoUsuario);
			ocs.setString(6, tipoMovimientos);
			ocs.execute();
			String cad = ocs.getString(1);

			String [] archivos = cad.split(",");

            //System.out.println("Longitud: " + archivos.length);

			Vector cuentasActivas	= obtenSaldosParticipantesArchivoReportePP(archivos[0]);
            //System.out.println("cuentasActivas: " + cuentasActivas.size());
			Vector cuentasInactivas	= obtenSaldosParticipantesArchivoReportePP(archivos[2]);
			//System.out.println("cuentasInactivas: " + cuentasInactivas.size());
            ObjSaldosMovimientosPP totalesActivos = obtenTotalesParticipantesArchivoReportePP(archivos[1]);
			ObjSaldosMovimientosPP totalesInactivos = obtenTotalesParticipantesArchivoReportePP(archivos[3]);

			totales.put("cuentasActivas", cuentasActivas);
			totales.put("cuentasInactivas", cuentasInactivas);
			totales.put("totalesActivos", totalesActivos);
			totales.put("totalesInactivos", totalesInactivos);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt,ocs);
		}
		return totales;
	}

    public String obtenTotalesPorPeriodoPLSQL(String cadFechaInicio, String cadFechaFin, String cadPeriodo, int idGrupo, String plan,String patronClasificacion) throws NamingException, NumberFormatException, SQLException, RemoteException{

        getConexion();
	String result ="";

	try{

            /*
            System.out.println("cadFechaInicio: " + cadFechaInicio);
            System.out.println("cadFechaFin: " + cadFechaFin);
            System.out.println("cadPeriodo: " + cadPeriodo);
            System.out.println("idGrupo: " + idGrupo);
            System.out.println("plan: " + plan);
            System.out.println("ENReporte: " + patronClasificacion);

             *
             */
            ocs = conn.prepareCall("{ ? = call P_REPORTES.EDO_CUENTA(?,?,?,?,?,?) }");
            ocs.registerOutParameter(1, Types.VARCHAR);
            ocs.setString(2, cadFechaInicio);
            ocs.setString(3, cadFechaFin);
            ocs.setString(4, cadPeriodo);
            ocs.setInt(5, idGrupo);
            ocs.setString(6, plan);
            ocs.setString(7, patronClasificacion);
		
            ocs.execute();
            result = ocs.getString(1);
	}catch (SQLException e){
            System.out.println("Error en : void obtenTotalesPorPeriodoPLSQL(" + cadFechaInicio + "," + cadFechaFin + "," + cadPeriodo + "," + idGrupo + "," + plan +")");
            throw e;
	}catch (Exception ex){
            ex.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt, ocs);
	}
	return result;
    }

	public String obtenTotalesPorPeriodoPP_PLSQL(String cadFechaInicio, String cadFechaFin, String cadPeriodo, int idGrupo, String plan, Vector tipoDeMovimientos) throws NamingException, NumberFormatException, SQLException, RemoteException
    {
		getConexion();
		String result ="";

		try
        {
			String tipoMovimientos = "";

			for(int i=0; i< tipoDeMovimientos.size(); i++){
				if(i==(tipoDeMovimientos.size()-1)){
					tipoMovimientos += (String)tipoDeMovimientos.elementAt(i);
				}
                else{
					tipoMovimientos += (String) tipoDeMovimientos.elementAt(i) + ",";
				}
			}

			ocs = conn.prepareCall("{ ? = call P_REPORTES.EDO_CUENTA_PENSIONES(?,?,?,?,?,?) }");

			ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setString(2, cadFechaInicio);
			ocs.setString(3, cadFechaFin);
			ocs.setString(4, cadPeriodo);
			ocs.setInt(5, idGrupo);
			ocs.setString(6, plan);
			ocs.setString(7,tipoMovimientos);

			ocs.execute();
			result = ocs.getString(1);
		}
        catch (SQLException e){
			System.out.println("Error en : void obtenTotalesPorPeriodoPP_PLSQL(" + cadFechaInicio + "," + cadFechaFin + "," + cadPeriodo + "," + idGrupo + "," + plan +")");
			throw e;
		}
        catch (Exception ex){
			ex.printStackTrace();
		}
        finally{
			returnConexion(conn, ps, rst, stmt, ocs);
		}
		return result;
	}

	public ObjSaldosMovimientosFA obtenTotalesParticipantesArchivoReporteFA(String nombre) {
			ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;

			try {
				getConexion();
				stmt = conn.createStatement();
				consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				rst = stmt.executeQuery(consultaSQL);

				while (rst.next()) {
					try{
						miClob = rst.getClob(1);
					}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
					java.io.InputStream in = miClob.getAsciiStream();
					isr = new InputStreamReader(in);
					reader = new BufferedReader(isr);
				}

				consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				stmt.execute(consultaSQL);

				if(reader != null){

				String linea = null;
				if ( (linea = reader.readLine()) != null) {
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

					lineaPartida.nextToken();
					lineaPartida.nextToken();
					lineaPartida.nextToken();
					lineaPartida.nextToken();

					//APORTACIONES (5)
					objSaldosMovimientosFA.apoEmpresa	 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.aportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoAportaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//INTERESES (6)
					objSaldosMovimientosFA.intApoEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intAportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoIntereses = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL RECIBIDO (6)
					objSaldosMovimientosFA.intRecibidosPorPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.pagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intRecPorDifLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.premioAlAhorro = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalRecibido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//PRESTAMOS (7) --
					objSaldosMovimientosFA.prestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoCapital = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoIntereses = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrepago = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrestamos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
					objSaldosMovimientosFA.comisionDepositosExtr = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionAdministracion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision2 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision3 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision4 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision5 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionRetiro = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//POLIZA SEGURO DE VIDA (1) --
					objSaldosMovimientosFA.comisionSeguro = Double.parseDouble(lineaPartida.nextToken());

					//RETIROS (5) --
					objSaldosMovimientosFA.retiroEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipante = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipanteVol = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroExtraordinarias = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosFA.movTransito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intMovTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					objSaldosMovimientosFA.liquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        //Porcentaje de intereses
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        
                                        //Incorporación de Retiros de Intereses VERIFICANDO
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpresa = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleado = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntPagoExcedido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXPres = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXLiq = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroPremioAlAhorro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntExtraordinaria = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

				}
				reader.close(); // Cierra archivo
				}
			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return objSaldosMovimientosFA;
	}

	public ObjSaldosMovimientosPP obtenTotalesParticipantesArchivoReportePP(String nombre) {
			ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;

			try {
				getConexion();
				stmt = conn.createStatement();
				consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				rst = stmt.executeQuery(consultaSQL);

				while (rst.next()) {
					try{
						miClob = rst.getClob(1);
					}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
					java.io.InputStream in = miClob.getAsciiStream();
					isr = new InputStreamReader(in);
					reader = new BufferedReader(isr);
				}

				consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				stmt.execute(consultaSQL);

				if(reader != null){

				String linea = null;
				if ( (linea = reader.readLine()) != null) {
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

					lineaPartida.nextToken();
					lineaPartida.nextToken();

					//APORTACIONES (5)
					objSaldosMovimientosPP.apoEmprBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmprAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplCom        = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.apoEmplComExc     = Double.parseDouble(lineaPartida.nextToken());
                                        lineaPartida.nextToken();

					//INTERESES (6)
					objSaldosMovimientosPP.intApoEmprBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmprAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplCom    = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intApoEmplComExc = Double.parseDouble(lineaPartida.nextToken());
                                        lineaPartida.nextToken();

					//LIQUIDACIONES (1)
                                        objSaldosMovimientosPP.liquidacionEmpleado          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.liquidacionCompleta          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionCompletaAcumulada          = Double.parseDouble(lineaPartida.nextToken());

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
                                        objSaldosMovimientosPP.comisionPorLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.comisionPorAdministracion  = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosPP.transito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
                                        objSaldosMovimientosPP.cuentaVirtual = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.fondoContingencia = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intFondoContingencia = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

				}
				reader.close(); // Cierra archivo
				}
			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return objSaldosMovimientosPP;
	}


	public Vector obtenSaldosParticipantesArchivoReporteFA(String nombre) {
			Vector datosArchivo = new Vector();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;

			try {

				getConexion();
				stmt = conn.createStatement();
				consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				rst = stmt.executeQuery(consultaSQL);

				while (rst.next()) {
					try{
						miClob = rst.getClob(1);
					}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
					java.io.InputStream in = miClob.getAsciiStream();
					isr = new InputStreamReader(in);
					reader = new BufferedReader(isr);
				}

				consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				stmt.execute(consultaSQL);

				if(reader != null){

				String linea = null;
				while ( (linea = reader.readLine()) != null) {
					ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

					objSaldosMovimientosFA.identificadorReporte = lineaPartida.nextToken();
					objSaldosMovimientosFA.estatus = Integer.parseInt(lineaPartida.nextToken());
					objSaldosMovimientosFA.nombre = lineaPartida.nextToken();
					objSaldosMovimientosFA.fechaLiqidacion = Long.parseLong(lineaPartida.nextToken());

					//APORTACIONES (5)
					objSaldosMovimientosFA.apoEmpresa	 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.aportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoAportaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//INTERESES (6)
					objSaldosMovimientosFA.intApoEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intAportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoIntereses = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL RECIBIDO (6)
					objSaldosMovimientosFA.intRecibidosPorPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.pagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intRecPorDifLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.premioAlAhorro = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalRecibido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//PRESTAMOS (7) --
					objSaldosMovimientosFA.prestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoCapital = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoIntereses = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrepago = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrestamos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
					objSaldosMovimientosFA.comisionDepositosExtr = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionAdministracion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision2 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision3 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision4 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision5 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionRetiro = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//POLIZA SEGURO DE VIDA (1) --
					objSaldosMovimientosFA.comisionSeguro = Double.parseDouble(lineaPartida.nextToken());

					//RETIROS (5) --
					objSaldosMovimientosFA.retiroEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipante = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipanteVol = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroExtraordinarias = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosFA.movTransito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intMovTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					objSaldosMovimientosFA.liquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        objSaldosMovimientosFA.porcentajeInt = Double.parseDouble(lineaPartida.nextToken());
                                        
                                        //Incorporación de Retiros de Intereses VERIFICANDO
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpresa = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleado = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntPagoExcedido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXPres = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXLiq = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroPremioAlAhorro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntExtraordinaria = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//Datos de clasificacion
					objSaldosMovimientosFA.region = lineaPartida.nextToken();
					objSaldosMovimientosFA.sucursal = lineaPartida.nextToken();
					objSaldosMovimientosFA.nomina = lineaPartida.nextToken();
					objSaldosMovimientosFA.contrato = lineaPartida.nextToken();
					objSaldosMovimientosFA.tipoParticipante = lineaPartida.nextToken();
					objSaldosMovimientosFA.puesto = lineaPartida.nextToken();

                    if(lineaPartida.hasMoreElements()){
                        objSaldosMovimientosFA.idParticipante = lineaPartida.nextToken();
                    }

                    if(lineaPartida.hasMoreElements()){
                        objSaldosMovimientosFA.clabe = lineaPartida.nextToken();
                    }

                   if(lineaPartida.hasMoreElements()){
                        objSaldosMovimientosFA.banco = lineaPartida.nextToken();
                    }
                    
                    
					datosArchivo.addElement(objSaldosMovimientosFA);
				}
			reader.close(); // Cierra archivo
}


			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return datosArchivo;
	}

	public Vector obtenSaldosParticipantesArchivoReportePP(String nombre) {
			Vector datosArchivo = new Vector();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;

			try {

				getConexion();
				stmt = conn.createStatement();
				consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				rst = stmt.executeQuery(consultaSQL);

				while (rst.next()) {
					try{
						miClob = rst.getClob(1);
					}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
					java.io.InputStream in = miClob.getAsciiStream();
					isr = new InputStreamReader(in);
					reader = new BufferedReader(isr);
				}

				consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
				stmt.execute(consultaSQL);

				if(reader != null){

				String linea = null;
				while ( (linea = reader.readLine()) != null) {
					ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

					objSaldosMovimientosPP.identificadorReporte = lineaPartida.nextToken();
					objSaldosMovimientosPP.nombre = lineaPartida.nextToken();

					//APORTACIONES (5)
					objSaldosMovimientosPP.apoEmprBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmprAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplCom        = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.apoEmplComExc     = Double.parseDouble(lineaPartida.nextToken());
                                        lineaPartida.nextToken();

					//INTERESES (6)
					objSaldosMovimientosPP.intApoEmprBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmprAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplCom    = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intApoEmplComExc = Double.parseDouble(lineaPartida.nextToken());
                                        lineaPartida.nextToken();

					//LIQUIDACIONES (1)
                                        objSaldosMovimientosPP.liquidacionEmpleado          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.liquidacionCompleta          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionCompletaAcumulada          = Double.parseDouble(lineaPartida.nextToken());

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
                                        objSaldosMovimientosPP.comisionPorLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.comisionPorAdministracion  = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosPP.transito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
                                        objSaldosMovimientosPP.cuentaVirtual = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.fondoContingencia = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intFondoContingencia = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        objSaldosMovimientosPP.fechaLiqidacion = Long.parseLong(lineaPartida.nextToken());
					datosArchivo.addElement(objSaldosMovimientosPP);
				}
			reader.close(); // Cierra archivo
}


			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return datosArchivo;
	}


        /*
         ESTO ES POR MESES ESTADO DE CUENTA MONEX
         */
	public Vector obtenElementosArchivoReporteFA(String nombre) {
			Vector datosArchivo = new Vector();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;
			try {
				getConexion();
							stmt = conn.createStatement();
							consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
							rst = stmt.executeQuery(consultaSQL);

							while (rst.next()) {
								try{
									miClob = rst.getClob(1);
								}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
								java.io.InputStream in = miClob.getAsciiStream();
								isr = new InputStreamReader(in);
								reader = new BufferedReader(isr);
							}

							consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
							stmt.execute(consultaSQL);

				String linea = "";
				while ( (linea = reader.readLine()) != null) {
					ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
					//APORTACIONES (5)
					objSaldosMovimientosFA.apoEmpresa	 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.aportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoAportaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//INTERESES (6)
					objSaldosMovimientosFA.intApoEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intAportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoIntereses = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoInteresesTP = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL RECIBIDO (6)
					objSaldosMovimientosFA.intRecibidosPorPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.pagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intRecPorDifLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.premioAlAhorro = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalRecibido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//AHORRO DE LIQUIDACIONES (1)
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.liquidacion = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//AHORRO DE LIQUIDACIONES ACUMULADO (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.ahorroDeLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//PRESTAMOS (7) --
					objSaldosMovimientosFA.prestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoCapital = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoIntereses = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrepago = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrestamos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
					objSaldosMovimientosFA.comisionDepositosExtr = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionAdministracion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision2 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision3 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision4 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision5 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionRetiro = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//POLIZA SEGURO DE VIDA (1) --
					objSaldosMovimientosFA.comisionSeguro = Double.parseDouble(lineaPartida.nextToken());

					//RETIROS (5) --
					objSaldosMovimientosFA.retiroEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipante = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipanteVol = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroExtraordinarias = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//RECUPERACION DE PRESTAMOS POR LIQUIDACIONES (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.recuperacionDePrestamosPorLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.recuperacionDeRetirosPorLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosFA.movTransito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intMovTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.recuperacionDeComisionPorAdministracion = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.recuperacionDeComisionDeRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);


                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.porcentajeInt = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        //Incorporación de Retiros de Intereses VERIFICANDO
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpresa = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleado = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntPagoExcedido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXPres = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXLiq = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroPremioAlAhorro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntExtraordinaria = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					datosArchivo.addElement(objSaldosMovimientosFA);
				}
				reader.close(); // Cierra archivo

			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return datosArchivo;
	}


        ////////////////////////////////////////////////////////////////////////
        	public Hashtable obtenElementosArchivoReporteFA(String nombre, Vector periodos) {
			Hashtable datosArchivo = new Hashtable();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;
                        int i = 0;

			try {
				getConexion();
							stmt = conn.createStatement();
							consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
							rst = stmt.executeQuery(consultaSQL);

							while (rst.next()) {
								try{
									miClob = rst.getClob(1);
								}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
								java.io.InputStream in = miClob.getAsciiStream();
								isr = new InputStreamReader(in);
								reader = new BufferedReader(isr);
							}

							consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
							stmt.execute(consultaSQL);

				String linea = "";
				while ( (linea = reader.readLine()) != null) {

                                        ObjPeriodo objPeriodo = new ObjPeriodo();
                                        objPeriodo = (ObjPeriodo)periodos.elementAt(i);


					ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
					//APORTACIONES (5)
					objSaldosMovimientosFA.apoEmpresa	 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.aportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoAportaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//INTERESES (6)
					objSaldosMovimientosFA.intApoEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intAportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoIntereses = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoInteresesTP = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL RECIBIDO (6)
					objSaldosMovimientosFA.intRecibidosPorPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.pagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intRecPorDifLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.premioAlAhorro = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalRecibido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//AHORRO DE LIQUIDACIONES (1)
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.liquidacion = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//AHORRO DE LIQUIDACIONES ACUMULADO (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.ahorroDeLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//PRESTAMOS (7) --
					objSaldosMovimientosFA.prestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoCapital = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoIntereses = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrepago = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrestamos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
					objSaldosMovimientosFA.comisionDepositosExtr = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionAdministracion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision2 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision3 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision4 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision5 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionRetiro = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//POLIZA SEGURO DE VIDA (1) --
					objSaldosMovimientosFA.comisionSeguro = Double.parseDouble(lineaPartida.nextToken());

					//RETIROS (5) --
					objSaldosMovimientosFA.retiroEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipante = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipanteVol = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroExtraordinarias = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//RECUPERACION DE PRESTAMOS POR LIQUIDACIONES (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.recuperacionDePrestamosPorLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.recuperacionDeRetirosPorLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosFA.movTransito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intMovTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.porcentajeInt = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.recuperacionDeComisionPorAdministracion = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.recuperacionDeComisionDeRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					datosArchivo.put( objPeriodo.getPeriodo(), objSaldosMovimientosFA);
                                        i++;
				}
				reader.close(); // Cierra archivo

			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return datosArchivo;
	}



    /*TODO En revision*/
	public Vector obtenElementosArchivoReportePP(String nombre) {
			Vector datosArchivo = new Vector();
			java.sql.Clob miClob = null;
			InputStreamReader isr = null;
			BufferedReader reader = null;
			double saldo = 0.0;

			try {
				getConexion();
							stmt = conn.createStatement();
							consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
							rst = stmt.executeQuery(consultaSQL);

							while (rst.next()) {
								try{
									miClob = rst.getClob(1);
								}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
								java.io.InputStream in = miClob.getAsciiStream();
								isr = new InputStreamReader(in);
								reader = new BufferedReader(isr);
							}

							consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
							stmt.execute(consultaSQL);

				String linea = "";
				while ( (linea = reader.readLine()) != null) {
					ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");

					//APORTACIONES (5)
					objSaldosMovimientosPP.apoEmprBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmprAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplCom        = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.apoEmplComExc     = Double.parseDouble(lineaPartida.nextToken());
                                        lineaPartida.nextToken();

					//INTERESES (6)
					objSaldosMovimientosPP.intApoEmprBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmprAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplCom    = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intApoEmplComExc = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//LIQUIDACIONES (1)
                                        objSaldosMovimientosPP.liquidacionEmpleado          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.liquidacionCompleta          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionCompletaAcumulada          = Double.parseDouble(lineaPartida.nextToken());

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
                                        objSaldosMovimientosPP.comisionPorLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.comisionPorAdministracion  = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosPP.transito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
                                        objSaldosMovimientosPP.cuentaVirtual = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.fondoContingencia = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intFondoContingencia = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        objSaldosMovimientosPP.ahorroDeLiquidaciones = Double.parseDouble(lineaPartida.nextToken());
					datosArchivo.addElement(objSaldosMovimientosPP);
				}
				reader.close(); // Cierra archivo

			} catch (Exception e) {
				e.printStackTrace();
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return datosArchivo;
	}


	public ObjSaldosMovimientosFA obtenTotalesArchivoReporteFA(String nombre) throws RemoteException, NamingException, SQLException {
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
		java.sql.Clob miClob = null;
		InputStreamReader isr = null;
		BufferedReader reader = null;
		double saldo = 0.0;

		try {
			getConexion();
			stmt = conn.createStatement();
			consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
			rst = stmt.executeQuery(consultaSQL);

			while (rst.next()) {
				try{
					miClob = rst.getClob(1);
				}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
				java.io.InputStream in = miClob.getAsciiStream();
				isr = new InputStreamReader(in);
				reader = new BufferedReader(isr);
			}

			consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
			stmt.execute(consultaSQL);

			if(reader != null)
			{
				String linea= reader.readLine();

				while ((linea = reader.readLine())!=null) {
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
					//APORTACIONES (5)
					objSaldosMovimientosFA.apoEmpresa	 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.apoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.aportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoAportaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//INTERESES (6)
					objSaldosMovimientosFA.intApoEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoEmpleado = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intApoVoluntaria = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intAportacionExtraordinaria = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoIntereses = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoInteresesTP = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL RECIBIDO (6)
					objSaldosMovimientosFA.intRecibidosPorPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.pagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intRecPorDifLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.premioAlAhorro = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalRecibido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//AHORRO DE LIQUIDACIONES (1)
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.liquidacion = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//AHORRO DE LIQUIDACIONES ACUMULADO (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.ahorroDeLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//PRESTAMOS (7) --
					objSaldosMovimientosFA.prestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intPrestamo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoCapital = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.prepagoIntereses = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrepago = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoPrestamos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
					objSaldosMovimientosFA.comisionDepositosExtr = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionAdministracion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision2 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision3 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision4 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comision5 = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.comisionRetiro = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//POLIZA SEGURO DE VIDA (1) --
					objSaldosMovimientosFA.comisionSeguro = Double.parseDouble(lineaPartida.nextToken());

					//RETIROS (5) --
					objSaldosMovimientosFA.retiroEmpresa = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipante = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroParticipanteVol = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroPagoExcedido = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.retiroExtraordinarias = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//RECUPERACION DE PRESTAMOS POR LIQUIDACIONES (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.recuperacionDePrestamosPorLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.recuperacionDeRetirosPorLiquidaciones = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosFA.movTransito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.intMovTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosFA.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.recuperacionDeComisionPorAdministracion = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                       
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.recuperacionDeComisionDeRetiro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.porcentajeInt = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        //Incorporación de Retiros de Intereses VERIFICANDO
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpresa = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleado = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntPagoExcedido = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXPres = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntRecXLiq = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroPremioAlAhorro = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
                                        
                                        saldo = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosFA.retiroIntExtraordinaria = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);
				}
			}reader.close();

		} catch (Exception e) {
			e.printStackTrace();
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return objSaldosMovimientosFA;
	}


	public ObjSaldosMovimientosPP obtenTotalesArchivoReportePP(String nombre) throws RemoteException, NamingException, SQLException {
		ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
		java.sql.Clob miClob = null;
		InputStreamReader isr = null;
		BufferedReader reader = null;
		double saldo = 0.0;

		try {
			getConexion();
			stmt = conn.createStatement();
			consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
			rst = stmt.executeQuery(consultaSQL);

			while (rst.next()) {
				try{
					miClob = rst.getClob(1);
				}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}
				java.io.InputStream in = miClob.getAsciiStream();
				isr = new InputStreamReader(in);
				reader = new BufferedReader(isr);
			}

			if(reader != null)
			{
				String linea= reader.readLine();

				while ((linea = reader.readLine())!=null) {
					StringTokenizer lineaPartida = new StringTokenizer(linea, ",");
					//APORTACIONES (5)
					objSaldosMovimientosPP.apoEmprBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmprAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplBas        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplAdi        = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.apoEmplCom        = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.apoEmplComExc     = Double.parseDouble(lineaPartida.nextToken());
                                        lineaPartida.nextToken();
					//INTERESES (6)
					objSaldosMovimientosPP.intApoEmprBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmprAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplBas    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplAdi    = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intApoEmplCom    = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intApoEmplComExc = Double.parseDouble(   lineaPartida.nextToken());
                                        lineaPartida.nextToken();

					//LIQUIDACIONES (1)
                                        objSaldosMovimientosPP.liquidacionEmpleado          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaBasica          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intliquidacionEmpresaAdicional          = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.liquidacionCompleta          = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.liquidacionCompletaAcumulada          = Double.parseDouble(lineaPartida.nextToken());

					//TOTAL INGRESOS (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoTotalDelFondo = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//COMISIONES (3) --
                                        objSaldosMovimientosPP.comisionPorLiquidacion = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.comisionPorAdministracion  = Double.parseDouble(lineaPartida.nextToken());
					lineaPartida.nextToken();

					//MOVIMIENTOS EN TRANSITO (2) --
					objSaldosMovimientosPP.transito = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.intTransito = Double.parseDouble(lineaPartida.nextToken());

					//SALDO EGRESOS (1) --
                                        objSaldosMovimientosPP.cuentaVirtual = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.fondoContingencia = Double.parseDouble(lineaPartida.nextToken());
                                        objSaldosMovimientosPP.intFondoContingencia = Double.parseDouble(lineaPartida.nextToken());
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoEgresos = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

					//SALDO A LIQUIDAR (1) --
					saldo = Double.parseDouble(lineaPartida.nextToken());
					objSaldosMovimientosPP.saldoALiquidar = ((saldo < 0.0000000 & saldo > -0.1)?0.0:saldo);

				}
			}reader.close();

		} catch (Exception e) {
			e.printStackTrace();
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return objSaldosMovimientosPP;
	}


	/* Metodo agregado por Jorge Luisel dia 12 de Mayo del 2008
	 */
/**
	 * Metodo que devuelve los datos de todas las cuentas y los participantes
	 * de un grupo dado
	 * */
	public Vector [] traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro(int idGrupo, String plan,ArrayList arrayIds) throws SQLException, NamingException {

		Vector administradores [];
		try {
			administradores = ( new sis.mbd.MbdParticipantes()).traerTodosLosParticipantesYcuentasDeUnGrupoFiltro(idGrupo,plan,arrayIds);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupoFiltro(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	/* Metodo agregado por Carlos Olaguibert el dia 7 de Mayo del 2008
	 */
/**
	 * Metodo que devuelve los datos de todas las cuentas y los participantes
	 * de un grupo dado
	 * */
	public Vector [] traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion(int idGrupo, String plan) throws SQLException, NamingException {

		Vector administradores [];
		try {
			administradores = ( new sis.mbd.MbdParticipantes()).traerTodosLosParticipantesYcuentasDeUnGrupo(idGrupo,plan);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
        
	public Vector [] traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden(int idGrupo, String plan,String orden) throws SQLException, NamingException {

		Vector administradores [];
		try {
			administradores = ( new sis.mbd.MbdParticipantes()).traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(idGrupo,plan,orden);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	/* Metodo agregado por Carlos Olaguibert el dia 7 de Mayo del 2008
	 */
	/**
		 * Metodo que devuelve los datos de todas las cuentas y los participantes
		 * de un grupo dado por gaginas
	 * */
	public Vector [] traerSeccionParticipantesYCuentasDeUnGrupo(int idGrupo, String plan, int pagInicio, int pagFinal, String patronDeClasificacion) throws SQLException, NamingException {

		Vector administradores [] ;

		try {
			administradores = (new sis.mbd.MbdParticipantes()).traerSeccionParticipantesYcuentasDeUnGrupo(idGrupo,plan,pagInicio,pagFinal,patronDeClasificacion);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYCuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
        
	public Vector [] traerSeccionParticipantesYCuentasDeUnGrupo_Orden(int idGrupo, String plan, int pagInicio, int pagFinal, String patronDeClasificacion, String orden) throws SQLException, NamingException {

		Vector administradores [] ;

		try {
			administradores = (new sis.mbd.MbdParticipantes()).traerSeccionParticipantesYcuentasDeUnGrupo_Orden(idGrupo,plan,pagInicio,pagFinal,patronDeClasificacion,orden);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo_Orden(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
	/* Metodo agregado por Carlos Olaguibert el dia 7 de Mayo del 2008
	 */
	/**
		 * Metodo que devuelve los datos de todas las cuentas y los participantes
		 * de un grupo dado por gaginas
	 * */
	public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds) throws SQLException, NamingException {

		Vector administradores [] ;

		try {
			administradores = (new sis.mbd.MbdParticipantes()).traerSeccionParticipantesYcuentasDeUnGrupoFiltro(idGrupo,plan,pagInicio,pagFinal,arrayIds);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
        
	public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String orden) throws SQLException, NamingException {

		Vector administradores [] ;

		try {
			administradores = (new sis.mbd.MbdParticipantes()).traerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden(idGrupo,plan,pagInicio,pagFinal,arrayIds,orden);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

        public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltroN(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consulta) throws SQLException, NamingException, RemoteException {

		Vector administradores [] ;

		try {
			administradores = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerSeccionParticipantesYcuentasDeUnGrupoFiltroN(idGrupo,plan,pagInicio,pagFinal,arrayIds,consulta);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
        
        public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consulta,String orden) throws SQLException, NamingException, RemoteException {

		Vector administradores [] ;

		try {
			administradores = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden(idGrupo,plan,pagInicio,pagFinal,arrayIds,consulta,orden);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
    /* Metodo agregado por Carlos Olaguibert el dia 18 de Mayo del 2009
	 */
	/**
		 *
	 * */
    public Hashtable obtenDatosReporteAcumulados(int idGrupo, String patronDeClasificacion) throws NamingException,SQLException{
            Hashtable reporte = new Hashtable();
        try{
            getConexion();
            stmt = conn.createStatement();
            ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
            ObjSaldosMovimientosFA ofaTmp = new ObjSaldosMovimientosFA();
            String archivo = "";
            int idparticipante = 0;
                        
            String consultaConClasificacion = "";
            
            if(null != patronDeClasificacion){
                consultaConClasificacion = " and p.passwordOriginal LIKE '" + patronDeClasificacion + "%' ";
            }
            
            Hashtable parametros   = new MbdParametros().obtenerParametrosDeGrupo(idGrupo);
            consultaSQL = "select k.archivo, k.fecha from( " +
                                " select distinct m.fecha from participantes p, cuentas c, movimientos m " +
                                        " where p.idgrupo = "+idGrupo +" "+
                                        " and p.idparticipante = c.idparticipante " + consultaConClasificacion +
                                        " and c.idcuenta = m.idcuenta " +
                                        " and p.estadoderegistro = 1 " +
                                        " and c.estadoderegistro = 1 " +
                                        " and m.estadoderegistro = 1) f,(  " +
                                " select distinct ba.nombrearchivo archivo, bd.horainiciocliente  fecha " +
                                    " from bitacora b, bitacoradescripcion bd, bitacoraarchivos ba " +
                                    " where b.tipomovimiento = 5 " +
                                        " and bd.idbitacora = b.idbitacora " +
                                        " and b.idgrupo = "+idGrupo +" "+
                                        " and ba.idbitacora = b.idbitacora) k " +
                          " where k.fecha = f.fecha " +
                          "order by k.fecha desc";
            rst = stmt.executeQuery(consultaSQL);
            Vector [] segmentos = new Vector[]{new Vector(),new Vector(),new Vector()};
            long fechaInicio = 9999999999999L, fechaFin;
            while(rst.next())
            {
                fechaFin = fechaInicio;
                fechaInicio = rst.getLong("fecha");
                archivo = rst.getString("archivo");
                segmentos[0].add(""+fechaInicio);
                segmentos[1].add(""+fechaFin);
                segmentos[2].add(""+archivo);
            }
            for (int i = 0; i<segmentos[0].size() ;i++){
                consultaSQL = "select p.idparticipante idparticipante, p.claveparticipante clave, p.nombreparticipante nombre, nvl(cp.descripcion,'N/A') ubicacion, m.tipo tipo, m.fecha fecha, m.monto monto " +
                              " from participantes p, cuentas c, movimientos m, (select * from clasificacionparticipante where tipo = 1 and estadoderegistro = 1) cp " +
                              " where p.idgrupo = "+idGrupo+
                                    " and c.idparticipante = p.idparticipante " +
                                    " and c.idcuenta = m.idcuenta " +
                                    " and cp.idparticipante(+) = p.idparticipante  " + consultaConClasificacion +
                                    " and p.estadoderegistro = 1 " +
                                    " and c.estadoderegistro = 1 " +
                                    " and m.estadoderegistro = 1 "+
                                    " and m.fecha >= "+segmentos[0].elementAt(i) +" "+
                                    " and m.fecha < "+ segmentos[1].elementAt(i)+" "+
                                "order by p.idparticipante, m.fecha, m.tipo";
                rst = stmt.executeQuery(consultaSQL);
                while(rst.next()){
                    ofa = new ObjSaldosMovimientosFA();
                    switch(rst.getInt("tipo"))
                        {
                                case 1001:
                                    ofa.apoEmpresa = rst.getDouble("monto");
                                    break;
                                case 1002:
                                    ofa.apoEmpleado = rst.getDouble("monto");
                                    break;
                                case 1003:
                                    ofa.apoVoluntaria = rst.getDouble("monto");
                                    break;
                                case 1004:
                                    if (((String) (parametros.get("25"))).equals("Si"))
                                        ofa.intApoEmpresa = rst.getDouble("monto");
                                    else
                                        ofa.intApoEmpresa = 0;
                                    break;
                                case 1005:
                                    if (((String) (parametros.get("25"))).equals("Si"))
                                        ofa.intApoEmpleado = rst.getDouble("monto");
                                    else
                                        ofa.intApoEmpleado = 0;
                                    break;
                                case 1006:
                                    if (((String) (parametros.get("25"))).equals("Si"))
                                        ofa.intApoVoluntaria = rst.getDouble("monto");
                                    else
                                        ofa.intApoVoluntaria = 0;
                                    break;
                                case 1007:
                                    ofa.prestamo = rst.getDouble("monto");
                                    break;
                                case 1008:
                                    ofa.intPrestamo = rst.getDouble("monto");
                                    break;
                                case 1009:
                                    ofa.comision = rst.getDouble("monto");
                                    break;
                                case 1011:
                                    ofa.movTransito = rst.getDouble("monto");
                                    break;
                                case 1012:
                                    if (((String) (parametros.get("25"))).equals("Si"))
                                        ofa.intMovTransito = rst.getDouble("monto");
                                    else
                                        ofa.intMovTransito = 0;
                                    break;
                                case 1014:
                                    ofa.liquidacion	= rst.getDouble("monto");
                                    break;
                                case 1016:
                                    ofa.retiroEmpresa = rst.getDouble("monto");
                                    break;
                                case 1017:
                                    ofa.retiroParticipante = rst.getDouble("monto");
                                    break;
                                case 1018:
                                    ofa.prepagoCapital = rst.getDouble("monto");
                                    break;
                                case 1019:
                                    ofa.prepagoIntereses = rst.getDouble("monto");
                                    break;
                                case 1020:
                                    ofa.pagoExcedido = rst.getDouble("monto");
                                    break;
                                case 1021:
                                    if (((String) (parametros.get("25"))).equals("Si"))
                                        ofa.intPagoExcedido = rst.getDouble("monto");
                                    else
                                        ofa.intPagoExcedido = 0;
                                    break;
                                case 1022:
                                    if (((String) (parametros.get("25"))).equals("Si"))
                                        ofa.intRecibidosPorPrestamo = rst.getDouble("monto");
                                    else
                                        ofa.intRecibidosPorPrestamo = 0;
                                    break;
                                case 1023:
                                    ofa.retiroParticipanteVol = rst.getDouble("monto");
                                    break;
                                case 1024:
                                    ofa.retiroPagoExcedido = rst.getDouble("monto");
                                    break;
                                case 1025:
                                    ofa.premioAlAhorro = rst.getDouble("monto");
                                    break;
                                case 1026:
                                   ofa.aportacionExtraordinaria = rst.getDouble("monto");
                                    break;
                                case 1027:
                                    ofa.intAportacionExtraordinaria = rst.getDouble("monto");
                                    break;
                                case 1028:
                                    ofa.intRecPorDifLiquidacion = rst.getDouble("monto");
                                    break;
                                case 1029:
                                    ofa.retiroExtraordinarias = rst.getDouble("monto");
                                    break;
                                case 1030:
                                    ofa.comisionDepositosExtr = rst.getDouble("monto");
                                    break;
                                case 1031:
                                    ofa.comisionSeguro = rst.getDouble("monto");
                                    break;
                                case 1032:
                                    ofa.comisionAdministracion = rst.getDouble("monto");
                                    break;
                                case 1043:
                                    ofa.comision2 = rst.getDouble("monto");
                                    break;
                                case 1044:
                                    ofa.comision3 = rst.getDouble("monto");
                                    break;
                                case 1045:
                                    ofa.comision4 = rst.getDouble("monto");
                                    break;
                                case 1046:
                                    ofa.comision5 = rst.getDouble("monto");
                                    break;
                                case 1033:
                                    ofa.comisionLiquidacion = rst.getDouble("monto");
                                    break;
                                case 1034:
                                    ofa.comisionRetiro = rst.getDouble("monto");
                                    break;
                        }
                    idparticipante = rst.getInt("idparticipante");
                    if(reporte.containsKey(""+idparticipante)){
                        Vector tmp [] = ((Vector[])reporte.get(""+idparticipante));
                        int k = -1;
                        for(k = tmp[4].size()-1;k>=0;k--)
                            if(tmp[4].elementAt(k).equals(segmentos[2].elementAt(i)))
                                break;
                        if(k>=0){
                            ofaTmp = (ObjSaldosMovimientosFA)tmp[3].elementAt(k);
                            ofaTmp.ahorroDeLiquidaciones += ofa.ahorroDeLiquidaciones;
                            ofaTmp.apoEmpleado += ofa.apoEmpleado;
                            ofaTmp.apoEmpresa += ofa.apoEmpresa;
                            ofaTmp.apoVoluntaria += ofa.apoVoluntaria;
                            ofaTmp.aportacionExtraordinaria += ofa.aportacionExtraordinaria;
                            ofaTmp.comision += ofa.comision;
                            ofaTmp.comisionAdministracion += ofa.comisionAdministracion;
                            ofaTmp.comision2 += ofa.comision2;
                            ofaTmp.comision3 += ofa.comision3;
                            ofaTmp.comision4 += ofa.comision4;
                            ofaTmp.comision5 += ofa.comision5;
                            ofaTmp.comisionDepositosExtr += ofa.comisionDepositosExtr;
                            ofaTmp.comisionLiquidacion += ofa.comisionLiquidacion;
                            ofaTmp.comisionRetiro += ofa.comisionRetiro;
                            ofaTmp.comisionSeguro += ofa.comisionSeguro;
                            ofaTmp.intApoEmpleado += ofa.intApoEmpleado;
                            ofaTmp.intApoEmpresa += ofa.intApoEmpresa;
                            ofaTmp.intApoVoluntaria += ofa.intApoVoluntaria;
                            ofaTmp.intAportacionExtraordinaria += ofa.intAportacionExtraordinaria;
                            ofaTmp.intMovTransito += ofa.intMovTransito;
                            ofaTmp.intPagoExcedido += ofa.intPagoExcedido;
                            ofaTmp.intPrestamo += ofa.intPrestamo;
                            ofaTmp.intRecPorDifLiquidacion += ofa.intRecPorDifLiquidacion;
                            ofaTmp.intRecibidosPorPrestamo += ofa.intRecibidosPorPrestamo;
                            ofaTmp.liquidacion += ofa.liquidacion;
                            ofaTmp.movTransito += ofa.movTransito;
                            ofaTmp.pagoExcedido += ofa.pagoExcedido;
                            ofaTmp.premioAlAhorro += ofa.premioAlAhorro;
                            ofaTmp.prepagoCapital += ofa.prepagoCapital;
                            ofaTmp.prepagoIntereses += ofa.prepagoIntereses;
                            ofaTmp.prestamo += ofa.prestamo;
                            ofaTmp.recuperacionDePrestamosPorLiquidaciones += ofa.recuperacionDePrestamosPorLiquidaciones;
                        } else{
                            tmp[0].add(rst.getString("clave"));
                            tmp[1].add(rst.getString("nombre"));
                            tmp[2].add(rst.getString("ubicacion"));
                            tmp[3].add(ofa);
                            tmp[4].add(segmentos[2].elementAt(i));
                        }
                    }else{
                        Vector []tmp = new Vector[]{ new Vector(),
                                                     new Vector(),
                                                     new Vector(),
                                                     new Vector(),
                                                     new Vector()};
                        tmp[0].add(rst.getString("clave"));
                        tmp[1].add(rst.getString("nombre"));
                        tmp[2].add(rst.getString("ubicacion"));
                        tmp[3].add(ofa);
                        tmp[4].add(segmentos[2].elementAt(i));
                        reporte.put(""+idparticipante, tmp);
                    }
                }
            }
        }catch(NamingException e){
            e.printStackTrace();
            e.appendRemainingComponent("Error al obtener la conexion en obtenDatosReporteAcumulados");
            throw e;
        }catch (SQLException e){
            e.printStackTrace();
        }finally{
            if(rst!=null)
            returnConexion(conn, ps, rst, stmt);
        }
        return reporte;
    }

	public Hashtable obtenSaldosParticipanteActivosAFecha(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, Vector tipoDeMovimientos, String filtroNombre, String filtroClabe, String orden, String idsParticipantes) throws NamingException, NumberFormatException, SQLException, RemoteException {
		getConexion();
		Hashtable totales = new Hashtable();
		stmt = conn.createStatement(); 
		try {

			String tipoMovimientos = "";
			for(int i=0; i< tipoDeMovimientos.size(); i++){
				if(i==(tipoDeMovimientos.size()-1)){
					tipoMovimientos += (String)tipoDeMovimientos.elementAt(i);
				}else{
					tipoMovimientos += (String) tipoDeMovimientos.elementAt(i) + ",";
				}
			}
                        
                        //System.out.println("fecha : " + fecha);
                        //System.out.println("idGrupo : " + idGrupo);
                        //System.out.println("plan : " + plan);
                        //System.out.println("tipoUsuario : " + tipoUsuario);
                        //System.out.println("tipoMovimientos : " + tipoMovimientos);
                        //System.out.println("filtroNombre : " + filtroNombre);
                        //System.out.println("filtroClabe : " + filtroClabe);
                        //System.out.println("orden : " + orden);
                        

//                        StringBuffer resultado = new StringBuffer();
//                        String idsFinal = "";
//
//                        if(!idsParticipantes.equals("0")){
//                            for (StringTokenizer stringtokenizer = new StringTokenizer(idsParticipantes, ",");stringtokenizer.hasMoreTokens(); ) {
//                                String sTemp = stringtokenizer.nextToken();
//                                resultado.append("'");
//                                resultado.append(sTemp);
//                                resultado.append("',");
//                            }
//                            idsFinal = resultado.toString().substring(0,resultado.toString().length()-1);
//                        }else{
//                            idsFinal = "0";
//                        }
                        //System.out.println("idsFinal : " + idsFinal);

			ocs = conn.prepareCall("{ ? = call P_REPORTES.obtenSaldosParticipanteSinCls(?,?,?,?,?,?,?,?,?) }");

			ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setLong(2, fecha);
			ocs.setInt(3, idGrupo);
			ocs.setString(4, plan);
			ocs.setInt(5, tipoUsuario);
			ocs.setString(6, tipoMovimientos);
                        ocs.setString(7, filtroNombre);
                        ocs.setString(8, filtroClabe);
                        ocs.setString(9, orden);
                        ocs.setString(10, idsParticipantes);
			ocs.execute();
			String cad = ocs.getString(1);
			String [] archivos = cad.split(",");

			Vector cuentasActivas	= obtenSaldosParticipantesArchivoReporteFA(archivos[0]);
			ObjSaldosMovimientosFA totalesActivos = obtenTotalesParticipantesArchivoReporteFA(archivos[1]);

                        totales.put("cuentasActivas", cuentasActivas);
			totales.put("totalesActivos", totalesActivos);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt,ocs);
		}
		return totales;
	}

	public Hashtable obtenSaldosParticipanteActivosDisp(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, Vector tipoDeMovimientos, String filtroNombre, String filtroClabe, String orden, String idsParticipantes) throws NamingException, NumberFormatException, SQLException, RemoteException {
		getConexion();
		Hashtable totales = new Hashtable();
		stmt = conn.createStatement();
		try {

			String tipoMovimientos = "";
			for(int i=0; i< tipoDeMovimientos.size(); i++){
				if(i==(tipoDeMovimientos.size()-1)){
					tipoMovimientos += (String)tipoDeMovimientos.elementAt(i);
				}else{
					tipoMovimientos += (String) tipoDeMovimientos.elementAt(i) + ",";
				}
			}
                        /*
                        System.out.println("fecha : " + fecha);
                        System.out.println("idGrupo : " + idGrupo);
                        System.out.println("plan : " + plan);
                        System.out.println("tipoUsuario : " + tipoUsuario);
                        System.out.println("tipoMovimientos : " + tipoMovimientos);
                        System.out.println("filtroNombre : " + filtroNombre);
                        System.out.println("filtroClabe : " + filtroClabe);
                        System.out.println("orden : " + orden);
                        */

                        StringBuffer resultado = new StringBuffer();
                        String idsFinal = "";

                        if(!idsParticipantes.equals("0")){
                            for (StringTokenizer stringtokenizer = new StringTokenizer(idsParticipantes, ",");stringtokenizer.hasMoreTokens(); ) {
                                String sTemp = stringtokenizer.nextToken();
                                resultado.append("'");
                                resultado.append(sTemp);
                                resultado.append("',");
                            }
                            idsFinal = resultado.toString().substring(0,resultado.toString().length()-1);
                        }else{
                            idsFinal = "0";
                        }
                        //System.out.println("idsFinal : " + idsFinal);

			ocs = conn.prepareCall("{ ? = call P_REPORTES.obtenSaldosParticipanteDisp(?,?,?,?,?,?,?,?,?) }");

			ocs.registerOutParameter(1, Types.VARCHAR);
			ocs.setLong(2, fecha);
			ocs.setInt(3, idGrupo);
			ocs.setString(4, plan);
			ocs.setInt(5, tipoUsuario);
			ocs.setString(6, tipoMovimientos);
                        ocs.setString(7, filtroNombre);
                        ocs.setString(8, filtroClabe);
                        ocs.setString(9, orden);
                        ocs.setString(10, idsFinal);
			ocs.execute();
			String cad = ocs.getString(1);

			String [] archivos = cad.split(",");

			Vector cuentasActivas	= obtenSaldosParticipantesArchivoReporteFA(archivos[0]);
			ObjSaldosMovimientosFA totalesActivos = obtenTotalesParticipantesArchivoReporteFA(archivos[1]);

                        totales.put("cuentasActivas", cuentasActivas);
			totales.put("totalesActivos", totalesActivos);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt,ocs);
		}
		return totales;
	}


}
