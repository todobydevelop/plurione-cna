package sis.mbd;

import sis.neg.HerramientasFecha;
import sis.neg.NegConstantes;
import sis.neg.HerramientasFormato;
import sis.ejb.EjbInteresesRemote;
import sis.ejb.EjbMovimientosRemote;
import sis.obj.ObjListaParticipantes;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjDepositosExtraordinarios;
import sis.obj.ObjMovimiento;
import sis.obj.ObjPrepago;
import sis.obj.ObjCuentaLiquidada;
import sis.obj.ObjSaldosMovimientosPP;
import sis.obj.ObjParticipante;
import sis.obj.ObjListaParticipantesInfMov;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;
import sis.ejb.AccesoEJB;
import java.io.IOException;
import sis.dat.DatComisiones;

public class MbdMovimientos extends Mbd {


	public ObjSaldosMovimientosFA obtenSaldosGrupoFA(int idGrupo) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;
		try {

			getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto), movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo= " + idGrupo +
				" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
                if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
                                
            }

            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto), movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo= " + idGrupo +
				" AND (cuentas.estatus='3' OR cuentas.estatus>300) " +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

             while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito += rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito += rst.getDouble(1);
                }
             }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenSaldosGrupoFA(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

        /*Obtiene los saldos parciales de un grupo de Pensiones*/
	public ObjSaldosMovimientosPP obtenSaldosGrupoPP(int idGrupo) throws
		SQLException, NamingException {

		ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
        int tipo = 0;
		try {

			getConexion();
            stmt = conn.createStatement();
			rst = stmt.executeQuery(
			" SELECT SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
			" participantes.estadoDeRegistro = 1 " +
			" AND participantes.idParticipante=cuentas.idParticipante " +
			" AND participantes.idGrupo= " + idGrupo +
			" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
			" AND cuentas.estadoDeRegistro = 1 " +
			" AND movimientos.idCuenta=cuentas.idCuenta " +
			" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
            tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA){
                    objSaldosMovimientosPP.apoEmprBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPRESA_BASICA){
                    objSaldosMovimientosPP.intApoEmprBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.apoEmprAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.intApoEmprAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA){
                    objSaldosMovimientosPP.apoEmplBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_BASICA){
                    objSaldosMovimientosPP.intApoEmplBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL){
                    objSaldosMovimientosPP.apoEmplAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_ADICIONAL){
                    objSaldosMovimientosPP.intApoEmplAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA){
                    objSaldosMovimientosPP.apoEmplCom = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA){
                    objSaldosMovimientosPP.intApoEmplCom = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA){
                    objSaldosMovimientosPP.apoEmplComExc = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA_EXCEDIDA){
                    objSaldosMovimientosPP.intApoEmplComExc = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.transito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERESES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.intTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPLEADO){
                    objSaldosMovimientosPP.liquidacionEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPRESA_BASICA){
                    objSaldosMovimientosPP.liquidacionEmpresaBasica = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.liquidacionEmpresaAdicional = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_INTERES_EMPRESA_BASICA){
                    objSaldosMovimientosPP.intliquidacionEmpresaBasica = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_INTERES_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.intliquidacionEmpresaAdicional = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.COMISION_POR_LIQUIDACION){
                    objSaldosMovimientosPP.comisionPorLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION){
                    objSaldosMovimientosPP.comisionPorAdministracion = rst.getDouble(1);
                }
            }
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosPP obtenSaldosGrupoPP(" +
							idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosPP;
	}

        public Vector obtenSaldosMovimientosParticipantesGrupoFA(Vector cuentas) throws SQLException, NamingException, RemoteException {
            EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            int idCuenta = 0;
            Vector vectorObjSaldosMovimientosFA = new Vector();
            for (int i=0; i<cuentas.size(); i++){
                idCuenta = Integer.parseInt(cuentas.elementAt(i).toString());
                vectorObjSaldosMovimientosFA.add(ejbMovimientosRemote.obtenTotalesParticipante(idCuenta));
            }
            ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
            for (int j=0; j<vectorObjSaldosMovimientosFA.size(); j++){
                objSaldosMovimientosFA = (ObjSaldosMovimientosFA)vectorObjSaldosMovimientosFA.elementAt(j);
                objSaldosMovimientosFA.setIdCuenta(Integer.parseInt(cuentas.elementAt(j).toString()));
            }
            return vectorObjSaldosMovimientosFA;
        }
        
        public Vector obtenSaldosMovimientosParticipantesGrupoPP(Vector cuentas) throws SQLException, NamingException, RemoteException {
            EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
            int idCuenta = 0;
            Vector vectorObjSaldosMovimientosPP = new Vector();
            for (int i=0; i<cuentas.size(); i++){
                idCuenta = Integer.parseInt(cuentas.elementAt(i).toString());
                vectorObjSaldosMovimientosPP.add(ejbMovimientosRemote.obtenTotalesParticipantePP(idCuenta));
            }
            ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
            for (int j=0; j<vectorObjSaldosMovimientosPP.size(); j++){
                objSaldosMovimientosPP = (ObjSaldosMovimientosPP)vectorObjSaldosMovimientosPP.elementAt(j);
                objSaldosMovimientosPP.setIdCuenta(Integer.parseInt(cuentas.elementAt(j).toString()));
            }
            return vectorObjSaldosMovimientosPP;
        }

	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes activos*/
	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivos(int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException {

		PreparedStatement ps2 = null;
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

		try {
			getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT SUM(m.monto),m.tipo \nFROM participantes p "+
                    " JOIN cuentas c ON p.idParticipante=c.idParticipante "+
                    " JOIN movimientos m ON m.idCuenta = c.idCuenta WHERE " +
                    " p.estadoDeRegistro = 1 " +
                    " AND p.idGrupo = " + idGrupo +
                    " AND (c.estatus='1' OR c.estatus='0' OR c.estatus='312') " +
                    " AND c.estadoDeRegistro = 1 " +
                    " AND m.fecha >= " + fechaInicio + " AND m.fecha <= " + fechaFin +
                    " AND m.estadoDeRegistro = 1 GROUP BY m.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
		if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }

            rst = stmt.executeQuery("SELECT SUM(m.monto),m.tipo \nFROM participantes p "+
                    " JOIN cuentas c ON p.idParticipante=c.idParticipante "+
                    " JOIN movimientos m ON m.idCuenta = c.idCuenta WHERE " +
				" p.estadoDeRegistro = 1 " +
				" AND p.idGrupo = " + idGrupo +
				" AND (c.estatus='3' OR c.estatus>300) " +
				" AND c.estadoDeRegistro = 1 " +
				" AND m.fecha >= " + fechaInicio + " AND m.fecha <= " + fechaFin +
				" AND (m.tipo= "+NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO+" " +
				" OR m.tipo= "+NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO+") " +
				" AND m.estadoDeRegistro = 1 GROUP BY m.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito += rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito += rst.getDouble(1);
                }
            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivos(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}
        
        
        /*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes activos*/
        public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosReconstruido(int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException {

            PreparedStatement ps2 = null;
            ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
            int tipo = 0;

            try {
                getConexion();

                ps = conn.prepareStatement("SELECT SUM(m.monto),m.tipo \nFROM movimientos m JOIN cuentas c ON m.idCuenta = c.idCuenta "
                        + " JOIN participantes p ON p.idParticipante=c.idParticipante "
                        + " WHERE p.estadoDeRegistro = 1 "
                        + " AND p.idGrupo = ? "
                        + " AND (c.estatus='1' OR c.estatus='0' OR c.estatus='312') "
                        + " AND c.estadoDeRegistro = 1 "
                        + " AND m.fecha >= ? AND m.fecha <= ? "
                        + " AND m.estadoDeRegistro = 1 GROUP BY m.tipo");
                ps.setInt(1, idGrupo);
                ps.setLong(2, fechaInicio);
                ps.setLong(3, fechaFin);

                rst = ps.executeQuery();

                while (rst.next()) {
                    tipo = rst.getInt("tipo");
                    switch (tipo) {
                        case NegConstantes.movimientosFA.APORTACION_EMPRESA:
                            objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.APORTACION_EMPLEADO:
                            objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.APORTACION_VOLUNTARIA:
                            objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA:
                            objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO:
                            objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA:
                            objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PRESTAMO:
                            objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_PRESTAMO:
                            objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_PRESTAMO:
                            objSaldosMovimientosFA.comision = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO:
                            objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO:
                            objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_EMPRESA:
                            objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_PARTICIPANTE:
                            objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_VOLUNTARIA:
                            objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA:
                            objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PREPAGO_CAPITAL:
                            objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PREPAGO_INTERESES:
                            objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PAGO_EXCEDIDO:
                            objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO:
                            objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS:
                            objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO:
                            objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA:
                            objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA:
                            objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION:
                            objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO:
                            objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_SEGURO:
                            objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_ADMINISTRACION:
                            objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_2:
                            objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_3:
                            objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_4:
                            objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_5:
                            objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_RETIRO:
                            objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PREMIO_AL_AHORRO:
                            objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EMPRESA:
                            objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO:
                            objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL:
                            objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO:
                            objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_RECXPRES:
                            objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ:
                            objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO:
                            objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA:
                            objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                            break;
                    }
                }

                ps = conn.prepareStatement("SELECT SUM(m.monto),m.tipo \nFROM movimientos m JOIN cuentas c ON m.idCuenta = c.idCuenta "
                        + " JOIN participantes p ON p.idParticipante=c.idParticipante "
                        + " WHERE p.estadoDeRegistro = 1 "
                        + " AND p.idGrupo = ? "
                        + " AND (c.estatus='3' OR c.estatus>300) "
                        + " AND c.estadoDeRegistro = 1 "
                        + " AND (m.tipo=? OR m.tipo=?) "
                        + " AND m.fecha >= ? AND m.fecha <= ? "
                        + " AND m.estadoDeRegistro = 1 GROUP BY m.tipo");
                ps.setInt(1, idGrupo);
                ps.setInt(2, NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO);
                ps.setInt(3, NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO);
                ps.setLong(4, fechaInicio);
                ps.setLong(5, fechaFin);

                rst = ps.executeQuery();

                while (rst.next()) {
                    tipo = rst.getInt("tipo");
                    switch (tipo) {
                        case NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO:
                            objSaldosMovimientosFA.movTransito += rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO:
                            objSaldosMovimientosFA.intMovTransito += rst.getDouble(1);
                            break;
                    }
                }

            } catch (Exception e) {
                e.printStackTrace();
                String metodo
                        = "ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosReconstruido("
                        + idGrupo + "," + fechaInicio + "," + fechaFin + ")";
                throw new SQLException("\n Error BD: " + metodo);
            } finally {
                returnConexion(conn, ps, rst, stmt);
                returnConexion(conn, ps2, rst, stmt);
            }
            return objSaldosMovimientosFA;
        }

	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosYL(int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException {

		PreparedStatement ps2 = null;
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

		try {
			getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }


		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosYL(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}


    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosSeg(int idGrupo, long fechaInicio, long fechaFin,String patronClasificacion) throws SQLException, NamingException, RemoteException {

        PreparedStatement ps2 = null;
	ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

	try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' "+
				" AND (cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
        	if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }

            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' "+
				" AND (cuentas.estatus='3' OR cuentas.estatus>300) " +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
                if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito += rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito += rst.getDouble(1);
                }
            }

        }catch(Exception e){
            e.printStackTrace();
            String metodo =
                "ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosSeg(" +
		idGrupo + "," + fechaInicio + "," + fechaFin + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
	}
	return objSaldosMovimientosFA;
    }

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosYLSeg(int idGrupo, long fechaInicio, long fechaFin,String patronClasificacion) throws SQLException, NamingException, RemoteException {

        PreparedStatement ps2 = null;
	ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

	try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' "+
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
        	if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }

        }catch(Exception e){
            e.printStackTrace();
            String metodo =
                "ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosYLSeg(" +
		idGrupo + "," + fechaInicio + "," + fechaFin + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
	}
	return objSaldosMovimientosFA;
    }


	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes activos*/
	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosReporte(int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException {

		PreparedStatement ps2 = null;
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

		try{

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
				" AND cuentas.estadoDeRegistro = 1 " +
                                " AND cuentas.idCuenta NOT IN(SELECT cuentas.idcuenta \nFROM participantes,cuentas,movimientos WHERE " +
" participantes.fechadeingreso <= " + fechaFin + " AND " +
" participantes.idgrupo = " + idGrupo + " AND " +
" participantes.estadoderegistro = 1 AND " +
" participantes.idparticipante = cuentas.idparticipante AND " +
" cuentas.estadoderegistro = 1 AND " +
" cuentas.idcuenta = movimientos.idcuenta AND " +
" movimientos.tipo = 1014 AND movimientos.fecha <= " + fechaFin + " AND " +
" movimientos.estadoderegistro = 1) " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }

            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
                                " AND cuentas.idCuenta IN(SELECT cuentas.idcuenta \nFROM participantes,cuentas,movimientos WHERE " +
" participantes.fechadeingreso <= " + fechaFin + " AND " +
" participantes.idgrupo = " + idGrupo + " AND " +
" participantes.estadoderegistro = 1 AND " +
" participantes.idparticipante = cuentas.idparticipante AND " +
" cuentas.estadoderegistro = 1 AND " +
" cuentas.idcuenta = movimientos.idcuenta AND " +
" movimientos.tipo = 1014 AND movimientos.fecha <= " + fechaFin + " AND " +
" movimientos.estadoderegistro = 1) " +
                                " AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito += rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito += rst.getDouble(1);
                }
            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosReporte(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes activos --SEGMENTOS--*/
	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosSegReporte(int idGrupo, long fechaInicio, long fechaFin, String patronClasificacion) throws SQLException, NamingException, RemoteException {

		PreparedStatement ps2 = null;
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

		try{

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
                                " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
				" AND participantes.idGrupo = " + idGrupo +
				" AND cuentas.estadoDeRegistro = 1 " +
                                " AND cuentas.idCuenta NOT IN(SELECT cuentas.idcuenta \nFROM participantes,cuentas,movimientos WHERE " +
" participantes.fechadeingreso <= " + fechaFin + " AND " +
" participantes.idgrupo = " + idGrupo + " AND " +
" participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND "+
" participantes.estadoderegistro = 1 AND " +
" participantes.idparticipante = cuentas.idparticipante AND " +
" cuentas.estadoderegistro = 1 AND " +
" cuentas.idcuenta = movimientos.idcuenta AND " +
" movimientos.tipo = 1014 AND movimientos.fecha <= " + fechaFin + " AND " +
" movimientos.estadoderegistro = 1) " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }

            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
                                " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
                                " AND cuentas.idCuenta IN(SELECT cuentas.idcuenta \nFROM participantes,cuentas,movimientos WHERE " +
" participantes.fechadeingreso <= " + fechaFin + " AND " +
" participantes.idgrupo = " + idGrupo + " AND " +
" participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND "+
" participantes.estadoderegistro = 1 AND " +
" participantes.idparticipante = cuentas.idparticipante AND " +
" cuentas.estadoderegistro = 1 AND " +
" cuentas.idcuenta = movimientos.idcuenta AND " +
" movimientos.tipo = 1014 AND movimientos.fecha <= " + fechaFin + " AND " +
" movimientos.estadoderegistro = 1) " +
                                " AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito += rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito += rst.getDouble(1);
                }
            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosSegReporte(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}


    public double obtenerSaldoPorMovimiento(int idGrupo, long fechaInicio, long fechaFin, int tipo) throws SQLException, NamingException, RemoteException {

        PreparedStatement ps2 = null;
        double resultado = 0;

	try{

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta = cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
                                " AND movimientos.tipo = " + tipo +
				" AND movimientos.estadoDeRegistro = 1");

            if(rst.next()){
                resultado = rst.getDouble(1);
            }

        }catch (Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
	}
	return resultado;
    }


	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes activos*/
	public ObjSaldosMovimientosPP obtenSaldosGrupoPorPeriodoPPActivos(int idGrupo, long fechaInicio, long fechaFin, String estatus) throws SQLException, NamingException, RemoteException {

		PreparedStatement ps2 = null;
		ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
        int tipo = 0;

		try {

		getConexion();
		stmt = conn.createStatement();

		rst=stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
                " AND cuentas.estatus IN ( " + estatus + ")" +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

         while(rst.next()){
            tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA){
                    objSaldosMovimientosPP.apoEmprBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPRESA_BASICA){
                    objSaldosMovimientosPP.intApoEmprBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.apoEmprAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.intApoEmprAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA){
                    objSaldosMovimientosPP.apoEmplBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_BASICA){
                    objSaldosMovimientosPP.intApoEmplBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL){
                    objSaldosMovimientosPP.apoEmplAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_ADICIONAL){
                    objSaldosMovimientosPP.intApoEmplAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA){
                    objSaldosMovimientosPP.apoEmplCom = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA){
                    objSaldosMovimientosPP.intApoEmplCom = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA){
                    objSaldosMovimientosPP.apoEmplComExc = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA_EXCEDIDA){
                    objSaldosMovimientosPP.intApoEmplComExc = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.transito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERESES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.intTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPLEADO){
                    objSaldosMovimientosPP.liquidacionEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPRESA_BASICA){
                    objSaldosMovimientosPP.liquidacionEmpresaBasica = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.liquidacionEmpresaAdicional = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_INTERES_EMPRESA_BASICA){
                    objSaldosMovimientosPP.intliquidacionEmpresaBasica = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_INTERES_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.intliquidacionEmpresaAdicional = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.COMISION_POR_LIQUIDACION){
                    objSaldosMovimientosPP.comisionPorLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION){
                    objSaldosMovimientosPP.comisionPorAdministracion = rst.getDouble(1);
                }
          }

        rst=stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				" participantes.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = " + idGrupo +
				" AND (cuentas.estatus='3') " +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				" AND movimientos.fecha >= " + fechaInicio + " AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

         while(rst.next()){
            tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosPP.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.transito += rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERESES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.intTransito += rst.getDouble(1);
                }
         }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosPP obtenSaldosGrupoPorPeriodoPPActivos(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return objSaldosMovimientosPP;
	}

	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes activos*/
	public ObjSaldosMovimientosPP obtenSaldosParticipantePorPeriodoPP(int idCuenta, int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
        int tipo = 0;

		try {

		getConexion();
		stmt = conn.createStatement();

		rst=stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				 " participantes.estadoDeRegistro = 1 " +
				 " AND participantes.idParticipante = cuentas.idParticipante " +
				 " AND participantes.idGrupo = " + idGrupo +
				 " AND cuentas.estadoDeRegistro = 1 " +
                 " AND movimientos.idCuenta = cuentas.idCuenta " +
				 " AND movimientos.idCuenta = " + idCuenta +
				 " AND movimientos.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicio) + " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaFin) +
				 " AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");

         while(rst.next()){
            tipo = rst.getInt("tipo");
                if(tipo == NegConstantes.movimientosPP.APORTACION_EMPRESA_BASICA){
                    objSaldosMovimientosPP.apoEmprBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPRESA_BASICA){
                    objSaldosMovimientosPP.intApoEmprBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.apoEmprAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.intApoEmprAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_BASICA){
                    objSaldosMovimientosPP.apoEmplBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_BASICA){
                    objSaldosMovimientosPP.intApoEmplBas = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_ADICIONAL){
                    objSaldosMovimientosPP.apoEmplAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_ADICIONAL){
                    objSaldosMovimientosPP.intApoEmplAdi = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA){
                    objSaldosMovimientosPP.apoEmplCom = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA){
                    objSaldosMovimientosPP.intApoEmplCom = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA){
                    objSaldosMovimientosPP.apoEmplComExc = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERES_EMPLEADO_COMPLEMENTARIA_EXCEDIDA){
                    objSaldosMovimientosPP.intApoEmplComExc = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.transito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.INTERESES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosPP.intTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPLEADO){
                    objSaldosMovimientosPP.liquidacionEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPRESA_BASICA){
                    objSaldosMovimientosPP.liquidacionEmpresaBasica = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.liquidacionEmpresaAdicional = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_INTERES_EMPRESA_BASICA){
                    objSaldosMovimientosPP.intliquidacionEmpresaBasica = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.LIQUIDACION_INTERES_EMPRESA_ADICIONAL){
                    objSaldosMovimientosPP.intliquidacionEmpresaAdicional = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.COMISION_POR_LIQUIDACION){
                    objSaldosMovimientosPP.comisionPorLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION){
                    objSaldosMovimientosPP.comisionPorAdministracion = rst.getDouble(1);
                }
          }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosPP obtenSaldosParticipantePorPeriodoPPActivos(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosPP;
	}

	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para todos los participantes (activos y liquidados)*/
	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodos(int idGrupo, long fechaInicio, long fechaFin, Vector tipoDeMovimientos) throws SQLException, NamingException, RemoteException {
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

		try {

		getConexion();
		stmt = conn.createStatement();
		String tipo = "";


			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto), movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 " +
				"AND participantes.idParticipante=cuentas.idParticipante " +
				"AND participantes.idGrupo = " + idGrupo +
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				"AND cuentas.estatus <> -1 " +
				"AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 " +
                " GROUP BY movimientos.tipo ");

            while(rst.next()){
            tipo = rst.getString("tipo");
				if(tipo.equals("1001")){
					objSaldosMovimientosFA.apoEmpresa 					= rst.getDouble(1);
				}else if(tipo.equals("1002")){
					objSaldosMovimientosFA.apoEmpleado 					= rst.getDouble(1);
				}else if(tipo.equals("1003")){
					objSaldosMovimientosFA.apoVoluntaria 				= rst.getDouble(1);
				}else if(tipo.equals("1004")){
					objSaldosMovimientosFA.intApoEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1005")){
					objSaldosMovimientosFA.intApoEmpleado 				= rst.getDouble(1);
				}else if(tipo.equals("1006")){
					objSaldosMovimientosFA.intApoVoluntaria 			= rst.getDouble(1);
				}else if(tipo.equals("1012")){
					objSaldosMovimientosFA.intMovTransito 				= rst.getDouble(1);
				}else if(tipo.equals("1008")){
					objSaldosMovimientosFA.intPrestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1021")){
					objSaldosMovimientosFA.intPagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1022")){
					objSaldosMovimientosFA.intRecibidosPorPrestamo 		= rst.getDouble(1);
				}else if(tipo.equals("1007")){
					objSaldosMovimientosFA.prestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1009")){
					objSaldosMovimientosFA.comision 					= rst.getDouble(1);
				}else if(tipo.equals("1011")){
					objSaldosMovimientosFA.movTransito 					= rst.getDouble(1);
				}else if(tipo.equals("1014")){
					objSaldosMovimientosFA.liquidacion 					= rst.getDouble(1);
				}else if(tipo.equals("1033")){
					objSaldosMovimientosFA.comisionLiquidacion			= rst.getDouble(1);
				}else if(tipo.equals("1016")){
					objSaldosMovimientosFA.retiroEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1017")){
					objSaldosMovimientosFA.retiroParticipante 			= rst.getDouble(1);
				}else if(tipo.equals("1023")){
					objSaldosMovimientosFA.retiroParticipanteVol 		= rst.getDouble(1);
				}else if(tipo.equals("1029")){
					objSaldosMovimientosFA.retiroExtraordinarias 		= rst.getDouble(1);
				}else if(tipo.equals("1018")){
					objSaldosMovimientosFA.prepagoCapital 				= rst.getDouble(1);
				}else if(tipo.equals("1019")){
					objSaldosMovimientosFA.prepagoIntereses 			= rst.getDouble(1);
				}else if(tipo.equals("1020")){
					objSaldosMovimientosFA.pagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1024")){
					objSaldosMovimientosFA.retiroPagoExcedido 			= rst.getDouble(1);
				}else if(tipo.equals("1026")){
					objSaldosMovimientosFA.aportacionExtraordinaria		= rst.getDouble(1);
				}else if(tipo.equals("1027")){
					objSaldosMovimientosFA.intAportacionExtraordinaria	= rst.getDouble(1);
				}else if(tipo.equals("1028")){
					objSaldosMovimientosFA.intRecPorDifLiquidacion		= rst.getDouble(1);
				}else if(tipo.equals("1030")){
					objSaldosMovimientosFA.comisionDepositosExtr		= rst.getDouble(1);
				}else if(tipo.equals("1031")){
					objSaldosMovimientosFA.comisionSeguro				= rst.getDouble(1);
				}else if(tipo.equals("1032")){
					objSaldosMovimientosFA.comisionAdministracion		= rst.getDouble(1);
				}else if(tipo.equals("1043")){
					objSaldosMovimientosFA.comision2		= rst.getDouble(1);
				}else if(tipo.equals("1044")){
					objSaldosMovimientosFA.comision3		= rst.getDouble(1);
				}else if(tipo.equals("1045")){
					objSaldosMovimientosFA.comision4		= rst.getDouble(1);
				}else if(tipo.equals("1046")){
					objSaldosMovimientosFA.comision5		= rst.getDouble(1);
				}else if(tipo.equals("1034")){
					objSaldosMovimientosFA.comisionRetiro				= rst.getDouble(1);
				}else if(tipo.equals("1025")){
					objSaldosMovimientosFA.premioAlAhorro				= rst.getDouble(1);
				}
                                
                                else if(tipo.equals("1035")){
					objSaldosMovimientosFA.retiroIntEmpresa				= rst.getDouble(1);
				}else if(tipo.equals("1036")){
					objSaldosMovimientosFA.retiroIntEmpleado			= rst.getDouble(1);
				}else if(tipo.equals("1037")){
					objSaldosMovimientosFA.retiroIntEmpleadoVol			= rst.getDouble(1);
				}else if(tipo.equals("1038")){
					objSaldosMovimientosFA.retiroIntPagoExcedido			= rst.getDouble(1);
				}else if(tipo.equals("1039")){
					objSaldosMovimientosFA.retiroIntRecXPres			= rst.getDouble(1);
				}else if(tipo.equals("1040")){
					objSaldosMovimientosFA.retiroIntRecXLiq				= rst.getDouble(1);
				}else if(tipo.equals("1041")){
					objSaldosMovimientosFA.retiroPremioAlAhorro			= rst.getDouble(1);
				}else if(tipo.equals("1042")){
					objSaldosMovimientosFA.retiroIntExtraordinaria			= rst.getDouble(1);
				}
            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodos(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodosSeg(int idGrupo, long fechaInicio, long fechaFin, Vector tipoDeMovimientos,String patronClasificacion) throws SQLException, NamingException, RemoteException {
        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

	try{
            getConexion();
            stmt = conn.createStatement();
            String tipo = "";

            rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto), movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 " +
				"AND participantes.idParticipante=cuentas.idParticipante " +
				"AND participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				" AND cuentas.estatus <> -1 " +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <= " + fechaFin +
				" AND movimientos.estadoDeRegistro = 1 " +
                                " GROUP BY movimientos.tipo ");

            while(rst.next()){
                tipo = rst.getString("tipo");
                    if(tipo.equals("1001")){
                        objSaldosMovimientosFA.apoEmpresa 			= rst.getDouble(1);
                    }else if(tipo.equals("1002")){
                        objSaldosMovimientosFA.apoEmpleado 			= rst.getDouble(1);
                    }else if(tipo.equals("1003")){
                        objSaldosMovimientosFA.apoVoluntaria 			= rst.getDouble(1);
                    }else if(tipo.equals("1004")){
                        objSaldosMovimientosFA.intApoEmpresa 			= rst.getDouble(1);
                    }else if(tipo.equals("1005")){
                        objSaldosMovimientosFA.intApoEmpleado 			= rst.getDouble(1);
                    }else if(tipo.equals("1006")){
                        objSaldosMovimientosFA.intApoVoluntaria 		= rst.getDouble(1);
                    }else if(tipo.equals("1012")){
                        objSaldosMovimientosFA.intMovTransito 			= rst.getDouble(1);
                    }else if(tipo.equals("1008")){
                        objSaldosMovimientosFA.intPrestamo 			= rst.getDouble(1);
                    }else if(tipo.equals("1021")){
                        objSaldosMovimientosFA.intPagoExcedido 			= rst.getDouble(1);
                    }else if(tipo.equals("1022")){
                        objSaldosMovimientosFA.intRecibidosPorPrestamo 		= rst.getDouble(1);
                    }else if(tipo.equals("1007")){
                        objSaldosMovimientosFA.prestamo 			= rst.getDouble(1);
                    }else if(tipo.equals("1009")){
                        objSaldosMovimientosFA.comision 			= rst.getDouble(1);
                    }else if(tipo.equals("1011")){
                        objSaldosMovimientosFA.movTransito 			= rst.getDouble(1);
                    }else if(tipo.equals("1014")){
                        objSaldosMovimientosFA.liquidacion 			= rst.getDouble(1);
                    }else if(tipo.equals("1033")){
                        objSaldosMovimientosFA.comisionLiquidacion		= rst.getDouble(1);
                    }else if(tipo.equals("1016")){
                        objSaldosMovimientosFA.retiroEmpresa 			= rst.getDouble(1);
                    }else if(tipo.equals("1017")){
                        objSaldosMovimientosFA.retiroParticipante 		= rst.getDouble(1);
                    }else if(tipo.equals("1023")){
                        objSaldosMovimientosFA.retiroParticipanteVol 		= rst.getDouble(1);
                    }else if(tipo.equals("1029")){
                        objSaldosMovimientosFA.retiroExtraordinarias 		= rst.getDouble(1);
                    }else if(tipo.equals("1018")){
                        objSaldosMovimientosFA.prepagoCapital 			= rst.getDouble(1);
                    }else if(tipo.equals("1019")){
                        objSaldosMovimientosFA.prepagoIntereses 		= rst.getDouble(1);
                    }else if(tipo.equals("1020")){
			objSaldosMovimientosFA.pagoExcedido 			= rst.getDouble(1);
                    }else if(tipo.equals("1024")){
			objSaldosMovimientosFA.retiroPagoExcedido 		= rst.getDouble(1);
                    }else if(tipo.equals("1026")){
			objSaldosMovimientosFA.aportacionExtraordinaria		= rst.getDouble(1);
                    }else if(tipo.equals("1027")){
			objSaldosMovimientosFA.intAportacionExtraordinaria	= rst.getDouble(1);
                    }else if(tipo.equals("1028")){
			objSaldosMovimientosFA.intRecPorDifLiquidacion		= rst.getDouble(1);
                    }else if(tipo.equals("1030")){
			objSaldosMovimientosFA.comisionDepositosExtr		= rst.getDouble(1);
                    }else if(tipo.equals("1031")){
			objSaldosMovimientosFA.comisionSeguro			= rst.getDouble(1);
                    }else if(tipo.equals("1032")){
			objSaldosMovimientosFA.comisionAdministracion		= rst.getDouble(1);
                    }else if(tipo.equals("1043")){
                        objSaldosMovimientosFA.comision2                        = rst.getDouble(1);
                    }else if(tipo.equals("1044")){
                        objSaldosMovimientosFA.comision3                        = rst.getDouble(1);
                    }else if(tipo.equals("1045")){
                        objSaldosMovimientosFA.comision4                        = rst.getDouble(1);
                    }else if(tipo.equals("1046")){
                        objSaldosMovimientosFA.comision5                        = rst.getDouble(1);
                    }else if(tipo.equals("1034")){
			objSaldosMovimientosFA.comisionRetiro			= rst.getDouble(1);
                    }else if(tipo.equals("1025")){
			objSaldosMovimientosFA.premioAlAhorro			= rst.getDouble(1);
                    }
                    
                    else if(tipo.equals("1035")){
			objSaldosMovimientosFA.retiroIntEmpresa			= rst.getDouble(1);
                    }else if(tipo.equals("1036")){
                        objSaldosMovimientosFA.retiroIntEmpleado		= rst.getDouble(1);
                    }else if(tipo.equals("1037")){
			objSaldosMovimientosFA.retiroIntEmpleadoVol		= rst.getDouble(1);
                    }else if(tipo.equals("1038")){
			objSaldosMovimientosFA.retiroIntPagoExcedido		= rst.getDouble(1);
                    }else if(tipo.equals("1039")){
			objSaldosMovimientosFA.retiroIntRecXPres		= rst.getDouble(1);
                    }else if(tipo.equals("1040")){
			objSaldosMovimientosFA.retiroIntRecXLiq			= rst.getDouble(1);
                    }else if(tipo.equals("1041")){
			objSaldosMovimientosFA.retiroPremioAlAhorro		= rst.getDouble(1);
                    }else if(tipo.equals("1042")){
			objSaldosMovimientosFA.retiroIntExtraordinaria		= rst.getDouble(1);
                    }
                }
        }catch (Exception e){
            e.printStackTrace();
            String metodo =
                "ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodosSeg(" +
		idGrupo + "," + fechaInicio + "," + fechaFin + ")";
		throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return objSaldosMovimientosFA;
    }


	/*sss*/
	public double obtenSaldoTipoMovimiento(int idGrupo, long fechaInicio, long fechaFin, int tipo) throws SQLException, NamingException,
		RemoteException {
		double monto = 0.0;

		try {

		getConexion();
		stmt = conn.createStatement();

			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				" (cuentas.estatus = 1 OR cuentas.estatus = 312)" +
				" AND cuentas.estadoDeRegistro = 1 " +
				" AND participantes.idParticipante=cuentas.idParticipante " +
				" AND participantes.idGrupo = ? " +
				" AND participantes.estadoDeRegistro = 1 " +
				" AND movimientos.idCuenta=cuentas.idCuenta " +
				" AND movimientos.estadoDeRegistro = 1 AND movimientos.tipo = ? " +
				" AND movimientos.fecha >= ? " +
				" AND movimientos.fecha <= ? ");

			ps.setInt(1,idGrupo);
			ps.setInt(2,tipo);
			ps.setLong(3,fechaInicio);
			ps.setLong(4,fechaFin);

			rst = ps.executeQuery();
			if(rst.next()){
				monto = rst.getDouble(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodos(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes liquidados*/
	public ObjSaldosMovimientosFA obtenSaldoAhorroGrupoPorPeriodoFALiquidados(int
		idGrupo, long fechaInicio, long fechaFin) throws SQLException,
		NamingException, RemoteException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        int tipo = 0;

		try {
		getConexion();
        stmt = conn.createStatement();

        rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto), movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE " +
			" participantes.estadoDeRegistro = 1 " +
			" AND participantes.idParticipante=cuentas.idParticipante " +
			" AND participantes.idGrupo = " + idGrupo +
			" AND (cuentas.estatus='3' OR cuentas.estatus>300) " +
			" AND cuentas.estadoDeRegistro = 1 " +
			" AND movimientos.idCuenta=cuentas.idCuenta AND " +
			" movimientos.fecha >= " + fechaInicio +
			" AND movimientos.fecha <= " + fechaFin +
			" AND movimientos.estadoDeRegistro = 1");

            while(rst.next()){
                tipo = rst.getInt("tipo");
				if(tipo == NegConstantes.movimientosFA.APORTACION_EMPRESA){
                    objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA){
                    objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO){
                    objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA){
                    objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PRESTAMO){
                    objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PRESTAMO){
                    objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_PRESTAMO){
                    objSaldosMovimientosFA.comision = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO){
                    objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EMPRESA){
                    objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PARTICIPANTE){
                    objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_VOLUNTARIA){
                    objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_CAPITAL){
                    objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREPAGO_INTERESES){
                    objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO){
                    objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA){
                    objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO){
                    objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_SEGURO){
                    objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_ADMINISTRACION){
                    objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_2){
                    objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_3){
                    objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_4){
                    objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_5){
                    objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.COMISION_RETIRO){
                    objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.PREMIO_AL_AHORRO){
                    objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                }
                                
                else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPRESA){
                    objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO){
                    objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO){
                    objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXPRES){
                    objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ){
                    objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO){
                    objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                }else if(tipo == NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA){
                    objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                }
            }
		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldoAhorroGrupoPorPeriodoFALiquidados(" +
				idGrupo + "," + fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

	/*Obtiene los saldos parciales de un grupo de Fondos de Ahorro en un periodo para los participantes liquidados*/
	/*Correccion Monex*/
    public ObjSaldosMovimientosFA obtenSaldoAhorroGrupoPorPeriodoFALiquidados(Vector cuentas, long fechaInicio, long fechaFin, Vector tipoDeMovimientos) throws SQLException, NamingException, RemoteException {
        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

	try {

            getConexion();
            String tipo = "";
            ps = conn.prepareStatement("SELECT SUM(monto) \nFROM movimientos WHERE " +
                                        "idCuenta = ? AND tipo = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 1");

            for(int i=0; i<cuentas.size(); i++){
				
                ObjCuentaLiquidada objCuentaLiquidada = (ObjCuentaLiquidada)cuentas.elementAt(i);
		ObjSaldosMovimientosFA participanteActual = new ObjSaldosMovimientosFA();

		for(int j=0; j<tipoDeMovimientos.size(); j++){
                    tipo = (String)tipoDeMovimientos.elementAt(j);
		
                    if(tipo.equals("1001")){
                        participanteActual.apoEmpresa				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpresa			+= participanteActual.apoEmpresa;
                    }else if(tipo.equals("1002")){
                        participanteActual.apoEmpleado				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado			+= participanteActual.apoEmpleado;
                    }else if(tipo.equals("1003")){
                        participanteActual.apoVoluntaria			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1003, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			+= participanteActual.apoVoluntaria;
                    }else if(tipo.equals("1004")){
                        if(objCuentaLiquidada.realizarAjuste == true){
                            participanteActual.intApoEmpresa			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1004, fechaInicio, fechaFin);
                            objSaldosMovimientosFA.intApoEmpresa		+= participanteActual.intApoEmpresa;
                        }
                    }else if(tipo.equals("1005")){
                        if(objCuentaLiquidada.realizarAjuste == true){
                            participanteActual.intApoEmpleado			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1005, fechaInicio, fechaFin);
                            objSaldosMovimientosFA.intApoEmpleado		+= participanteActual.intApoEmpleado;
			}
                    }else if(tipo.equals("1006")){
                        if(objCuentaLiquidada.realizarAjuste == true){
                            participanteActual.intApoVoluntaria			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1006, fechaInicio, fechaFin);
                            objSaldosMovimientosFA.intApoVoluntaria		+= participanteActual.intApoVoluntaria;
			}
                    }else if(tipo.equals("1012")){
                        participanteActual.intMovTransito			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1012, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intMovTransito			+= participanteActual.intMovTransito;
                    }else if(tipo.equals("1008")){
                    	participanteActual.intPrestamo				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1008, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPrestamo			+= participanteActual.intPrestamo;
                    }else if(tipo.equals("1021")){
                        participanteActual.intPagoExcedido			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1021, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPagoExcedido			+= participanteActual.intPagoExcedido;
                    }else if(tipo.equals("1022")){
                        if(objCuentaLiquidada.realizarAjuste == true){
                            participanteActual.intRecibidosPorPrestamo		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1022, fechaInicio,fechaFin);
                            objSaldosMovimientosFA.intRecibidosPorPrestamo      += participanteActual.intRecibidosPorPrestamo;
			}
                    }else if(tipo.equals("1007")){
                        participanteActual.prestamo				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1007, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.prestamo				+= participanteActual.prestamo;
                    }else if(tipo.equals("1009")){
                        participanteActual.comision				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision				+= participanteActual.comision;
                    }else if(tipo.equals("1011")){
                        participanteActual.movTransito				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito			+= participanteActual.movTransito;
                    }else if(tipo.equals("1014")){
                    	participanteActual.liquidacion				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1014, fechaInicio, fechaFin);
			objSaldosMovimientosFA.liquidacion			+= participanteActual.liquidacion;
                    }else if(tipo.equals("1033")){
                        participanteActual.comisionLiquidacion			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1033, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionLiquidacion		+= participanteActual.comisionLiquidacion;
                    }else if(tipo.equals("1016")){
                    	participanteActual.retiroEmpresa			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa			+= participanteActual.retiroEmpresa;
                    }else if(tipo.equals("1017")){
                    	participanteActual.retiroParticipante			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante		+= participanteActual.retiroParticipante;
                    }else if(tipo.equals("1023")){
			participanteActual.retiroParticipanteVol		= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1023, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol		+= participanteActual.retiroParticipanteVol;
                    }else if(tipo.equals("1029")){
			participanteActual.retiroExtraordinarias		= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1029, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroExtraordinarias		+= participanteActual.retiroExtraordinarias;
                    }else if(tipo.equals("1018")){
			participanteActual.prepagoCapital			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoCapital			+= participanteActual.prepagoCapital;
                    }else if(tipo.equals("1019")){
			participanteActual.prepagoIntereses			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses			+= participanteActual.prepagoIntereses;
                    }else if(tipo.equals("1020")){
			participanteActual.pagoExcedido				= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido			+= participanteActual.pagoExcedido;
                    }else if(tipo.equals("1024")){
			participanteActual.retiroPagoExcedido			= obtenSaldoParcial(ps,objCuentaLiquidada.idCuenta, 1024, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido		+= participanteActual.retiroPagoExcedido;
                    }else if(tipo.equals("1026")){
			participanteActual.aportacionExtraordinaria		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1026, fechaInicio,fechaFin);
			objSaldosMovimientosFA.aportacionExtraordinaria		+= participanteActual.aportacionExtraordinaria;
                    }else if(tipo.equals("1027")){
			participanteActual.intAportacionExtraordinaria		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1027,fechaInicio, fechaFin);
			objSaldosMovimientosFA.intAportacionExtraordinaria	+= participanteActual.intAportacionExtraordinaria;
                    }else if(tipo.equals("1028")){
			participanteActual.intRecPorDifLiquidacion		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1028,fechaInicio, fechaFin);
			objSaldosMovimientosFA.intRecPorDifLiquidacion		+= participanteActual.intRecPorDifLiquidacion;
                    }else if(tipo.equals("1030")){
			participanteActual.comisionDepositosExtr		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1030,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr		+= participanteActual.comisionDepositosExtr;
                    }else if(tipo.equals("1031")){
			participanteActual.comisionSeguro			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1031,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro			+= participanteActual.comisionSeguro;
                    }else if(tipo.equals("1032")){
			participanteActual.comisionAdministracion		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1032,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion		+= participanteActual.comisionAdministracion;
                    }else if(tipo.equals("1043")){
			participanteActual.comision2                            = obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1043,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision2                        += participanteActual.comision2;
                    }else if(tipo.equals("1044")){
			participanteActual.comision3                            = obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1044,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3                        += participanteActual.comision3;
                    }else if(tipo.equals("1045")){
			participanteActual.comision4                            = obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1045,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4                        += participanteActual.comision4;
                    }else if(tipo.equals("1046")){
			participanteActual.comision5                            = obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1046,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5                        += participanteActual.comision5;
                    }else if(tipo.equals("1034")){
			participanteActual.comisionRetiro			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1034,fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionRetiro			+= participanteActual.comisionRetiro;
                    }else if(tipo.equals("1025")){
                        participanteActual.premioAlAhorro			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1025,fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro			+= participanteActual.premioAlAhorro;
                    }
                    
                    else if(tipo.equals("1035")){
                        participanteActual.retiroIntEmpresa			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1035,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntEmpresa			+= participanteActual.retiroIntEmpresa;
                    }else if(tipo.equals("1036")){
                        participanteActual.retiroIntEmpleado			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1036,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntEmpleado		+= participanteActual.retiroIntEmpleado;
                    }else if(tipo.equals("1037")){
                        participanteActual.retiroIntEmpleadoVol			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1037,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntEmpleadoVol		+= participanteActual.retiroIntEmpleadoVol;
                    }else if(tipo.equals("1038")){
                        participanteActual.retiroIntPagoExcedido		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1038,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntPagoExcedido		+= participanteActual.retiroIntPagoExcedido;
                    }else if(tipo.equals("1039")){
                        participanteActual.retiroIntRecXPres			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1039,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntRecXPres		+= participanteActual.retiroIntRecXPres;
                    }else if(tipo.equals("1040")){
                        participanteActual.retiroIntRecXLiq			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1040,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntRecXLiq			+= participanteActual.retiroIntRecXLiq;
                    }else if(tipo.equals("1041")){
                        participanteActual.retiroPremioAlAhorro			= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1041,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPremioAlAhorro		+= participanteActual.retiroPremioAlAhorro;
                    }else if(tipo.equals("1042")){
                        participanteActual.retiroIntExtraordinaria		= obtenSaldoParcial(ps, objCuentaLiquidada.idCuenta, 1042,fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroIntExtraordinaria		+= participanteActual.retiroIntExtraordinaria;
                    }

                }
            }
	}catch (Exception e){
            e.printStackTrace();
            String metodo = "ObjSaldosMovimientosFA obtenSaldoAhorroGrupoPorPeriodoFALiquidados(Vector cuentas," +
							fechaInicio + "," + fechaFin + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
        }
    return objSaldosMovimientosFA;
    }

	public boolean existenMovimientos(int idCuenta, int idTipoMovimiento)  throws SQLException, NamingException {
		int numeroMovs = 0;
		try {

		getConexion();
			ps = conn.prepareStatement(
				"SELECT count(*) \nFROM movimientos WHERE " +
				"movimientos.idCuenta=? AND " +
				"movimientos.tipo = ? " +
				"AND estadoDeRegistro = 1");

			ps.setInt(1, idCuenta);
			ps.setInt(2, idTipoMovimiento);
			rst = ps.executeQuery();
			if (rst.next()) {
				numeroMovs = rst.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double obtenValorMovimientos("+idCuenta+","+idTipoMovimiento +")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

		if(numeroMovs>0) return true;
		else return false;
	}

    /*Obtiene los saldos parciales de un participante de Fondos de Ahorro*/
    public ObjSaldosMovimientosFA obtenSaldosParticipanteFA(int idParticipante,
            int idGrupo) throws SQLException, NamingException {
        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

        try {

            getConexion();
            ps = conn.prepareStatement(
                    "SELECT SUM(movimientos.monto),movimientos.tipo \nFROM cuentas,participantes,movimientos WHERE "
                    + "participantes.estadoDeRegistro = 1 AND "
                    + "participantes.idParticipante = ? AND "
                    + "participantes.idGrupo = ? AND "
                    + "cuentas.idParticipante= participantes.idParticipante AND "
                    + "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') AND "
                    + "cuentas.estadoDeRegistro = 1 AND "
                    + "movimientos.idCuenta=cuentas.idCuenta "
                    + "AND movimientos.estadoDeRegistro = 1 GROUP BY movimientos.tipo");
            ps.setInt(1, idParticipante);
            ps.setInt(2, idGrupo);
            rst = ps.executeQuery();
            while (rst.next()) {
                int tipo = rst.getInt("tipo");
                switch (tipo) {
                    case NegConstantes.movimientosFA.APORTACION_EMPRESA:
                        objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.APORTACION_EMPLEADO:
                        objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.APORTACION_VOLUNTARIA:
                        objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA:
                        objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO:
                        objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA:
                        objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.PRESTAMO:
                        objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_PRESTAMO:
                        objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_PRESTAMO:
                        objSaldosMovimientosFA.comision = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO:
                        objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO:
                        objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_EMPRESA:
                        objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_PARTICIPANTE:
                        objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_VOLUNTARIA:
                        objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA:
                        objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.PREPAGO_CAPITAL:
                        objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.PREPAGO_INTERESES:
                        objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.PAGO_EXCEDIDO:
                        objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO:
                        objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS:
                        objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO:
                        objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA:
                        objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA:
                        objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION:
                        objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO:
                        objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_SEGURO:
                        objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_ADMINISTRACION:
                        objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_2:
                        objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_3:
                        objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_4:
                        objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_5:
                        objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.COMISION_RETIRO:
                        objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.PREMIO_AL_AHORRO:
                        objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_EMPRESA:
                        objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO:
                        objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL:
                        objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO:
                        objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_RECXPRES:
                        objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ:
                        objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO:
                        objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA:
                        objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                        break;
                    case NegConstantes.movimientosFA.LIQUIDACION:
                        objSaldosMovimientosFA.liquidacion = rst.getDouble(1);
                        break;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipanteFA("
                    + idParticipante + "," + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, null, rst, stmt);
        }
        return objSaldosMovimientosFA;
    }

    /*Obtiene los saldos parciales de un participante de Fondos de Ahorro*/
    public Hashtable obtenSaldosParticipantesFA(Vector participantes, int idGrupo) throws SQLException, NamingException {
        Hashtable resultado = new Hashtable();

        try {

            getConexion();
            stmt = conn.createStatement();

            ps = conn.prepareStatement(
                    "SELECT SUM(m.monto),m.tipo \nFROM movimientos m JOIN cuentas c ON m.idCuenta=c.idCuenta "
                    + "JOIN participantes p ON c.idParticipante= p.idParticipante "
                    + "WHERE p.estadoDeRegistro = 1 AND "
                    + "p.idParticipante = ? AND "
                    + "p.idGrupo = ? AND "
                    + "(c.estatus='1' OR c.estatus='0' OR c.estatus='312') AND "
                    + "c.estadoDeRegistro = 1 AND "
                    + "m.estadoDeRegistro = 1 GROUP BY m.tipo");
                
            for (int i = 0; i < participantes.size(); i++) {
                ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
                ObjListaParticipantes op = (ObjListaParticipantes) participantes.elementAt(i);
                ps.setInt(1, op.getIdParticipante());
                ps.setInt(2, idGrupo);
                rst = ps.executeQuery();
                while (rst.next()) {
                    int tipo = rst.getInt("tipo");
                    switch (tipo) {
                        case NegConstantes.movimientosFA.APORTACION_EMPRESA:
                            objSaldosMovimientosFA.apoEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.APORTACION_EMPLEADO:
                            objSaldosMovimientosFA.apoEmpleado = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.APORTACION_VOLUNTARIA:
                            objSaldosMovimientosFA.apoVoluntaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_EMPRESA:
                            objSaldosMovimientosFA.intApoEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_EMPLEADO:
                            objSaldosMovimientosFA.intApoEmpleado = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_VOLUNTARIA:
                            objSaldosMovimientosFA.intApoVoluntaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PRESTAMO:
                            objSaldosMovimientosFA.prestamo = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_PRESTAMO:
                            objSaldosMovimientosFA.intPrestamo = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_PRESTAMO:
                            objSaldosMovimientosFA.comision = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.MOVIMIENTOS_TRANSITO:
                            objSaldosMovimientosFA.movTransito = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_MOVIMIENTOS_TRANSITO:
                            objSaldosMovimientosFA.intMovTransito = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_EMPRESA:
                            objSaldosMovimientosFA.retiroEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_PARTICIPANTE:
                            objSaldosMovimientosFA.retiroParticipante = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_VOLUNTARIA:
                            objSaldosMovimientosFA.retiroParticipanteVol = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA:
                            objSaldosMovimientosFA.retiroExtraordinarias = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PREPAGO_CAPITAL:
                            objSaldosMovimientosFA.prepagoCapital = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PREPAGO_INTERESES:
                            objSaldosMovimientosFA.prepagoIntereses = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PAGO_EXCEDIDO:
                            objSaldosMovimientosFA.pagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_PAGO_EXCEDIDO:
                            objSaldosMovimientosFA.intPagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS:
                            objSaldosMovimientosFA.intRecibidosPorPrestamo = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO:
                            objSaldosMovimientosFA.retiroPagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA:
                            objSaldosMovimientosFA.aportacionExtraordinaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA:
                            objSaldosMovimientosFA.intAportacionExtraordinaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.INTERES_RECIBIDO_DIFERENCIA_LIQUIDACION:
                            objSaldosMovimientosFA.intRecPorDifLiquidacion = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO:
                            objSaldosMovimientosFA.comisionDepositosExtr = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_SEGURO:
                            objSaldosMovimientosFA.comisionSeguro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_ADMINISTRACION:
                            objSaldosMovimientosFA.comisionAdministracion = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_2:
                            objSaldosMovimientosFA.comision2 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_3:
                            objSaldosMovimientosFA.comision3 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_4:
                            objSaldosMovimientosFA.comision4 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_5:
                            objSaldosMovimientosFA.comision5 = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.COMISION_RETIRO:
                            objSaldosMovimientosFA.comisionRetiro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.PREMIO_AL_AHORRO:
                            objSaldosMovimientosFA.premioAlAhorro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EMPRESA:
                            objSaldosMovimientosFA.retiroIntEmpresa = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO:
                            objSaldosMovimientosFA.retiroIntEmpleado = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL:
                            objSaldosMovimientosFA.retiroIntEmpleadoVol = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO:
                            objSaldosMovimientosFA.retiroIntPagoExcedido = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_RECXPRES:
                            objSaldosMovimientosFA.retiroIntRecXPres = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_RECXLIQ:
                            objSaldosMovimientosFA.retiroIntRecXLiq = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_PREMIOALAHORRO:
                            objSaldosMovimientosFA.retiroPremioAlAhorro = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA:
                            objSaldosMovimientosFA.retiroIntExtraordinaria = rst.getDouble(1);
                            break;
                        case NegConstantes.movimientosFA.LIQUIDACION:
                            objSaldosMovimientosFA.liquidacion = rst.getDouble(1);
                            break;
                    }
                }
                resultado.put("" + op.getIdParticipante(), objSaldosMovimientosFA);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            throw e;
        } finally {
            returnConexion(conn, null, rst, stmt);
        }
        return resultado;
    }


	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(int idParticipante, int idGrupo, long fechaInicio, long fechaFin, int idCuenta, int estatusCuenta) throws
		SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
		try {

		getConexion();

			ps = conn.prepareStatement(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ?");

			objSaldosMovimientosFA.apoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1003, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPrestamo			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intRecibidosPorPrestamo		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prestamo				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroExtraordinarias		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoCapital			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
			objSaldosMovimientosFA.aportacionExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intRecPorDifLiquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision2        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionRetiro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
                        
                        objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);

			if(!(estatusCuenta == 1 | estatusCuenta == 312)){
				objSaldosMovimientosFA.liquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionLiquidacion	= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1033, fechaInicio, fechaFin);

			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(" +
				idParticipante + "," + idGrupo + "," + fechaInicio + "," +
				fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA_detalleMovs(int
		idParticipante, int idGrupo, long fechaInicio, long fechaFin, int idUsuario) throws
		SQLException, NamingException, RemoteException {
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

		try {

		getConexion();

			ps = conn.prepareStatement(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? " +
				" AND movimientos.estadoDeRegistro IN(1,3)");

			objSaldosMovimientosFA.apoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1003, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPrestamo			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intRecibidosPorPrestamo		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prestamo				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.liquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionLiquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoCapital			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido               = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1024, fechaInicio, fechaFin);

            //if(!(idUsuario == 3 | idUsuario == 4)){
                objSaldosMovimientosFA.aportacionExtraordinaria                 = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
                objSaldosMovimientosFA.intAportacionExtraordinaria              = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                objSaldosMovimientosFA.retiroExtraordinarias                    = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
            //}
            objSaldosMovimientosFA.intRecPorDifLiquidacion                      = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.comision2        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionRetiro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
                        
                        objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(" +
				idParticipante + "," + idGrupo + "," + fechaInicio + "," +
				fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}



	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(int
		idParticipante, int idGrupo, long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException {
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

		try {

		getConexion();

			ps = conn.prepareStatement(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? " +
				" AND movimientos.estadoDeRegistro = 1");

			objSaldosMovimientosFA.apoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1003, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intPrestamo			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intRecibidosPorPrestamo		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prestamo				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.liquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionLiquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroExtraordinarias		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoCapital			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
			objSaldosMovimientosFA.aportacionExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
			objSaldosMovimientosFA.intRecPorDifLiquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.comision2        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionRetiro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
                        
                        objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
                        

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(" +
				idParticipante + "," + idGrupo + "," + fechaInicio + "," +
				fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo con diferentes movimientos de acuerdo al estatus que tenga (reporte especifico)*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(int idParticipante, int estatus, int idCuenta, int idGrupo, long fechaInicio, long fechaFin, Vector tipoDeMovimientos) throws SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
		PreparedStatement ps2 = null;

		try {

		getConexion();
		String tipo = "";

			ps = conn.prepareStatement(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante " +
				"AND cuentas.estadoDeRegistro = 1 " +
				"AND cuentas.idCuenta = " + idCuenta +
				" AND cuentas.estatus ='" + estatus +
				"' AND movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? " +
				"AND movimientos.estadoDeRegistro = 1");

			ps2 = conn.prepareStatement("SELECT saldo \nFROM movimientos WHERE tipo = ? " +
				  " AND fecha = (SELECT MAX(fecha) \nFROM movimientos WHERE idCuenta = ? " +
				  " AND tipo = ? AND estadoDeRegistro = 1) AND estadoDeRegistro = 1");

			objSaldosMovimientosFA.idCuenta = idCuenta;
			objSaldosMovimientosFA.estatus = estatus;

			for(int i=0; i<tipoDeMovimientos.size(); i++){
				tipo = (String)tipoDeMovimientos.elementAt(i);
				if(tipo.equals("1001")){
					objSaldosMovimientosFA.apoEmpresa 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1001, fechaInicio,fechaFin);
				}else if(tipo.equals("1002")){
					objSaldosMovimientosFA.apoEmpleado 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
				}else if(tipo.equals("1003")){
					objSaldosMovimientosFA.apoVoluntaria 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1003, fechaInicio, fechaFin);
				}else if(tipo.equals("1004")){
					objSaldosMovimientosFA.intApoEmpresa 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
				}else if(tipo.equals("1005")){
					objSaldosMovimientosFA.intApoEmpleado 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
				}else if(tipo.equals("1006")){
					objSaldosMovimientosFA.intApoVoluntaria 			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
				}else if(tipo.equals("1012")){
					objSaldosMovimientosFA.intMovTransito 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
				}else if(tipo.equals("1008")){
					objSaldosMovimientosFA.intPrestamo 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				}else if(tipo.equals("1021")){
					objSaldosMovimientosFA.intPagoExcedido 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
				}else if(tipo.equals("1022")){
					objSaldosMovimientosFA.intRecibidosPorPrestamo 		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
				}else if(tipo.equals("1007")){
					objSaldosMovimientosFA.prestamo 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
				}else if(tipo.equals("1009")){
					objSaldosMovimientosFA.comision 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
				}else if(tipo.equals("1011")){
					objSaldosMovimientosFA.movTransito 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
				}else if(tipo.equals("1014")){
					objSaldosMovimientosFA.liquidacion 					= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
				}else if(tipo.equals("1033")){
					objSaldosMovimientosFA.comisionLiquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
				}else if(tipo.equals("1016")){
					objSaldosMovimientosFA.retiroEmpresa 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
				}else if(tipo.equals("1017")){
					objSaldosMovimientosFA.retiroParticipante 			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
				}else if(tipo.equals("1023")){
					objSaldosMovimientosFA.retiroParticipanteVol 		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
				}else if(tipo.equals("1029")){
					objSaldosMovimientosFA.retiroExtraordinarias 		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
				}else if(tipo.equals("1018")){
					objSaldosMovimientosFA.prepagoCapital 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
				}else if(tipo.equals("1019")){
					objSaldosMovimientosFA.prepagoIntereses 			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
				}else if(tipo.equals("1020")){
					objSaldosMovimientosFA.pagoExcedido 				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
				}else if(tipo.equals("1024")){
					objSaldosMovimientosFA.retiroPagoExcedido 			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
				}else if(tipo.equals("1026")){
					objSaldosMovimientosFA.aportacionExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
				}else if(tipo.equals("1027")){
					objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
				}else if(tipo.equals("1028")){
					objSaldosMovimientosFA.intRecPorDifLiquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
				}else if(tipo.equals("1030")){
					objSaldosMovimientosFA.comisionDepositosExtr		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
				}else if(tipo.equals("1031")){
					objSaldosMovimientosFA.comisionSeguro				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
				}else if(tipo.equals("1032")){
					objSaldosMovimientosFA.comisionAdministracion		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
				}else if(tipo.equals("1043")){
					objSaldosMovimientosFA.comision2        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
				}else if(tipo.equals("1044")){
					objSaldosMovimientosFA.comision3        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
				}else if(tipo.equals("1045")){
					objSaldosMovimientosFA.comision4        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
				}else if(tipo.equals("1046")){
					objSaldosMovimientosFA.comision5        		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);
				}else if(tipo.equals("1034")){
					objSaldosMovimientosFA.comisionRetiro				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
				}else if(tipo.equals("1025")){
					objSaldosMovimientosFA.premioAlAhorro				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
				}
                                
                                else if(tipo.equals("1035")){
					objSaldosMovimientosFA.retiroIntEmpresa				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
				}else if(tipo.equals("1036")){
					objSaldosMovimientosFA.retiroIntEmpleado				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
				}else if(tipo.equals("1037")){
					objSaldosMovimientosFA.retiroIntEmpleadoVol				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
				}else if(tipo.equals("1038")){
					objSaldosMovimientosFA.retiroIntPagoExcedido				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
				}else if(tipo.equals("1039")){
					objSaldosMovimientosFA.retiroIntRecXPres				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
				}else if(tipo.equals("1040")){
					objSaldosMovimientosFA.retiroIntRecXLiq				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
				}else if(tipo.equals("1041")){
					objSaldosMovimientosFA.retiroPremioAlAhorro				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
				}else if(tipo.equals("1042")){
					objSaldosMovimientosFA.retiroIntExtraordinaria				= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" +
				idParticipante + "," + estatus + "," + idCuenta + "," + idGrupo +
				"," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

    /*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo con diferentes movimientos sin importar el estatus que tenga
    de acuerdo a la parametrizacion en liquidaciones sin intereses, este metodo es solo para reporteo*/
    public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2(int idParticipante,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException {

        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        try{
            boolean sePublicanExt = false;
            
            if(tipoUsuario == 3 || tipoUsuario == 4){
                if(((String) parametros.get("164")).equals("No")){//Si no hay confidencialidad
                    sePublicanExt = true;
                }
            }else{
                sePublicanExt = true;
            }
            
            getConexion();
			
            ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
				"movimientos.estadoDeRegistro =1");

            objSaldosMovimientosFA.apoEmpresa				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
            objSaldosMovimientosFA.apoEmpleado				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
            objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1003, fechaInicio, fechaFin);

            if(((String)(parametros.get("25"))).equals("Si")){
                objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intRecibidosPorPrestamo	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
            }else{
                objSaldosMovimientosFA.intApoEmpresa			= 0;
		objSaldosMovimientosFA.intApoEmpleado			= 0;
		objSaldosMovimientosFA.intApoVoluntaria			= 0;
		objSaldosMovimientosFA.intMovTransito			= 0;
		objSaldosMovimientosFA.intPagoExcedido			= 0;
		objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intRecibidosPorPrestamo	= 0;
            }

            objSaldosMovimientosFA.prestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comision				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
            objSaldosMovimientosFA.movTransito				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
            objSaldosMovimientosFA.liquidacion				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comisionLiquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroParticipante			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroParticipanteVol		= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
			
            objSaldosMovimientosFA.prepagoCapital			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
            objSaldosMovimientosFA.prepagoIntereses			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
            objSaldosMovimientosFA.pagoExcedido				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
	
            if(sePublicanExt){
                objSaldosMovimientosFA.aportacionExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
		objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                objSaldosMovimientosFA.retiroExtraordinarias		= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
                objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
            }

            objSaldosMovimientosFA.intRecPorDifLiquidacion		= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comisionDepositosExtr		= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comisionSeguro			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comisionAdministracion		= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comision2            		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comision3            		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comision4            		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
            objSaldosMovimientosFA.comision5            		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);

            objSaldosMovimientosFA.comisionRetiro			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
            objSaldosMovimientosFA.premioAlAhorro			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1025, fechaInicio, fechaFin);

            objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroIntEmpleado                    = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroIntEmpleadoVol                 = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroIntRecXPres                    = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
            objSaldosMovimientosFA.retiroPremioAlAhorro                 = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                        
        }catch(Exception e){
            e.printStackTrace();
            String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" + idParticipante + "," + idGrupo + "," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
            throw new SQLException("\n Error BD: " + metodo );
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    return objSaldosMovimientosFA;
    }

        	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo con diferentes movimientos sin importar el estatus que tenga
	  de acuerdo a la parametrizacion en liquidaciones sin intereses, este metodo es solo para reporteo*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2Info(int idParticipante,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
		try{
                    boolean sePublicanExt = false;
                    if (tipoUsuario == 3 || tipoUsuario == 4) {
                        if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                            sePublicanExt = true;
                        }
                    } else {
                        sePublicanExt = true;
                    }
			getConexion();
			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
				"movimientos.estadoDeRegistro IN(1,3)");

			objSaldosMovimientosFA.apoEmpresa				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1003, fechaInicio, fechaFin);

			if(((String)(parametros.get("25"))).equals("Si")){
				objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intRecibidosPorPrestamo	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
			}else{
				objSaldosMovimientosFA.intApoEmpresa			= 0;
				objSaldosMovimientosFA.intApoEmpleado			= 0;
				objSaldosMovimientosFA.intApoVoluntaria			= 0;
				objSaldosMovimientosFA.intMovTransito			= 0;
				objSaldosMovimientosFA.intPagoExcedido			= 0;
				objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intRecibidosPorPrestamo	= 0;
			}

			objSaldosMovimientosFA.prestamo							= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision							= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.liquidacion						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionLiquidacion				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1023, fechaInicio, fechaFin);

			objSaldosMovimientosFA.prepagoCapital					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
			if(sePublicanExt)
			{
				objSaldosMovimientosFA.aportacionExtraordinaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroExtraordinarias			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
			}

			objSaldosMovimientosFA.intRecPorDifLiquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision2                		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3                		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4                		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5                		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);

                        objSaldosMovimientosFA.comisionRetiro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1025, fechaInicio, fechaFin);

                        objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                        
                        
                        
		}catch(Exception e){
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" + idParticipante + "," + idGrupo + "," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo );
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return objSaldosMovimientosFA;
	}

    	/*Metodo para Invista - Eliminar a futuro*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2(int[] idParticipantes,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
		try{
                    boolean sePublicanExt = false;
                    if (tipoUsuario == 3 || tipoUsuario == 4) {
                        if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                            sePublicanExt = true;
                        }
                    } else {
                        sePublicanExt = true;
                    }
			getConexion();
			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
				"movimientos.estadoDeRegistro = 1");
                int idParticipante = 0;
            for(int i=0; i<idParticipantes.length; i++){
                idParticipante = idParticipantes[i];

			objSaldosMovimientosFA.apoEmpresa				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1003, fechaInicio, fechaFin);

			if(((String)(parametros.get("25"))).equals("Si")){
				objSaldosMovimientosFA.intApoEmpresa			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intApoEmpleado			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intApoVoluntaria			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intMovTransito			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intPagoExcedido			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intPrestamo				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intRecibidosPorPrestamo	+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
			}else{
				objSaldosMovimientosFA.intApoEmpresa			+= 0;
				objSaldosMovimientosFA.intApoEmpleado			+= 0;
				objSaldosMovimientosFA.intApoVoluntaria			+= 0;
				objSaldosMovimientosFA.intMovTransito			+= 0;
				objSaldosMovimientosFA.intPagoExcedido			+= 0;
				objSaldosMovimientosFA.intPrestamo				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intRecibidosPorPrestamo	+= 0;
			}

			objSaldosMovimientosFA.prestamo							+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision							+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito						+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.liquidacion						+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionLiquidacion				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
			
			objSaldosMovimientosFA.prepagoCapital					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido						+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
			if(sePublicanExt)
			{
				objSaldosMovimientosFA.aportacionExtraordinaria			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intAportacionExtraordinaria	+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroExtraordinarias			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
			}

			objSaldosMovimientosFA.intRecPorDifLiquidacion			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision2                		+= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3                		+= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4                        	+= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5                                += obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);

                        objSaldosMovimientosFA.comisionRetiro					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
                        
                        objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                       
            }

		}catch(Exception e){
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" + idGrupo + "," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo );
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return objSaldosMovimientosFA;
	}

            	/*Metodo para Invista - Eliminar a futuro*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2Info(int[] idParticipantes,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
		try{
                    boolean sePublicanExt = false;
                    if (tipoUsuario == 3 || tipoUsuario == 4) {
                        if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                            sePublicanExt = true;
                        }
                    } else {
                        sePublicanExt = true;
                    }
			getConexion();
			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante = ? AND " +
				"participantes.idGrupo = ? AND " +
				"cuentas.idParticipante= participantes.idParticipante AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo = ? AND " +
				"movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
				"movimientos.estadoDeRegistro IN(1,3)");
                int idParticipante = 0;
            for(int i=0; i<idParticipantes.length; i++){
                idParticipante = idParticipantes[i];

			objSaldosMovimientosFA.apoEmpresa				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoEmpleado				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
			objSaldosMovimientosFA.apoVoluntaria			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1003, fechaInicio, fechaFin);

			if(((String)(parametros.get("25"))).equals("Si")){
				objSaldosMovimientosFA.intApoEmpresa			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intApoEmpleado			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intApoVoluntaria			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intMovTransito			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intPagoExcedido			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intPrestamo				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intRecibidosPorPrestamo	+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
			}else{
				objSaldosMovimientosFA.intApoEmpresa			+= 0;
				objSaldosMovimientosFA.intApoEmpleado			+= 0;
				objSaldosMovimientosFA.intApoVoluntaria			+= 0;
				objSaldosMovimientosFA.intMovTransito			+= 0;
				objSaldosMovimientosFA.intPagoExcedido			+= 0;
				objSaldosMovimientosFA.intPrestamo				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intRecibidosPorPrestamo	+= 0;
			}

			objSaldosMovimientosFA.prestamo							+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision							+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
			objSaldosMovimientosFA.movTransito						+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
			objSaldosMovimientosFA.liquidacion						+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionLiquidacion				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroEmpresa					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipante				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroParticipanteVol			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1023, fechaInicio, fechaFin);

			objSaldosMovimientosFA.prepagoCapital					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
			objSaldosMovimientosFA.prepagoIntereses					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
			objSaldosMovimientosFA.pagoExcedido						+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
			objSaldosMovimientosFA.retiroPagoExcedido				+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
			if(sePublicanExt)
			{
				objSaldosMovimientosFA.aportacionExtraordinaria			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
				objSaldosMovimientosFA.intAportacionExtraordinaria	+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroExtraordinarias			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
			}

			objSaldosMovimientosFA.intRecPorDifLiquidacion			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionDepositosExtr			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionSeguro					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comisionAdministracion			+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision2                		+= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision3                		+= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision4                        	+= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
			objSaldosMovimientosFA.comision5                                += obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);

                        objSaldosMovimientosFA.comisionRetiro					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
			objSaldosMovimientosFA.premioAlAhorro					+= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
                        
                        objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                        objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
            }

		}catch(Exception e){
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" + idGrupo + "," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo );
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return objSaldosMovimientosFA;
	}



	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo con diferentes movimientos sin importar el estatus que tenga
		  de acuerdo a la parametrizacion en liquidaciones sin intereses, este metodo es solo para reporteo*/
		public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2(int idParticipante,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros,String plan) throws SQLException, NamingException, RemoteException {

			ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
			try{
                            boolean sePublicanExt = false;
                            if (tipoUsuario == 3 || tipoUsuario == 4) {
                                if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                                    sePublicanExt = true;
                                }
                            } else {
                                sePublicanExt = true;
                            }
				getConexion();
				ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
					"participantes.estadoDeRegistro = 1 AND " +
					"participantes.idParticipante = ? AND " +
					"participantes.idGrupo = ? AND " +
					"cuentas.idParticipante= participantes.idParticipante AND " +
					"cuentas.estadoDeRegistro = 1 AND " +
					"movimientos.idCuenta=cuentas.idCuenta AND " +
					"movimientos.tipo = ? AND " +
					"movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
					"movimientos.estadoDeRegistro =1");

				objSaldosMovimientosFA.apoEmpresa				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
				objSaldosMovimientosFA.apoEmpleado				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
				objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1003, fechaInicio, fechaFin);

				if(((String)(parametros.get("25"))).equals("Si")){
					objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intRecibidosPorPrestamo	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
				}else{
					objSaldosMovimientosFA.intApoEmpresa			= 0;
					objSaldosMovimientosFA.intApoEmpleado			= 0;
					objSaldosMovimientosFA.intApoVoluntaria			= 0;
					objSaldosMovimientosFA.intMovTransito			= 0;
					objSaldosMovimientosFA.intPagoExcedido			= 0;
					objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intRecibidosPorPrestamo	= 0;
				}

				objSaldosMovimientosFA.prestamo							= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comision							= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
				objSaldosMovimientosFA.movTransito						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
				objSaldosMovimientosFA.liquidacion						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionLiquidacion				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroEmpresa					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroParticipante				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroParticipanteVol			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
				objSaldosMovimientosFA.prepagoCapital					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
				objSaldosMovimientosFA.prepagoIntereses					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
				objSaldosMovimientosFA.pagoExcedido						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroPagoExcedido				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
				if(sePublicanExt)
				{
					objSaldosMovimientosFA.aportacionExtraordinaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                                        objSaldosMovimientosFA.retiroExtraordinarias			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
                                        objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
				}

				objSaldosMovimientosFA.intRecPorDifLiquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionDepositosExtr			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionSeguro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionAdministracion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comision2                		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.comision3                		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.comision4                        	= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.comision5                                = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);

                                objSaldosMovimientosFA.comisionRetiro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
				objSaldosMovimientosFA.premioAlAhorro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1025, fechaInicio, fechaFin);

                                objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);
                                
				ObjSaldosMovimientosFA contenidoClasificacion = new ObjSaldosMovimientosFA();
					if (!(((String) (parametros.get("93"))).equals("No")))
						contenidoClasificacion = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo,plan,idParticipante);
					else
						contenidoClasificacion = new ObjSaldosMovimientosFA();

					objSaldosMovimientosFA.region						= contenidoClasificacion.region;
					objSaldosMovimientosFA.sucursal						= contenidoClasificacion.sucursal;
					objSaldosMovimientosFA.nomina						= contenidoClasificacion.nomina;
					objSaldosMovimientosFA.contrato						= contenidoClasificacion.contrato;
					objSaldosMovimientosFA.tipoParticipante				= contenidoClasificacion.tipoParticipante;
					objSaldosMovimientosFA.puesto						= contenidoClasificacion.puesto;

			}catch(Exception e){
				e.printStackTrace();
				String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" + idParticipante + "," + idGrupo + "," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
				throw new SQLException("\n Error BD: " + metodo );
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return objSaldosMovimientosFA;
		}

	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo con diferentes movimientos sin importar el estatus que tenga
		  de acuerdo a la parametrizacion en liquidaciones sin intereses, este metodo es solo para reporteo*/
		public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2Info(int idParticipante,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros,String plan) throws SQLException, NamingException, RemoteException {

			ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
			try{
                            boolean sePublicanExt = false;
                            if (tipoUsuario == 3 || tipoUsuario == 4) {
                                if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                                    sePublicanExt = true;
                                }
                            } else {
                                sePublicanExt = true;
                            }
				getConexion();
				ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
					"participantes.estadoDeRegistro = 1 AND " +
					"participantes.idParticipante = ? AND " +
					"participantes.idGrupo = ? AND " +
					"cuentas.idParticipante= participantes.idParticipante AND " +
					"cuentas.estadoDeRegistro = 1 AND " +
					"movimientos.idCuenta=cuentas.idCuenta AND " +
					"movimientos.tipo = ? AND " +
					"movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
					"movimientos.estadoDeRegistro IN(1,3)");

				objSaldosMovimientosFA.apoEmpresa				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1001, fechaInicio, fechaFin);
				objSaldosMovimientosFA.apoEmpleado				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1002, fechaInicio, fechaFin);
				objSaldosMovimientosFA.apoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1003, fechaInicio, fechaFin);

				if(((String)(parametros.get("25"))).equals("Si")){
					objSaldosMovimientosFA.intApoEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1004, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intApoEmpleado			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1005, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intApoVoluntaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1006, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intMovTransito			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1012, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intPagoExcedido			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1021, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intRecibidosPorPrestamo	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1022, fechaInicio, fechaFin);
				}else{
					objSaldosMovimientosFA.intApoEmpresa			= 0;
					objSaldosMovimientosFA.intApoEmpleado			= 0;
					objSaldosMovimientosFA.intApoVoluntaria			= 0;
					objSaldosMovimientosFA.intMovTransito			= 0;
					objSaldosMovimientosFA.intPagoExcedido			= 0;
					objSaldosMovimientosFA.intPrestamo				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1008, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intRecibidosPorPrestamo	= 0;
				}

				objSaldosMovimientosFA.prestamo							= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1007, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comision							= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1009, fechaInicio, fechaFin);
				objSaldosMovimientosFA.movTransito						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1011, fechaInicio, fechaFin);
				objSaldosMovimientosFA.liquidacion						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1014, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionLiquidacion				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1033, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroEmpresa					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1016, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroParticipante				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1017, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroParticipanteVol			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1023, fechaInicio, fechaFin);
				objSaldosMovimientosFA.prepagoCapital					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1018, fechaInicio, fechaFin);
				objSaldosMovimientosFA.prepagoIntereses					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1019, fechaInicio, fechaFin);
				objSaldosMovimientosFA.pagoExcedido						= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1020, fechaInicio, fechaFin);
				objSaldosMovimientosFA.retiroPagoExcedido				= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1024, fechaInicio, fechaFin);
				if(sePublicanExt)
				{
					objSaldosMovimientosFA.aportacionExtraordinaria			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1026, fechaInicio, fechaFin);
					objSaldosMovimientosFA.intAportacionExtraordinaria	= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1027, fechaInicio, fechaFin);
                                        objSaldosMovimientosFA.retiroExtraordinarias			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1029, fechaInicio, fechaFin);
                                        objSaldosMovimientosFA.retiroIntExtraordinaria		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1042, fechaInicio, fechaFin);
				}

				objSaldosMovimientosFA.intRecPorDifLiquidacion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1028, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionDepositosExtr			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1030, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionSeguro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1031, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comisionAdministracion			= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1032, fechaInicio, fechaFin);
				objSaldosMovimientosFA.comision2                                = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1043, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.comision3                                = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1044, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.comision4                                = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1045, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.comision5                                = obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1046, fechaInicio, fechaFin);

                                objSaldosMovimientosFA.comisionRetiro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1034, fechaInicio, fechaFin);
				objSaldosMovimientosFA.premioAlAhorro					= obtenSaldoParcialParticipantePorPeriodo(ps,idParticipante, idGrupo, 1025, fechaInicio, fechaFin);
                                
                                objSaldosMovimientosFA.retiroIntEmpresa			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1035, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntEmpleado		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1036, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntEmpleadoVol		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1037, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntPagoExcedido		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1038, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntRecXPres		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1039, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroIntRecXLiq			= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1040, fechaInicio, fechaFin);
                                objSaldosMovimientosFA.retiroPremioAlAhorro		= obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, 1041, fechaInicio, fechaFin);

				ObjSaldosMovimientosFA contenidoClasificacion = new ObjSaldosMovimientosFA();
					if (!(((String) (parametros.get("93"))).equals("No")))
						contenidoClasificacion = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo,plan,idParticipante);
					else
						contenidoClasificacion = new ObjSaldosMovimientosFA();

					objSaldosMovimientosFA.region						= contenidoClasificacion.region;
					objSaldosMovimientosFA.sucursal						= contenidoClasificacion.sucursal;
					objSaldosMovimientosFA.nomina						= contenidoClasificacion.nomina;
					objSaldosMovimientosFA.contrato						= contenidoClasificacion.contrato;
					objSaldosMovimientosFA.tipoParticipante				= contenidoClasificacion.tipoParticipante;
					objSaldosMovimientosFA.puesto						= contenidoClasificacion.puesto;

			}catch(Exception e){
				e.printStackTrace();
				String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(" + idParticipante + "," + idGrupo + "," + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
				throw new SQLException("\n Error BD: " + metodo );
			}finally{
				returnConexion(conn,ps,rst,stmt);
			}
			return objSaldosMovimientosFA;
		}


	/*Metodo Agragado por Carlos Olaguibert 07 de Mayo del 2008*/
	/*Obtiene los saldos parciales de un participante de Fondos de Ahorro por periodo con diferentes movimientos sin importar el estatus que tenga
	  de acuerdo a la parametrizacion en liquidaciones sin intereses, este metodo es solo para reporteo*/
	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA3(int idCuenta, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException {

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try{
                    boolean sePublicanExt = false;
                    if (tipoUsuario == 3 || tipoUsuario == 4) {
                        if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                            sePublicanExt = true;
                        }
                    } else {
                        sePublicanExt = true;
                    }
			getConexion();
			ps = conn.prepareStatement("SELECT SUM(movimientos.monto),tipo \nFROM movimientos WHERE " +
				"idCuenta=? AND " +
				"fecha >= ? AND movimientos.fecha <= ? AND " +
				"estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo ");
			ps.setInt(1, idCuenta);
				ps.setLong(2, fechaInicio);
				ps.setLong(3, fechaFin);
				rst = ps.executeQuery();
				while(rst.next())
				{
					switch(rst.getInt(2))
					{
							case 1001:
								ofa.apoEmpresa = rst.getDouble(1);
								break;
							case 1002:
								ofa.apoEmpleado = rst.getDouble(1);
								break;
							case 1003:
								ofa.apoVoluntaria = rst.getDouble(1);
								break;
							case 1004:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpresa = rst.getDouble(1);
								else
									ofa.intApoEmpresa = 0;
								break;
							case 1005:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpleado = rst.getDouble(1);
								else
									ofa.intApoEmpleado = 0;
								break;
							case 1006:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoVoluntaria = rst.getDouble(1);
								else
									ofa.intApoVoluntaria = 0;
								break;
							case 1007:
								ofa.prestamo = rst.getDouble(1);
								break;
							case 1008:
								ofa.intPrestamo = rst.getDouble(1);
								break;
							case 1009:
								ofa.comision = rst.getDouble(1);
								break;
							case 1011:
								ofa.movTransito = rst.getDouble(1);
								break;
							case 1012:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intMovTransito = rst.getDouble(1);
								else
									ofa.intMovTransito = 0;
								break;
							case 1014:
								ofa.liquidacion	= rst.getDouble(1);
								break;
							case 1016:
								ofa.retiroEmpresa = rst.getDouble(1);
								break;
							case 1017:
								ofa.retiroParticipante = rst.getDouble(1);
								break;
							case 1018:
								ofa.prepagoCapital = rst.getDouble(1);
								break;
							case 1019:
								ofa.prepagoIntereses = rst.getDouble(1);
								break;
							case 1020:
								ofa.pagoExcedido = rst.getDouble(1);
								break;
							case 1021:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intPagoExcedido = rst.getDouble(1);
								else
									ofa.intPagoExcedido = 0;
								break;
							case 1022:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intRecibidosPorPrestamo = rst.getDouble(1);
								else
									ofa.intRecibidosPorPrestamo = 0;
								break;
							case 1023:
								ofa.retiroParticipanteVol = rst.getDouble(1);
								break;
							case 1024:
								ofa.retiroPagoExcedido = rst.getDouble(1);
								break;
							case 1025:
								ofa.premioAlAhorro = rst.getDouble(1);
								break;
							case 1026:
								if(sePublicanExt)
									ofa.aportacionExtraordinaria = rst.getDouble(1);
								else
									ofa.aportacionExtraordinaria = 0;
								break;
							case 1027:
								if(sePublicanExt)
									ofa.intAportacionExtraordinaria = rst.getDouble(1);
								else
									ofa.intAportacionExtraordinaria = 0;
								break;
							case 1028:
								ofa.intRecPorDifLiquidacion = rst.getDouble(1);
								break;
							case 1029:
                                                                if(sePublicanExt)
                                                                    ofa.retiroExtraordinarias = rst.getDouble(1);
								else
                                                                    ofa.retiroExtraordinarias = 0;
                                                                break;
							case 1030:
								ofa.comisionDepositosExtr = rst.getDouble(1);
								break;
							case 1031:
								ofa.comisionSeguro = rst.getDouble(1);
								break;
							case 1032:
								ofa.comisionAdministracion = rst.getDouble(1);
								break;
							case 1043:
								ofa.comision2 = rst.getDouble(1);
								break;
							case 1044:
								ofa.comision3 = rst.getDouble(1);
								break;
							case 1045:
								ofa.comision4 = rst.getDouble(1);
								break;
							case 1046:
								ofa.comision5 = rst.getDouble(1);
								break;
							case 1033:
								ofa.comisionLiquidacion = rst.getDouble(1);
								break;
							case 1034:
								ofa.comisionRetiro = rst.getDouble(1);
								break;
                                                            
                                                        case 1035:
								ofa.retiroIntEmpresa = rst.getDouble(1);
								break;
                                                        case 1036:
								ofa.retiroIntEmpleado = rst.getDouble(1);
								break;
                                                        case 1037:
								ofa.retiroIntEmpleadoVol = rst.getDouble(1);
								break;
                                                        case 1038:
								ofa.retiroIntPagoExcedido = rst.getDouble(1);
								break;
                                                        case 1039:
								ofa.retiroIntRecXPres = rst.getDouble(1);
								break;
                                                        case 1040:
								ofa.retiroIntRecXLiq = rst.getDouble(1);
								break;
                                                        case 1041:
								ofa.retiroPremioAlAhorro = rst.getDouble(1);
								break;
                                                        case 1042:
                                                                if(sePublicanExt)
                                                                    ofa.retiroIntExtraordinaria = rst.getDouble(1);
								else
                                                                    ofa.retiroIntExtraordinaria = 0;
                                                                break;
					}
				}


		}catch(Exception e){
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA3(" + idCuenta + fechaInicio + "," + fechaFin + ", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo );
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
		return ofa;
	}

	/***************/


	/*Obtiene los saldos parciales para una cuenta en un periodo especifico de acuerdo al estatus que tenga (reporte especifico)
	  considerando los intereses de los participantes activos en 0*/
	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha2(int
		idCuenta, long fechaInicio, long fechaFin, Hashtable parametros, int idGrupo, String plan, int idParticipante) throws
		SQLException, NamingException {
		PreparedStatement ps2 = null;

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try {
			getConexion();
			ps = conn.prepareStatement(
				"SELECT SUM(monto) \nFROM movimientos WHERE " +
				"idCuenta = ? AND tipo = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 1");
			ps2 = conn.prepareStatement(
						 "SELECT  cuentas.idParticipante, " +
						 " max(Decode(c.tipo, 1, c.descripcion, '-')) AS region, " +
						 " max(Decode(c.tipo, 2, c.descripcion, '-')) AS sucursal, " +
						 " max(Decode(c.tipo, 3, c.descripcion, '-')) AS nomina, " +
						 " max(Decode(c.tipo, 4, c.descripcion, '-')) AS contrato, " +
						 " max(Decode(c.tipo, 5, c.descripcion, '-')) AS participante, " +
						 " max(Decode(c.tipo, 6, c.descripcion, '-')) AS puesto " +
						 " \nFROM cuentas,participantes,clasificacionparticipante c " +
						 " WHERE " +
						 " participantes.idGrupo = ? " +
						 " AND participantes.idParticipante = ? " +
						 " AND participantes.idParticipante = cuentas.idParticipante " +
						 " AND participantes.estadoDeRegistro = 1 " +
						 " AND cuentas.plan = ? " +
						 " AND c.estadoderegistro = 1 " +
						 " AND cuentas.estadoDeRegistro = 1 " +
						 " AND c.idparticipante = participantes.idParticipante " +
						 " group by cuentas.idparticipante ");

			ofa.identificador = idCuenta;
			ofa.apoEmpresa						= obtenSaldoParcial(ps, idCuenta, 1001, fechaInicio, fechaFin);
			ofa.apoEmpleado						= obtenSaldoParcial(ps, idCuenta, 1002, fechaInicio, fechaFin);
			ofa.apoVoluntaria					= obtenSaldoParcial(ps, idCuenta, 1003, fechaInicio, fechaFin);

			if (((String) (parametros.get("25"))).equals("Si")) {
				ofa.intApoEmpresa				= obtenSaldoParcial(ps, idCuenta, 1004, fechaInicio, fechaFin);
				ofa.intApoEmpleado				= obtenSaldoParcial(ps, idCuenta, 1005, fechaInicio, fechaFin);
				ofa.intApoVoluntaria			= obtenSaldoParcial(ps, idCuenta, 1006, fechaInicio, fechaFin);
				ofa.intAportacionExtraordinaria		= obtenSaldoParcial(ps, idCuenta, 1027, fechaInicio, fechaFin);
				ofa.intPrestamo					= obtenSaldoParcial(ps, idCuenta, 1008, fechaInicio, fechaFin);
				ofa.intMovTransito				= obtenSaldoParcial(ps, idCuenta, 1012, fechaInicio, fechaFin);
				ofa.intPagoExcedido				= obtenSaldoParcial(ps, idCuenta, 1021, fechaInicio, fechaFin);
				ofa.intRecibidosPorPrestamo		= obtenSaldoParcial(ps, idCuenta, 1022, fechaInicio, fechaFin);
			} else {
				ofa.intApoEmpresa = 0;
				ofa.intApoEmpleado = 0;
				ofa.intApoVoluntaria = 0;
				ofa.intAportacionExtraordinaria = 0;
				ofa.intPrestamo = obtenSaldoParcial(ps, idCuenta, 1008,fechaInicio, fechaFin);
				ofa.intMovTransito = 0;
				ofa.intPagoExcedido = 0;
				ofa.intRecibidosPorPrestamo = 0;
			}
			ofa.prestamo						= obtenSaldoParcial(ps, idCuenta, 1007, fechaInicio, fechaFin);
			ofa.comision						= obtenSaldoParcial(ps, idCuenta, 1009, fechaInicio, fechaFin);
			ofa.movTransito						= obtenSaldoParcial(ps, idCuenta, 1011, fechaInicio, fechaFin);
			ofa.liquidacion						= obtenSaldoParcial(ps, idCuenta, 1014, fechaInicio, fechaFin);
			ofa.comisionLiquidacion				= obtenSaldoParcial(ps, idCuenta, 1033, fechaInicio, fechaFin);
			ofa.retiroEmpresa					= obtenSaldoParcial(ps, idCuenta, 1016, fechaInicio, fechaFin);
			ofa.retiroParticipante				= obtenSaldoParcial(ps, idCuenta, 1017, fechaInicio, fechaFin);
			ofa.retiroParticipanteVol			= obtenSaldoParcial(ps, idCuenta, 1023, fechaInicio, fechaFin);
			ofa.retiroExtraordinarias			= obtenSaldoParcial(ps, idCuenta, 1029, fechaInicio, fechaFin);
			ofa.prepagoCapital					= obtenSaldoParcial(ps, idCuenta, 1018, fechaInicio, fechaFin);
			ofa.prepagoIntereses				= obtenSaldoParcial(ps, idCuenta, 1019, fechaInicio, fechaFin);
			ofa.pagoExcedido					= obtenSaldoParcial(ps, idCuenta, 1020, fechaInicio, fechaFin);
			ofa.retiroPagoExcedido				= obtenSaldoParcial(ps, idCuenta, 1024, fechaInicio, fechaFin);
			ofa.aportacionExtraordinaria		= obtenSaldoParcial(ps, idCuenta, 1026, fechaInicio, fechaFin);

			ofa.intRecPorDifLiquidacion			= obtenSaldoParcial(ps, idCuenta, 1028, fechaInicio, fechaFin);
			ofa.comisionDepositosExtr			= obtenSaldoParcial(ps, idCuenta, 1030, fechaInicio, fechaFin);
			ofa.comisionSeguro					= obtenSaldoParcial(ps, idCuenta, 1031, fechaInicio, fechaFin);
			ofa.comisionAdministracion			= obtenSaldoParcial(ps, idCuenta, 1032, fechaInicio, fechaFin);
			ofa.comision2           			= obtenSaldoParcial(ps, idCuenta, 1043, fechaInicio, fechaFin);
			ofa.comision3           			= obtenSaldoParcial(ps, idCuenta, 1044, fechaInicio, fechaFin);
			ofa.comision4           			= obtenSaldoParcial(ps, idCuenta, 1045, fechaInicio, fechaFin);
			ofa.comision5           			= obtenSaldoParcial(ps, idCuenta, 1046, fechaInicio, fechaFin);
			ofa.comisionRetiro					= obtenSaldoParcial(ps, idCuenta, 1034, fechaInicio, fechaFin);
			ofa.premioAlAhorro					= obtenSaldoParcial(ps, idCuenta, 1025, fechaInicio, fechaFin);
                        
                        ofa.retiroIntEmpresa					= obtenSaldoParcial(ps, idCuenta, 1035, fechaInicio, fechaFin);
                        ofa.retiroIntEmpleado					= obtenSaldoParcial(ps, idCuenta, 1036, fechaInicio, fechaFin);
                        ofa.retiroIntEmpleadoVol				= obtenSaldoParcial(ps, idCuenta, 1037, fechaInicio, fechaFin);
                        ofa.retiroIntPagoExcedido				= obtenSaldoParcial(ps, idCuenta, 1038, fechaInicio, fechaFin);
                        ofa.retiroIntRecXPres					= obtenSaldoParcial(ps, idCuenta, 1039, fechaInicio, fechaFin);
                        ofa.retiroIntRecXLiq					= obtenSaldoParcial(ps, idCuenta, 1040, fechaInicio, fechaFin);
                        ofa.retiroPremioAlAhorro				= obtenSaldoParcial(ps, idCuenta, 1041, fechaInicio, fechaFin);
                        ofa.retiroIntExtraordinaria				= obtenSaldoParcial(ps, idCuenta, 1042, fechaInicio, fechaFin);

			//Si existe clasificacion
			if (!(((String) (parametros.get("93"))).equals("No"))) {
				ps2.setInt(1,idGrupo);
				ps2.setInt(2,idParticipante);
				ps2.setString(3,plan);

				rst = ps2.executeQuery();
				if(rst.next()){
					ofa.region = rst.getString(2);
					ofa.sucursal = rst.getString(3);
					ofa.nomina = rst.getString(4);
					ofa.contrato = rst.getString(5);
					ofa.tipoParticipante = rst.getString(6);
					ofa.puesto = rst.getString(7);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenTotalesParticipanteConFechaYEstatus(" +
				idCuenta + "," + fechaInicio + "," + fechaFin +
				", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return ofa;
	}/**/

	/*Metodo modificado para optimizacion de acceso a base de datos por
	 Carlos olaguibert 05/mayo/2008 */
	/*Obtiene los saldos parciales para una cuenta en un periodo especifico de acuerdo al estatus que tenga (reporte especifico)
	  considerando los intereses de los participantes activos en 0*/
	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3(int
		idCuenta, long fechaInicio, long fechaFin, Hashtable parametros) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try {
			getConexion();
			ps = conn.prepareStatement(
				"SELECT SUM(monto), tipo \nFROM movimientos WHERE " +
				"idCuenta = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo");

			ofa.identificador = idCuenta;
			ps.setInt(1, idCuenta);
				ps.setLong(2, fechaInicio);
				ps.setLong(3, fechaFin);
				rst = ps.executeQuery();
				while(rst.next())
				{
					switch(rst.getInt(2))
					{
							case 1001:
								ofa.apoEmpresa = rst.getDouble(1);
								break;
							case 1002:
								ofa.apoEmpleado = rst.getDouble(1);
								break;
							case 1003:
								ofa.apoVoluntaria = rst.getDouble(1);
								break;
							case 1004:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpresa = rst.getDouble(1);
								else
									ofa.intApoEmpresa = 0;
								break;
							case 1005:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpleado = rst.getDouble(1);
								else
									ofa.intApoEmpleado = 0;
								break;
							case 1006:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoVoluntaria = rst.getDouble(1);
								else
									ofa.intApoVoluntaria = 0;
								break;
							case 1007:
								ofa.prestamo = rst.getDouble(1);
								break;
							case 1008:
								ofa.intPrestamo = rst.getDouble(1);
								break;
							case 1009:
								ofa.comision = rst.getDouble(1);
								break;
							case 1011:
								ofa.movTransito = rst.getDouble(1);
								break;
							case 1012:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intMovTransito = rst.getDouble(1);
								else
									ofa.intMovTransito = 0;
								break;
							case 1014:
								ofa.liquidacion	= rst.getDouble(1);
								break;
							case 1016:
								ofa.retiroEmpresa = rst.getDouble(1);
								break;
							case 1017:
								ofa.retiroParticipante = rst.getDouble(1);
								break;
							case 1018:
								ofa.prepagoCapital = rst.getDouble(1);
								break;
							case 1019:
								ofa.prepagoIntereses = rst.getDouble(1);
								break;
							case 1020:
								ofa.pagoExcedido = rst.getDouble(1);
								break;
							case 1021:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intPagoExcedido = rst.getDouble(1);
								else
									ofa.intPagoExcedido = 0;
								break;
							case 1022:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intRecibidosPorPrestamo = rst.getDouble(1);
								else
									ofa.intRecibidosPorPrestamo = 0;
								break;
							case 1023:
								ofa.retiroParticipanteVol = rst.getDouble(1);
								break;
							case 1024:
								ofa.retiroPagoExcedido = rst.getDouble(1);
								break;
							case 1025:
								ofa.premioAlAhorro = rst.getDouble(1);
								break;
							case 1026:
								ofa.aportacionExtraordinaria = rst.getDouble(1);
								break;
							case 1027:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intAportacionExtraordinaria = rst.getDouble(1);
								else
									ofa.intAportacionExtraordinaria = 0;
								break;
							case 1028:
								ofa.intRecPorDifLiquidacion = rst.getDouble(1);
								break;
							case 1029:
								ofa.retiroExtraordinarias = rst.getDouble(1);
								break;
							case 1030:
								ofa.comisionDepositosExtr = rst.getDouble(1);
								break;
							case 1031:
								ofa.comisionSeguro = rst.getDouble(1);
								break;
							case 1032:
								ofa.comisionAdministracion = rst.getDouble(1);
								break;
                                                        case 1043:
								ofa.comision2 = rst.getDouble(1);
								break;
							case 1044:
								ofa.comision3 = rst.getDouble(1);
								break;
							case 1045:
								ofa.comision4 = rst.getDouble(1);
								break;
							case 1046:
								ofa.comision5 = rst.getDouble(1);
								break;
							case 1033:
								ofa.comisionLiquidacion = rst.getDouble(1);
								break;
							case 1034:
								ofa.comisionRetiro = rst.getDouble(1);
								break;
                                                            
                                                        case 1035:
								ofa.retiroIntEmpresa = rst.getDouble(1);
								break;
                                                        case 1036:
								ofa.retiroIntEmpleado = rst.getDouble(1);
								break;
                                                        case 1037:
								ofa.retiroIntEmpleadoVol = rst.getDouble(1);
								break;
                                                        case 1038:
								ofa.retiroIntPagoExcedido = rst.getDouble(1);
								break;
                                                        case 1039:
								ofa.retiroIntRecXPres = rst.getDouble(1);
								break;
                                                        case 1040:
								ofa.retiroIntRecXLiq = rst.getDouble(1);
								break;
                                                        case 1041:
								ofa.retiroPremioAlAhorro = rst.getDouble(1);
								break;
                                                        case 1042:
                                                                    ofa.retiroIntExtraordinaria = rst.getDouble(1);
                                                                break;
					}
				}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenTotalesParticipanteConFechaYEstatus(" +
				idCuenta + "," + fechaInicio + "," + fechaFin +
				", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return ofa;
	}

        	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3Info(int
		idCuenta, long fechaInicio, long fechaFin, Hashtable parametros) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try {
			getConexion();
			ps = conn.prepareStatement(
				"SELECT SUM(monto), tipo \nFROM movimientos WHERE " +
				"idCuenta = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 3 GROUP BY tipo ORDER BY tipo");

			ofa.identificador = idCuenta;
			ps.setInt(1, idCuenta);
				ps.setLong(2, fechaInicio);
				ps.setLong(3, fechaFin);
				rst = ps.executeQuery();
				while(rst.next())
				{
					switch(rst.getInt(2))
					{
							case 1001:
								ofa.apoEmpresa = rst.getDouble(1);
								break;
							case 1002:
								ofa.apoEmpleado = rst.getDouble(1);
								break;
							case 1003:
								ofa.apoVoluntaria = rst.getDouble(1);
								break;
							case 1004:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpresa = rst.getDouble(1);
								else
									ofa.intApoEmpresa = 0;
								break;
							case 1005:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpleado = rst.getDouble(1);
								else
									ofa.intApoEmpleado = 0;
								break;
							case 1006:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoVoluntaria = rst.getDouble(1);
								else
									ofa.intApoVoluntaria = 0;
								break;
							case 1007:
								ofa.prestamo = rst.getDouble(1);
								break;
							case 1008:
								ofa.intPrestamo = rst.getDouble(1);
								break;
							case 1009:
								ofa.comision = rst.getDouble(1);
								break;
							case 1011:
								ofa.movTransito = rst.getDouble(1);
								break;
							case 1012:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intMovTransito = rst.getDouble(1);
								else
									ofa.intMovTransito = 0;
								break;
							case 1014:
								ofa.liquidacion	= rst.getDouble(1);
								break;
							case 1016:
								ofa.retiroEmpresa = rst.getDouble(1);
								break;
							case 1017:
								ofa.retiroParticipante = rst.getDouble(1);
								break;
							case 1018:
								ofa.prepagoCapital = rst.getDouble(1);
								break;
							case 1019:
								ofa.prepagoIntereses = rst.getDouble(1);
								break;
							case 1020:
								ofa.pagoExcedido = rst.getDouble(1);
								break;
							case 1021:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intPagoExcedido = rst.getDouble(1);
								else
									ofa.intPagoExcedido = 0;
								break;
							case 1022:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intRecibidosPorPrestamo = rst.getDouble(1);
								else
									ofa.intRecibidosPorPrestamo = 0;
								break;
							case 1023:
								ofa.retiroParticipanteVol = rst.getDouble(1);
								break;
							case 1024:
								ofa.retiroPagoExcedido = rst.getDouble(1);
								break;
							case 1025:
								ofa.premioAlAhorro = rst.getDouble(1);
								break;
							case 1026:
								ofa.aportacionExtraordinaria = rst.getDouble(1);
								break;
							case 1027:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intAportacionExtraordinaria = rst.getDouble(1);
								else
									ofa.intAportacionExtraordinaria = 0;
								break;
							case 1028:
								ofa.intRecPorDifLiquidacion = rst.getDouble(1);
								break;
							case 1029:
								ofa.retiroExtraordinarias = rst.getDouble(1);
								break;
							case 1030:
								ofa.comisionDepositosExtr = rst.getDouble(1);
								break;
							case 1031:
								ofa.comisionSeguro = rst.getDouble(1);
								break;
							case 1032:
								ofa.comisionAdministracion = rst.getDouble(1);
								break;
                                                        case 1043:
								ofa.comision2 = rst.getDouble(1);
								break;
							case 1044:
								ofa.comision3 = rst.getDouble(1);
								break;
							case 1045:
								ofa.comision4 = rst.getDouble(1);
								break;
							case 1046:
								ofa.comision5 = rst.getDouble(1);
								break;
							case 1033:
								ofa.comisionLiquidacion = rst.getDouble(1);
								break;
							case 1034:
								ofa.comisionRetiro = rst.getDouble(1);
								break;
                                                            
                                                        case 1035:
								ofa.retiroIntEmpresa = rst.getDouble(1);
								break;
                                                        case 1036:
								ofa.retiroIntEmpleado = rst.getDouble(1);
								break;
                                                        case 1037:
								ofa.retiroIntEmpleadoVol = rst.getDouble(1);
								break;
                                                        case 1038:
								ofa.retiroIntPagoExcedido = rst.getDouble(1);
								break;
                                                        case 1039:
								ofa.retiroIntRecXPres = rst.getDouble(1);
								break;
                                                        case 1040:
								ofa.retiroIntRecXLiq = rst.getDouble(1);
								break;
                                                        case 1041:
								ofa.retiroPremioAlAhorro = rst.getDouble(1);
								break;
                                                        case 1042:
                                                                    ofa.retiroIntExtraordinaria = rst.getDouble(1);
                                                                break;
					}
				}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"ObjSaldosMovimientosFA obtenTotalesParticipanteConFechaYEstatus(" +
				idCuenta + "," + fechaInicio + "," + fechaFin +
				", Hashtable parametros)";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return ofa;
	}


	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3(int[] idCuentas, long fechaInicio, long fechaFin, Hashtable parametros) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try {
			getConexion();
			ps = conn.prepareStatement(
				"SELECT SUM(monto), tipo \nFROM movimientos WHERE " +
				"idCuenta = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo");

            int idCuenta = 0;
            for(int i=0; i<idCuentas.length; i++){
                idCuenta = idCuentas[i];
			ofa.identificador = idCuenta;
			ps.setInt(1, idCuenta);
				ps.setLong(2, fechaInicio);
				ps.setLong(3, fechaFin);
				rst = ps.executeQuery();
				while(rst.next())
				{
					switch(rst.getInt(2))
					{
							case 1001:
								ofa.apoEmpresa += rst.getDouble(1);
								break;
							case 1002:
								ofa.apoEmpleado += rst.getDouble(1);
								break;
							case 1003:
								ofa.apoVoluntaria += rst.getDouble(1);
								break;
							case 1004:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpresa += rst.getDouble(1);
								else
									ofa.intApoEmpresa += 0;
								break;
							case 1005:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpleado += rst.getDouble(1);
								else
									ofa.intApoEmpleado += 0;
								break;
							case 1006:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoVoluntaria += rst.getDouble(1);
								else
									ofa.intApoVoluntaria += 0;
								break;
							case 1007:
								ofa.prestamo += rst.getDouble(1);
								break;
							case 1008:
								ofa.intPrestamo += rst.getDouble(1);
								break;
							case 1009:
								ofa.comision += rst.getDouble(1);
								break;
							case 1011:
								ofa.movTransito += rst.getDouble(1);
								break;
							case 1012:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intMovTransito += rst.getDouble(1);
								else
									ofa.intMovTransito += 0;
								break;
							case 1014:
								ofa.liquidacion	+= rst.getDouble(1);
								break;
							case 1016:
								ofa.retiroEmpresa += rst.getDouble(1);
								break;
							case 1017:
								ofa.retiroParticipante += rst.getDouble(1);
								break;
							case 1018:
								ofa.prepagoCapital += rst.getDouble(1);
								break;
							case 1019:
								ofa.prepagoIntereses += rst.getDouble(1);
								break;
							case 1020:
								ofa.pagoExcedido += rst.getDouble(1);
								break;
							case 1021:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intPagoExcedido += rst.getDouble(1);
								else
									ofa.intPagoExcedido += 0;
								break;
							case 1022:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intRecibidosPorPrestamo += rst.getDouble(1);
								else
									ofa.intRecibidosPorPrestamo += 0;
								break;
							case 1023:
								ofa.retiroParticipanteVol += rst.getDouble(1);
								break;
							case 1024:
								ofa.retiroPagoExcedido += rst.getDouble(1);
								break;
							case 1025:
								ofa.premioAlAhorro += rst.getDouble(1);
								break;
							case 1026:
								ofa.aportacionExtraordinaria += rst.getDouble(1);
								break;
							case 1027:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intAportacionExtraordinaria += rst.getDouble(1);
								else
									ofa.intAportacionExtraordinaria += 0;
								break;
							case 1028:
								ofa.intRecPorDifLiquidacion += rst.getDouble(1);
								break;
							case 1029:
								ofa.retiroExtraordinarias += rst.getDouble(1);
								break;
							case 1030:
								ofa.comisionDepositosExtr += rst.getDouble(1);
								break;
							case 1031:
								ofa.comisionSeguro += rst.getDouble(1);
								break;
							case 1032:
								ofa.comisionAdministracion += rst.getDouble(1);
								break;
                                                        case 1043:
								ofa.comision2 += rst.getDouble(1);
								break;
							case 1044:
								ofa.comision3 += rst.getDouble(1);
								break;
							case 1045:
								ofa.comision4 += rst.getDouble(1);
								break;
							case 1046:
								ofa.comision5 += rst.getDouble(1);
								break;
							case 1033:
								ofa.comisionLiquidacion += rst.getDouble(1);
								break;
							case 1034:
								ofa.comisionRetiro += rst.getDouble(1);
								break;
                                                            
                                                        case 1035:
								ofa.retiroIntEmpresa = rst.getDouble(1);
								break;
                                                        case 1036:
								ofa.retiroIntEmpleado = rst.getDouble(1);
								break;
                                                        case 1037:
								ofa.retiroIntEmpleadoVol = rst.getDouble(1);
								break;
                                                        case 1038:
								ofa.retiroIntPagoExcedido = rst.getDouble(1);
								break;
                                                        case 1039:
								ofa.retiroIntRecXPres = rst.getDouble(1);
								break;
                                                        case 1040:
								ofa.retiroIntRecXLiq = rst.getDouble(1);
								break;
                                                        case 1041:
								ofa.retiroPremioAlAhorro = rst.getDouble(1);
								break;
                                                        case 1042:
                                                                    ofa.retiroIntExtraordinaria = rst.getDouble(1);
                                                                break;
					}
				}
            }
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return ofa;
	}

	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3Info(int[] idCuentas, long fechaInicio, long fechaFin, Hashtable parametros) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try {
			getConexion();
			ps = conn.prepareStatement(
				"SELECT SUM(monto), tipo \nFROM movimientos WHERE " +
				"idCuenta = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 3 GROUP BY tipo ORDER BY tipo");

            int idCuenta = 0;
            for(int i=0; i<idCuentas.length; i++){
                idCuenta = idCuentas[i];
			ofa.identificador = idCuenta;
			ps.setInt(1, idCuenta);
				ps.setLong(2, fechaInicio);
				ps.setLong(3, fechaFin);
				rst = ps.executeQuery();
				while(rst.next())
				{
					switch(rst.getInt(2))
					{
							case 1001:
								ofa.apoEmpresa += rst.getDouble(1);
								break;
							case 1002:
								ofa.apoEmpleado += rst.getDouble(1);
								break;
							case 1003:
								ofa.apoVoluntaria += rst.getDouble(1);
								break;
							case 1004:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpresa += rst.getDouble(1);
								else
									ofa.intApoEmpresa += 0;
								break;
							case 1005:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoEmpleado += rst.getDouble(1);
								else
									ofa.intApoEmpleado += 0;
								break;
							case 1006:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intApoVoluntaria += rst.getDouble(1);
								else
									ofa.intApoVoluntaria += 0;
								break;
							case 1007:
								ofa.prestamo += rst.getDouble(1);
								break;
							case 1008:
								ofa.intPrestamo += rst.getDouble(1);
								break;
							case 1009:
								ofa.comision += rst.getDouble(1);
								break;
							case 1011:
								ofa.movTransito += rst.getDouble(1);
								break;
							case 1012:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intMovTransito += rst.getDouble(1);
								else
									ofa.intMovTransito += 0;
								break;
							case 1014:
								ofa.liquidacion	+= rst.getDouble(1);
								break;
							case 1016:
								ofa.retiroEmpresa += rst.getDouble(1);
								break;
							case 1017:
								ofa.retiroParticipante += rst.getDouble(1);
								break;
							case 1018:
								ofa.prepagoCapital += rst.getDouble(1);
								break;
							case 1019:
								ofa.prepagoIntereses += rst.getDouble(1);
								break;
							case 1020:
								ofa.pagoExcedido += rst.getDouble(1);
								break;
							case 1021:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intPagoExcedido += rst.getDouble(1);
								else
									ofa.intPagoExcedido += 0;
								break;
							case 1022:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intRecibidosPorPrestamo += rst.getDouble(1);
								else
									ofa.intRecibidosPorPrestamo += 0;
								break;
							case 1023:
								ofa.retiroParticipanteVol += rst.getDouble(1);
								break;
							case 1024:
								ofa.retiroPagoExcedido += rst.getDouble(1);
								break;
							case 1025:
								ofa.premioAlAhorro += rst.getDouble(1);
								break;
							case 1026:
								ofa.aportacionExtraordinaria += rst.getDouble(1);
								break;
							case 1027:
								if (((String) (parametros.get("25"))).equals("Si"))
									ofa.intAportacionExtraordinaria += rst.getDouble(1);
								else
									ofa.intAportacionExtraordinaria += 0;
								break;
							case 1028:
								ofa.intRecPorDifLiquidacion += rst.getDouble(1);
								break;
							case 1029:
								ofa.retiroExtraordinarias += rst.getDouble(1);
								break;
							case 1030:
								ofa.comisionDepositosExtr += rst.getDouble(1);
								break;
							case 1031:
								ofa.comisionSeguro += rst.getDouble(1);
								break;
							case 1032:
								ofa.comisionAdministracion += rst.getDouble(1);
								break;
                                                        case 1043:
								ofa.comision2 += rst.getDouble(1);
								break;
							case 1044:
								ofa.comision3 += rst.getDouble(1);
								break;
							case 1045:
								ofa.comision4 += rst.getDouble(1);
								break;
							case 1046:
								ofa.comision5 += rst.getDouble(1);
								break;
							case 1033:
								ofa.comisionLiquidacion += rst.getDouble(1);
								break;
							case 1034:
								ofa.comisionRetiro += rst.getDouble(1);
								break;
                                                            
                                                        case 1035:
								ofa.retiroIntEmpresa = rst.getDouble(1);
								break;
                                                        case 1036:
								ofa.retiroIntEmpleado = rst.getDouble(1);
								break;
                                                        case 1037:
								ofa.retiroIntEmpleadoVol = rst.getDouble(1);
								break;
                                                        case 1038:
								ofa.retiroIntPagoExcedido = rst.getDouble(1);
								break;
                                                        case 1039:
								ofa.retiroIntRecXPres = rst.getDouble(1);
								break;
                                                        case 1040:
								ofa.retiroIntRecXLiq = rst.getDouble(1);
								break;
                                                        case 1041:
								ofa.retiroPremioAlAhorro = rst.getDouble(1);
								break;
                                                        case 1042:
                                                                    ofa.retiroIntExtraordinaria = rst.getDouble(1);
                                                                break;
					}
				}
            }
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return ofa;
	}


	public ObjSaldosMovimientosFA obtenDatosAdicionalesTotalesParticipanteConFecha(int idGrupo, String plan, int idParticipante) throws
		SQLException, NamingException {
		PreparedStatement ps2 = null;

		ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
		try {
			getConexion();
			ps2 = conn.prepareStatement(
						 "SELECT  cuentas.idParticipante, " +
						 " max(Decode(c.tipo, 1, c.descripcion, '-')) AS region, " +
						 " max(Decode(c.tipo, 2, c.descripcion, '-')) AS sucursal, " +
						 " max(Decode(c.tipo, 3, c.descripcion, '-')) AS nomina, " +
						 " max(Decode(c.tipo, 4, c.descripcion, '-')) AS contrato, " +
						 " max(Decode(c.tipo, 5, c.descripcion, '-')) AS participante, " +
						 " max(Decode(c.tipo, 6, c.descripcion, '-')) AS puesto " +
						 " \nFROM cuentas,participantes,clasificacionparticipante c " +
						 " WHERE " +
						 " participantes.idGrupo = ? " +
						 " AND participantes.idParticipante = ? " +
						 " AND participantes.idParticipante = cuentas.idParticipante " +
						 " AND participantes.estadoDeRegistro = 1 " +
						 " AND cuentas.plan = ? " +
						 " AND c.estadoderegistro = 1 " +
						 " AND cuentas.estadoDeRegistro = 1 " +
						 " AND c.idparticipante = participantes.idParticipante " +
						 " group by cuentas.idparticipante ");
				ps2.setInt(1,idGrupo);
				ps2.setInt(2,idParticipante);
				ps2.setString(3,plan);

				rst = ps2.executeQuery();
				if(rst.next()){
					ofa.region = rst.getString(2);
					ofa.sucursal = rst.getString(3);
					ofa.nomina = rst.getString(4);
					ofa.contrato = rst.getString(5);
					ofa.tipoParticipante = rst.getString(6);
					ofa.puesto = rst.getString(7);
				}
		} catch (Exception e) {
					e.printStackTrace();
					String metodo =
						"ObjSaldosMovimientosFA obtenDatosAdicionalesTotalesParticipanteConFecha()";
					throw new SQLException("\n Error BD: " + metodo);
				} finally {
					returnConexion(conn, ps2, rst, stmt);
				}
				return ofa;
	}

	/**************/


	/*Obtiene el saldo parcial de un tipo de movimiento para un grupo para todos los participantes*/
	public double obtenSaldoParcialGrupoPorPeriodoTodos(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante=cuentas.idParticipante AND " +
				"participantes.idGrupo=" + idGrupo +
				" AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.tipo=" + idTipoMovimiento +
				" AND " +
				"movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <=" + fechaFin +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}

	/*Obtiene el saldo parcial de un tipo de movimiento para un grupo para todos los participantes*/
	public double obtenSaldoParcialGrupoPorPeriodoTodosSeg(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin, String patronClasificacion) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante=cuentas.idParticipante AND " +
				"participantes.idGrupo=" + idGrupo +
                                " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' " +
				" AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.tipo=" + idTipoMovimiento +
				" AND " +
				"movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <=" + fechaFin +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}

	/*Obtiene el saldo parcial de un tipo de movimiento para un grupo para los participantes liquidados*/
	public double obtenSaldoParcialGrupoPorPeriodoLiquidados(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante=cuentas.idParticipante AND " +
				"participantes.idGrupo=" + idGrupo + " AND " +
				"(cuentas.estatus='3' OR cuentas.estatus>300) AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo=" + idTipoMovimiento + " AND " +
				"movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <=" + fechaFin +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}

	/*Obtiene el saldo parcial de un tipo de movimiento para un grupo para los participantes liquidados*/
	public double obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();

                        String consulta = "SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante=cuentas.idParticipante AND " +
				"participantes.idGrupo=" + idGrupo + " AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
                                "cuentas.idCuenta IN(SELECT cuentas.idcuenta \nFROM participantes,cuentas,movimientos WHERE " +
" participantes.fechadeingreso <= " + fechaFin + " AND " +
" participantes.idgrupo = " + idGrupo + " AND " +
" participantes.estadoderegistro = 1 AND " +
" participantes.idparticipante = cuentas.idparticipante AND " +
" cuentas.estadoderegistro = 1 AND " +
" cuentas.idcuenta = movimientos.idcuenta AND " +
" movimientos.tipo = 1014 AND movimientos.fecha <= " + fechaFin + " AND " +
" movimientos.estadoderegistro = 1) AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo=" + idTipoMovimiento + " AND " +
				"movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <=" + fechaFin +
				" AND movimientos.estadoDeRegistro = 1";
                        //System.out.println("consulta: " + consulta);
			rst = stmt.executeQuery(consulta);

			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}

	/*Obtiene el saldo parcial de un tipo de movimiento para un grupo para los participantes liquidados*/
	public double obtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin, String patronClasificacion) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();

                        String consulta = "SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idParticipante=cuentas.idParticipante AND " +
				"participantes.idGrupo=" + idGrupo + " AND " +
                                "participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND"+
				"cuentas.estadoDeRegistro = 1 AND " +
                                "cuentas.idCuenta IN(SELECT cuentas.idcuenta \nFROM participantes,cuentas,movimientos WHERE " +
" participantes.fechadeingreso <= " + fechaFin + " AND " +
" participantes.idgrupo = " + idGrupo + " AND " +
" participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND "+
" participantes.estadoderegistro = 1 AND " +
" participantes.idparticipante = cuentas.idparticipante AND " +
" cuentas.estadoderegistro = 1 AND " +
" cuentas.idcuenta = movimientos.idcuenta AND " +
" movimientos.tipo = 1014 AND movimientos.fecha <= " + fechaFin + " AND " +
" movimientos.estadoderegistro = 1) AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.tipo=" + idTipoMovimiento + " AND " +
				"movimientos.fecha >= " + fechaInicio +
				" AND movimientos.fecha <=" + fechaFin +
				" AND movimientos.estadoDeRegistro = 1";
                        //System.out.println("consulta: " + consulta);
			rst = stmt.executeQuery(consulta);

			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}

	/*Obtiene el saldo parcial de un tipo de movimiento para un participante*/
	public double obtenSaldoCuentaPorTipo(int idCuenta, int idTipoMovimiento) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT sum(monto) \nFROM movimientos WHERE " +
				"movimientos.idCuenta = " + idCuenta +
				" AND movimientos.tipo= " + idTipoMovimiento +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double (" + idCuenta + "," + idTipoMovimiento + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}

	/*Obtiene el saldo parcial de un tipo de movimiento para un participante*/
	public double obtenSaldoCuentaPorTipo(int idCuenta, int idTipoMovimiento, int idReferencia) throws
		SQLException, NamingException {

		double saldo = 0.0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT sum(monto) \nFROM movimientos WHERE " +
				"movimientos.idCuenta = " + idCuenta +
				" AND movimientos.tipo= " + idTipoMovimiento +
				" AND movimientos.estadoDeRegistro = 1 AND movimientos.saldo = " + idReferencia);

			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double (" + idCuenta + "," + idTipoMovimiento + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return saldo;
	}        

	/*Obtiene los saldos parciales para una cuenta*/
	public ObjSaldosMovimientosFA obtenTotalesParticipante(int idCuenta) throws
		SQLException, NamingException {
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";
		try {
			getConexion();

			ps = conn.prepareStatement(
				"SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
				" idCuenta = ? AND estadoDeRegistro = 1 " +
                " group by tipo");
            ps.setInt(1, idCuenta);
            rst = ps.executeQuery();
			objSaldosMovimientosFA.identificador = idCuenta;
            while(rst.next()){
                tipo = rst.getString("tipo");
				if(tipo.equals("1001")){
					objSaldosMovimientosFA.apoEmpresa 					= rst.getDouble(1);
				}else if(tipo.equals("1002")){
					objSaldosMovimientosFA.apoEmpleado 					= rst.getDouble(1);
				}else if(tipo.equals("1003")){
					objSaldosMovimientosFA.apoVoluntaria 				= rst.getDouble(1);
				}else if(tipo.equals("1004")){
					objSaldosMovimientosFA.intApoEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1005")){
					objSaldosMovimientosFA.intApoEmpleado 				= rst.getDouble(1);
				}else if(tipo.equals("1006")){
					objSaldosMovimientosFA.intApoVoluntaria 			= rst.getDouble(1);
				}else if(tipo.equals("1012")){
					objSaldosMovimientosFA.intMovTransito 				= rst.getDouble(1);
				}else if(tipo.equals("1008")){
					objSaldosMovimientosFA.intPrestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1021")){
					objSaldosMovimientosFA.intPagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1022")){
					objSaldosMovimientosFA.intRecibidosPorPrestamo 		= rst.getDouble(1);
				}else if(tipo.equals("1007")){
					objSaldosMovimientosFA.prestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1009")){
					objSaldosMovimientosFA.comision 					= rst.getDouble(1);
				}else if(tipo.equals("1011")){
					objSaldosMovimientosFA.movTransito 					= rst.getDouble(1);
				}else if(tipo.equals("1014")){
					objSaldosMovimientosFA.liquidacion 					= rst.getDouble(1);
				}else if(tipo.equals("1033")){
					objSaldosMovimientosFA.comisionLiquidacion			= rst.getDouble(1);
				}else if(tipo.equals("1016")){
					objSaldosMovimientosFA.retiroEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1017")){
					objSaldosMovimientosFA.retiroParticipante 			= rst.getDouble(1);
				}else if(tipo.equals("1023")){
					objSaldosMovimientosFA.retiroParticipanteVol 		= rst.getDouble(1);
				}else if(tipo.equals("1029")){
					objSaldosMovimientosFA.retiroExtraordinarias 		= rst.getDouble(1);
				}else if(tipo.equals("1018")){
					objSaldosMovimientosFA.prepagoCapital 				= rst.getDouble(1);
				}else if(tipo.equals("1019")){
					objSaldosMovimientosFA.prepagoIntereses 			= rst.getDouble(1);
				}else if(tipo.equals("1020")){
					objSaldosMovimientosFA.pagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1024")){
					objSaldosMovimientosFA.retiroPagoExcedido 			= rst.getDouble(1);
				}else if(tipo.equals("1026")){
					objSaldosMovimientosFA.aportacionExtraordinaria		= rst.getDouble(1);
				}else if(tipo.equals("1027")){
					objSaldosMovimientosFA.intAportacionExtraordinaria	= rst.getDouble(1);
				}else if(tipo.equals("1028")){
					objSaldosMovimientosFA.intRecPorDifLiquidacion		= rst.getDouble(1);
				}else if(tipo.equals("1030")){
					objSaldosMovimientosFA.comisionDepositosExtr		= rst.getDouble(1);
				}else if(tipo.equals("1031")){
					objSaldosMovimientosFA.comisionSeguro				= rst.getDouble(1);
				}else if(tipo.equals("1032")){
					objSaldosMovimientosFA.comisionAdministracion		= rst.getDouble(1);
                                }else if(tipo.equals("1043")){
                                        objSaldosMovimientosFA.comision2                        = rst.getDouble(1);
                                }else if(tipo.equals("1044")){
                                        objSaldosMovimientosFA.comision3                        = rst.getDouble(1);
                                }else if(tipo.equals("1045")){
                                        objSaldosMovimientosFA.comision4                        = rst.getDouble(1);
                                }else if(tipo.equals("1046")){
                                        objSaldosMovimientosFA.comision5                        = rst.getDouble(1);
				}else if(tipo.equals("1034")){
					objSaldosMovimientosFA.comisionRetiro				= rst.getDouble(1);
				}else if(tipo.equals("1025")){
					objSaldosMovimientosFA.premioAlAhorro				= rst.getDouble(1);
				}
                                
                                else if(tipo.equals("1035")){
					objSaldosMovimientosFA.retiroIntEmpresa				= rst.getDouble(1);
				}else if(tipo.equals("1036")){
					objSaldosMovimientosFA.retiroIntEmpleado			= rst.getDouble(1);
				}else if(tipo.equals("1037")){
					objSaldosMovimientosFA.retiroIntEmpleadoVol			= rst.getDouble(1);
				}else if(tipo.equals("1038")){
					objSaldosMovimientosFA.retiroIntPagoExcedido		= rst.getDouble(1);
				}else if(tipo.equals("1039")){
					objSaldosMovimientosFA.retiroIntRecXPres			= rst.getDouble(1);
				}else if(tipo.equals("1040")){
					objSaldosMovimientosFA.retiroIntRecXLiq				= rst.getDouble(1);
				}else if(tipo.equals("1041")){
					objSaldosMovimientosFA.retiroPremioAlAhorro			= rst.getDouble(1);
				}else if(tipo.equals("1042")){
					objSaldosMovimientosFA.retiroIntExtraordinaria		= rst.getDouble(1);
				}

            }


		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenTotalesParticipante(" +
							idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}



	/*Obtiene los saldos parciales para una cuenta*/
	public ObjSaldosMovimientosFA obtenTotalesParticipanteYF(int idCuenta,long fecha) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";
		try {
			getConexion();

			ps = conn.prepareStatement(
				"SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
				" idCuenta = ? AND estadoDeRegistro = 1 AND fecha <= ? " +
                " group by tipo");
            ps.setInt(1, idCuenta);
            ps.setLong(2, fecha);

            rst = ps.executeQuery();
			objSaldosMovimientosFA.identificador = idCuenta;
            while(rst.next()){
                tipo = rst.getString("tipo");
				if(tipo.equals("1001")){
					objSaldosMovimientosFA.apoEmpresa 					= rst.getDouble(1);
				}else if(tipo.equals("1002")){
					objSaldosMovimientosFA.apoEmpleado 					= rst.getDouble(1);
				}else if(tipo.equals("1003")){
					objSaldosMovimientosFA.apoVoluntaria 				= rst.getDouble(1);
				}else if(tipo.equals("1004")){
					objSaldosMovimientosFA.intApoEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1005")){
					objSaldosMovimientosFA.intApoEmpleado 				= rst.getDouble(1);
				}else if(tipo.equals("1006")){
					objSaldosMovimientosFA.intApoVoluntaria 			= rst.getDouble(1);
				}else if(tipo.equals("1012")){
					objSaldosMovimientosFA.intMovTransito 				= rst.getDouble(1);
				}else if(tipo.equals("1008")){
					objSaldosMovimientosFA.intPrestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1021")){
					objSaldosMovimientosFA.intPagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1022")){
					objSaldosMovimientosFA.intRecibidosPorPrestamo 		= rst.getDouble(1);
				}else if(tipo.equals("1007")){
					objSaldosMovimientosFA.prestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1009")){
					objSaldosMovimientosFA.comision 					= rst.getDouble(1);
				}else if(tipo.equals("1011")){
					objSaldosMovimientosFA.movTransito 					= rst.getDouble(1);
				}else if(tipo.equals("1014")){
					objSaldosMovimientosFA.liquidacion 					= rst.getDouble(1);
				}else if(tipo.equals("1033")){
					objSaldosMovimientosFA.comisionLiquidacion			= rst.getDouble(1);
				}else if(tipo.equals("1016")){
					objSaldosMovimientosFA.retiroEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1017")){
					objSaldosMovimientosFA.retiroParticipante 			= rst.getDouble(1);
				}else if(tipo.equals("1023")){
					objSaldosMovimientosFA.retiroParticipanteVol 		= rst.getDouble(1);
				}else if(tipo.equals("1029")){
					objSaldosMovimientosFA.retiroExtraordinarias 		= rst.getDouble(1);
				}else if(tipo.equals("1018")){
					objSaldosMovimientosFA.prepagoCapital 				= rst.getDouble(1);
				}else if(tipo.equals("1019")){
					objSaldosMovimientosFA.prepagoIntereses 			= rst.getDouble(1);
				}else if(tipo.equals("1020")){
					objSaldosMovimientosFA.pagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1024")){
					objSaldosMovimientosFA.retiroPagoExcedido 			= rst.getDouble(1);
				}else if(tipo.equals("1026")){
					objSaldosMovimientosFA.aportacionExtraordinaria		= rst.getDouble(1);
				}else if(tipo.equals("1027")){
					objSaldosMovimientosFA.intAportacionExtraordinaria	= rst.getDouble(1);
				}else if(tipo.equals("1028")){
					objSaldosMovimientosFA.intRecPorDifLiquidacion		= rst.getDouble(1);
				}else if(tipo.equals("1030")){
					objSaldosMovimientosFA.comisionDepositosExtr		= rst.getDouble(1);
				}else if(tipo.equals("1031")){
					objSaldosMovimientosFA.comisionSeguro				= rst.getDouble(1);
				}else if(tipo.equals("1032")){
					objSaldosMovimientosFA.comisionAdministracion		= rst.getDouble(1);
                                }else if(tipo.equals("1043")){
                                        objSaldosMovimientosFA.comision2                        = rst.getDouble(1);
                                }else if(tipo.equals("1044")){
                                        objSaldosMovimientosFA.comision3                        = rst.getDouble(1);
                                }else if(tipo.equals("1045")){
                                        objSaldosMovimientosFA.comision4                        = rst.getDouble(1);
                                }else if(tipo.equals("1046")){
                                        objSaldosMovimientosFA.comision5                        = rst.getDouble(1);
				}else if(tipo.equals("1034")){
					objSaldosMovimientosFA.comisionRetiro				= rst.getDouble(1);
				}else if(tipo.equals("1025")){
					objSaldosMovimientosFA.premioAlAhorro				= rst.getDouble(1);
				}
                                
                                else if(tipo.equals("1035")){
					objSaldosMovimientosFA.retiroIntEmpresa				= rst.getDouble(1);
				}else if(tipo.equals("1036")){
					objSaldosMovimientosFA.retiroIntEmpleado			= rst.getDouble(1);
				}else if(tipo.equals("1037")){
					objSaldosMovimientosFA.retiroIntEmpleadoVol			= rst.getDouble(1);
				}else if(tipo.equals("1038")){
					objSaldosMovimientosFA.retiroIntPagoExcedido		= rst.getDouble(1);
				}else if(tipo.equals("1039")){
					objSaldosMovimientosFA.retiroIntRecXPres			= rst.getDouble(1);
				}else if(tipo.equals("1040")){
					objSaldosMovimientosFA.retiroIntRecXLiq				= rst.getDouble(1);
				}else if(tipo.equals("1041")){
					objSaldosMovimientosFA.retiroPremioAlAhorro			= rst.getDouble(1);
				}else if(tipo.equals("1042")){
					objSaldosMovimientosFA.retiroIntExtraordinaria		= rst.getDouble(1);
				}

            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenTotalesParticipante(" +
							idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

	/*Obtiene los saldos parciales para una cuenta*/
	public ObjSaldosMovimientosFA obtenTotalesParticipanteCFecha(int idCuenta,long fechaInicio, long fechaFin) throws
		SQLException, NamingException {

		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";
		try {
			getConexion();

			ps = conn.prepareStatement(
				"SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
				" idCuenta = ? AND estadoDeRegistro = 1 AND fecha >= " + fechaInicio + " AND fecha <= " + fechaFin +
                " group by tipo");
            ps.setInt(1, idCuenta);
            rst = ps.executeQuery();
			objSaldosMovimientosFA.identificador = idCuenta;
            while(rst.next()){
                tipo = rst.getString("tipo");
				if(tipo.equals("1001")){
					objSaldosMovimientosFA.apoEmpresa 					= rst.getDouble(1);
				}else if(tipo.equals("1002")){
					objSaldosMovimientosFA.apoEmpleado 					= rst.getDouble(1);
				}else if(tipo.equals("1003")){
					objSaldosMovimientosFA.apoVoluntaria 				= rst.getDouble(1);
				}else if(tipo.equals("1004")){
					objSaldosMovimientosFA.intApoEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1005")){
					objSaldosMovimientosFA.intApoEmpleado 				= rst.getDouble(1);
				}else if(tipo.equals("1006")){
					objSaldosMovimientosFA.intApoVoluntaria 			= rst.getDouble(1);
				}else if(tipo.equals("1012")){
					objSaldosMovimientosFA.intMovTransito 				= rst.getDouble(1);
				}else if(tipo.equals("1008")){
					objSaldosMovimientosFA.intPrestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1021")){
					objSaldosMovimientosFA.intPagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1022")){
					objSaldosMovimientosFA.intRecibidosPorPrestamo 		= rst.getDouble(1);
				}else if(tipo.equals("1007")){
					objSaldosMovimientosFA.prestamo 					= rst.getDouble(1);
				}else if(tipo.equals("1009")){
					objSaldosMovimientosFA.comision 					= rst.getDouble(1);
				}else if(tipo.equals("1011")){
					objSaldosMovimientosFA.movTransito 					= rst.getDouble(1);
				}else if(tipo.equals("1014")){
					objSaldosMovimientosFA.liquidacion 					= rst.getDouble(1);
				}else if(tipo.equals("1033")){
					objSaldosMovimientosFA.comisionLiquidacion			= rst.getDouble(1);
				}else if(tipo.equals("1016")){
					objSaldosMovimientosFA.retiroEmpresa 				= rst.getDouble(1);
				}else if(tipo.equals("1017")){
					objSaldosMovimientosFA.retiroParticipante 			= rst.getDouble(1);
				}else if(tipo.equals("1023")){
					objSaldosMovimientosFA.retiroParticipanteVol 		= rst.getDouble(1);
				}else if(tipo.equals("1029")){
					objSaldosMovimientosFA.retiroExtraordinarias 		= rst.getDouble(1);
				}else if(tipo.equals("1018")){
					objSaldosMovimientosFA.prepagoCapital 				= rst.getDouble(1);
				}else if(tipo.equals("1019")){
					objSaldosMovimientosFA.prepagoIntereses 			= rst.getDouble(1);
				}else if(tipo.equals("1020")){
					objSaldosMovimientosFA.pagoExcedido 				= rst.getDouble(1);
				}else if(tipo.equals("1024")){
					objSaldosMovimientosFA.retiroPagoExcedido 			= rst.getDouble(1);
				}else if(tipo.equals("1026")){
					objSaldosMovimientosFA.aportacionExtraordinaria		= rst.getDouble(1);
				}else if(tipo.equals("1027")){
					objSaldosMovimientosFA.intAportacionExtraordinaria	= rst.getDouble(1);
				}else if(tipo.equals("1028")){
					objSaldosMovimientosFA.intRecPorDifLiquidacion		= rst.getDouble(1);
				}else if(tipo.equals("1030")){
					objSaldosMovimientosFA.comisionDepositosExtr		= rst.getDouble(1);
				}else if(tipo.equals("1031")){
					objSaldosMovimientosFA.comisionSeguro				= rst.getDouble(1);
				}else if(tipo.equals("1032")){
					objSaldosMovimientosFA.comisionAdministracion		= rst.getDouble(1);
                                }else if(tipo.equals("1043")){
                                        objSaldosMovimientosFA.comision2                        = rst.getDouble(1);
                                }else if(tipo.equals("1044")){
                                        objSaldosMovimientosFA.comision3                        = rst.getDouble(1);
                                }else if(tipo.equals("1045")){
                                        objSaldosMovimientosFA.comision4                        = rst.getDouble(1);
                                }else if(tipo.equals("1046")){
                                        objSaldosMovimientosFA.comision5                        = rst.getDouble(1);
				}else if(tipo.equals("1034")){
					objSaldosMovimientosFA.comisionRetiro				= rst.getDouble(1);
				}else if(tipo.equals("1025")){
					objSaldosMovimientosFA.premioAlAhorro				= rst.getDouble(1);
				}
                                
                                else if(tipo.equals("1035")){
					objSaldosMovimientosFA.retiroIntEmpresa				= rst.getDouble(1);
				}else if(tipo.equals("1036")){
					objSaldosMovimientosFA.retiroIntEmpleado			= rst.getDouble(1);
				}else if(tipo.equals("1037")){
					objSaldosMovimientosFA.retiroIntEmpleadoVol			= rst.getDouble(1);
				}else if(tipo.equals("1038")){
					objSaldosMovimientosFA.retiroIntPagoExcedido		= rst.getDouble(1);
				}else if(tipo.equals("1039")){
					objSaldosMovimientosFA.retiroIntRecXPres			= rst.getDouble(1);
				}else if(tipo.equals("1040")){
					objSaldosMovimientosFA.retiroIntRecXLiq				= rst.getDouble(1);
				}else if(tipo.equals("1041")){
					objSaldosMovimientosFA.retiroPremioAlAhorro			= rst.getDouble(1);
				}else if(tipo.equals("1042")){
					objSaldosMovimientosFA.retiroIntExtraordinaria		= rst.getDouble(1);
				}

            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenTotalesParticipante(" +
							idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return objSaldosMovimientosFA;
	}

	/*Obtiene los saldos parciales para una cuenta*/
    public ObjSaldosMovimientosFA obtenTotalesParticipanteConRefPrestamo(int idCuenta, int idReferencia, long fechaInicio, long fechaFin) throws SQLException, NamingException {

        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";

        try{
            getConexion();

            objSaldosMovimientosFA.identificador = idCuenta;

            ps = conn.prepareStatement("SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 AND saldo = ? AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicio) + " AND fecha <=" + fechaFin  + 
                                        " group by tipo");
            ps.setInt(1, idCuenta);
            ps.setInt(2, idReferencia);
            rst = ps.executeQuery();

            while(rst.next()){
                tipo = rst.getString("tipo");

                if(tipo.equals("1007")){
                    objSaldosMovimientosFA.prestamo 			= rst.getDouble(1);
		}else if(tipo.equals("1008")){
                    objSaldosMovimientosFA.intPrestamo 			= rst.getDouble(1);
		}else if(tipo.equals("1018")){
                    objSaldosMovimientosFA.prepagoCapital 		= rst.getDouble(1);
		}else if(tipo.equals("1019")){
                    objSaldosMovimientosFA.prepagoIntereses 		= rst.getDouble(1);
		}
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return objSaldosMovimientosFA;
    }




	/*Obtiene los saldos parciales para una cuenta*/
    public ObjSaldosMovimientosFA obtenTotalesParticipanteConRefPrestamo(int idCuenta, int idReferencia) throws SQLException, NamingException {

        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";

        try{
            getConexion();

            objSaldosMovimientosFA.identificador = idCuenta;

            ps = conn.prepareStatement("SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 AND saldo = ? " +
                                        " group by tipo");
            ps.setInt(1, idCuenta);
            ps.setInt(2, idReferencia);
            rst = ps.executeQuery();

            while(rst.next()){
                tipo = rst.getString("tipo");

                if(tipo.equals("1007")){
                    objSaldosMovimientosFA.prestamo 			= rst.getDouble(1);
		}else if(tipo.equals("1008")){
                    objSaldosMovimientosFA.intPrestamo 			= rst.getDouble(1);
		}else if(tipo.equals("1018")){
                    objSaldosMovimientosFA.prepagoCapital 		= rst.getDouble(1);
		}else if(tipo.equals("1019")){
                    objSaldosMovimientosFA.prepagoIntereses 		= rst.getDouble(1);
		}
            }

        }catch(Exception e){
            e.printStackTrace();
            String metodo = "ObjSaldosMovimientosFA obtenTotalesParticipante(" + idCuenta + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return objSaldosMovimientosFA;
    }

    public ObjSaldosMovimientosFA obtenTotalesParticipanteConRefPrestamoYF(int idCuenta, int idReferencia,long fecha) throws SQLException, NamingException {

        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";

        try{
            getConexion();

            objSaldosMovimientosFA.identificador = idCuenta;

            ps = conn.prepareStatement("SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
                                        " idCuenta = ? AND estadoDeRegistro = 1 AND saldo = ? AND fecha <= ? " +
                                        " group by tipo");
            ps.setInt(1, idCuenta);
            ps.setInt(2, idReferencia);
            ps.setLong(3, fecha);
            rst = ps.executeQuery();

            while(rst.next()){
                tipo = rst.getString("tipo");

                if(tipo.equals("1007")){
                    objSaldosMovimientosFA.prestamo 			= rst.getDouble(1);
		}else if(tipo.equals("1008")){
                    objSaldosMovimientosFA.intPrestamo 			= rst.getDouble(1);
		}else if(tipo.equals("1018")){
                    objSaldosMovimientosFA.prepagoCapital 		= rst.getDouble(1);
		}else if(tipo.equals("1019")){
                    objSaldosMovimientosFA.prepagoIntereses 		= rst.getDouble(1);
		}
            }

        }catch(Exception e){
            e.printStackTrace();
            String metodo = "ObjSaldosMovimientosFA obtenTotalesParticipante(" + idCuenta + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return objSaldosMovimientosFA;
    }

    	/**
         * Obtiene los saldos totales para una cuenta de pensiones
         * @Author Carlos olaguibert 27/Mayo/2009
         */
	public ObjSaldosMovimientosPP obtenTotalesParticipantePP(int idCuenta) throws
		SQLException, NamingException {

		ObjSaldosMovimientosPP osp = new ObjSaldosMovimientosPP();
		try {
			getConexion();
			ps = conn.prepareStatement(
				"SELECT SUM(monto) monto,tipo \nFROM movimientos WHERE " +
				" idCuenta = ? AND estadoDeRegistro = 1 " +
                " group by tipo");
            ps.setInt(1, idCuenta);
            rst = ps.executeQuery();
			osp.identificador = idCuenta;
            while(rst.next()){
                switch(rst.getInt("tipo")){
                    case 1: osp.apoEmprBas              = rst.getDouble("monto");break;
                    case 2: osp.apoEmprAdi              = rst.getDouble("monto");break;
                    case 3: osp.apoEmplBas              = rst.getDouble("monto");break;
                    case 4: osp.apoEmplAdi              = rst.getDouble("monto");break;
                    case 5: osp.apoEmplCom              = rst.getDouble("monto");break;
                    case 6: osp.intApoEmprBas           = rst.getDouble("monto");break;
                    case 7: osp.intApoEmprAdi           = rst.getDouble("monto");break;
                    case 8: osp.intApoEmplBas           = rst.getDouble("monto");break;
                    case 9: osp.intApoEmplAdi           = rst.getDouble("monto");break;
                    case 10: osp.intApoEmplCom          = rst.getDouble("monto");break;
                    case 13: osp.apoEmplComExc          = rst.getDouble("monto");break;
                    case 15: osp.intApoEmplComExc       = rst.getDouble("monto");break;
                    case 17: osp.transito               = rst.getDouble("monto");break;
                    case 19: osp.liquidacionEmpleado    = rst.getDouble("monto");break;
                    case 20: osp.liquidacionEmpresaBasica= rst.getDouble("monto");break;
                    case 21: osp.liquidacionEmpresaAdicional= rst.getDouble("monto");break;
                    case 22: osp.intliquidacionEmpresaBasica= rst.getDouble("monto");break;
                    case 23: osp.intliquidacionEmpresaAdicional= rst.getDouble("monto");break;
                    case 24: osp.comisionPorLiquidacion= rst.getDouble("monto");break;
                    case 25: osp.comisionPorAdministracion = rst.getDouble("monto");break;
                }
            }

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjSaldosMovimientosFA obtenTotalesParticipante(" +
							idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return osp;
	}

	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha(
		PreparedStatement ps, String idCuenta, long fechaInicio, long fechaFin) throws
		SQLException, NamingException {

	ObjSaldosMovimientosFA ofa = new ObjSaldosMovimientosFA();
	try{
		ps.setString(1, idCuenta);
		ps.setLong(2, fechaInicio);
		ps.setLong(3, fechaFin);

		rst = ps.executeQuery();
				while(rst.next())
				{
					switch(rst.getInt(2))
					{
							case 1001:
								ofa.apoEmpresa = rst.getDouble(1);
								break;
							case 1002:
								ofa.apoEmpleado = rst.getDouble(1);
								break;
							case 1003:
								ofa.apoVoluntaria = rst.getDouble(1);
								break;
							case 1004:
									ofa.intApoEmpresa = rst.getDouble(1);
								break;
							case 1005:
									ofa.intApoEmpleado = rst.getDouble(1);
								break;
							case 1006:
									ofa.intApoVoluntaria = rst.getDouble(1);
								break;
							case 1007:
								ofa.prestamo = rst.getDouble(1);
								break;
							case 1008:
								ofa.intPrestamo = rst.getDouble(1);
								break;
							case 1009:
								ofa.comision = rst.getDouble(1);
								break;
							case 1011:
								ofa.movTransito = rst.getDouble(1);
								break;
							case 1012:
									ofa.intMovTransito = rst.getDouble(1);
								break;
							case 1014:
								ofa.liquidacion	= rst.getDouble(1);
								break;
							case 1016:
								ofa.retiroEmpresa = rst.getDouble(1);
								break;
							case 1017:
								ofa.retiroParticipante = rst.getDouble(1);
								break;
							case 1018:
								ofa.prepagoCapital = rst.getDouble(1);
								break;
							case 1019:
								ofa.prepagoIntereses = rst.getDouble(1);
								break;
							case 1020:
								ofa.pagoExcedido = rst.getDouble(1);
								break;
							case 1021:
									ofa.intPagoExcedido = rst.getDouble(1);
								break;
							case 1022:
									ofa.intRecibidosPorPrestamo = rst.getDouble(1);
								break;
							case 1023:
								ofa.retiroParticipanteVol = rst.getDouble(1);
								break;
							case 1024:
								ofa.retiroPagoExcedido = rst.getDouble(1);
								break;
							case 1025:
								ofa.premioAlAhorro = rst.getDouble(1);
								break;
							case 1026:
								ofa.aportacionExtraordinaria = rst.getDouble(1);
								break;
							case 1027:
									ofa.intAportacionExtraordinaria = rst.getDouble(1);
								break;
							case 1028:
								ofa.intRecPorDifLiquidacion = rst.getDouble(1);
								break;
							case 1029:
								ofa.retiroExtraordinarias = rst.getDouble(1);
								break;
							case 1030:
								ofa.comisionDepositosExtr = rst.getDouble(1);
								break;
							case 1031:
								ofa.comisionSeguro = rst.getDouble(1);
								break;
							case 1032:
								ofa.comisionAdministracion = rst.getDouble(1);
								break;
                                                        case 1043:
								ofa.comision2 = rst.getDouble(1);
								break;
							case 1044:
								ofa.comision3 = rst.getDouble(1);
								break;
							case 1045:
								ofa.comision4 = rst.getDouble(1);
								break;
							case 1046:
								ofa.comision5 = rst.getDouble(1);
								break;
							case 1033:
								ofa.comisionLiquidacion = rst.getDouble(1);
								break;
							case 1034:
								ofa.comisionRetiro = rst.getDouble(1);
								break;
                                                            
                                                        case 1035:
								ofa.retiroIntEmpresa = rst.getDouble(1);
								break;
                                                        case 1036:
								ofa.retiroIntEmpleado = rst.getDouble(1);
								break;
                                                        case 1037:
								ofa.retiroIntEmpleadoVol = rst.getDouble(1);
								break;
                                                        case 1038:
								ofa.retiroIntPagoExcedido = rst.getDouble(1);
								break;
                                                        case 1039:
								ofa.retiroIntRecXPres = rst.getDouble(1);
								break;
                                                        case 1040:
								ofa.retiroIntRecXLiq = rst.getDouble(1);
								break;
                                                        case 1041:
								ofa.retiroPremioAlAhorro = rst.getDouble(1);
								break;
                                                        case 1042:
                                                                    ofa.retiroIntExtraordinaria = rst.getDouble(1);
                                                                break;
					}
				}
		} catch (Exception e) {
			e.printStackTrace();
			String nomMet = "boolean obtenSaldosGlobalesFA()";
			throw new SQLException("\nMet BD: " + nomMet +
								   "\nNo es posible obtener datos (BD).");
		}
		return ofa;
	}

	/*Indica si en este dia ya se ha realizado algun tipo de movimiento*/
	public boolean verificaMovimientosDia(int idGrupo, String plan, long fecha) throws
		SQLException, NamingException {

		boolean existe = false;
		long fechaInicio = HerramientasFecha.obtenInicioDia(fecha);
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT MAX(movimientos.fecha) \nFROM cuentas,participantes,movimientos \nWHERE " +
				"participantes.estadoDeRegistro = 1 \nAND " +
				"participantes.idParticipante=cuentas.idParticipante \nAND " +
				"cuentas.plan=" + plan + " \nAND " +
				"participantes.idGrupo=" + idGrupo + " \nAND " +
				"cuentas.idCuenta=movimientos.idCuenta \nAND " +
				"cuentas.estadoDeRegistro = 1 \nAND " +
				"movimientos.fecha >= " + fechaInicio +
				" \nAND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				existe = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean verificaMovimientosDia(" + idGrupo + "," +
							plan + "," + fecha + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return existe;
	}


	/*Regresa la ultima fecha de movimientos*/
	public long obtieneMaximaFechaMovimientos(int idGrupo, String plan) throws SQLException, NamingException {
		long fechaActualLong = 0;
		try {
			getConexion();

			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ MAX(movimientos.fecha) \nFROM cuentas,participantes,movimientos \nWHERE " +
				"participantes.estadoDeRegistro = 1 \nAND " +
				"cuentas.idParticipante = participantes.idParticipante \nAND " +
				"participantes.idGrupo=" + idGrupo + " \nAND cuentas.plan='" +
				plan + "' \nAND " +
				"cuentas.estadoDeRegistro = 1 \nAND " +
				"movimientos.idCuenta=cuentas.idCuenta \nAND " +
				"movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				fechaActualLong = rst.getLong(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "long obtieneMaximaFechaMovimientos(" + idGrupo +
							"," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return fechaActualLong;
	}

	/*Regresa la minima fecha de movimientos*/
	public long obtieneMinimaFechaMovimientos(int idGrupo, String plan) throws SQLException, NamingException {
		long fechaActualLong = 0;
		try {
			getConexion();

			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ MIN(movimientos.fecha) \nFROM cuentas,participantes,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"cuentas.idParticipante = participantes.idParticipante AND " +
				"participantes.idGrupo=" + idGrupo + " AND cuentas.plan='" +
				plan + "' AND " +
				"cuentas.estadoDeRegistro = 1 AND " +
				"movimientos.idCuenta=cuentas.idCuenta AND " +
				"movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				fechaActualLong = rst.getLong(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "long obtieneMinimaFechaMovimientos(" + idGrupo +
							"," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return fechaActualLong;
	}

	/*Obtiene el saldo total del fondo para un grupo de Fondo de Ahorro*/
	public double obtenTotalGrupoFA(int idGrupo) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos \nWHERE " +
				"participantes.estadoDeRegistro = 1 \nAND" +
				" participantes.idGrupo = " + idGrupo +
				" \nAND participantes.idParticipante = cuentas.idParticipante" +
				" \nAND cuentas.idCuenta = movimientos.idCuenta" +
				" \nAND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" \nAND cuentas.estadoDeRegistro = 1" +
				" \nAND (movimientos.tipo = 1001 OR movimientos.tipo = 1002 OR movimientos.tipo = 1003 OR movimientos.tipo = 1004 OR movimientos.tipo = 1005 OR movimientos.tipo = 1006 OR movimientos.tipo = 1018 OR movimientos.tipo = 1019 OR movimientos.tipo = 1011 OR movimientos.tipo = 1012 OR movimientos.tipo = 1020 OR movimientos.tipo = 1021 OR movimientos.tipo = 1022 OR movimientos.tipo = 1026 OR movimientos.tipo = 1027 OR movimientos.tipo = 1028 OR movimientos.tipo = 1025)" +
				" \nAND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos \nWHERE" +
				" participantes.estadoDeRegistro = 1 \nAND" +
				" participantes.idGrupo = " + idGrupo +
				" \nAND participantes.idParticipante = cuentas.idParticipante" +
				" \nAND cuentas.idCuenta = movimientos.idCuenta" +
				" \nAND (cuentas.estatus = '1' OR cuentas.estatus = '2')" +
				" \nAND cuentas.estadoDeRegistro = 1" +
				" \nAND (movimientos.tipo = 1007 OR movimientos.tipo = 1008 OR movimientos.tipo = 1009 OR movimientos.tipo = 1016 OR movimientos.tipo = 1017 OR movimientos.tipo = 1023 OR movimientos.tipo = 1024 OR movimientos.tipo = 1030 OR movimientos.tipo = 1031 OR movimientos.tipo = 1032 OR movimientos.tipo = 1034 OR movimientos.tipo=1029"
                                + " OR movimientos.tipo = 1035 OR movimientos.tipo = 1036 OR movimientos.tipo = 1037 OR movimientos.tipo = 1038 OR movimientos.tipo = 1039 OR movimientos.tipo = 1040 OR movimientos.tipo = 1041 OR movimientos.tipo = 1042 "
				+ " OR movimientos.tipo = 1043 OR movimientos.tipo = 1044 OR movimientos.tipo = 1045 OR movimientos.tipo = 1046) " +
				" \nAND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto -= rst.getDouble(1);
			}

			//Para contar a los liquidados en Mov. en Transito

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos \nWHERE" +
				" participantes.estadoDeRegistro = 1 \nAND" +
				" participantes.idGrupo = " + idGrupo +
				" \nAND participantes.idParticipante = cuentas.idParticipante" +
				" \nAND cuentas.idCuenta = movimientos.idCuenta" +
				" \nAND (cuentas.estatus='3' OR cuentas.estatus>300)" +
				" \nAND cuentas.estadoDeRegistro = 1" +
				" \nAND (movimientos.tipo = 1011 OR movimientos.tipo = 1012)" +
				" \nAND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto += rst.getDouble(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoFA(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	/*Obtiene el saldo total del fondo para un grupo de Fondo de Ahorro*/
	public double obtenTotalGrupoFAFechaDefinida(int idGrupo, long fecha) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				//" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1001 OR movimientos.tipo = 1002 OR movimientos.tipo = 1003 OR movimientos.tipo = 1004 OR movimientos.tipo = 1005 OR movimientos.tipo = 1006 OR movimientos.tipo = 1018 OR movimientos.tipo = 1019 OR movimientos.tipo = 1011 OR movimientos.tipo = 1012 OR movimientos.tipo = 1020 OR movimientos.tipo = 1021 OR movimientos.tipo = 1022 OR movimientos.tipo = 1026 OR movimientos.tipo = 1027 OR movimientos.tipo = 1028 OR movimientos.tipo = 1025)" +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				//" AND (cuentas.estatus = '1' OR cuentas.estatus = '2')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1007 OR movimientos.tipo = 1008 OR movimientos.tipo = 1009 OR movimientos.tipo = 1016 OR movimientos.tipo = 1017 OR movimientos.tipo = 1023 OR movimientos.tipo = 1024 OR movimientos.tipo = 1030 OR movimientos.tipo = 1031 OR movimientos.tipo = 1032 OR movimientos.tipo = 1034 OR movimientos.tipo=1029"
                                + " OR movimientos.tipo = 1035 OR movimientos.tipo = 1036 OR movimientos.tipo = 1037 OR movimientos.tipo = 1038 OR movimientos.tipo = 1039 OR movimientos.tipo = 1040 OR movimientos.tipo = 1041 OR movimientos.tipo = 1042 " 
                                + " OR movimientos.tipo = 1043 OR movimientos.tipo = 1044 OR movimientos.tipo = 1045 OR movimientos.tipo = 1046) " +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto -= rst.getDouble(1);
			}



		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoFAFechaDefinida(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	public double obtenTotalGrupoFAFechaDefinidaMod(int idGrupo, long fecha, String plan) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +

                                " AND cuentas.idCuenta NOT IN( " +
                 " SELECT /*+ USE_NL(MOVIMIENTOS,PARTICIPANTES,CUENTAS) */ cuentas.idCuenta \nFROM participantes,cuentas,movimientos WHERE " +
                 " participantes.idGrupo = " + idGrupo +
                 " AND participantes.estadoderegistro = 1 " +
                 " AND participantes.idParticipante = cuentas.idParticipante " +
                 " AND cuentas.plan = " + plan +
                 " AND cuentas.estadoderegistro = 1 " +
                 " AND cuentas.idCuenta = movimientos.idCuenta " +
                 " AND movimientos.fecha >= 0 " +
                 " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha) +
                 " AND movimientos.tipo = 1014 " +
                 " AND (movimientos.monto > 0 OR movimientos.monto <=0 ) " +
                 " AND movimientos.estadoderegistro = 1 " +
                 " ) " +

				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1001 OR movimientos.tipo = 1002 OR movimientos.tipo = 1003 OR movimientos.tipo = 1004 OR movimientos.tipo = 1005 OR movimientos.tipo = 1006 OR movimientos.tipo = 1018 OR movimientos.tipo = 1019 OR movimientos.tipo = 1011 OR movimientos.tipo = 1012 OR movimientos.tipo = 1020 OR movimientos.tipo = 1021 OR movimientos.tipo = 1022 OR movimientos.tipo = 1026 OR movimientos.tipo = 1027 OR movimientos.tipo = 1028 OR movimientos.tipo = 1025)" +
				" AND movimientos.fecha <= " + fecha +
                                " AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}
			rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +

                                                              " AND cuentas.idCuenta NOT IN( " +
                 " SELECT /*+ USE_NL(MOVIMIENTOS,PARTICIPANTES,CUENTAS) */ cuentas.idCuenta \nFROM participantes,cuentas,movimientos WHERE " +
                 " participantes.idGrupo = " + idGrupo +
                 " AND participantes.estadoderegistro = 1 " +
                 " AND participantes.idParticipante = cuentas.idParticipante " +
                 " AND cuentas.plan = " + plan +
                 " AND cuentas.estadoderegistro = 1 " +
                 " AND cuentas.idCuenta = movimientos.idCuenta " +
                 " AND movimientos.fecha >= 0 " +
                 " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha) +
                 " AND movimientos.tipo = 1014 " +
                 " AND (movimientos.monto > 0 OR movimientos.monto <=0 ) " +
                 " AND movimientos.estadoderegistro = 1 " +
                 " ) " +


				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1007 OR movimientos.tipo = 1008 OR movimientos.tipo = 1009 OR movimientos.tipo = 1016 OR movimientos.tipo = 1017 OR movimientos.tipo = 1023 OR movimientos.tipo = 1024 OR movimientos.tipo = 1030 OR movimientos.tipo = 1031 OR movimientos.tipo = 1032 OR movimientos.tipo = 1034 OR movimientos.tipo=1029"
                                + " OR movimientos.tipo = 1035 OR movimientos.tipo = 1036 OR movimientos.tipo = 1037 OR movimientos.tipo = 1038 OR movimientos.tipo = 1039 OR movimientos.tipo = 1040 OR movimientos.tipo = 1041 OR movimientos.tipo = 1042 "
                                + " OR movimientos.tipo = 1043 OR movimientos.tipo = 1044 OR movimientos.tipo = 1045 OR movimientos.tipo = 1046) " +
                                " AND movimientos.fecha <= " + fecha +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto -= rst.getDouble(1);
			}



		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoFAFechaDefinida(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	public double obtenTotalGrupoFAFechaDefinidaModClasificacion(int idGrupo, long fecha, String plan, String patronClasificacion) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' " +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +

                                " AND cuentas.idCuenta NOT IN( " +
                 " SELECT /*+ USE_NL(MOVIMIENTOS,PARTICIPANTES,CUENTAS) */ cuentas.idCuenta \nFROM participantes,cuentas,movimientos WHERE " +
                 " participantes.idGrupo = " + idGrupo +
                 " AND participantes.estadoderegistro = 1 " +
                 " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' " +
                 " AND participantes.idParticipante = cuentas.idParticipante " +
                 " AND cuentas.plan = " + plan +
                 " AND cuentas.estadoderegistro = 1 " +
                 " AND cuentas.idCuenta = movimientos.idCuenta " +
                 " AND movimientos.fecha >= 0 " +
                 " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha) +
                 " AND movimientos.tipo = 1014 " +
                 " AND (movimientos.monto > 0 OR movimientos.monto <=0 ) " +
                 " AND movimientos.estadoderegistro = 1 " +
                 " ) " +

				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1001 OR movimientos.tipo = 1002 OR movimientos.tipo = 1003 OR movimientos.tipo = 1004 OR movimientos.tipo = 1005 OR movimientos.tipo = 1006 OR movimientos.tipo = 1018 OR movimientos.tipo = 1019 OR movimientos.tipo = 1011 OR movimientos.tipo = 1012 OR movimientos.tipo = 1020 OR movimientos.tipo = 1021 OR movimientos.tipo = 1022 OR movimientos.tipo = 1026 OR movimientos.tipo = 1027 OR movimientos.tipo = 1028 OR movimientos.tipo = 1025)" +
				" AND movimientos.fecha <= " + fecha +
                                " AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}
			rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' " +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +

                                                              " AND cuentas.idCuenta NOT IN( " +
                 " SELECT /*+ USE_NL(MOVIMIENTOS,PARTICIPANTES,CUENTAS) */ cuentas.idCuenta \nFROM participantes,cuentas,movimientos WHERE " +
                 " participantes.idGrupo = " + idGrupo +
                 " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' " +
                 " AND participantes.estadoderegistro = 1 " +
                 " AND participantes.idParticipante = cuentas.idParticipante " +
                 " AND cuentas.plan = " + plan +
                 " AND cuentas.estadoderegistro = 1 " +
                 " AND cuentas.idCuenta = movimientos.idCuenta " +
                 " AND movimientos.fecha >= 0 " +
                 " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha) +
                 " AND movimientos.tipo = 1014 " +
                 " AND (movimientos.monto > 0 OR movimientos.monto <=0 ) " +
                 " AND movimientos.estadoderegistro = 1 " +
                 " ) " +


				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1007 OR movimientos.tipo = 1008 OR movimientos.tipo = 1009 OR movimientos.tipo = 1016 OR movimientos.tipo = 1017 OR movimientos.tipo = 1023 OR movimientos.tipo = 1024 OR movimientos.tipo = 1030 OR movimientos.tipo = 1031 OR movimientos.tipo = 1032 OR movimientos.tipo = 1034 OR movimientos.tipo=1029"
                                + " OR movimientos.tipo = 1035 OR movimientos.tipo = 1036 OR movimientos.tipo = 1037 OR movimientos.tipo = 1038 OR movimientos.tipo = 1039 OR movimientos.tipo = 1040 OR movimientos.tipo = 1041 OR movimientos.tipo = 1042 "
                                + " OR movimientos.tipo = 1043 OR movimientos.tipo = 1044 OR movimientos.tipo = 1045 OR movimientos.tipo = 1046) " +
                                " AND movimientos.fecha <= " + fecha +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto -= rst.getDouble(1);
			}



		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "obtenTotalGrupoFAFechaDefinidaModClasificacion()";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	public double obtenTotalGrupoFASeg(int idGrupo, String segmentacion) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + segmentacion + "%' "+
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1001 OR movimientos.tipo = 1002 OR movimientos.tipo = 1003 OR movimientos.tipo = 1004 OR movimientos.tipo = 1005 OR movimientos.tipo = 1006 OR movimientos.tipo = 1018 OR movimientos.tipo = 1019 OR movimientos.tipo = 1011 OR movimientos.tipo = 1012 OR movimientos.tipo = 1020 OR movimientos.tipo = 1021 OR movimientos.tipo = 1022 OR movimientos.tipo = 1026 OR movimientos.tipo = 1027 OR movimientos.tipo = 1028 OR movimientos.tipo = 1025)" +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + segmentacion + "%' "+
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1007 OR movimientos.tipo = 1008 OR movimientos.tipo = 1009 OR movimientos.tipo = 1016 OR movimientos.tipo = 1017 OR movimientos.tipo = 1023 OR movimientos.tipo = 1024 OR movimientos.tipo = 1030 OR movimientos.tipo = 1031 OR movimientos.tipo = 1032 OR movimientos.tipo = 1034 OR movimientos.tipo=1029"
                                + " OR movimientos.tipo = 1035 OR movimientos.tipo = 1036 OR movimientos.tipo = 1037 OR movimientos.tipo = 1038 OR movimientos.tipo = 1039 OR movimientos.tipo = 1040 OR movimientos.tipo = 1041 OR movimientos.tipo = 1042 "
                                + " OR movimientos.tipo = 1043 OR movimientos.tipo = 1044 OR movimientos.tipo = 1045 OR movimientos.tipo = 1046) " +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto -= rst.getDouble(1);
			}

			//Para contar a los liquidados en Mov. en Transito

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
                                " AND participantes.passwordOriginal LIKE '" + segmentacion + "%' "+
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1011 OR movimientos.tipo = 1012)" +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto += rst.getDouble(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoFASeg(" + idGrupo + ", "+ segmentacion +")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}


    	/*Obtiene el saldo total del fondo para un grupo de Fondo de Ahorro*/
	public double obtenTotalGrupoPP(int idGrupo) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1 OR movimientos.tipo = 2 OR movimientos.tipo = 3 OR movimientos.tipo = 4 OR movimientos.tipo = 5 OR movimientos.tipo = 6 OR movimientos.tipo = 7 OR movimientos.tipo = 8 " +
                  " OR movimientos.tipo = 9 OR movimientos.tipo = 10 OR movimientos.tipo = 13 OR movimientos.tipo = 15 OR movimientos.tipo = 17 OR movimientos.tipo = 18)" +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}


            rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = " + NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION + ")" +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto -= rst.getDouble(1);
			}


			//Para contar a los liquidados en Mov. en Transito

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 17 OR movimientos.tipo = 18)" +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto += rst.getDouble(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoPP(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}
	public double obtenTotalGrupoPP(int idGrupo, long fechaLimite) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1 OR movimientos.tipo = 2 OR movimientos.tipo = 3 OR movimientos.tipo = 4 OR movimientos.tipo = 5 OR movimientos.tipo = 6 OR movimientos.tipo = 7 OR movimientos.tipo = 8 " +
                  " OR movimientos.tipo = 9 OR movimientos.tipo = 10 OR movimientos.tipo = 13 OR movimientos.tipo = 15 OR movimientos.tipo = 17 OR movimientos.tipo = 18)" +
				" AND movimientos.fecha <= " + fechaLimite +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}


            rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = " + NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION + ")" +
                                " AND movimientos.fecha <= " + fechaLimite +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto -= rst.getDouble(1);
			}


			//Para contar a los liquidados en Mov. en Transito

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 17 OR movimientos.tipo = 18)" +
                                " AND movimientos.fecha <= " + fechaLimite +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto += rst.getDouble(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoPP(" + idGrupo + ", "+ fechaLimite +")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}
	public double obtenTotalGrupoPP(int idGrupo, long fechaLimite, int idCuenta) throws SQLException,
		NamingException, RemoteException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND cuentas.idCuenta = " + idCuenta +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 1 OR movimientos.tipo = 2 OR movimientos.tipo = 3 OR movimientos.tipo = 4 OR movimientos.tipo = 5 OR movimientos.tipo = 6 OR movimientos.tipo = 7 OR movimientos.tipo = 8 " +
                  " OR movimientos.tipo = 9 OR movimientos.tipo = 10 OR movimientos.tipo = 13 OR movimientos.tipo = 15 OR movimientos.tipo = 17 OR movimientos.tipo = 18)" +
				" AND movimientos.fecha <= " + fechaLimite +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}


            rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE " +
				"participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
                                " AND cuentas.idCuenta = " + idCuenta +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = " + NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION + ")" +
                                " AND movimientos.fecha <= " + fechaLimite +
				" AND movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				monto -= rst.getDouble(1);
			}


			//Para contar a los liquidados en Mov. en Transito

			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
                                " AND cuentas.idCuenta = " + idCuenta +
				" AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = 17 OR movimientos.tipo = 18)" +
                                " AND movimientos.fecha <= " + fechaLimite +
				" AND movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				monto += rst.getDouble(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "double obtenTotalGrupoPP(" + idGrupo + ", " + fechaLimite + ", " + idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	/*Obtiene los saldos parciales de los participantes con saldo positivo, el saldo total de estos participantes y sus parciales*/
	public Hashtable obtieneSaldosCuentasFA(long fecha, int idGrupo, String plan, String tiposMovimientosAExcluir) throws Exception {

		ResultSet rst2 = null;
		Hashtable resultado = new Hashtable();
		try {
		getConexion();

                    ps = conn.prepareStatement("SELECT SUM(m.monto),tipo \nFROM cuentas c "
                            + "JOIN participantes p ON p.idParticipante=c.idParticipante "
                            + "JOIN movimientos m ON m.idCuenta=c.idCuenta "
                            + "WHERE p.estadoDeRegistro = 1 AND "
                            + "(c.estatus=1 OR c.estatus=0 OR c.estatus=312) AND "
                            + "c.estadoDeRegistro = 1 AND "
                            + "m.idCuenta= ? AND "
                            + "m.fecha >= ? AND m.fecha <= ? AND "
                            + "m.estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo");

		Vector cuentasPositivas = new Vector();
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

		double saldo = 0.0, saldoAcumulado = 0.0,saldoTemp = 0.0, saldoAportaciones = 0.0, saldoAcumuladoAportaciones = 0.0,saldoSoloAportaciones=0.0, saldoAcumuladoSoloAportaciones=0.0,saldoSinPrestamo=0.0;

		    stmt = conn.createStatement();
                    rst2 = stmt.executeQuery("SELECT c.idCuenta \nFROM participantes p "
                            + "JOIN cuentas c ON p.idParticipante=c.idParticipante "
                            + "WHERE c.estadoDeRegistro = 1 AND "
                            + "c.plan='" + plan + "' AND "
                            + "p.idGrupo='" + idGrupo + "' AND "
                            + "p.estadoDeRegistro = 1 AND "
                            + "(c.estatus=1 OR c.estatus=0 OR c.estatus=312)");

                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			while (rst2.next()) {
				ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
				osmfa = obtenTotalesParticipanteConFecha(ps, rst2.getString(1), 0, fecha);
				osmfa.identificador = Integer.parseInt(rst2.getString(1));

				//Caso para Cajas Fexibles en las que hay que hacer que si existe el movimiento 1001 ya no se deberan de
				//incluir los demas tipos de movimientos
				if(tiposMovimientosAExcluir!=null){
					if ((((String) parametros.get("59")).equals("3")) & (osmfa.apoEmpresa > 0.0) & ((String)parametros.get("124")).equals("No") ) {
						osmfa = new ObjSaldosMovimientosFA();
					}
				}
				// modificacion para Cyntia
				if (osmfa.getSaldoAportaciones()!=0){



				//if (((String)parametros.get("73")).equals("Si")) {//Repartir intereses de prestamo a participantes con saldo negativo

                                        if(((String)parametros.get("172")).equals("0")){



                                            if(osmfa.getSaldosNetos() > 0 ){
                                                saldoTemp += osmfa.getSaldosNetos();

                                                saldo = osmfa.getSaldo();
                                            saldoAportaciones = osmfa.getAportaciones();
                                            saldoSoloAportaciones = osmfa.getSaldoAportaciones();

                                                cuentasPositivas.addElement(osmfa);

                                        saldoAcumulado += saldo;
					saldoAcumuladoAportaciones += saldoAportaciones;
					saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;
					if(objSaldosMovimientosFA.prestamo==0) saldoSinPrestamo += saldo;

					objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
					objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
					objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
					objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
					objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
					objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
					objSaldosMovimientosFA.prestamo += osmfa.prestamo;
					objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
					objSaldosMovimientosFA.comision += osmfa.comision;
					objSaldosMovimientosFA.movTransito += osmfa.movTransito;
					objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
					objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
					objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
					objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
					objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
					objSaldosMovimientosFA.retiroExtraordinarias += osmfa.retiroExtraordinarias;
					objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
					objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
					objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
					objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
					objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
					objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
					objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
					objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
					objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
					objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
					objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
					objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
					objSaldosMovimientosFA.comision2 += osmfa.comision2;
					objSaldosMovimientosFA.comision3 += osmfa.comision3;
					objSaldosMovimientosFA.comision4 += osmfa.comision4;
					objSaldosMovimientosFA.comision5 += osmfa.comision5;
					objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
					objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;

                                        objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                        objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                        objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                        objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                        objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                        objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                        objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;
                                            }
                                        }else if(((String)parametros.get("172")).equals("1")){



                                            if(osmfa.getSaldosBrutosSimples() > 0 ){
                                                saldoTemp += osmfa.getSaldosBrutosSimples();
                                                saldo = osmfa.getSaldo();
                                            saldoAportaciones = osmfa.getAportaciones();
                                            saldoSoloAportaciones = osmfa.getSaldoAportaciones();

                                                cuentasPositivas.addElement(osmfa);

                                                					saldoAcumulado += saldo;
					saldoAcumuladoAportaciones += saldoAportaciones;
					saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;
					if(objSaldosMovimientosFA.prestamo==0) saldoSinPrestamo += saldo;

					objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
					objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
					objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
					objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
					objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
					objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
					objSaldosMovimientosFA.prestamo += osmfa.prestamo;
					objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
					objSaldosMovimientosFA.comision += osmfa.comision;
					objSaldosMovimientosFA.movTransito += osmfa.movTransito;
					objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
					objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
					objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
					objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
					objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
					objSaldosMovimientosFA.retiroExtraordinarias += osmfa.retiroExtraordinarias;
					objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
					objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
					objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
					objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
					objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
					objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
					objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
					objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
					objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
					objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
					objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
					objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
					objSaldosMovimientosFA.comision2 += osmfa.comision2;
					objSaldosMovimientosFA.comision3 += osmfa.comision3;
					objSaldosMovimientosFA.comision4 += osmfa.comision4;
					objSaldosMovimientosFA.comision5 += osmfa.comision5;
					objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
					objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;

                                        objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                        objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                        objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                        objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                        objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                        objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                        objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;

                                            }
                                        }else if(((String)parametros.get("172")).equals("2")){



                                            if(osmfa.getSaldosBrutos() > 0 ){
                                                saldoTemp += osmfa.getSaldosBrutos();
                                                saldo = osmfa.getSaldo();
                                            saldoAportaciones = osmfa.getAportaciones();
                                            saldoSoloAportaciones = osmfa.getSaldoAportaciones();

                                                cuentasPositivas.addElement(osmfa);

                                                					saldoAcumulado += saldo;
					saldoAcumuladoAportaciones += saldoAportaciones;
					saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;
					if(objSaldosMovimientosFA.prestamo==0) saldoSinPrestamo += saldo;

					objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
					objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
					objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
					objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
					objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
					objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
					objSaldosMovimientosFA.prestamo += osmfa.prestamo;
					objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
					objSaldosMovimientosFA.comision += osmfa.comision;
					objSaldosMovimientosFA.movTransito += osmfa.movTransito;
					objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
					objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
					objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
					objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
					objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
					objSaldosMovimientosFA.retiroExtraordinarias += osmfa.retiroExtraordinarias;
					objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
					objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
					objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
					objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
					objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
					objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
					objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
					objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
					objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
					objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
					objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
					objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
                                        objSaldosMovimientosFA.comision2 += osmfa.comision2;
					objSaldosMovimientosFA.comision3 += osmfa.comision3;
					objSaldosMovimientosFA.comision4 += osmfa.comision4;
					objSaldosMovimientosFA.comision5 += osmfa.comision5;
					objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
					objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;
                                        
                                        objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                        objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                        objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                        objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                        objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                        objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                        objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;


                                            }
                                        }else if(((String)parametros.get("172")).equals("3")){



                                            if(osmfa.getSaldosBrutosCompuestos() > 0 ){
                                                saldoTemp += osmfa.getSaldosBrutosCompuestos();
                                                saldo = osmfa.getSaldo();
                                            saldoAportaciones = osmfa.getAportaciones();
                                            saldoSoloAportaciones = osmfa.getSaldoAportaciones();

                                                cuentasPositivas.addElement(osmfa);


                                                					saldoAcumulado += saldo;
					saldoAcumuladoAportaciones += saldoAportaciones;
					saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;
					if(objSaldosMovimientosFA.prestamo==0) saldoSinPrestamo += saldo;

					objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
					objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
					objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
					objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
					objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
					objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
					objSaldosMovimientosFA.prestamo += osmfa.prestamo;
					objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
					objSaldosMovimientosFA.comision += osmfa.comision;
					objSaldosMovimientosFA.movTransito += osmfa.movTransito;
					objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
					objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
					objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
					objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
					objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
					objSaldosMovimientosFA.retiroExtraordinarias += osmfa.retiroExtraordinarias;
					objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
					objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
					objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
					objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
					objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
					objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
					objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
					objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
					objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
					objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
					objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
					objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
                                        objSaldosMovimientosFA.comision2 += osmfa.comision2;
					objSaldosMovimientosFA.comision3 += osmfa.comision3;
					objSaldosMovimientosFA.comision4 += osmfa.comision4;
					objSaldosMovimientosFA.comision5 += osmfa.comision5;
					objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
					objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;
                                        
                                        objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                        objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                        objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                        objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                        objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                        objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                        objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;

                                            }
                                        }

			    }
			}
			resultado.put("cuentasPositivas",cuentasPositivas);
			resultado.put("saldoTotalCuentasPositivas",new Double(saldoAcumulado));
			resultado.put("saldoTotalCuentasSinPrestamo",new Double(saldoSinPrestamo));
			resultado.put("saldoAcumuladoAportaciones",new Double(saldoAcumuladoAportaciones));
			resultado.put("saldoAcumuladoSoloAportaciones",new Double(saldoAcumuladoSoloAportaciones));
			resultado.put("objSaldosMovimientosFA",objSaldosMovimientosFA);
                        resultado.put("saldoTotalCuentasPositivasTemp",new Double(saldoTemp));

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtieneSaldosCuentasFA(" + fecha + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps, rst2, stmt);
		}
		return resultado;
	}


    /*Obtiene los saldos parciales de los participantes con saldo positivo, el saldo total de estos participantes y sus parciales*/
    public Hashtable obtieneSaldosCuentasFA_2(long fecha, int idGrupo, String plan, String tiposMovimientosAExcluir) throws Exception {

        ResultSet rst2 = null;
	Hashtable resultado = new Hashtable();
        sis.ejb.EjbInteresesRemote ejbInteresesRemote = new sis.ejb.AccesoEJB().inicializaEjbIntereses();

        try{
            getConexion();
            ps = conn.prepareStatement("SELECT SUM(m.monto),tipo \nFROM cuentas c "
                    + "JOIN participantes p ON p.idParticipante=c.idParticipante "
                    + "JOIN movimientos m ON m.idCuenta=c.idCuenta "
                    + "WHERE p.estadoDeRegistro = 1 AND "
                    + "(c.estatus=1 OR c.estatus=0 OR c.estatus=312) AND "
                    + "c.estadoDeRegistro = 1 AND "
                    + "m.idCuenta= ? AND "
                    + "m.fecha >= ? AND m.fecha <= ? AND "
                    + "m.estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo");

            Vector cuentasPositivas = new Vector();
            ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

            double saldo = 0.0,saldoActual = 0.0, saldoAcumulado = 0.0,saldoTemp = 0.0, saldoAportaciones = 0.0, saldoAcumuladoAportaciones = 0.0,saldoSoloAportaciones=0.0, saldoAcumuladoSoloAportaciones=0.0,saldoSinPrestamo=0.0;
            double saldoTemporal = 0;

            stmt = conn.createStatement();
            rst2 = stmt.executeQuery("SELECT c.idCuenta \nFROM participantes p "
                    + "JOIN cuentas c ON p.idParticipante=c.idParticipante "
                    + "WHERE c.estadoDeRegistro = 1 AND "
                    + "c.plan='" + plan + "' AND "
                    + "p.idGrupo='" + idGrupo + "' AND "
                    + "p.estadoDeRegistro = 1 AND "
                    + "(c.estatus=1 OR c.estatus=0 OR c.estatus=312)");

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            while(rst2.next()){
                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
		osmfa = obtenTotalesParticipanteConFecha(ps, rst2.getString(1), 0, fecha);
		osmfa.identificador = Integer.parseInt(rst2.getString(1));
		//Caso para Cajas Fexibles en las que hay que hacer que si existe el movimiento 1001 ya no se deberan de
		//incluir los demas tipos de movimientos
		if(tiposMovimientosAExcluir!=null){
                    if((((String) parametros.get("59")).equals("3")) & (osmfa.apoEmpresa > 0.0) & ((String)parametros.get("124")).equals("No") ) {
                        osmfa = new ObjSaldosMovimientosFA();
                    }
		}


                if (osmfa.getSaldoAportaciones()!=0){

                    //saldoTemporal = ejbInteresesRemote.obtenerSaldoConEspecificaciones((String)parametros.get("172"),osmfa);

                    
                    if(((String)parametros.get("172")).equals("0")){
                        if(osmfa.getSaldosNetos() > 0){
                            saldoTemp += osmfa.getSaldosNetos();
                            saldoActual = osmfa.getSaldosNetos();
                        }
                    }else if(((String)parametros.get("172")).equals("1")){
                        if(osmfa.getSaldosBrutosSimples() > 0){
                            saldoTemp += osmfa.getSaldosBrutosSimples();
                            saldoActual = osmfa.getSaldosBrutosSimples();
                        }
                    }else if(((String)parametros.get("172")).equals("2")){
                        if(osmfa.getSaldosBrutos() > 0 ){
                            saldoTemp += osmfa.getSaldosBrutos();
                            saldoActual = osmfa.getSaldosBrutos();
                        }
                    }else if(((String)parametros.get("172")).equals("3")){
                        if(osmfa.getSaldosBrutosCompuestos() > 0 ){
                            saldoTemp += osmfa.getSaldosBrutosCompuestos();
                            saldoActual = osmfa.getSaldosBrutosCompuestos();
                        }
                    }
                      
                     

                if(saldoActual>0){
                    saldo = osmfa.getSaldo();
                    saldoAportaciones = osmfa.getAportaciones();
                    saldoSoloAportaciones = osmfa.getSaldoAportaciones() - osmfa.getSaldoRetiro();
                    cuentasPositivas.addElement(osmfa);
                    saldoAcumulado += saldo;
                    saldoAcumuladoAportaciones += saldoAportaciones;
                    saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;
                    if(objSaldosMovimientosFA.prestamo==0) saldoSinPrestamo += saldo;

                    objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
                    objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
                    objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
                    objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
                    objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
                    objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
                    objSaldosMovimientosFA.prestamo += osmfa.prestamo;
                    objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
                    objSaldosMovimientosFA.comision += osmfa.comision;
                    objSaldosMovimientosFA.movTransito += osmfa.movTransito;
                    objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
                    objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
                    objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
                    objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
                    objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
                    objSaldosMovimientosFA.retiroExtraordinarias += osmfa.retiroExtraordinarias;
                    objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
                    objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
                    objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
                    objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
                    objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
                    objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
                    objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
                    objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
                    objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
                    objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
                    objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
                    objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
                    objSaldosMovimientosFA.comision2 += osmfa.comision2;
                    objSaldosMovimientosFA.comision3 += osmfa.comision3;
                    objSaldosMovimientosFA.comision4 += osmfa.comision4;
                    objSaldosMovimientosFA.comision5 += osmfa.comision5;
                    objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
                    objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;
                    
                    objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                    objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                    objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                    objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                    objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                    objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                    objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                    objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;
                }
                }
            }

            resultado.put("cuentasPositivas",cuentasPositivas);
            resultado.put("saldoTotalCuentasPositivas",new Double(saldoAcumulado));
            resultado.put("saldoTotalCuentasPositivasTemp",new Double(saldoTemp));
            resultado.put("saldoTotalCuentasSinPrestamo",new Double(saldoSinPrestamo));
            resultado.put("saldoAcumuladoAportaciones",new Double(saldoAcumuladoAportaciones));
            resultado.put("saldoAcumuladoSoloAportaciones",new Double(saldoAcumuladoSoloAportaciones));
            resultado.put("objSaldosMovimientosFA",objSaldosMovimientosFA);

	}catch(Exception e){
            e.printStackTrace();
            String metodo = "Hashtable obtieneSaldosCuentasFA_2(" + fecha + "," + idGrupo + "," + plan + ")";
            throw new SQLException("\n Error BD: " + metodo);
	}finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps, rst2, stmt);
	}
	return resultado;
    }

	/*Obtiene los saldos parciales de las cuentas que no han solicitado prestamos*/
	public void repartePremioAlAhorro(long fecha, int idGrupo, String plan, double monto) throws Exception {

		ResultSet rst2 = null;

		try {
			getConexion();
			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
									   "participantes.estadoDeRegistro = 1 AND " +
									   "participantes.idParticipante=cuentas.idParticipante AND " +
									   "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') AND " +
									   "cuentas.estadoDeRegistro = 1 AND " +
									   "movimientos.idCuenta= ? AND " +
									   "movimientos.idCuenta=cuentas.idCuenta AND " +
									   "movimientos.tipo= ? AND " +
									   "movimientos.fecha >= ? AND movimientos.fecha <= ? AND" +
									   " movimientos.estadoDeRegistro = 1");

			Hashtable resultado = new Hashtable();
			Vector cuentasSinPrestamo = new Vector();
			int numeroPrestamos = 0;
			double saldoAcumulado = 0.0, montoARepartir= 0.0, saldoParticipante= 0.0;
			String identificador = "";


			stmt = conn.createStatement();
			rst2 = stmt.executeQuery("SELECT cuentas.idCuenta \nFROM participantes,cuentas WHERE " +
									 "cuentas.estadoDeRegistro = 1 AND " +
									 "cuentas.plan='" + plan + "' AND " +
									 "participantes.idGrupo='" + idGrupo + "' AND " +
									 "participantes.estadoDeRegistro = 1 AND " +
									 "participantes.idParticipante=cuentas.idParticipante AND " +
									 "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312')" );

			while (rst2.next()) {
				identificador = rst2.getString(1);
				numeroPrestamos = obtenCantidadDeVecesOcurridoMovimiento(Integer.parseInt(identificador),1007);

				if(numeroPrestamos == 0 ){
					cuentasSinPrestamo.addElement(identificador);
				}
			}

			montoARepartir = monto / cuentasSinPrestamo.size();

			for(int i = 0; i< cuentasSinPrestamo.size(); i++){
				int idCuenta = Integer.parseInt((String)cuentasSinPrestamo.elementAt(i));
				insertaMovimiento(fecha,idCuenta,1025,montoARepartir,0);
			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtieneSaldosCuentasSinPrestamoFA(" + fecha + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps, rst2, stmt);
		}
	}

	/*Obtiene los saldos parciales de los participantes con saldo positivo, el saldo total de estos participantes y sus parciales*/
	public Hashtable obtieneSaldosCuentasFA2(long fecha, int idGrupo,String plan,int idCuenta) throws Exception {
		Hashtable resultado = new Hashtable();
		ResultSet rst2 = null;

		try {

			getConexion();
			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),tipo \nFROM cuentas,participantes,movimientos WHERE " +
									   "participantes.estadoDeRegistro = 1 AND " +
									   "participantes.idParticipante=cuentas.idParticipante AND " +
									   "(cuentas.estatus=1 OR cuentas.estatus=0 OR cuentas.estatus=312) AND " +
									   "cuentas.estadoDeRegistro = 1 AND " +
									   "movimientos.idCuenta= ? AND " +
									   "movimientos.idCuenta=cuentas.idCuenta AND " +
									   "movimientos.fecha >= ? AND movimientos.fecha <= ? AND" +
									   " movimientos.estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo");

			Vector cuentasPositivas = new Vector();
			ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

			double saldo = 0.0, saldoAcumulado = 0.0, saldoAportaciones = 0.0, saldoAcumuladoAportaciones = 0.0,saldoSoloAportaciones=0.0, saldoAcumuladoSoloAportaciones=0.0;


			stmt = conn.createStatement();
			rst2 = stmt.executeQuery("SELECT cuentas.idCuenta \nFROM participantes,cuentas WHERE " +
									 "cuentas.estadoDeRegistro = 1 AND " +
									 "cuentas.plan='" + plan + "' AND " +
									 "participantes.idGrupo='" + idGrupo + "' AND " +
									 "participantes.estadoDeRegistro = 1 AND " +
									 "participantes.idParticipante=cuentas.idParticipante AND " +
									 "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312')");

			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			while (rst2.next()) {
				ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
				osmfa = obtenTotalesParticipanteConFecha(ps, rst2.getString(1), 0, fecha);
				osmfa.identificador = Integer.parseInt(rst2.getString(1));

				saldo = osmfa.getSaldo();
				saldoAportaciones = osmfa.getAportaciones();
				saldoSoloAportaciones = osmfa.getSaldoAportaciones();

				if (((String) parametros.get("73")).equals("Si")) {

					if(((String)parametros.get("118")).equals("No")){
						if(!(osmfa.apoEmpleado == 0.0))
							cuentasPositivas.addElement(osmfa);
					}else{
						cuentasPositivas.addElement(osmfa);
					}
					saldoAcumulado += saldo;
					saldoAcumuladoAportaciones += saldoAportaciones;
					saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;

					objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
					objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
					objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
					objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
					objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
					objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
					objSaldosMovimientosFA.prestamo += osmfa.prestamo;
					objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
					objSaldosMovimientosFA.comision += osmfa.comision;
					objSaldosMovimientosFA.movTransito += osmfa.movTransito;
					objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
					objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
					objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
					objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
					objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
					objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
					objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
					objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
					objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
					objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
					objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
					objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
					objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
					objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
					objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
					objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
					objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
                                        objSaldosMovimientosFA.comision2 += osmfa.comision2;
                                        objSaldosMovimientosFA.comision3 += osmfa.comision3;
                                        objSaldosMovimientosFA.comision4 += osmfa.comision4;
                                        objSaldosMovimientosFA.comision5 += osmfa.comision5;
					objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
					objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;
                                        
                                        objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                        objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                        objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                        objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                        objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                        objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                        objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;
				} else {
					if (saldo > 0.0) {

						if(((String)parametros.get("118")).equals("No")){
							if(!(osmfa.apoEmpleado == 0.0))
								cuentasPositivas.addElement(osmfa);
						}else{
							cuentasPositivas.addElement(osmfa);
						}

						saldoAcumulado += saldo;
						saldoAcumuladoAportaciones += saldoAportaciones;
						saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;

						objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
						objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
						objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
						objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
						objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
						objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
						objSaldosMovimientosFA.prestamo += osmfa.prestamo;
						objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
						objSaldosMovimientosFA.comision += osmfa.comision;
						objSaldosMovimientosFA.movTransito += osmfa.movTransito;
						objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
						objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
						objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
						objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
						objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
						objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
						objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
						objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
						objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
						objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
						objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
						objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
						objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
						objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
						objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
						objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
						objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
                                                objSaldosMovimientosFA.comision2 += osmfa.comision2;
                                                objSaldosMovimientosFA.comision3 += osmfa.comision3;
                                                objSaldosMovimientosFA.comision4 += osmfa.comision4;
                                                objSaldosMovimientosFA.comision5 += osmfa.comision5;
						objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
						objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;
                                                
                                                objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                                objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                                objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                                objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                                objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                                objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                                objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                                objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;
					}
				}
			
			}
			resultado.put("cuentasPositivas",cuentasPositivas);
			resultado.put("saldoTotalCuentasPositivas",new Double(saldoAcumulado));
			resultado.put("saldoAcumuladoAportaciones",new Double(saldoAcumuladoAportaciones));
			resultado.put("saldoAcumuladoSoloAportaciones",new Double(saldoAcumuladoSoloAportaciones));
			resultado.put("objSaldosMovimientosFA",objSaldosMovimientosFA);

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtieneSaldosCuentasFA2(" + fecha + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps, rst2, stmt);
		}
		return resultado;
	}


	/*Obtiene la ultima fecha de movimientos para una empresa*/
	public long fechaDeUltimoMovimientoPorEmpresaPorPlan(int idGrupo,
		String plan) throws SQLException, NamingException {

		long fechaUltimaOperacion = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT /*+ INDEX(movimientos ind01_movimientos)*/ MAX(movimientos.fecha) \nFROM participantes,cuentas,movimientos \nWHERE " +
				"participantes.estadoDeRegistro = 1 \nAND " +
				"participantes.idParticipante=cuentas.idParticipante \nAND " +
				"participantes.idGrupo=" + idGrupo + " \nAND " +
				//"cuentas.plan=" + plan + " \nAND " +
				"cuentas.estadoDeRegistro = 1 \nAND " +
				"cuentas.idCuenta=movimientos.idCuenta \nAND " +
				"movimientos.estadoDeRegistro = 1");

			if (rst.next()) {
				fechaUltimaOperacion = rst.getLong(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "long fechaDeUltimoMovimientoPorEmpresaPorPlan(" +
							idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return fechaUltimaOperacion;
	}

	/*Obtiene la ultima fecha de movimientos para una empresa*/
	public long fechaDeUltimoMovimientoGeneral() throws SQLException, NamingException {
		long fechaUltimaOperacion = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT MAX(movimientos.fecha) \nFROM movimientos \nWHERE " +
				"movimientos.estadoDeRegistro = 1");
			if (rst.next()) {
				fechaUltimaOperacion = rst.getLong(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "long fechaDeUltimoMovimientoGeneral()";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return fechaUltimaOperacion;
	}

	/*Obtiene la ultima fecha de movimientos para una cuenta*/
	public long fechaDeUltimoMovimientoParticipante(int idCuenta) throws SQLException, NamingException {
		long fechaUltimaOperacion = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT MAX(movimientos.fecha) \nFROM movimientos \nWHERE " +
				" idCuenta = " + idCuenta +
				" \nAND estadoDeRegistro = 1 ");
			if (rst.next()) {
				fechaUltimaOperacion = rst.getLong(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "long fechaDeUltimoMovimientoParticipante(" + idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return fechaUltimaOperacion;
	}
        
	//Obtiene el último movimiento del participante del tipo especificado
	public double ultimoMontoEspecificado(int idCuenta, int tipo) throws SQLException, NamingException {
		double monto = 0;
		try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery(
				"SELECT monto \nFROM movimientos WHERE " +
				" idCuenta = " + idCuenta +
                                " AND tipo = " + tipo +
				" AND estadoDeRegistro = 1 " +
                                " ORDER BY fecha DESC ");
			if (rst.next()) {
				monto = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double ultimoMontoEspecificado(" + idCuenta + ", " + tipo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return monto;
	}

	public double obtenSaldoParcialDeTodosLosGrupos(PreparedStatement ps,
		String plan, String idTipoMovimiento) throws SQLException {
		double saldo = 0.0;
		try {
			ps.setString(1, plan);
			ps.setString(2, idTipoMovimiento);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"double obtenSaldoParcialGrupo(PreparedStatement ps," + plan +
				"," + idTipoMovimiento + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcial(PreparedStatement ps, int idCuenta,
									 int tipo) throws SQLException {
		double saldo = 0.0;
		try {
			ps.setInt(1, idCuenta);
			ps.setInt(2, tipo);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double obtenSaldoParcial(PreparedStatement ps," +
							idCuenta + "," + tipo + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcial(PreparedStatement ps, String idCuenta,
									int tipo, long fechaInicio, long fechaFin) throws
		SQLException {
		double saldo = 0.0;
		try {
			ps.setString(1, idCuenta);
			ps.setInt(2, tipo);
			ps.setLong(3, fechaInicio);
			ps.setLong(4, fechaFin);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double obtenSaldoParcial(PreparedStatement ps," +
							idCuenta + "," + tipo + "," + fechaInicio + "," +
							fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcial(PreparedStatement ps, int idCuenta,
									 int tipo, long fechaInicio, long fechaFin) throws
		SQLException {
		double saldo = 0.0;
		try {
			ps.setInt(1, idCuenta);
			ps.setInt(2, tipo);
			ps.setLong(3, fechaInicio);
			ps.setLong(4, fechaFin);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double obtenSaldoParcial(PreparedStatement ps," +
							idCuenta + "," + tipo + "," + fechaInicio + "," +
							fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcialGrupo(PreparedStatement ps, int idGrupo,
										  int idTipoMovimiento) throws
		SQLException {
		double saldo = 0.0;
		try {
			ps.setInt(1, idGrupo);
			ps.setInt(2, idTipoMovimiento);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"double obtenSaldoParcialGrupo(PreparedStatement ps," + idGrupo +
				"," + idTipoMovimiento + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcialGrupoPorPeriodo(PreparedStatement ps,
		int idGrupo, int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException {
		double saldo = 0.0;
		try {
			ps.setInt(1, idGrupo);
			ps.setInt(2, idTipoMovimiento);
			ps.setLong(3, fechaInicio);
			ps.setLong(4, fechaFin);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"double obtenSaldoParcialGrupoPorPeriodo(PreparedStatement ps," +
				idGrupo + "," + idTipoMovimiento + "," + fechaInicio + "," +
				fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcialParticipante(PreparedStatement ps,
												 int idParticipante,
												 int idGrupo,
												 int idTipoMovimiento) throws
		SQLException {
		double saldo = 0.0;
		try {
			ps.setInt(1, idParticipante);
			ps.setInt(2, idGrupo);
			ps.setInt(3, idTipoMovimiento);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"double obtenSaldoParcialParticipante(PreparedStatement ps," +
				idParticipante + "," + idGrupo + "," + idTipoMovimiento + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	public double obtenSaldoParcialParticipantePorPeriodo(PreparedStatement ps,
		int idParticipante, int idGrupo, int idTipoMovimiento, long fechaInicio,
		long fechaFin) throws SQLException {
		double saldo = 0.0;

		try {
			ps.setInt(1, idParticipante);
			ps.setInt(2, idGrupo);
			ps.setInt(3, idTipoMovimiento);
			ps.setLong(4, fechaInicio);
			ps.setLong(5, fechaFin);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldo = rst.getDouble(1);
			}
			rst.close();
		} catch (Exception e) {
			e.printStackTrace();
			String metodo =
				"double obtenSaldoParcialParticipantePorPeriodo(PreparedStatement ps," +
				idParticipante + "," + idGrupo + "," + idTipoMovimiento + "," +
				fechaInicio + "," + fechaFin + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		return saldo;
	}

	/*Obtiene todos los depositos extraordinarios de Fondos de Ahorro*/
	public Vector obtenDepositosFA() throws SQLException, NamingException {
		Vector resultados = new Vector();
		try {
			getConexion();
			ps = conn.prepareStatement("SELECT IDPARTICIPANTE, CANTIDADDEPOSITADA, BANCO, TIPODEPOSITO, FECHADEPOSITO, FECHAOPERACION, NOMBRECAJON, STATUS \nFROM DEPOSITOSEXTRAORDINARIOS WHERE estadoDeRegistro = 1");
			rst = ps.executeQuery();
			while (rst.next()) {
				ObjDepositosExtraordinarios objDepositosExtraordinarios = new
					ObjDepositosExtraordinarios();
				objDepositosExtraordinarios.setIdparticipante(rst.getInt(1));
				objDepositosExtraordinarios.setCantidaddepositada(rst.getDouble(
					2));
				objDepositosExtraordinarios.setBanco(rst.getString(3));
				objDepositosExtraordinarios.setTipodeposito(rst.getLong(4));
				objDepositosExtraordinarios.setFechadeposito(rst.getLong(5));
				objDepositosExtraordinarios.setFechaoperacion(rst.getLong(6));
				objDepositosExtraordinarios.setNombrecajon(rst.getLong(7));
				objDepositosExtraordinarios.setStatus(rst.getInt(8));
				resultados.addElement(objDepositosExtraordinarios);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector obtenDepositosFA().";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return resultados;
	}

	/*Obtiene todos los depositos extraordinarios de Fondos de Ahorro que no han sido aplicados*/
	public Vector obtenDepositosNoAplicadosFA() throws SQLException,
		NamingException {
		Vector resultados = new Vector();
		try {
			getConexion();
			ps = conn.prepareStatement("SELECT IDPARTICIPANTE, CANTIDADDEPOSITADA, BANCO, TIPODEPOSITO, FECHADEPOSITO, FECHAOPERACION, NOMBRECAJON, STATUS \nFROM DEPOSITOSEXTRAORDINARIOS where STATUS=2 AND estadoDeRegistro = 1");
			rst = ps.executeQuery();
			while (rst.next()) {
				ObjDepositosExtraordinarios objDepositosExtraordinarios = new
					ObjDepositosExtraordinarios();
				objDepositosExtraordinarios.setIdparticipante(rst.getInt(1));
				objDepositosExtraordinarios.setCantidaddepositada(rst.getDouble(
					2));
				objDepositosExtraordinarios.setBanco(rst.getString(3));
				objDepositosExtraordinarios.setTipodeposito(rst.getLong(4));
				objDepositosExtraordinarios.setFechadeposito(rst.getLong(5));
				objDepositosExtraordinarios.setFechaoperacion(rst.getLong(6));
				objDepositosExtraordinarios.setNombrecajon(rst.getLong(7));
				objDepositosExtraordinarios.setStatus(rst.getInt(8));
				resultados.addElement(objDepositosExtraordinarios);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector obtenDepositosFA().";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return resultados;
	}


	public boolean obtenExistenciaMovimientoGrupoPorTipo(int idGrupo, String plan, int tipoMovimiento) throws SQLException, NamingException {
		boolean existe = false;
		double resultado = 0;
		try
		{
				getConexion();
				stmt = conn.createStatement();
				String query = "SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE" +
				" participantes.estadoDeRegistro = 1 AND" +
				" participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante = cuentas.idParticipante" +
				" AND cuentas.idCuenta = movimientos.idCuenta" +
				" AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312')" +
				" AND cuentas.plan= '" + plan + "'" +
				" AND cuentas.estadoDeRegistro = 1" +
				" AND (movimientos.tipo = " + tipoMovimiento + " AND movimientos.estadoDeRegistro = 1)";

				rst = stmt.executeQuery(query);
				if(rst.next()){
					resultado = rst.getDouble(1);
					if(resultado>0.0) existe = true;
				}
		}
		catch (Exception e)
		{
			System.out.println("Error Consulta : obtenMovimientosGrupoPorTipo("+idGrupo+", "+tipoMovimiento +")");
			e.printStackTrace();
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}
		return existe;
	}


	public Vector obtenParticipantesDeGrupo(int idGrupo)throws SQLException, NamingException
	{
		Vector listaParticipantes = new Vector();

		try
		{
			getConexion();
			stmt = conn.createStatement();

			String query = "SELECT * \nFROM participantes WHERE estadoDeRegistro = 1 AND idgrupo=" + idGrupo;

			rst = stmt.executeQuery(query);

			while (rst.next())
			{
				ObjParticipante objParticipante = new ObjParticipante();
				objParticipante.setIdGrupo(rst.getInt(1));
				objParticipante.setIdParticipante(rst.getInt(2));
				objParticipante.setClave(rst.getString(3));
				objParticipante.setNombre(rst.getString(4));
				objParticipante.setRfc(rst.getString(5));
				objParticipante.setLogin(rst.getString(6));
				objParticipante.setPassword(rst.getString(7));
				objParticipante.setFechaIngreso(rst.getLong(8));
				objParticipante.setIdStatus(rst.getInt(9));
				objParticipante.setSalarioBruto(rst.getDouble(10));
				objParticipante.setSalarioNeto(rst.getDouble(11));

				listaParticipantes.add(objParticipante);
			}

		} catch (Exception e) {
			System.out.println("Error Consulta obtenParticipantesDeGrupo("+idGrupo+")");
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

		return listaParticipantes;
	}

	public Vector obtenMovimientosPorTipos(int tipoMovimiento, int tipoMovimiento2)throws SQLException, NamingException
	{
		Vector listaMovimietos = new Vector();

		try
		{
			getConexion();
			stmt = conn.createStatement();

			String query = "SELECT * \nFROM movimientos WHERE estadoDeRegistro = 1 AND tipo=" + tipoMovimiento + " OR tipo="+ tipoMovimiento2;

			rst = stmt.executeQuery(query);

			while (rst.next())
			{
				ObjMovimiento objMovimiento = new ObjMovimiento();
				objMovimiento.setFecha(rst.getLong(1));
				objMovimiento.setIdCuenta(rst.getInt(2));
				objMovimiento.setTipo(rst.getInt(3));
				objMovimiento.setMonto(rst.getDouble(4));
				objMovimiento.setSaldo(rst.getDouble(5));
				listaMovimietos.add(objMovimiento);
			}

		} catch (Exception e) {
			System.out.println("Error Consulta: obtenMovimientosPorTipo("+tipoMovimiento+")");
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

		return listaMovimietos;
	}

	public Vector obtenParticipantesConMovimientosExtraordinarios(int idGrupo) throws SQLException, NamingException
	{
		Vector listaParticipantes = new Vector();

		try
		{
			getConexion();
			stmt = conn.createStatement();

			String query = "SELECT UNIQUE participantes.* \nFROM cuentas,participantes,movimientos WHERE "+
						   "participantes.estadoDeRegistro = 1 AND " +
						   "participantes.idParticipante=cuentas.idParticipante AND " +
						   "participantes.idGrupo="+ idGrupo +" AND " +
						   "(cuentas.estatus='1' OR cuentas.estatus='0' OR cuentas.estatus='312') " +
						   "AND cuentas.estadoDeRegistro = 1 AND " +
						   "movimientos.idCuenta=cuentas.idCuenta AND " +
						   "(movimientos.tipo = 1026 OR movimientos.tipo = 1027) AND movimientos.estadoDeRegistro = 1";

			rst = stmt.executeQuery(query);

			while (rst.next())
			{
				ObjParticipante objParticipante = new ObjParticipante();
				objParticipante.setIdGrupo(rst.getInt(1));
				objParticipante.setIdParticipante(rst.getInt(2));
				objParticipante.setClave(rst.getString(3));
				objParticipante.setNombre(rst.getString(4));
				objParticipante.setRfc(rst.getString(5));
				objParticipante.setLogin(rst.getString(6));
				objParticipante.setPassword(rst.getString(7));
				objParticipante.setFechaIngreso(rst.getLong(8));
				objParticipante.setIdStatus(rst.getInt(9));
				objParticipante.setSalarioBruto(rst.getDouble(10));
				objParticipante.setSalarioNeto(rst.getDouble(11));

				listaParticipantes.add(objParticipante);
			}

		} catch (Exception e) {
			System.out.println("Error Consulta: obtenParticipantesConMovimientosExtraordinarios("+idGrupo+")");
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

		return listaParticipantes;

	}

	public boolean insertaMovimientosACuentas(Vector cuentas, int tipoMovimiento, long fecha, double monto)throws SQLException, NamingException
	{

		boolean inserta = false;
		try
		{
			getConexion();
			stmt = conn.createStatement();
			ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

			for(int i = 0; i<cuentas.size(); i++){
				ps.setLong(1,fecha);
				ps.setString(2,(String)cuentas.elementAt(i));
				ps.setInt(3,tipoMovimiento);
				ps.setDouble(4,monto);
				ps.setDouble(5,0);
                                ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
				ps.executeUpdate();
			}
		inserta = true;

		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("Error Consulta: boolean insertaMovimientosACuentas(int[] cuentas ," +  tipoMovimiento);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return inserta;
	}

        /*Inserta Movimiento por Comision a cada Participante*/
        public boolean insertaMovimientosACuentasFA(long fecha, Vector vectorObjSaldosMovimientosFA, double cantidad, int tipoSaldo, double saldos, int tipoComision) throws SQLException, NamingException, RemoteException {
		boolean inserta = false;
		try{
			getConexion();
			stmt = conn.createStatement();
			ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,0,1,?)");
                        
			ObjSaldosMovimientosFA objSaldosMovimientosParticipantesGrupoFA = new ObjSaldosMovimientosFA();
                        double monto = 0.0;
                        for(int i = 0; i<vectorObjSaldosMovimientosFA.size(); i++){
                            objSaldosMovimientosParticipantesGrupoFA = (ObjSaldosMovimientosFA)vectorObjSaldosMovimientosFA.elementAt(i);
                            if (tipoSaldo==1){
                                monto = (objSaldosMovimientosParticipantesGrupoFA.getSaldosNetos()*cantidad)/saldos;
                            } else if (tipoSaldo==2){
                                monto = (objSaldosMovimientosParticipantesGrupoFA.getSaldosBrutos()*cantidad)/saldos;
                            } else if (tipoSaldo==3){
                                monto = (objSaldosMovimientosParticipantesGrupoFA.getSaldosBrutosCompuestos()*cantidad)/saldos;
                            }
                            long hoy = new java.util.Date().getTime();
                            ps.setLong(1,fecha);
                            ps.setString(2,String.valueOf(objSaldosMovimientosParticipantesGrupoFA.getIdCuenta()));
                            ps.setInt(3,tipoComision);
                            ps.setDouble(4,monto);
                            ps.setLong(5,sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                            ps.addBatch();
                            
			}
                        ps.executeBatch();
		inserta = true;

		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("Error Consulta: boolean insertaMovimientosACuentasFA(long fecha, Vector vectorObjSaldosMovimientosFA, int cantidad, double saldosNetos)");
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return inserta;
	}

        public boolean insertaMovimientosACuentasPP(long fecha, Vector vectorObjSaldosMovimientosPP, double cantidad, int tipoSaldo, double saldos, int tipoComision) throws SQLException, NamingException, RemoteException {
		boolean inserta = false;
		try{
			getConexion();
			stmt = conn.createStatement();
			ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,0,1,?)");
                        
			ObjSaldosMovimientosPP objSaldosMovimientosParticipantesGrupoPP = new ObjSaldosMovimientosPP();
                        double monto = 0.0;
                        for(int i = 0; i<vectorObjSaldosMovimientosPP.size(); i++){
                            objSaldosMovimientosParticipantesGrupoPP = (ObjSaldosMovimientosPP)vectorObjSaldosMovimientosPP.elementAt(i);

                                monto = (objSaldosMovimientosParticipantesGrupoPP.getSaldoFondo() *cantidad)/saldos;
                            
                            long hoy = new java.util.Date().getTime();
                            ps.setLong(1,fecha);
                            ps.setString(2,String.valueOf(objSaldosMovimientosParticipantesGrupoPP.getIdCuenta()));
                            ps.setInt(3,tipoComision);
                            ps.setDouble(4,monto);
                            ps.setLong(5,sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                            ps.addBatch();
                            
			}
                        ps.executeBatch();
		inserta = true;

		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("Error Consulta: boolean insertaMovimientosACuentasFA(long fecha, Vector vectorObjSaldosMovimientosFA, int cantidad, double saldosNetos)");
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return inserta;
	}
        
    /*Obtener el numero de veces que ha sido aplicado un tipo de movimiento*/
    public int obtenCantidadDeVecesOcurridoMovimiento(int idCuenta, int tipoMovimiento)throws SQLException, NamingException {

        int cantidad = 0;

	try{
            getConexion();
            stmt = conn.createStatement();
            String query = "SELECT count(*) \nFROM movimientos WHERE estadoDeRegistro = 1 AND tipo=" + tipoMovimiento + " AND idCuenta = " + idCuenta + " AND monto > 0" ;

            rst = stmt.executeQuery(query);

            if(rst.next()){
                cantidad = (rst.getInt(1)>0)?rst.getInt(1):0;
            }
        }catch(Exception e){
            System.out.println("Error Consulta: int obtenCantidadDeVecesOcuarridoMovimiento("+idCuenta + "," + tipoMovimiento + ")");
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    return cantidad;
    }
    
    public ObjSaldosMovimientosFA obtenCantidadDeVecesOcurridoMovimientoFA(int idCuenta, long fecha1, long fecha2)throws SQLException, NamingException {

        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        String tipo = "";
        double cantidad = 0;

	try{
            getConexion();
            stmt = conn.createStatement();
            String query = "SELECT count(*) AS cantidad,tipo \nFROM movimientos WHERE idCuenta = " + idCuenta + " AND monto > 0 " +
                           " AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fecha1) + " AND fecha <= " + sis.neg.HerramientasFecha.obtenInicioDia(fecha2) +
                           " GROUP BY tipo" ;

            rst = stmt.executeQuery(query);

            while(rst.next()){
                tipo = rst.getString("tipo");
                cantidad = rst.getDouble("cantidad");
                
                if(tipo.equals("1001")){
                    objSaldosMovimientosFA.apoEmpresa 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1002")){
                    objSaldosMovimientosFA.apoEmpleado 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1003")){
                    objSaldosMovimientosFA.apoVoluntaria 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1004")){
                    objSaldosMovimientosFA.intApoEmpresa 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1005")){
                    objSaldosMovimientosFA.intApoEmpleado 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1006")){
                    objSaldosMovimientosFA.intApoVoluntaria 			= rst.getDouble("cantidad");
                }else if(tipo.equals("1012")){
                    objSaldosMovimientosFA.intMovTransito 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1008")){
                    objSaldosMovimientosFA.intPrestamo 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1021")){
                    objSaldosMovimientosFA.intPagoExcedido 			= rst.getDouble("cantidad");
                }else if(tipo.equals("1022")){
                    objSaldosMovimientosFA.intRecibidosPorPrestamo 		= rst.getDouble("cantidad");
                }else if(tipo.equals("1007")){
                    objSaldosMovimientosFA.prestamo 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1009")){
                    objSaldosMovimientosFA.comision 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1011")){
                    objSaldosMovimientosFA.movTransito 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1014")){
                    objSaldosMovimientosFA.liquidacion 				= rst.getDouble("cantidad");
		}else if(tipo.equals("1033")){
                    objSaldosMovimientosFA.comisionLiquidacion			= rst.getDouble("cantidad");
		}else if(tipo.equals("1016")){
                    objSaldosMovimientosFA.retiroEmpresa 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1017")){
                    objSaldosMovimientosFA.retiroParticipante 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1023")){
                    objSaldosMovimientosFA.retiroParticipanteVol 		= rst.getDouble("cantidad");
		}else if(tipo.equals("1029")){
                    objSaldosMovimientosFA.retiroExtraordinarias 		= rst.getDouble("cantidad");
		}else if(tipo.equals("1018")){
                    objSaldosMovimientosFA.prepagoCapital 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1019")){
                    objSaldosMovimientosFA.prepagoIntereses 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1020")){
                    objSaldosMovimientosFA.pagoExcedido 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1024")){
                    objSaldosMovimientosFA.retiroPagoExcedido 			= rst.getDouble("cantidad");
		}else if(tipo.equals("1026")){
                    objSaldosMovimientosFA.aportacionExtraordinaria		= rst.getDouble("cantidad");
		}else if(tipo.equals("1027")){
                    objSaldosMovimientosFA.intAportacionExtraordinaria          = rst.getDouble("cantidad");
		}else if(tipo.equals("1028")){
                    objSaldosMovimientosFA.intRecPorDifLiquidacion		= rst.getDouble("cantidad");
		}else if(tipo.equals("1030")){
                    objSaldosMovimientosFA.comisionDepositosExtr		= rst.getDouble("cantidad");
		}else if(tipo.equals("1031")){
                    objSaldosMovimientosFA.comisionSeguro			= rst.getDouble("cantidad");
		}else if(tipo.equals("1032")){
                    objSaldosMovimientosFA.comisionAdministracion		= rst.getDouble("cantidad");
		}else if(tipo.equals("1043")){
                    objSaldosMovimientosFA.comision2            		= rst.getDouble("cantidad");
		}else if(tipo.equals("1044")){
                    objSaldosMovimientosFA.comision3            		= rst.getDouble("cantidad");
		}else if(tipo.equals("1045")){
                    objSaldosMovimientosFA.comision4            		= rst.getDouble("cantidad");
		}else if(tipo.equals("1046")){
                    objSaldosMovimientosFA.comision5            		= rst.getDouble("cantidad");
                }else if(tipo.equals("1034")){
                    objSaldosMovimientosFA.comisionRetiro			= rst.getDouble("cantidad");
                }else if(tipo.equals("1025")){
                    objSaldosMovimientosFA.premioAlAhorro			= rst.getDouble("cantidad");
		}
                                
                else if(tipo.equals("1035")){
                    objSaldosMovimientosFA.retiroIntEmpresa			= rst.getDouble("cantidad");
		}else if(tipo.equals("1036")){
                    objSaldosMovimientosFA.retiroIntEmpleado			= rst.getDouble("cantidad");
		}else if(tipo.equals("1037")){
                    objSaldosMovimientosFA.retiroIntEmpleadoVol			= rst.getDouble("cantidad");
		}else if(tipo.equals("1038")){
                    objSaldosMovimientosFA.retiroIntPagoExcedido		= rst.getDouble("cantidad");
		}else if(tipo.equals("1039")){
                    objSaldosMovimientosFA.retiroIntRecXPres			= rst.getDouble("cantidad");
		}else if(tipo.equals("1040")){
                    objSaldosMovimientosFA.retiroIntRecXLiq			= rst.getDouble("cantidad");
		}else if(tipo.equals("1041")){
                    objSaldosMovimientosFA.retiroPremioAlAhorro			= rst.getDouble("cantidad");
		}else if(tipo.equals("1042")){
                    objSaldosMovimientosFA.retiroIntExtraordinaria		= rst.getDouble("cantidad");
		}
            }
        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
    return objSaldosMovimientosFA;
    }    

	/*Obtener el saldo de un Beneficiario*/
	public double obtenerSaldoBeneficiario(int idCuenta, int tipoMovimiento, int idBeneficiario)throws SQLException, NamingException
	{

		double cantidad = 0.0;
		String idCuentaBeneficiario = "" + idCuenta + "000" + idBeneficiario;

		try
		{
			getConexion();
			stmt = conn.createStatement();
//TODO checar el tipo 1001-->1003
			String query = "SELECT sum(monto) \nFROM movimientos WHERE estadoDeRegistro = 1 AND tipo=" + tipoMovimiento + " AND idCuenta = " + Long.parseLong(idCuentaBeneficiario);

			rst = stmt.executeQuery(query);

			if (rst.next())
			{
				cantidad = (rst.getDouble(1)>0)?rst.getDouble(1):0.0;
			}

		} catch (Exception e) {
			e.printStackTrace();
			System.out.println("Error Consulta:double obtenerSaldoBeneficiario("+idCuenta + "," + tipoMovimiento + "," + idBeneficiario + ")");
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

		return cantidad;
	}

/*TRANSFERENCIAS*/

	public boolean transfiereTipoMovimientoOrigenDestino(int idCuenta, int tipoMovimientoOrigen, int tipoMovimientoDestino) throws SQLException, NamingException {
		Vector vec = new Vector();
		try {
			getConexion();
			stmt = conn.createStatement();

			//Obtiene los movimientos origen para una cuenta en particular
			ps = conn.prepareStatement("SELECT movimientos.fecha, movimientos.monto, movimientos.saldo \nFROM MOVIMIENTOS WHERE movimientos.estadoDeRegistro=1 AND movimientos.idCuenta=? AND movimientos.tipo=? order by movimientos.fecha");
			ps.setInt(1, idCuenta);
			ps.setInt(2, tipoMovimientoOrigen);
			rst = ps.executeQuery();
			while (rst.next()) {
				//Graba en un vector la informacion
				double arr[] = new double[3];
				arr[0] = rst.getLong(1);//fecha
				arr[1] = rst.getDouble(2);
				arr[2] = rst.getDouble(3);
				vec.addElement(arr);
			}

			// Para cada elemento del vector verifica que los movimientos destino tengan valor para actualizar o insertar en cada caso
			for(int i=0;i<vec.size();i++){
				ps = conn.prepareStatement("SELECT * \nFROM MOVIMIENTOS WHERE movimientos.estadoDeRegistro=1 AND movimientos.idCuenta=? AND movimientos.tipo=? and movimientos.fecha=?");

				double[] arr = (double[])(vec.elementAt(i));
				ps.setInt(1, idCuenta);
				ps.setInt(2, tipoMovimientoDestino);
				ps.setLong(3, (long)(arr[0]));
				rst = ps.executeQuery();
				boolean valor=false;
				if (rst.next()) {
					valor=true;
				}
				if(valor){
					stmt.executeUpdate("UPDATE movimientos SET movimientos.monto=movimientos.monto+"+arr[1]+",movimientos.saldo=movimientos.saldo+"+arr[1]+
					" WHERE movimientos.idCuenta="+idCuenta+" AND movimientos.tipo="+tipoMovimientoDestino+" and movimientos.fecha="+arr[0]);
				}
				else {
					ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
					ps.setLong(1,(long)arr[0]);
					ps.setInt(2,idCuenta);
					ps.setInt(3,tipoMovimientoDestino);
					ps.setDouble(4,arr[1]);
					ps.setDouble(5,0);
                                        ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
					ps.executeUpdate();
				}
			}
			// Borra los elementos originales
			stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 where movimientos.idCuenta="+idCuenta+" AND movimientos.tipo="+tipoMovimientoOrigen);
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean transfiereTipoMovimientoOrigenDestino(" + idCuenta + "," + tipoMovimientoOrigen + "," + tipoMovimientoDestino + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return true;
	}

	public boolean transfiereTipoMovimientoOrigenDestino(int idCuenta, int tipoMovimientoOrigen, int tipoMovimientoDestino, long fecha) throws SQLException, NamingException {
		double saldoATransferir=0.0;
		try {
			getConexion();
			stmt = conn.createStatement();

			//Obtiene los movimientos origen para una cuenta en particular
			ps = conn.prepareStatement("SELECT sum(movimientos.monto) \nFROM MOVIMIENTOS WHERE movimientos.estadoDeRegistro=1 AND movimientos.idCuenta=? AND movimientos.tipo=?");
			ps.setInt(1, idCuenta);
			ps.setInt(2, tipoMovimientoOrigen);
			rst = ps.executeQuery();
			if (rst.next()) {
				saldoATransferir= rst.getDouble(1);
			}
			ps = conn.prepareStatement("SELECT * \nFROM MOVIMIENTOS WHERE movimientos.estadoDeRegistro=1 AND movimientos.idCuenta=? AND movimientos.tipo=? and movimientos.fecha=?");
			ps.setInt(1, idCuenta);
			ps.setInt(2, tipoMovimientoDestino);
			ps.setLong(3, fecha);
			rst = ps.executeQuery();
			boolean valor=false;
			if (rst.next()) {
				valor=true;
			}
			if(valor){
				stmt.executeUpdate("UPDATE movimientos SET movimientos.monto=movimientos.monto+"+saldoATransferir+",movimientos.saldo=movimientos.saldo+"+saldoATransferir+
				" WHERE movimientos.idCuenta="+idCuenta+" AND movimientos.tipo="+tipoMovimientoDestino+" and movimientos.fecha="+fecha);
			}
			else {
				ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
				ps.setLong(1,fecha);
				ps.setInt(2,idCuenta);
				ps.setInt(3,tipoMovimientoDestino);
				ps.setDouble(4,saldoATransferir);
				ps.setDouble(5,0);
                                ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
				ps.executeUpdate();
			}
			// Borra los elementos originales
//			stmt.executeUpdate("DELETE \nFROM movimientos where movimientos.idCuenta="+idCuenta+" AND movimientos.tipo="+tipoMovimientoOrigen);
			// Coloca una cantidad negativa con el mismo saldo que se transfirio pero con signo negativo para no alterar nada
			ps = conn.prepareStatement("SELECT * \nFROM MOVIMIENTOS WHERE movimientos.estadoDeRegistro=1 AND movimientos.idCuenta=? AND movimientos.tipo=? and movimientos.fecha=?");
			ps.setInt(1, idCuenta);
			ps.setInt(2, tipoMovimientoOrigen);
			ps.setLong(3, fecha);
			rst = ps.executeQuery();
			valor=false;
			if (rst.next()) {
				valor=true;
			}
			if(valor){
				stmt.executeUpdate("UPDATE movimientos SET movimientos.monto=movimientos.monto-"+saldoATransferir+",movimientos.saldo=movimientos.saldo-"+saldoATransferir+
				" WHERE movimientos.idCuenta="+idCuenta+" AND movimientos.tipo="+tipoMovimientoOrigen+" and movimientos.fecha="+fecha);
			}
			else {
				ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");
				ps.setLong(1,fecha);
				ps.setInt(2,idCuenta);
				ps.setInt(3,tipoMovimientoOrigen);
				ps.setDouble(4,-saldoATransferir);
				ps.setDouble(5,0);
                                ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
				ps.executeUpdate();
			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean transfiereTipoMovimientoOrigenDestino(" + idCuenta + "," + tipoMovimientoOrigen + "," + tipoMovimientoDestino + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return true;
	}

  /*TRANSFERENCIAS*/
	  /*************Ernesto*****************/
	  public void insertaMovimiento(long fecha, int idCuenta,
		  int idTipoMovimiento, double monto, double saldo) throws SQLException {
		  try {
			  getConexion();
			  stmt = conn.createStatement();
			  stmt.executeUpdate("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES" +
				  " ( '" + fecha + "'," +
				  "'" + idCuenta + "'," +
				  "'" + idTipoMovimiento + "'," +
				  monto + "," +
				  0 + ",1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
		  } catch (Exception e) {
			  e.printStackTrace();
		  } finally {
			  returnConexion(conn, ps, rst, stmt);
		  }
	  }

	  private void insertaMovimiento(PreparedStatement ps, int idCuenta, int tipoMovimiento, double monto, double saldo, long fecha) throws IOException, SQLException
	  {
		  ps.setLong(1, fecha);
		  ps.setInt(2, idCuenta);
		  ps.setInt(3, tipoMovimiento);
		  ps.setDouble(4, monto);
		  ps.setDouble(5, 0);
                  ps.setLong(6,sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
		  ps.executeUpdate();
	  }

	  /*@Alex*/
	  private double calculaRepartoAParticipantes(long fecha,int idGrupo,int idParticipante, double saldoGrupo, double monto, String plan) throws SQLException, Exception
	  {
          double saldo = 0;
          if(plan.equals("2")){
              ObjSaldosMovimientosPP saldoParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(idParticipante,idGrupo,0,fecha);//El saldo del participante
              saldo = saldoParticipante.getSaldoFondo();
          }else{
              ObjSaldosMovimientosFA saldoParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(idParticipante,idGrupo,0,fecha);//El saldo del participante
              saldo = saldoParticipante.getSaldo();
          }
		  
		  double divisor = 0.0;

		  divisor = saldoGrupo;

		  double montoParticipante = (monto * saldo) / divisor;

		  return montoParticipante;
	  }


	  /*@Alex*/
	  /**
	   * Transfiere una cantidad de una cuenta de un participante origen a una cuenta de un participante destino de un tipo de movimiento origen a un tipo de movimietno destino
	   */
	  public String transfiereDeParticipanteAParticipante(String plan, int idParticipanteOrigen, int idParticipanteDestino, int tipoMovimientoOrigen, int tipoMovimientoDestino, double monto, long fecha) throws SQLException, NamingException
	  {
		  try
		  {
			 getConexion();

			  int idCuentaOrigen = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipanteOrigen, plan);
			  int idCuentaDestino = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipanteDestino, plan);

			  String consultaSaldoRetiro = "SELECT sum (monto) \nFROM movimientos WHERE idcuenta=? AND tipo=? AND estadoDeRegistro = 1";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idCuentaOrigen);
			  psSaldoRetiro.setInt(2, tipoMovimientoOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  String consulta = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
			  PreparedStatement ps = conn.prepareStatement(consulta);

			  if((idCuentaOrigen == idCuentaDestino) & (tipoMovimientoOrigen == 1020 || tipoMovimientoOrigen == 1021 || tipoMovimientoOrigen == 1018 || tipoMovimientoOrigen == 1019) & (tipoMovimientoDestino == 1008))
			  {
				  insertaMovimiento(ps,idCuentaOrigen, tipoMovimientoOrigen, -monto, 0, fecha);
				  insertaMovimiento(ps,idCuentaDestino, tipoMovimientoDestino, monto, 0, fecha);
				  insertaMovimiento(ps,idCuentaDestino, 1018, monto, 0.0, fecha);
			  }else{
				  insertaMovimiento(ps, idCuentaOrigen, tipoMovimientoOrigen,-monto, 0, fecha);
				  insertaMovimiento(ps, idCuentaDestino, tipoMovimientoDestino,monto, 0, fecha);
			  }
		  }catch (Exception e)
		  {
			  System.out.println("ERROR: transfiereDeParticipanteAParticipante("+idParticipanteOrigen+","+idParticipanteDestino+","+tipoMovimientoOrigen+","+tipoMovimientoDestino+","+fecha+")");
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }


	  /*@Alex*/
	  /*
	  * Transfiere una cantidad de un participante y la asigna, de forma proporcional, a todos lo demas participantes activos del grupo
	  */
	  public String transfiereDeParticipanteATodosLosParticipantesActivos(int idGrupo, String plan, int idParticipanteOrigen, int tipoMovimientoOrigen, int tipoMovimientoDestino, double monto, long fecha, boolean incluirOrigen) throws SQLException, NamingException
	  {
		  Vector participantesActivos = null;
		  try
		  {
			  getConexion();
              double saldoDelGrupo = 0, saldoDelParticipante = 0;

			  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipanteOrigen, plan);
			  participantesActivos = new AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(idGrupo,plan);

			  String consultaSaldoRetiro = "SELECT sum (monto) \nFROM movimientos WHERE idcuenta=? AND tipo=? AND estadoDeRegistro = 1";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idCuenta);
			  psSaldoRetiro.setInt(2, tipoMovimientoOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }


			  //ObjSaldosMovimientosFA saldoParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(idParticipanteOrigen,idGrupo,0,fecha);//El saldo del participante

			  String consulta = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
			  PreparedStatement ps = conn.prepareStatement(consulta);

              if(plan.equals("2")){
                saldoDelGrupo = ((ObjSaldosMovimientosPP)(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(idGrupo,0,fecha,"1"))).getSaldoFondo();
                saldoDelParticipante = ((ObjSaldosMovimientosPP)(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(idCuenta,idGrupo,0,fecha))).getSaldoFondo();
              
                if (!incluirOrigen){
				  saldoDelGrupo-=saldoDelParticipante;
                }

                for (int i = 0; i < participantesActivos.size(); i++){
				  ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
				  if (objListaParticipantes.getIdParticipante() != idParticipanteOrigen || incluirOrigen){
					  double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdCuenta(), saldoDelGrupo, monto,plan);
					  insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoDestino, montoInd, 0, fecha);
				  }
                }

              }else{
                saldoDelGrupo = ((ObjSaldosMovimientosFA)(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,0,fecha))).getSaldo();
                saldoDelParticipante = ((ObjSaldosMovimientosFA)(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(idParticipanteOrigen,idGrupo,0,fecha))).getSaldo();

                if (!incluirOrigen){
				  saldoDelGrupo-=saldoDelParticipante;
                }

                for (int i = 0; i < participantesActivos.size(); i++){
				  ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
				  if (objListaParticipantes.getIdParticipante() != idParticipanteOrigen || incluirOrigen){
					  double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdParticipante(), saldoDelGrupo, monto,plan);
					  insertaMovimiento(ps,objListaParticipantes.getIdCuenta() , tipoMovimientoDestino, montoInd, 0, fecha);
				  }
                }
              }

			  insertaMovimiento(ps,idCuenta, tipoMovimientoOrigen, -monto, 0, fecha);

		  }catch (Exception e)
		  {
			  System.out.println("ERROR: void transfiereDeParticipanteATodosLosParticipantes("+idGrupo+","+plan+","+idParticipanteOrigen+","+monto+")");
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }


	  /*@Alex*/
	  /*
	  * Transfiere una cantidad de un participante a una Cuenta Empresa
	  */
	  public String transfiereDeParticipanteACuentaEmpresa(int idGrupo, String plan, int idParticipante, int tipoMovimientoOrigen, int tipoCuentaEmpresa, double monto,long fecha, String descripcion) throws SQLException, NamingException
	  {
		  try
		  {
			  getConexion();

			  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);

			  String consultaMovimientos = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
			  String consultaCuentaEmpresa = "INSERT INTO cuentaEmpresa (idGrupo, fecha, tipo, monto, descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)";

			  String consultaSaldoRetiro = "SELECT sum (monto) \nFROM movimientos WHERE idcuenta=? AND tipo=? AND estadoDeRegistro=1";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idCuenta);
			  psSaldoRetiro.setInt(2, tipoMovimientoOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  PreparedStatement ps = conn.prepareStatement(consultaMovimientos);
			  PreparedStatement psEmpresa = conn.prepareStatement(consultaCuentaEmpresa);

			  insertaMovimiento(ps,idCuenta, tipoMovimientoOrigen, -monto, 0, fecha);

			  psEmpresa.setInt(1, idGrupo);
			  psEmpresa.setLong(2, fecha);
			  psEmpresa.setInt(3, tipoCuentaEmpresa);
			  psEmpresa.setDouble(4, monto);
			  psEmpresa.setString(5, descripcion);

			  psEmpresa.executeUpdate();

		  }catch (Exception e)
		  {
			  System.out.println("void transfiereDeParticipanteACuentaEmpresa("+idGrupo+","+plan+","+idParticipante+","+tipoMovimientoOrigen+","+tipoCuentaEmpresa+","+monto+","+descripcion+","+fecha+")");
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }

	  /*@Alex*/
	  /*
	  * Transfiere una cantidad de todos los participantes a un solo participante
	  */
	  public String transfiereDeTodosLosParticipantesAUnParticipante(int idGrupo, String plan,int idParticipanteDestino, int tipoMovimientoOrigen, int tipoMovimientoDestino, double monto, long fecha, boolean incluirDestino) throws SQLException, NamingException
	  {

		  try
		  {
			  getConexion();

			  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipanteDestino, plan);

			  String consultaSaldoRetiro = "select /*+ INDEX(movimientos ind01_movimientos)*/ sum (movimientos.monto) \nFROM participantes, movimientos, cuentas WHERE participantes.idgrupo=? AND "+
										   " participantes.estadoDeRegistro = 1 AND " +
										   " cuentas.estadoDeRegistro = 1 AND " +
										   " movimientos.estadoDeRegistro = 1 AND " +
										   "cuentas.idparticipante=participantes.idparticipante AND movimientos.idcuenta=cuentas.idcuenta AND " +
										   "cuentas.plan=? AND " +
										   "(cuentas.estatus='3' OR cuentas.estatus>300) AND " +
										   "movimientos.tipo=?";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idGrupo);
			  psSaldoRetiro.setString(2, plan);
			  psSaldoRetiro.setInt(3, tipoMovimientoOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  Vector participantesActivos = new AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(idGrupo,plan);

			  ObjSaldosMovimientosFA saldoGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,0,fecha);//El saldo del grupo
			  ObjSaldosMovimientosFA saldoParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(idParticipanteDestino,idGrupo,0,fecha);//El saldo del participante

			  double saldoDelGrupo = saldoGrupo.getSaldo();

			  if (!incluirDestino)
			  {
				  saldoDelGrupo-=saldoParticipante.getSaldo();
			  }

			  double montoTotal = 0;

			  for (int i = 0; i < participantesActivos.size(); i++)
			  {
				  ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
				  if (objListaParticipantes.getIdParticipante() != idParticipanteDestino || incluirDestino)
				  {
					  double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdParticipante(), saldoDelGrupo, monto,plan);
					  montoTotal += montoInd;
					  insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoOrigen, -montoInd, 0.0, fecha);
				  }
			  }
			  insertaMovimiento(ps,idCuenta, tipoMovimientoDestino, monto, 0.0, fecha);
		  }catch (Exception e)
		  {
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }


	  /*@Alex*/
	  /*
	   * Transfiere una cantidad de todos los participantes a todos los participantes
	   */
	  public String transfiereDeTodosLosParticipantesATodosLosParticipantes(int idGrupo, String plan, int tipoMovimientoOrigen, int tipoMovimientoDestino, double monto, long fecha) throws SQLException, NamingException
	  {

		  try
		  {
			  getConexion();

			  String consultaSaldoRetiro = "select /*+ INDEX(movimientos ind01_movimientos)*/ sum (movimientos.monto) \nFROM participantes, movimientos, cuentas WHERE participantes.idgrupo=? AND "+
										   "cuentas.idparticipante=participantes.idparticipante AND movimientos.idcuenta=cuentas.idcuenta AND " +
										   " participantes.estadoDeRegistro = 1 AND " +
										   " cuentas.estadoDeRegistro = 1 AND " +
										   " movimientos.estadoDeRegistro = 1 AND " +
										   "cuentas.plan=? AND " +
										   "(cuentas.estatus='3' OR cuentas.estatus>300) AND " +
										   "movimientos.tipo=?";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idGrupo);
			  psSaldoRetiro.setString(2, plan);
			  psSaldoRetiro.setInt(3, tipoMovimientoOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  Vector participantesActivos = new AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(idGrupo,plan);

			  ObjSaldosMovimientosFA saldoGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,0,fecha);//El saldo del grupo
			  double saldoDelGrupo = saldoGrupo.getSaldo();

			  double montoTotal = 0;

			  for (int i = 0; i < participantesActivos.size(); i++)
			  {
				  ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);

				  double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdParticipante(), saldoDelGrupo, monto,plan);
				  montoTotal += montoInd;

				  insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoOrigen, -montoInd, 0.0, fecha);
				  insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoDestino, montoInd, 0.0, fecha);
			  }

		  }catch (Exception e)
		  {
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }


	  /*@Alex*/
	  /*
	   * Transfiere una cantidad de todos los participantes a una Cuenta Empresa
	   */
	  public String transfiereDeTodosLosParticipantesACuentaEmpresa(int idGrupo, String plan, int tipoMovimientoOrigen, int tipoCuentaEmpresa, double monto, long fecha, String descripcion) throws SQLException, NamingException
	  {
		  try
		  {
			  getConexion();

			  String consultaSaldoRetiro = "select /*+ INDEX(movimientos ind01_movimientos)*/ sum (movimientos.monto) \nFROM participantes, movimientos, cuentas WHERE participantes.idgrupo=? AND "+
										   "cuentas.idparticipante=participantes.idparticipante AND movimientos.idcuenta=cuentas.idcuenta AND " +
										   " participantes.estadoDeRegistro = 1 AND " +
										   " cuentas.estadoDeRegistro = 1 AND " +
										   " movimientos.estadoDeRegistro = 1 AND " +
										   "cuentas.plan=? AND " +
										   "(cuentas.estatus='3' OR cuentas.estatus>300) AND " +
										   "movimientos.tipo=?";


			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idGrupo);
			  psSaldoRetiro.setString(2, plan);
			  psSaldoRetiro.setInt(3, tipoMovimientoOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  Vector participantesActivos = new AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(idGrupo,plan);

			  ObjSaldosMovimientosFA saldoGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,0,fecha);//El saldo del grupo
			  double saldoDelGrupo = saldoGrupo.getSaldo();

			  String consultaCuentaEmpresa = "INSERT INTO cuentaEmpresa (idGrupo, fecha, tipo, monto, descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)";

			  PreparedStatement psEmpresa = conn.prepareStatement(consultaCuentaEmpresa);

			  psEmpresa.setInt(1, idGrupo);
			  psEmpresa.setLong(2, fecha);
			  psEmpresa.setInt(3, tipoCuentaEmpresa);
			  psEmpresa.setDouble(4, monto);
			  psEmpresa.setString(5, descripcion);

			  psEmpresa.executeUpdate();

			  double montoTotal = 0;

			  for (int i = 0; i < participantesActivos.size(); i++)
			  {
				  ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
				  double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdParticipante(), saldoDelGrupo, monto,plan);
				  montoTotal += montoInd;
				  insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoOrigen, -montoInd, 0.0, fecha);
			  }

		  }catch (Exception e)
		  {
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }



	  /*@Alex*/
	  /*
	   * Transfiere de una cuenta empresa a todos los participantes
	   */
	  public String transfiereDeCuentaEmpresaATodosLosParticipantes(int idGrupo, String plan, int tipoCuentaEmpresa, int tipoMovimientoDestino, double monto, long fecha, String descripcion) throws SQLException, NamingException
	  {

		  try
		  {
			  getConexion();

			  Vector participantesActivos = new AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(idGrupo,plan);

              double saldoDelGrupo = 0;
              if(plan.equals("2")){
                  ObjSaldosMovimientosPP saldoGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(idGrupo,0,fecha,"1");//El saldo del grupo
                    saldoDelGrupo = saldoGrupo.getSaldoFondo() ;
              }else{
                    ObjSaldosMovimientosFA saldoGrupo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,0,fecha);//El saldo del grupo
                    saldoDelGrupo = saldoGrupo.getSaldo();
              }

              //System.out.println("participantesActivos: " + participantesActivos.size());

			  String consultaSaldoRetiro = "SELECT sum (monto) \nFROM cuentaEmpresa WHERE idGrupo=? AND tipo=? AND estadoDeRegistro = 1";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idGrupo);
			  psSaldoRetiro.setInt(2, tipoCuentaEmpresa);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }
			  String consultaCuentaEmpresa = "INSERT INTO cuentaEmpresa (idGrupo, fecha, tipo, monto, descripcion, estadoDeRegistro) VALUES(?,?,?,?,?,1)";

			  PreparedStatement psEmpresa = conn.prepareStatement(consultaCuentaEmpresa);

			  psEmpresa.setInt(1, idGrupo);
			  psEmpresa.setLong(2, fecha);
			  psEmpresa.setInt(3, tipoCuentaEmpresa);
			  psEmpresa.setDouble(4, -monto);
			  psEmpresa.setString(5, descripcion);
			  psEmpresa.executeUpdate();

              String consultaActualizacion = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
              ps = conn.prepareStatement(consultaActualizacion);

              if(plan.equals("2")){
                  for (int i = 0; i < participantesActivos.size(); i++){
                    ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
                    double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdCuenta(), saldoDelGrupo, monto,plan);
                    insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoDestino, montoInd, 0, fecha);
                  }
              }else{
                  for (int i = 0; i < participantesActivos.size(); i++){
                    ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
                    double montoInd = calculaRepartoAParticipantes(fecha,idGrupo,objListaParticipantes.getIdParticipante(), saldoDelGrupo, monto,plan);
                    insertaMovimiento(ps,objListaParticipantes.getIdCuenta(), tipoMovimientoDestino, montoInd, 0, fecha);
                  }
              }

			  

		  }catch (Exception e)
		  {
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }


	  /*@Alex*/
	  /*
	   * Transfiere una cantidad de una cuenta Empresa a un participante
	   */
	  public String transfiereDeCuentaEmpresaAParticipante(int idGrupo, String plan, int idParticipante, int tipoCuentaEmpresa,int tipoMovimientoDestino, double monto, String descripcion,long fecha) throws SQLException, NamingException
	  {
		  try
		  {
			  getConexion();

			  String consultaSaldoRetiro = "SELECT sum (monto) \nFROM cuentaEmpresa WHERE idGrupo=? AND tipo=? AND estadoDeRegistro = 1";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idGrupo);
			  psSaldoRetiro.setInt(2, tipoCuentaEmpresa);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);

			  String consultaMovimientos = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
			  String consultaCuentaEmpresa = "INSERT INTO cuentaEmpresa (idGrupo, fecha, tipo, monto, descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)";

			  PreparedStatement ps = conn.prepareStatement(consultaMovimientos);
			  PreparedStatement psEmpresa = conn.prepareStatement(consultaCuentaEmpresa);

			  insertaMovimiento(ps,idCuenta, tipoMovimientoDestino, monto, 0, fecha);

			  psEmpresa.setInt(1, idGrupo);
			  psEmpresa.setLong(2, fecha);
			  psEmpresa.setInt(3, tipoCuentaEmpresa);
			  psEmpresa.setDouble(4, -monto);
			  psEmpresa.setString(5, descripcion);

			  psEmpresa.executeUpdate();
		  }catch (Exception e)
		  {
			  System.out.println("void transfiereDeCuentaEmpresaAParticipante("+idGrupo+","+plan+","+idParticipante+","+tipoCuentaEmpresa+","+tipoMovimientoDestino+","+monto+","+descripcion+","+fecha+")");
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}


		  return "";
	  }


	  /*@Alex*/
	  /*
	   * Transfiere una cantidad de una cuenta Empresa a una cuenta Empresa
	   */
	  public String transfiereDeCuentaEmpresaACuentaEmpresa(int idGrupo, String plan, int tipoCuentaEmpresaOrigen,int tipoCuentaEmpresaDestino, double monto, String descripcion,long fecha) throws SQLException, NamingException
	  {

		  try
		  {
			  getConexion();

			  String consultaSaldoRetiro = "SELECT sum (monto) \nFROM cuentaEmpresa WHERE idGrupo=? AND tipo=? AND estadoDeRegistro = 1";

			  PreparedStatement psSaldoRetiro = conn.prepareStatement(consultaSaldoRetiro);
			  psSaldoRetiro.setInt(1, idGrupo);
			  psSaldoRetiro.setInt(2, tipoCuentaEmpresaOrigen);

			  rst = psSaldoRetiro.executeQuery();

			  if (rst.next())
			  {
				  double montoActual = rst.getDouble(1);

				  if (montoActual < monto)
				  {
					  return "El monto que esta tratando de retirar ("+monto+") es mayor al monto disponible ("+montoActual+")";
				  }
			  }

			  String consultaCuentaEmpresa = "INSERT INTO cuentaEmpresa (idGrupo, fecha, tipo, monto, descripcion,estadoDeRegistro) VALUES(?,?,?,?,?,1)";

			  PreparedStatement psEmpresa = conn.prepareStatement(consultaCuentaEmpresa);

			  psEmpresa.setInt(1, idGrupo);
			  psEmpresa.setLong(2, fecha);
			  psEmpresa.setInt(3, tipoCuentaEmpresaOrigen);
			  psEmpresa.setDouble(4, -monto);
			  psEmpresa.setString(5, descripcion);
			  psEmpresa.executeUpdate();

			  psEmpresa.setInt(3, tipoCuentaEmpresaDestino);
			  psEmpresa.setDouble(4, monto);

			  psEmpresa.executeUpdate();

		  }catch (Exception e)
		  {
			  System.out.println("void transfiereDeCuentaEmpresaACuentaEmpresa("+idGrupo+","+plan+","+tipoCuentaEmpresaOrigen+","+tipoCuentaEmpresaDestino+","+monto+","+descripcion+","+fecha+")");
			  e.printStackTrace();
		  } finally {
			returnConexion(conn, ps, rst, stmt);
		}

		  return "";
	  }

	  public void traspasaCuentaVirtualCuentaParticipante(int idCuentaVirtual, int idCuentaParticipante, double monto, double intereses, long fecha) throws SQLException, NamingException{
		  Statement stmt2 = null;
		  try {
			  getConexion();
			  stmt2 = conn.createStatement();
//			stmt = conn.createStatement();
			  insertaMovimiento(fecha,idCuentaParticipante,1026,monto,0);
			  insertaMovimiento(fecha,idCuentaParticipante,1027,intereses,0);
			  ObjParticipante op = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(idCuentaParticipante);
			  ObjParticipante op2 = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(idCuentaVirtual);
			  stmt2.executeUpdate("UPDATE cuentas SET estatus = -1 WHERE idCuenta = " + idCuentaVirtual);

			  stmt2.executeUpdate("UPDATE participantes SET loginParticipante = '" + op.getNombre() + "', passwordParticipante = '" + fecha + "' WHERE idParticipante = " + op2.getIdParticipante());
		  }
		  catch (Exception e) {
			  e.printStackTrace();
			  String metodo = "traspasaCuentaVirtualCuentaParticipante(int idCuentaVirtual, int idCuentaParticipante)";
			  throw new SQLException("\n Error BD: " + metodo);
		  }finally {
			  returnConexion(conn, ps, rst, stmt2);
		  }

	}

	public Vector obtieneTipoDeMovimientos(int idGrupo, String plan) throws SQLException, NamingException{
		Vector tipoDeMovimientos = new Vector();
	try {
			getConexion();
			stmt = conn.createStatement();
			rst = stmt.executeQuery("SELECT DISTINCT movimientos.tipo \nFROM participantes,cuentas,movimientos " +
									"WHERE participantes.idgrupo = " + idGrupo +
									" AND participantes.estadoderegistro = 1 " +
									" AND participantes.idparticipante = cuentas.idparticipante " +
									" AND cuentas.estadoderegistro = 1 " +
									" AND cuentas.plan = '" + plan + "'" +
									" AND cuentas.idcuenta = movimientos.idcuenta " +
									" AND movimientos.estadoderegistro = 1 ORDER BY movimientos.tipo ASC");
			while(rst.next()){
				tipoDeMovimientos.addElement(rst.getString(1));
			}
		}
		catch (Exception e) {
			e.printStackTrace();
			String metodo = "obtieneTipoDeMovimientos(" + idGrupo + "," +  plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return tipoDeMovimientos;
	}
	/*Obtener el numero de veces que ha sido aplicado un tipo de movimiento*/
public int obtenCantidadDeVecesOcurridoMovimiento(int idCuenta, int tipoMovimiento, long fechaInicio, long fechaFinal)throws SQLException, NamingException
{
	int cantidad = 0;

	try
	{
		getConexion();
		stmt = conn.createStatement();

		String query = "SELECT count(*) \nFROM movimientos WHERE estadoDeRegistro = 1 AND tipo=" + tipoMovimiento + " AND idCuenta = " + idCuenta + " AND monto > 0 AND fecha >= " + fechaInicio + " AND fecha <= " + fechaFinal;

		rst = stmt.executeQuery(query);

		if (rst.next())
		{
			cantidad = (rst.getInt(1)>0)?rst.getInt(1):0;
		}

	} catch (Exception e) {
		System.out.println("Error Consulta: int obtenCantidadDeVecesOcuarridoMovimiento("+idCuenta + "," + tipoMovimiento + ")");
	} finally {
		returnConexion(conn, ps, rst, stmt);
	}

	return cantidad;
}
public boolean asignaMovimientosACuenta(int idCuentaAnterior,int idCuentaNueva) throws
		NamingException {
	boolean actualizado=false;
        int i=1;
	try {
		getConexion();
		stmt = conn.createStatement();
		stmt.executeUpdate("UPDATE movimientos SET idCuenta=" + idCuentaNueva +", fecha=fecha+"+i+" WHERE idCuenta=" + idCuentaAnterior);
		actualizado=true;
	}
	catch (SQLException e) {
                i++;
		return asignaMovimientosACuentaAnidado(idCuentaAnterior, idCuentaNueva, i);
	}finally {
		returnConexion(conn, ps, rst, stmt);
	}

	return actualizado;
}
private boolean asignaMovimientosACuentaAnidado(int idCuentaAnterior,int idCuentaNueva, int i) throws
		NamingException {
	boolean actualizado=false;

	try {
		getConexion();
		stmt = conn.createStatement();
		stmt.executeUpdate("UPDATE movimientos SET idCuenta=" + idCuentaNueva +", fecha=fecha+"+i+" WHERE idCuenta=" + idCuentaAnterior);
		actualizado=true;
	}
	catch (SQLException e) {
                i++;
		return asignaMovimientosACuentaAnidado(idCuentaAnterior, idCuentaNueva, i);
	}finally {
		returnConexion(conn, ps, rst, stmt);
	}

	return actualizado;
}
public int traerNumeroDePaginasDepositosExtraordinarios(int tamanioDePagina, int idGrupo, String plan) throws SQLException, NamingException {

	int valor = 0;
	try {
		getConexion();
		stmt = conn.createStatement();
		String query = "SELECT COUNT(*) \nFROM participantes,cuentas,movimientos WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + "AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' AND movimientos.tipo = 1026 AND movimientos.idcuenta = cuentas.idcuenta AND movimientos.estadoderegistro = 1";

			rst = stmt.executeQuery(query);
			if (rst.next()) {
				valor = rst.getInt(1);
			}
			if (valor % tamanioDePagina != 0) {
				valor = (int) (valor / tamanioDePagina) + 1;
			} else {
				valor = (int) (valor / tamanioDePagina);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "int traerNumeroDePaginas(" + tamanioDePagina + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

	return valor;
}


public Vector traerTodosParticipantesGrupoPaginado(int idGrupo, String plan, String orden) throws SQLException, NamingException {
	Vector administradores = new Vector();

		try {

			getConexion();

			stmt = conn.createStatement();

			ObjListaParticipantes objListaParticipantes = null;
			String query = "SELECT * \nFROM( SELECT idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus, rownum rn"+
					" \nFROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus"+
					" \nFROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.plan = "+ plan + " AND cuentas.estadoDeRegistro = 1 ORDER BY participantes." + orden + "))";



			rst = stmt.executeQuery(query);
			while (rst.next()) {
				objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes.setIdParticipante(rst.getInt(1));
				objListaParticipantes.setNombre(rst.getString(2));
				objListaParticipantes.setClaveParticipante(rst.getString(3));
				objListaParticipantes.setEstatus(rst.getInt(4));
				objListaParticipantes.setIdCuenta(rst.getInt(5));
				objListaParticipantes.setEstatusCuenta(rst.getInt(6));

				administradores.addElement(objListaParticipantes);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}


	public boolean ajustaIntPrestamoParticipantes(Vector participantes, long fecha, int idGrupo, String plan) throws SQLException, NamingException
	{
		boolean resultado = false;
		PreparedStatement ps2 = null;

		try
		{
			getConexion();

			String consultaActualizacion = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo,estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
			double totalARepartirAlFondo = 0.0;
			int idCuenta = 0;
			ps2 = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)");

			PreparedStatement ps = conn.prepareStatement(consultaActualizacion);
			//PreparedStatement psEmpresa = conn.prepareStatement(consultaCuentaEmpresa);

			for(int i = 0; i< participantes.size(); i++){
				ObjListaParticipantesInfMov objListPart = (ObjListaParticipantesInfMov)participantes.elementAt(i);
				ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)objListPart.getOsmfa();

				if(i==0)idCuenta = osmfa.getIdCuenta();
				insertaMovimiento(ps,osmfa.getIdCuenta(), 1008, objListPart.getDiferencia(), 0, fecha);
				totalARepartirAlFondo += objListPart.getDiferencia();
			}
            //System.out.println("totalARepartirAlFondo: " + totalARepartirAlFondo);
//			new sis.ejb.AccesoEJB().inicializaEjbIntereses()


			Hashtable saldosCuentas = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha,idGrupo,plan,null);
			Vector cuentasPositivas = (Vector) saldosCuentas.get("cuentasPositivas");
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			ObjSaldosMovimientosFA objSaldosMovimientosFA = null;

			//CALCULA INTERESES DE PRESTAMOS
			double divisor = 0.0;
			objSaldosMovimientosFA = (ObjSaldosMovimientosFA)saldosCuentas.get("objSaldosMovimientosFA");

			if(((String)parametros.get("172")).equals("0")){
				divisor = objSaldosMovimientosFA.getSaldosNetos();
			}else if(((String)parametros.get("172")).equals("1")){
				divisor = objSaldosMovimientosFA.getSaldosBrutosSimples();
			}else if(((String)parametros.get("172")).equals("2")){
				divisor = objSaldosMovimientosFA.getSaldosBrutos();
			}if(((String)parametros.get("172")).equals("3")){
                            divisor = objSaldosMovimientosFA.getSaldosBrutosCompuestos();
                        }
            //System.out.println("divisor: " + divisor);
            //System.out.println("totalARepartirAlFondo: " + totalARepartirAlFondo);
			EjbInteresesRemote ejbIntRemote = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
//			EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();



			if(((String)parametros.get("83")).equals("Si")){
                //System.out.println("cuentasPositivas.size(): " + cuentasPositivas.size());
				//Ajustar el Porcentaje del Premio al Ahorro que ya fue repartido con anterioridad
				boolean ajustaPremioAlAhorro = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(idGrupo,5,(totalARepartirAlFondo * (Double.parseDouble((String)parametros.get("84"))/100)),"Ajuste de PA por ajuste de Int. de Prestamo",fecha);
				for (int i = 0; i < cuentasPositivas.size(); i++) {
					ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasPositivas.elementAt(i);
					ejbIntRemote.reparteInteresPorTipo(ps2, fecha, "" + osmfa.identificador,(totalARepartirAlFondo + (-1*(totalARepartirAlFondo * (Double.parseDouble((String)parametros.get("84"))/100)))), osmfa, divisor, parametros,1022);
				}
			}else{
                //System.out.println("cuentasPositivas.size(): " + cuentasPositivas.size());
				for (int i = 0; i < cuentasPositivas.size(); i++) {
					ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) cuentasPositivas.elementAt(i);
					ejbIntRemote.reparteInteresPorTipo(ps2, fecha, "" + osmfa.identificador,totalARepartirAlFondo, osmfa, divisor, parametros,1022);
				}
			}

			resultado = true;

		}catch (Exception e)
		{
			System.out.println("boolean ajustaIntPrestamoParticipantes(Vector participantes," + fecha + ")");
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst, stmt);
		}
		return resultado;
	}

    /*Se agrega este metodo para poder identificar cual es la suma de los movimientos indicados para cada uno de los
     participantes activos
     String movimientos contiene los idMovimientos separados por comas
     */

    public Hashtable obtenerSumaSaldoDeParticipantesMovsEspecificos(int idGrupo,String movimientos) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable resultado = new Hashtable();
		try {
			rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ movimientos.idcuenta, SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
									" participantes.estadoDeRegistro = 1 AND " +
									" participantes.idgrupo = " + idGrupo + " AND " +
									" participantes.idParticipante=cuentas.idParticipante AND " +
									" (cuentas.estatus=1 OR cuentas.estatus=0 OR cuentas.estatus=312) AND " +
									" cuentas.estadoDeRegistro = 1 AND " +
									" movimientos.idCuenta=cuentas.idCuenta AND " +
									"   movimientos.estadoDeRegistro = 1 AND " +
									"   movimientos.tipo in(" + movimientos + ") GROUP BY movimientos.idcuenta");
			while (rst.next()) {
				resultado.put(rst.getString(1), rst.getString(2));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtenerParametrosDeGrupo(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

    public double obtenerSumaSaldoDeParticipanteMovsEspecificos(int idParticipante,String movimientos) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		double resultado = 0;
		try {
			rst = stmt.executeQuery("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM cuentas,participantes,movimientos WHERE " +
									" participantes.estadoDeRegistro = 1 AND " +
									" participantes.idParticipante = " + idParticipante + " AND " +
									" participantes.idParticipante=cuentas.idParticipante AND " +
									" (cuentas.estatus=1 OR cuentas.estatus=0 OR cuentas.estatus=312) AND " +
									" cuentas.estadoDeRegistro = 1 AND " +
									" movimientos.idCuenta=cuentas.idCuenta AND " +
									"   movimientos.estadoDeRegistro = 1 AND " +
									"   movimientos.tipo in(" + movimientos + ") GROUP BY movimientos.idcuenta");
			if (rst.next()) {
				resultado = rst.getDouble(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "double obtenerSumaSaldoDeParticipanteMovsEspecificos(" + idParticipante + "," + movimientos + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

    public Vector obtenMovimientosPorParticipanteYTipo(long fechaInicio, long fechaFin, String[] tiposMovimiento, double montoMinimo, double montoMaximo, double saldoMinimo, double saldoMaximo, int idGrupo, String plan) throws SQLException, RemoteException, NumberFormatException, NamingException {
        getConexion();

        stmt = conn.createStatement();
        String query = "";
        Vector cuentas = new Vector();
        Vector totalMovimientos = new Vector();

        double[] totales = new double[tiposMovimiento.length + 3];

        String consultaTiposMov = "";
        for (int i = 0; i < tiposMovimiento.length; i++) {
            consultaTiposMov += "movimientos.tipo=" + tiposMovimiento[i];
            if (i < (tiposMovimiento.length - 1)) {
                consultaTiposMov += " or ";
            }
        }

        try {
            query = "SELECT cuentas.idCuenta, participantes.nombreParticipante, participantes.claveParticipante, SUM (movimientos.monto) " +
                    "\nFROM participantes,cuentas,movimientos WHERE " +
                    "participantes.idGrupo ='" + idGrupo + "'" +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante" +
                    " AND cuentas.plan = '" + plan + "'" +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta" +
                    " AND movimientos.monto> " + montoMinimo +
                    " AND movimientos.monto< " + montoMaximo +
                    " AND (" + consultaTiposMov + ")" +
                    " AND movimientos.fecha >= '" + fechaInicio + "'" +
                    " AND movimientos.fecha <= '" + fechaFin + "'" +
                    " AND movimientos.estadoDeRegistro = 1 " +
                    " GROUP BY cuentas.idCuenta, participantes.nombreParticipante, participantes.claveParticipante";
            rst = stmt.executeQuery(query);
            while (rst.next()) {
                if(rst.getDouble(4)>saldoMinimo && rst.getDouble(4) < saldoMaximo){
                    String[] datosCuenta = new String[3];
                    datosCuenta[0] = rst.getString(1);
                    datosCuenta[1] = rst.getString(2);
                    datosCuenta[2] = rst.getString(3);
                    cuentas.add(datosCuenta);
                }
            }

            //Consultas par las cuentas seleccionadas
            for (int i = 0; i < cuentas.size(); i++) {
                String[] datosCuenta = (String[]) cuentas.elementAt(i);
                String[] filaParticipante = new String[tiposMovimiento.length + 3];
                filaParticipante[0] = datosCuenta[2];
                filaParticipante[1] = datosCuenta[1];
                double totalFila = 0;
                for (int j = 0; j < tiposMovimiento.length; j++) {
                    query = "SELECT sum(movimientos.monto)  " +
                            "\nFROM cuentas,movimientos WHERE " +
                            " cuentas.plan = '" + plan + "'" +
                            " AND cuentas.estadoDeRegistro = 1 " +
                            " AND cuentas.idCuenta = movimientos.idCuenta" +
                            " AND cuentas.idCuenta = " + datosCuenta[0] +
                            " AND movimientos.tipo= " + tiposMovimiento[j] +
                            " AND movimientos.monto> " + montoMinimo +
                            " AND movimientos.monto< " + montoMaximo +
                            " AND movimientos.estadoDeRegistro = 1 " +
                            " AND fecha >= '" + fechaInicio + "'" +
                            " AND fecha <= '" + fechaFin + "'";
                    rst = stmt.executeQuery(query);
                    if (rst.next()) {
                        double monto = rst.getDouble(1);
                        totales[j + 2] += monto;
                        totalFila += monto;

                        String cadMonto = HerramientasFormato.formatoNumero(monto);
                        filaParticipante[j + 2] = cadMonto;
                    }
                }
                String cadTotFila = HerramientasFormato.formatoNumero(totalFila);
                filaParticipante[filaParticipante.length-1] = cadTotFila;
                totalMovimientos.add(filaParticipante);
            }
            if (totalMovimientos.size() > 0) {
                String[] totalesFormateados = new String[tiposMovimiento.length + 3];
                double totalFila = 0;
                for (int j = 2; j < totalesFormateados.length - 1; j++) {
                    totalesFormateados[j] = HerramientasFormato.formatoNumero(totales[j]);
                    totalFila += totales[j];
                }
                String cadTotFila = HerramientasFormato.formatoNumero(totalFila);
                totalesFormateados[totalesFormateados.length - 1] = cadTotFila;
                totalMovimientos.add(totalesFormateados);
            }

        } catch (SQLException e) {
            System.out.println("Error en sql: " + query);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return totalMovimientos;
    }

    public Vector obtenMovimientosPorParticipanteYTipo(long fechaInicio, long fechaFin, String[] tiposMovimiento, double montoMinimo, double montoMaximo, int idGrupo, String plan, String claveParticipante) throws SQLException, RemoteException, NumberFormatException, NamingException {
        getConexion();

        stmt = conn.createStatement();
        String query = "";
        String[] datosCuenta = new String[3];
        Vector totalMovimientos = new Vector();

        try {
            query = "SELECT cuentas.idCuenta, participantes.nombreParticipante, participantes.claveParticipante " +
                    "\nFROM participantes,cuentas WHERE" +
                    " participantes.idGrupo ='" + idGrupo + "'" +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante" +
                    " AND participantes.claveParticipante = '" + claveParticipante + "'";
            rst = stmt.executeQuery(query);
            if (rst.next()) {
                datosCuenta[0] = rst.getString(1);
                datosCuenta[1] = rst.getString(2);
                datosCuenta[2] = rst.getString(3);
            }

            //Consultas para la cuenta seleccionada
            String[] filaParticipante = new String[tiposMovimiento.length + 3];
            filaParticipante[0] = datosCuenta[2];
            filaParticipante[1] = datosCuenta[1];
            double totalFila = 0;
            for (int j = 0; j < tiposMovimiento.length; j++) {
                query = "SELECT sum(movimientos.monto)  " +
                        "\nFROM cuentas,movimientos WHERE " +
                        " cuentas.plan = '" + plan + "'" +
                        " AND cuentas.estadoDeRegistro = 1 " +
                        " AND cuentas.idCuenta = movimientos.idCuenta" +
                        " AND cuentas.idCuenta = " + datosCuenta[0] +
                        " AND movimientos.tipo= " + tiposMovimiento[j] +
                        " AND movimientos.monto> " + montoMinimo +
                        " AND movimientos.monto< " + montoMaximo +
                            " AND movimientos.estadoDeRegistro = 1 " +
                        " AND fecha >= '" + fechaInicio + "'" +
                        " AND fecha <= '" + fechaFin + "'";
                rst = stmt.executeQuery(query);
                if (rst.next()) {
                    double monto = rst.getDouble(1);
                    totalFila += monto;
                    String cadMonto = HerramientasFormato.formatoNumero(monto);
                    filaParticipante[j + 2] = cadMonto;
                }
            }
            String cadTotFila = HerramientasFormato.formatoNumero(totalFila);
            filaParticipante[filaParticipante.length-1] = cadTotFila;
            totalMovimientos.add(filaParticipante);

        } catch (SQLException e) {
            System.out.println("Error en sql: " + query);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return totalMovimientos;
    }

/**
 *  Consultas para Reportes del Sistema
 */

    public void insertarMovimientosInformativos(Vector movimientosInformativos, long fecha) throws RemoteException, NamingException {

	try{

            getConexion();

            ps = conn.prepareStatement("INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES(?,?,?,?,0,3,?)");

            for (int i = 0; i < movimientosInformativos.size(); i++) {
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) movimientosInformativos.elementAt(i);
                
                //APORTACIONES
		if(osmfa.apoEmpresa != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1001);
                    ps.setDouble(4, osmfa.apoEmpresa);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.apoEmpleado != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1002);
                    ps.setDouble(4, osmfa.apoEmpleado);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.apoVoluntaria != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1003);
                    ps.setDouble(4, osmfa.apoVoluntaria);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.aportacionExtraordinaria != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1026);
                    ps.setDouble(4, osmfa.aportacionExtraordinaria);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                //INTERESES
                if(osmfa.intApoEmpresa != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1004);
                    ps.setDouble(4, osmfa.intApoEmpresa);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.intApoEmpleado != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1005);
                    ps.setDouble(4, osmfa.intApoEmpleado);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.intApoVoluntaria != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1006);
                    ps.setDouble(4, osmfa.intApoVoluntaria);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.intAportacionExtraordinaria != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1027);
                    ps.setDouble(4, osmfa.intAportacionExtraordinaria);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                //PRESTAMOS
                if(osmfa.prestamo != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1007);
                    ps.setDouble(4, osmfa.prestamo);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.intPrestamo != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1008);
                    ps.setDouble(4, osmfa.intPrestamo);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.intRecibidosPorPrestamo != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1022);
                    ps.setDouble(4, osmfa.intRecibidosPorPrestamo);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.comision != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1009);
                    ps.setDouble(4, osmfa.comision);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                //PREPAGOS
                if(osmfa.prepagoCapital != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1018);
                    ps.setDouble(4, osmfa.prepagoCapital);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.prepagoIntereses != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1019);
                    ps.setDouble(4, osmfa.prepagoIntereses);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                //RETIROS
                if(osmfa.retiroEmpresa != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1016);
                    ps.setDouble(4, osmfa.retiroEmpresa);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.retiroParticipante != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1017);
                    ps.setDouble(4, osmfa.retiroParticipante);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.retiroParticipanteVol != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1023);
                    ps.setDouble(4, osmfa.retiroParticipanteVol);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.retiroExtraordinarias != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1029);
                    ps.setDouble(4, osmfa.retiroExtraordinarias);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                //PAGO EXCEDIDO
                if(osmfa.pagoExcedido != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1020);
                    ps.setDouble(4, osmfa.pagoExcedido);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.intPagoExcedido != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1021);
                    ps.setDouble(4, osmfa.intPagoExcedido);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                //COMISIONES
                if(osmfa.comisionDepositosExtr != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1030);
                    ps.setDouble(4, osmfa.comisionDepositosExtr);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.comisionAdministracion != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1032);
                    ps.setDouble(4, osmfa.comisionAdministracion);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.comision2 != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1043);
                    ps.setDouble(4, osmfa.comision2);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.comision3 != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1044);
                    ps.setDouble(4, osmfa.comision3);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.comision4 != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1045);
                    ps.setDouble(4, osmfa.comision4);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                if(osmfa.comision5 != 0){
                    ps.setLong(1, fecha);
                    ps.setInt(2, osmfa.idCuenta);
                    ps.setInt(3, 1046);
                    ps.setDouble(4, osmfa.comision5);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                    ps.addBatch();
		}
                ps.executeBatch();
                ps.clearParameters();
            }
        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    }

    public void actualizarSaldoACero() throws SQLException, RemoteException, NumberFormatException, NamingException {
        getConexion();

        stmt = conn.createStatement();
        String query = "";

        try {
            query = "UPDATE movimientos SET saldo = 0 WHERE saldo <> 0";
            stmt.executeUpdate(query);


        } catch (SQLException e) {
            System.out.println("Error en sql: " + query);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public Hashtable obtienerMovimientosDelMesPorTipo(int idGrupo, String plan, long fecha) throws SQLException, NamingException{

        Hashtable resultado = new Hashtable();
        Vector movimientosEntradas = new Vector();
        Vector movimientosSalidas = new Vector();

        HashMap fechasDiferentes = new HashMap();
        Vector fechasRegistradas = new Vector();

	try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT DISTINCT movimientos.fecha \nFROM participantes,cuentas,movimientos " +
				    " WHERE participantes.idgrupo = " + idGrupo +
				    " AND participantes.estadoderegistro = 1 " +
                                    " AND participantes.idparticipante = cuentas.idparticipante " +
                                    " AND cuentas.estadoderegistro = 1 " +
                                    " AND cuentas.plan = '" + plan + "'" +
                                    " AND cuentas.idcuenta = movimientos.idcuenta " +
                                    " AND movimientos.estadoderegistro = 1 ORDER BY movimientos.fecha ASC");
            while(rst.next()){
                fechasDiferentes.put(""+sis.neg.HerramientasFecha.obtenInicioDia(rst.getLong(1)),"1");
            }

            //De cada fecha en la que hubo movimientos en el mes, se verá de que tipo se realizaron y
            //con que monto

            Iterator it = fechasDiferentes.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry e = (Map.Entry)it.next();
                rst = stmt.executeQuery("SELECT SUM(monto),tipo \nFROM participantes,cuentas,movimientos " +
				    " WHERE participantes.idgrupo = " + idGrupo +
				    " AND participantes.estadoderegistro = 1 " +
                                    " AND participantes.idparticipante = cuentas.idparticipante " +
                                    " AND cuentas.estadoderegistro = 1 " +
                                    " AND cuentas.plan = '" + plan + "'" +
                                    " AND cuentas.idcuenta = movimientos.idcuenta " +
                                    " AND movimientos.estadoderegistro = 1 " +
                                    " AND movimientos.tipo IN(" + sis.neg.NegConstantes.MOVIMIENTOS_REPORTE_TODOS + ")" +
                                    " AND movimientos.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(Long.parseLong((String)e.getKey())) + " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(Long.parseLong((String)e.getKey())) + " GROUP BY movimientos.tipo");

                while(rst.next()){
                    if(sis.neg.HerramientasStrings.contains(sis.neg.NegConstantes.MOVIMIENTOS_REPORTE_ENTRADAS,(String)(rst.getString("tipo")))){
                        
                    }else{
                        
                    }
                }
            }


        }catch(Exception e){
            e.printStackTrace();
	}finally {
            returnConexion(conn, ps, rst, stmt);
	}
	return resultado;
    }

	public void comisionesPorCSV(int idGrupo, Vector elementoComisionesTemp, long fecha, String plan) throws SQLException, NamingException, RemoteException {

		try{
			getConexion();
			stmt = conn.createStatement();
			/*Inicializacion de los EJB*/
			sis.ejb.EjbParametrosRemote ejbParametrosRemote = new sis.ejb.AccesoEJB().inicializaEjbParametros();
                        String queryInsert = "INSERT INTO movimientos (fecha, idCuenta, tipo, monto, saldo, estadoDeRegistro,fechaAplicacion) VALUES (?,?,?,?,?,1,?)";
			ps = conn.prepareStatement(queryInsert);
			int idCuenta = 0;
			String numeroEmpleado	= ejbParametrosRemote.obtenParametroComercial(idGrupo,82);
                        int idValorComision = 1032;
                        int idValorComision2 = 1043;
                        int idValorComision3 = 1044;
                        int idValorComision4 = 1045;
                        int idValorComision5 = 1046;

                        if(plan.equals("2")){
                            idValorComision = 25;
                        }

			for(int i=0;i<elementoComisionesTemp.size();i++){
				DatComisiones datComisiones = (DatComisiones)elementoComisionesTemp.elementAt(i);

				if(numeroEmpleado.equals("idParticipante")){
					consultaSQL = "SELECT cuentas.idCuenta \nFROM participantes,cuentas" +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.idParticipante = '" + datComisiones.getIdParticipante() + "'" +
								  " AND participantes.idGrupo = " + idGrupo +
								  " AND participantes.idParticipante = cuentas.idParticipante" +
								  " AND participantes.estadoDeRegistro = 1" +
								  " AND (cuentas.estatus = 1 OR cuentas.estatus = 2)" +
								  " AND cuentas.estadoDeRegistro = 1" +
								  " AND cuentas.plan = '" + plan + "'";
				}else{
					consultaSQL = "SELECT cuentas.idCuenta \nFROM participantes,cuentas" +
								  " WHERE participantes.estadoDeRegistro = 1" +
								  " AND participantes.claveParticipante = '" + datComisiones.getIdParticipante() + "'" +
								  " AND participantes.idGrupo = " + idGrupo +
								  " AND participantes.idParticipante = cuentas.idParticipante" +
								  " AND participantes.estadoDeRegistro = 1" +
								  " AND (cuentas.estatus = 1 OR cuentas.estatus = 2)" +
								  " AND cuentas.estadoDeRegistro = 1" +
								  " AND cuentas.plan = '" + plan + "'";
				}

				rst = stmt.executeQuery(consultaSQL);

				if(rst.next()){ idCuenta = rst.getInt(1); }

                                long hoy = new java.util.Date().getTime();
				//COMISIONES
				if(datComisiones.getMontoComisionAdministracion() != 0.0){
					//insertaMovimiento(ps,fecha,""+idCuenta,1032,datComisiones.getMontoComisionAdministracion(),0);
                                    ps.setLong(1,fecha);
                                    ps.setInt(2,idCuenta);
                                    ps.setInt(3,idValorComision);
                                    ps.setDouble(4,datComisiones.getMontoComisionAdministracion());
                                    ps.setDouble(5,0);
                                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                                    ps.executeUpdate();
				}
				if(datComisiones.getMontoComision2() != 0.0){
                                    ps.setLong(1,fecha);
                                    ps.setInt(2,idCuenta);
                                    ps.setInt(3,idValorComision2);
                                    ps.setDouble(4,datComisiones.getMontoComision2());
                                    ps.setDouble(5,0);
                                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                                    ps.executeUpdate();
				}
				if(datComisiones.getMontoComision3() != 0.0){
                                    ps.setLong(1,fecha);
                                    ps.setInt(2,idCuenta);
                                    ps.setInt(3,idValorComision3);
                                    ps.setDouble(4,datComisiones.getMontoComision3());
                                    ps.setDouble(5,0);
                                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                                    ps.executeUpdate();
				}
				if(datComisiones.getMontoComision4() != 0.0){
                                    ps.setLong(1,fecha);
                                    ps.setInt(2,idCuenta);
                                    ps.setInt(3,idValorComision4);
                                    ps.setDouble(4,datComisiones.getMontoComision4());
                                    ps.setDouble(5,0);
                                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                                    ps.executeUpdate();
				}
				if(datComisiones.getMontoComision5() != 0.0){
                                    ps.setLong(1,fecha);
                                    ps.setInt(2,idCuenta);
                                    ps.setInt(3,idValorComision5);
                                    ps.setDouble(4,datComisiones.getMontoComision5());
                                    ps.setDouble(5,0);
                                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(hoy));
                                    ps.executeUpdate();
				}
			}

		}catch(Exception e){
			e.printStackTrace();
		}finally{
			returnConexion(conn,ps,rst,stmt);
		}
	}

    //tipo movimientos debe ser de la siguiente forma:
    // tipo1,tipo2,...tipoN
    public ArrayList detalleMovomientosParticipante(int idParticipante, int idGrupo, String tipoMovimientos) throws SQLException, NamingException, RemoteException {

        ArrayList resultado = new ArrayList();

        try{
            getConexion();
            stmt = conn.createStatement();
            /*Inicializacion de los EJB*/

           // String consulta =

            ps = conn.prepareStatement("SELECT movimientos.monto,movimientos.tipo,movimientos.fecha \nFROM participantes,cuentas, movimientos " +
                                       " WHERE participantes.idParticipante = ? AND " +
                                       " participantes.idGrupo = ? AND " +
                                       " participantes.estadoDeRegistro = 1 AND " +
                                       " participantes.idParticipante = cuentas.idParticipante AND " +
                                       " cuentas.estadoDeRegistro = 1 AND " +
                                       " cuentas.idCuenta = movimientos.idCuenta AND " +
                                       " movimientos.estadoDeRegistro = 1 AND " +
                                       " movimientos.monto <> 0 AND " +
                                       " movimientos.tipo IN(" + tipoMovimientos + ") ORDER BY movimientos.fecha ASC");

            ps.setInt(1, idParticipante);
            ps.setInt(2, idGrupo);

            rst = ps.executeQuery();

            String tipo = "";

            while(rst.next()){
                tipo = rst.getString("tipo");
                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                osmfa.fechaLiqidacion = rst.getLong("fecha");

                if(tipo.equals("1001")){
                    osmfa.apoEmpresa 			= rst.getDouble("monto");
		}else if(tipo.equals("1002")){
                    osmfa.apoEmpleado 			= rst.getDouble("monto");
		}else if(tipo.equals("1003")){
                    osmfa.apoVoluntaria 		= rst.getDouble("monto");
		}else if(tipo.equals("1004")){
                    osmfa.intApoEmpresa 		= rst.getDouble("monto");
		}else if(tipo.equals("1005")){
                    osmfa.intApoEmpleado 		= rst.getDouble("monto");
		}else if(tipo.equals("1006")){
                    osmfa.intApoVoluntaria 		= rst.getDouble("monto");
		}else if(tipo.equals("1012")){
                    osmfa.intMovTransito 		= rst.getDouble("monto");
		}else if(tipo.equals("1008")){
                    osmfa.intPrestamo 			= rst.getDouble("monto");
		}else if(tipo.equals("1021")){
                    osmfa.intPagoExcedido 		= rst.getDouble("monto");
		}else if(tipo.equals("1022")){
                    osmfa.intRecibidosPorPrestamo 	= rst.getDouble("monto");
		}else if(tipo.equals("1007")){
                    osmfa.prestamo 			= rst.getDouble("monto");
		}else if(tipo.equals("1009")){
                    osmfa.comision 			= rst.getDouble("monto");
		}else if(tipo.equals("1011")){
                    osmfa.movTransito 			= rst.getDouble("monto");
		}else if(tipo.equals("1014")){
                    osmfa.liquidacion 			= rst.getDouble("monto");
		}else if(tipo.equals("1033")){
                    osmfa.comisionLiquidacion		= rst.getDouble("monto");
		}else if(tipo.equals("1016")){
                    osmfa.retiroEmpresa 		= rst.getDouble("monto");
		}else if(tipo.equals("1017")){
                    osmfa.retiroParticipante 		= rst.getDouble("monto");
                }else if(tipo.equals("1023")){
                    osmfa.retiroParticipanteVol 	= rst.getDouble("monto");
		}else if(tipo.equals("1029")){
                    osmfa.retiroExtraordinarias 	= rst.getDouble("monto");
		}else if(tipo.equals("1018")){
                    osmfa.prepagoCapital 		= rst.getDouble("monto");
		}else if(tipo.equals("1019")){
                    osmfa.prepagoIntereses 		= rst.getDouble("monto");
		}else if(tipo.equals("1020")){
                    osmfa.pagoExcedido 			= rst.getDouble("monto");
                }else if(tipo.equals("1024")){
                    osmfa.retiroPagoExcedido 		= rst.getDouble("monto");
		}else if(tipo.equals("1026")){
                    osmfa.aportacionExtraordinaria	= rst.getDouble("monto");
		}else if(tipo.equals("1027")){
                    osmfa.intAportacionExtraordinaria	= rst.getDouble("monto");
		}else if(tipo.equals("1028")){
                    osmfa.intRecPorDifLiquidacion	= rst.getDouble("monto");
		}else if(tipo.equals("1030")){
                    osmfa.comisionDepositosExtr         = rst.getDouble("monto");
		}else if(tipo.equals("1031")){
                    osmfa.comisionSeguro		= rst.getDouble("monto");
		}else if(tipo.equals("1032")){
                    osmfa.comisionAdministracion	= rst.getDouble("monto");
                }else if(tipo.equals("1043")){
                    osmfa.comision2                     = rst.getDouble("monto");
		}else if(tipo.equals("1044")){
                    osmfa.comision3                     = rst.getDouble("monto");
		}else if(tipo.equals("1045")){
                    osmfa.comision4                     = rst.getDouble("monto");
		}else if(tipo.equals("1046")){
                    osmfa.comision5                     = rst.getDouble("monto");
		}else if(tipo.equals("1034")){
                    osmfa.comisionRetiro		= rst.getDouble("monto");
		}else if(tipo.equals("1025")){
                    osmfa.premioAlAhorro		= rst.getDouble("monto");
		}
                
                else if(tipo.equals("1035")){
                    osmfa.retiroIntEmpresa		= rst.getDouble("monto");
		}else if(tipo.equals("1036")){
                    osmfa.retiroIntEmpleado		= rst.getDouble("monto");
		}else if(tipo.equals("1037")){
                    osmfa.retiroIntEmpleadoVol		= rst.getDouble("monto");
		}else if(tipo.equals("1038")){
                    osmfa.retiroIntPagoExcedido		= rst.getDouble("monto");
		}else if(tipo.equals("1039")){
                    osmfa.retiroIntRecXPres		= rst.getDouble("monto");
		}else if(tipo.equals("1040")){
                    osmfa.retiroIntRecXLiq		= rst.getDouble("monto");
		}else if(tipo.equals("1041")){
                    osmfa.retiroPremioAlAhorro		= rst.getDouble("monto");
		}else if(tipo.equals("1042")){
                    osmfa.retiroIntExtraordinaria	= rst.getDouble("monto");
		}

                resultado.add(osmfa);
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }


    public Vector guardarHistoricoAjusteRetroactivos(int idParticipante, int tipo, double monto, long fechaAnterior,long fechaNueva, int idGrupo) throws SQLException, NamingException, RemoteException {

        ArrayList resultado = new ArrayList();
        Vector fechas = new Vector();

        try{
            getConexion();
            stmt = conn.createStatement();
            /*Inicializacion de los EJB*/

            ps = conn.prepareStatement("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = ? AND fecha = ? AND estadoDeRegistro = 1 AND tipo = 1008");

            int idCuenta = 0;
            long fecha = 0;

            //Verifica si el dia a que se cambio el prepago, ya había intereses para ese día
            long inicioFechaNueva = HerramientasFecha.obtenInicioDia(fechaNueva);
            long finFechaNueva = HerramientasFecha.obtenInicioDia(fechaNueva);
            
           String consulta = "SELECT movimientos.monto \nFROM participantes,cuentas,movimientos WHERE " +
                            " participantes.idParticipante = " + idParticipante + " AND " +
                            " participantes.idGrupo = " + idGrupo + " AND " +
                            " participantes.estadoDeRegistro = 1 AND " +
                            " participantes.idParticipante = cuentas.idParticipante AND " +
                            " cuentas.estadoDeRegistro = 1 AND " +
                            " cuentas.idCuenta = movimientos.idCuenta AND " +
                            " movimientos.estadoDeRegistro = 1 AND " +
                            " movimientos.monto <> 0 AND " +
                            " movimientos.tipo = 1008 AND movimientos.fecha >= " + inicioFechaNueva + " AND fecha <= " + finFechaNueva;
            rst = stmt.executeQuery(consulta);

            if(rst.next()){
                //
            }else{
                //System.out.println("Si AGREGO");
                fechas.add(""+fechaNueva);
            }

           consulta = "SELECT movimientos.* \nFROM participantes,cuentas,movimientos WHERE " +
                            " participantes.idParticipante = " + idParticipante + " AND " +
                            " participantes.idGrupo = " + idGrupo + " AND " +
                            " participantes.estadoDeRegistro = 1 AND " +
                            " participantes.idParticipante = cuentas.idParticipante AND " +
                            " cuentas.estadoDeRegistro = 1 AND " +
                            " cuentas.idCuenta = movimientos.idCuenta AND " +
                            " movimientos.estadoDeRegistro = 1 AND " +
                            " movimientos.monto <> 0 AND " +
                            " movimientos.tipo = 1008 AND movimientos.fecha >= " + finFechaNueva;

            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                //System.out.println("Entro");

                idCuenta = rst.getInt("idCuenta");
                fecha = rst.getLong("fecha");

                ps.setInt(1, idCuenta);
                ps.setLong(2, fecha);
                ps.execute();
                fechas.add(""+fecha);
            }


            stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = " + idCuenta + " AND tipo = " + tipo + " AND estadoDeRegistro = 1 AND fecha = " + fechaAnterior + " AND monto = " + monto);
            
            int cont = 1;
            boolean rev = true;
            
            do{
                try{
                stmt.executeUpdate("INSERT INTO movimientos VALUES (" + (fechaNueva+cont) + "," + idCuenta + "," + tipo + "," + monto + ", 0,1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                rev = false;
                }catch(Exception e){
                    cont++;
                }
            }while(rev);

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return fechas;
    }

    public Vector guardarHistoricoAjusteRetroactivosCSV(Vector participantes, int idGrupo, String plan) throws SQLException, NamingException, RemoteException {

        ArrayList resultado = new ArrayList();
        Vector fechas = new Vector();
        HashSet lista = new HashSet();

        try{
            getConexion();
            stmt = conn.createStatement();

            ps = conn.prepareStatement("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = ? AND fecha >= ? AND fecha <= ? AND estadoDeRegistro = 1 AND tipo = 1008");

            int idCuenta = 0;
            long fecha = 0, fechaNueva = 0,fechaAnterior = 0;

            long inicioTemp = ((ObjPrepago)participantes.get(0)).getFecha();
            long finTemp = ((ObjPrepago)participantes.get(0)).getFechaNueva();
            long temp = 0;

            if(finTemp < inicioTemp){
                temp = finTemp;
                finTemp = inicioTemp;
                inicioTemp = temp;
            }

            for(int i=0; i<participantes.size(); i++){

                //System.out.println("A " + i);

                ObjPrepago objPrepago = (ObjPrepago)participantes.get(i);
                fechaNueva = objPrepago.getFechaNueva();
                fechaAnterior = objPrepago.getFecha();

                //Verifica si el dia a que se cambio el prepago, ya había intereses para ese día
                long inicioFechaNueva = HerramientasFecha.obtenInicioDia(objPrepago.getFechaNueva());
                long finFechaNueva = HerramientasFecha.obtenInicioDia(objPrepago.getFechaNueva());
                long fehcEliminar = inicioFechaNueva;

                if(objPrepago.getFechaNueva() >  objPrepago.getFecha()){
                    fehcEliminar = HerramientasFecha.obtenInicioDia(objPrepago.getFecha());
                }


          String consulta = "SELECT movimientos.* \nFROM movimientos WHERE " +
                            " movimientos.idCuenta = " + objPrepago.getIdCuenta() + " AND " +
                            " movimientos.estadoDeRegistro = 1 AND " +
                            " movimientos.monto <> 0 AND " +
                            " movimientos.tipo = 1008 AND movimientos.fecha >= " + fehcEliminar + " order by movimientos.fecha ASC";

            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                //System.out.println("Entro");

                idCuenta = rst.getInt("idCuenta");
                fecha = rst.getLong("fecha");

                ps.setInt(1, idCuenta);
                ps.setLong(2, sis.neg.HerramientasFecha.obtenInicioDia(fecha));
                ps.setLong(3, sis.neg.HerramientasFecha.obtenFinDia(fecha));
                ps.execute();
                //fechas.add();
            }

            if(objPrepago.getMontoCapital() > 0){
                stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = " + idCuenta + " AND tipo = 1018 AND estadoDeRegistro = 1 AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaAnterior) + " AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaAnterior) + " AND monto = " + objPrepago.getMontoCapital());

                int cont = 1;
                boolean rev = true;

                do{
                    try{
                        stmt.executeUpdate("INSERT INTO movimientos VALUES (" + (fechaNueva+cont) + "," + idCuenta + ",1018," + objPrepago.getMontoCapital() + ", 0,1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                        rev = false;
                    }catch(Exception e){
                        cont++;
                    }
                }while(rev);
            }
            
            if(objPrepago.getMontoIntereses() > 0){
                stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = " + idCuenta + " AND tipo = 1019 AND estadoDeRegistro = 1 AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaAnterior) + " AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaAnterior) + " AND monto = " + objPrepago.getMontoIntereses());

                int cont = 1;
                boolean rev = true;

                do{
                    try{
                        stmt.executeUpdate("INSERT INTO movimientos VALUES (" + (fechaNueva+cont) + "," + idCuenta + ",1019," + objPrepago.getMontoIntereses() + ", 0,1,"+sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime())+")");
                        rev = false;
                    }catch(Exception e){
                        cont++;
                    }
                }while(rev);
            }


       }
//System.out.print("inicioTemp: " + inicioTemp);
        String consulta = "SELECT movimientos.* \nFROM participantes,cuentas, movimientos WHERE " +
                          " participantes.idGrupo = " + idGrupo +
                          " AND participantes.estadoDeRegistro = 1 " +
                          " AND participantes.idParticipante = cuentas.idParticipante " +
                          " AND cuentas.estadoDeRegistro = 1 " +
                          " AND cuentas.idCuenta = movimientos.idCuenta " +
                          " AND movimientos.tipo = 1008 " +
                          " AND movimientos.monto > 0 " +
                          " AND movimientos.estadoDeRegistro = 4 " +
                          " AND movimientos.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(inicioTemp) + " order by movimientos.fecha ASC";

//        System.out.print("consulta:"+consulta);
            rst = stmt.executeQuery(consulta);

            while(rst.next()){
                fecha = rst.getLong("fecha");
//                System.out.print("EE:"+sis.neg.HerramientasFecha.obtenInicioDia(fecha));
                lista.add(""+sis.neg.HerramientasFecha.obtenInicioDia(fecha));
            }

           String valorFecha = "";
            Iterator iter = lista.iterator();

            while(iter.hasNext()){
                valorFecha = (String)iter.next();
//                System.out.print("valorFecha:"+valorFecha);
                resultado.add(valorFecha);
            }
            Collections.sort(resultado);
            
            for(int i=0;i<resultado.size();i++){
                fechas.add((String)resultado.get(i));
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return fechas;
    }

    public Vector guardarHistoricoRetroactivos(int tipo, long fechaAnterior,long fechaNueva, int idGrupo) throws SQLException, NamingException, RemoteException {

        Vector resultado = new Vector();

        try{
            getConexion();
            stmt = conn.createStatement();
            /*Inicializacion de los EJB*/
            ps = conn.prepareStatement("INSERT INTO movimientos VALUES(?,?,?,?,?,4,?)");

            //Consulta para obtener los historicos a respaldar
            rst = stmt.executeQuery("" +
                    "SELECT m.fecha,m.idCuenta,m.monto,m.saldo \nFROM participantes p, cuentas c, movimientos m WHERE " +
                    " p.idGrupo = " + idGrupo +
                    " AND p.estadoDeRegistro = 1 " +
                    " AND p.idParticipante = c.idParticipante " +
                    " AND c.estadoDeRegistro = 1 " +
                    " AND c.idCuenta = m.idCuenta " +
                    " AND m.tipo = " + tipo +
                    " AND m.estadoDeRegistro = 1 " +
                    " AND m.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaAnterior) + " AND fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaNueva));

            while(rst.next()){
                ObjMovimiento om = new ObjMovimiento();
                om.setFecha(rst.getLong("fecha"));
                om.setIdCuenta(rst.getInt("idCuenta"));
                om.setMonto(rst.getDouble("monto"));
                om.setSaldo(rst.getDouble("saldo"));
                resultado.add(om);

                int cont = 1;

                boolean rev = true;

                do{
                    try{
                        ps.setLong(1, (om.getFecha()+cont));
                        ps.setInt(2, om.getIdCuenta());
                        ps.setInt(3, tipo);
                        ps.setDouble(4, om.getMonto());
                        ps.setDouble(5, om.getSaldo());
                        ps.setLong(6, sis.neg.HerramientasFecha.obtenFechaRegistro(new java.util.Date().getTime()));
                        ps.executeUpdate();
                        rev = false;
                   }catch(Exception e){
                    cont++;
                   }
                }while(rev);
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

    public double obtenerSaldoHistoricosPeriodo(long fechaIni, long fechafin,int idParticipante, int idGrupo) throws SQLException, NamingException, RemoteException {

        double resultado = 0;

        try{
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT SUM(movimientos.monto) monto \nFROM participantes,cuentas,movimientos " +
                    " WHERE participantes.idGrupo = " + idGrupo +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.tipo = 1008 " +
                    " AND movimientos.estadoDeRegistro = 4 "+
                    " AND movimientos.fecha >=" + sis.neg.HerramientasFecha.obtenInicioDia(fechaIni) + " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechafin));

            while(rst.next()){
                resultado = rst.getDouble("monto");
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

    public double obtenerSaldoHistoricosYActivosPeriodo(long fechaIni, long fechafin,int idParticipante, int idGrupo) throws SQLException, NamingException, RemoteException {

        double resultado = 0;
        Vector fechas = new Vector();
        HashSet lista = new HashSet();

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT sum(movimientos.monto) monto \nFROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idParticipante = ? AND " +
                    " participantes.idGrupo = ? AND " +
                    " participantes.estadoDeRegistro = 1 AND " +
                    " participantes.idParticipante = cuentas.idParticipante AND " +
                    " cuentas.estadoDeRegistro = 1 AND " +
                    " cuentas.idCuenta = movimientos.idCuenta AND " +
                    " movimientos.estadoDeRegistro = 1 AND " +
                    " movimientos.tipo = 1008 AND " +
                    " movimientos.fecha >= ? AND movimientos.fecha <= ?");
            
            rst = stmt.executeQuery("SELECT DISTINCT(fecha) \nFROM participantes,cuentas,movimientos " +
                    " WHERE participantes.idGrupo = " + idGrupo +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.tipo = 1008 " +
                    " AND movimientos.estadoDeRegistro = 4 "+
                    " AND movimientos.fecha >=" + sis.neg.HerramientasFecha.obtenInicioDia(fechaIni) + " AND movimientos.fecha <= " + sis.neg.HerramientasFecha.obtenFinDia(fechafin));

            while(rst.next()){
                lista.add(""+sis.neg.HerramientasFecha.obtenInicioDia(rst.getLong("fecha")));
            }
            double monto = 0;
            for(Iterator it = lista.iterator(); it.hasNext(); ){
                String fecha = (String)it.next();
                //System.out.println("fecha: " + fecha);
                ps.setInt(1, idParticipante);
                ps.setInt(2, idGrupo);
                ps.setLong(3, sis.neg.HerramientasFecha.obtenInicioDia(Long.parseLong(fecha)));
                ps.setLong(4, sis.neg.HerramientasFecha.obtenFinDia(Long.parseLong(fecha)));
                rst = ps.executeQuery();
                if(rst.next()){
                    monto = rst.getDouble("monto");
                    //System.out.println("monto: " + monto);
                    resultado += monto;
                }
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

        public double obtenerSaldoHistoricosaFecha(long fecha, int idCuenta, int idGrupo) throws SQLException, NamingException, RemoteException {

        double resultado = 0;
        Vector fechas = new Vector();
        HashSet lista = new HashSet();

        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT sum(movimientos.monto) monto \nFROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idGrupo = ? AND " +
                    " participantes.estadoDeRegistro = 1 AND " +
                    " participantes.idParticipante = cuentas.idParticipante AND " +
                    " cuentas.idCuenta = ? AND " +
                    " cuentas.estadoDeRegistro = 1 AND " +
                    " cuentas.idCuenta = movimientos.idCuenta AND " +
                    " movimientos.estadoDeRegistro = 1 AND " +
                    " movimientos.tipo = 1008 AND " +
                    " movimientos.fecha >= ? AND movimientos.fecha <= ?");

                ps.setInt(1, idCuenta);
                ps.setInt(2, idGrupo);
                ps.setLong(3, sis.neg.HerramientasFecha.obtenInicioDia(fecha));
                ps.setLong(4, sis.neg.HerramientasFecha.obtenFinDia(fecha));
                rst = ps.executeQuery();
                if(rst.next()){
                    resultado = rst.getDouble("monto");
                }
        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

        public double obtenerSaldoHistoricosaGrupo(long fecha,int idGrupo,int estatus) throws SQLException, NamingException, RemoteException {

        double resultado = 0;

        try{
            getConexion();
            stmt = conn.createStatement();

            if(estatus == 4){//Se obtienen los historicos
                    ps = conn.prepareStatement("SELECT sum(movimientos.monto) monto \nFROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idGrupo = ? AND " +
                    " participantes.estadoDeRegistro = 1 AND " +
                    " participantes.idParticipante = cuentas.idParticipante AND " +
                    " cuentas.estadoDeRegistro = 1 AND " +
                    " cuentas.idCuenta = movimientos.idCuenta AND " +
                    " movimientos.estadoDeRegistro = 4 AND " +
                    " movimientos.tipo = 1008 AND " +
                    " movimientos.fecha >= ? AND movimientos.fecha <= ?");
                    ps.setInt(1, idGrupo);
                    ps.setLong(2, sis.neg.HerramientasFecha.obtenInicioDia(fecha));
                    ps.setLong(3, sis.neg.HerramientasFecha.obtenFinDia(fecha));
                    rst = ps.executeQuery();
                    if(rst.next()){
                        resultado = rst.getDouble("monto");
                    }
            }else if(estatus == 1){
                ps = conn.prepareStatement("SELECT sum(movimientos.monto) monto \nFROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idGrupo = ? AND " +
                    " participantes.estadoDeRegistro = 1 AND " +
                    " participantes.idParticipante = cuentas.idParticipante AND " +
                    " cuentas.estadoDeRegistro = 1 AND " +
                    " cuentas.idCuenta = movimientos.idCuenta AND " +
                    " movimientos.estadoDeRegistro = 1 AND " +
                    " movimientos.tipo = 1008 AND " +
                    " movimientos.fecha >= ? AND movimientos.fecha <= ? AND " +
                    " movimientos.idCuenta IN(SELECT DISTINCT(movimientos.idCuenta) \nFROM participantes,cuentas,movimientos WHERE " +
                    " participantes.idGrupo = ? AND " +
                    " participantes.estadoDeRegistro = 1 AND " +
                    " participantes.idParticipante = cuentas.idParticipante AND " +
                    " cuentas.estadoDeRegistro = 1 AND " +
                    " cuentas.idCuenta = movimientos.idCuenta AND " +
                    " movimientos.estadoDeRegistro = 4 AND " +
                    " movimientos.tipo = 1008 AND " +
                    " movimientos.fecha >= ? AND movimientos.fecha <= ?)");
                    ps.setInt(1, idGrupo);
                    ps.setLong(2, sis.neg.HerramientasFecha.obtenInicioDia(fecha));
                    ps.setLong(3, sis.neg.HerramientasFecha.obtenFinDia(fecha));
                    ps.setInt(4, idGrupo);
                    ps.setLong(5, sis.neg.HerramientasFecha.obtenInicioDia(fecha));
                    ps.setLong(6, sis.neg.HerramientasFecha.obtenFinDia(fecha));
                    rst = ps.executeQuery();
                    if(rst.next()){
                        resultado = rst.getDouble("monto");
                    }
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }


    public long obtenerFechaMovEnPeriodo(long fechaIni,long fechaFin,int idParticipante,int idGrupo,int tipo) throws SQLException, NamingException, RemoteException {
        long resultado = 0;

        try{
            getConexion();
            stmt = conn.createStatement();

            String consulta = "SELECT movimientos.fecha \nFROM participantes,cuentas, movimientos WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.estadoDeRegistro = 1 " +
                    " AND movimientos.tipo = " + tipo +
                    " AND movimientos.fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaIni) + " AND movimientos.fecha <= " +sis.neg.HerramientasFecha.obtenFinDia(fechaFin);
            //System.out.println("consulta: " + consulta);
            rst = stmt.executeQuery(consulta);

            if(rst.next()){
                resultado = rst.getLong(1);
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

    public long obtenerFechaPrimerMovimiento(int idParticipante, int idGrupo, int tipo) throws SQLException, NamingException, RemoteException {
        long resultado = 0;

        try{
            getConexion();
            stmt = conn.createStatement();

            String consulta = "SELECT movimientos.fecha \nFROM participantes,cuentas, movimientos WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.estadoDeRegistro = 1 " +
                    " AND movimientos.tipo = " + tipo +
                    " ORDER BY movimientos.fecha ASC";
            //System.out.println("consulta: " + consulta);
            rst = stmt.executeQuery(consulta);

            if(rst.next()){
                resultado = rst.getLong(1);
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }
    
    public long obtenerFechaUltimoMovimiento(int idParticipante, int idGrupo, int tipo) throws SQLException, NamingException, RemoteException {
        long resultado = 0;

        try{
            getConexion();
            stmt = conn.createStatement();

            String consulta = "SELECT movimientos.fecha \nFROM participantes,cuentas, movimientos WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND participantes.idParticipante = " + idParticipante +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estadoDeRegistro = 1 " +
                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                    " AND movimientos.estadoDeRegistro = 1 " +
                    " AND movimientos.tipo = " + tipo +
                    " ORDER BY movimientos.fecha DESC";
            //System.out.println("consulta: " + consulta);
            rst = stmt.executeQuery(consulta);

            if(rst.next()){
                resultado = rst.getLong(1);
            }

        }catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

    	public Hashtable obtieneSaldosCuentasFADev(long fecha, int idGrupo, String plan, String tiposMovimientosAExcluir) throws Exception {

		ResultSet rst2 = null;
		Hashtable resultado = new Hashtable();
		try {
		getConexion();

			ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto),tipo \nFROM cuentas,participantes,movimientos WHERE " +
									   "participantes.estadoDeRegistro = 1 AND " +
									   "participantes.idParticipante=cuentas.idParticipante AND " +
									   "(cuentas.estatus=1 OR cuentas.estatus=0 OR cuentas.estatus=312) AND " +
									   "cuentas.estadoDeRegistro = 1 AND " +
									   "movimientos.idCuenta= ? AND " +
									   "movimientos.idCuenta=cuentas.idCuenta AND " +
									   "movimientos.fecha >= ? AND movimientos.fecha <= ? AND" +
									   " movimientos.estadoDeRegistro = 1 GROUP BY tipo ORDER BY tipo");

		Vector cuentasPositivas = new Vector();
		ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();

		double saldo = 0.0, saldoAcumulado = 0.0, saldoAportaciones = 0.0, saldoAcumuladoAportaciones = 0.0,saldoSoloAportaciones=0.0, saldoAcumuladoSoloAportaciones=0.0,saldoSinPrestamo=0.0;

			stmt = conn.createStatement();
			rst2 = stmt.executeQuery("SELECT cuentas.idCuenta \nFROM participantes,cuentas WHERE " +
									 "cuentas.estadoDeRegistro = 1 AND " +
									 "cuentas.plan='" + plan + "' AND " +
									 "participantes.idGrupo='" + idGrupo + "' AND " +
									 "participantes.estadoDeRegistro = 1 AND " +
									 "participantes.idParticipante=cuentas.idParticipante AND " +
									 "(cuentas.estatus=1 OR cuentas.estatus=0 OR cuentas.estatus=312)" );

			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			while (rst2.next()) {
				ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
				osmfa = obtenTotalesParticipanteConFecha(ps, rst2.getString(1), 0, fecha);
				osmfa.identificador = Integer.parseInt(rst2.getString(1));

				//Caso para Cajas Fexibles en las que hay que hacer que si existe el movimiento 1001 ya no se deberan de
				//incluir los demas tipos de movimientos
				if(tiposMovimientosAExcluir!=null){
					if ((((String) parametros.get("59")).equals("3")) & (osmfa.apoEmpresa > 0.0) & ((String)parametros.get("124")).equals("No") ) {
						osmfa = new ObjSaldosMovimientosFA();
					}
				}
				// modificacion para Cyntia
				if (osmfa.getSaldoAportaciones()!=0){

				saldo = osmfa.getSaldo();
				saldoAportaciones = osmfa.getAportaciones();
				saldoSoloAportaciones = osmfa.getSaldoAportaciones();


						cuentasPositivas.addElement(osmfa);

					saldoAcumulado += saldo;
					saldoAcumuladoAportaciones += saldoAportaciones;
					saldoAcumuladoSoloAportaciones += saldoSoloAportaciones;
					if(objSaldosMovimientosFA.prestamo==0) saldoSinPrestamo += saldo;

					objSaldosMovimientosFA.apoEmpresa += osmfa.apoEmpresa;
					objSaldosMovimientosFA.apoEmpleado += osmfa.apoEmpleado;
					objSaldosMovimientosFA.apoVoluntaria += osmfa.apoVoluntaria;
					objSaldosMovimientosFA.intApoEmpresa += osmfa.intApoEmpresa;
					objSaldosMovimientosFA.intApoEmpleado += osmfa.intApoEmpleado;
					objSaldosMovimientosFA.intApoVoluntaria += osmfa.intApoVoluntaria;
					objSaldosMovimientosFA.prestamo += osmfa.prestamo;
					objSaldosMovimientosFA.intPrestamo += osmfa.intPrestamo;
					objSaldosMovimientosFA.comision += osmfa.comision;
					objSaldosMovimientosFA.movTransito += osmfa.movTransito;
					objSaldosMovimientosFA.intMovTransito += osmfa.intMovTransito;
					objSaldosMovimientosFA.liquidacion += osmfa.liquidacion;
					objSaldosMovimientosFA.retiroEmpresa += osmfa.retiroEmpresa;
					objSaldosMovimientosFA.retiroParticipante += osmfa.retiroParticipante;
					objSaldosMovimientosFA.retiroParticipanteVol += osmfa.retiroParticipanteVol;
					objSaldosMovimientosFA.retiroExtraordinarias += osmfa.retiroExtraordinarias;
					objSaldosMovimientosFA.prepagoCapital += osmfa.prepagoCapital;
					objSaldosMovimientosFA.prepagoIntereses += osmfa.prepagoIntereses;
					objSaldosMovimientosFA.pagoExcedido += osmfa.pagoExcedido;
					objSaldosMovimientosFA.intPagoExcedido += osmfa.intPagoExcedido;
					objSaldosMovimientosFA.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
					objSaldosMovimientosFA.retiroPagoExcedido += osmfa.retiroPagoExcedido;
					objSaldosMovimientosFA.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
					objSaldosMovimientosFA.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
					objSaldosMovimientosFA.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
					objSaldosMovimientosFA.comisionDepositosExtr += osmfa.comisionDepositosExtr;
					objSaldosMovimientosFA.comisionSeguro += osmfa.comisionSeguro;
					objSaldosMovimientosFA.comisionAdministracion += osmfa.comisionAdministracion;
					objSaldosMovimientosFA.comision2 += osmfa.comision2;
					objSaldosMovimientosFA.comision3 += osmfa.comision3;
					objSaldosMovimientosFA.comision4 += osmfa.comision4;
					objSaldosMovimientosFA.comision5 += osmfa.comision5;
					objSaldosMovimientosFA.comisionRetiro += osmfa.comisionRetiro;
					objSaldosMovimientosFA.premioAlAhorro += osmfa.premioAlAhorro;
                                        
                                        objSaldosMovimientosFA.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                                        objSaldosMovimientosFA.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                                        objSaldosMovimientosFA.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                                        objSaldosMovimientosFA.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                                        objSaldosMovimientosFA.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                                        objSaldosMovimientosFA.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                                        objSaldosMovimientosFA.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                                        objSaldosMovimientosFA.retiroIntExtraordinaria += osmfa.retiroIntExtraordinaria;

			    }
			}
			resultado.put("cuentasPositivas",cuentasPositivas);
			resultado.put("saldoTotalCuentasPositivas",new Double(saldoAcumulado));
			resultado.put("saldoTotalCuentasSinPrestamo",new Double(saldoSinPrestamo));
			resultado.put("saldoAcumuladoAportaciones",new Double(saldoAcumuladoAportaciones));
			resultado.put("saldoAcumuladoSoloAportaciones",new Double(saldoAcumuladoSoloAportaciones));
			resultado.put("objSaldosMovimientosFA",objSaldosMovimientosFA);

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtieneSaldosCuentasFADev(" + fecha + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps, rst2, stmt);
		}
		return resultado;
	}

    public long getFechaPrestamo(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException
    {

        long resultado = 0;
        try
        {

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT movimientos.fecha \nFROM movimientos WHERE "
                    + " movimientos.idCuenta = " + idCuenta
                    + " AND movimientos.saldo = " + idPrestamo 
                    + " AND movimientos.tipo = 1007" // 1007 = Préstamo
                    + " AND movimientos.estadoDeRegistro = 1");

            if (rst.next())
            {
                resultado = rst.getLong(1);
            }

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
    public double getMontoPrestamoSolicitado(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException
    {

        double resultado = 0;
        try
        {

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT movimientos.monto \nFROM movimientos WHERE "
                    + " movimientos.idCuenta = " + idCuenta
                    + " AND movimientos.saldo = " + idPrestamo 
                    + " AND movimientos.tipo = 1007" // 1007 = Préstamo
                    + " AND movimientos.estadoDeRegistro = 1");

            if (rst.next())
            {
                resultado = rst.getDouble(1);
            }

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
    public double getMontoInteresGeneradoPrestamo(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException
    {

        double resultado = 0;
        try
        {

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT SUM(movimientos.monto) \nFROM movimientos WHERE "
                    + " movimientos.idCuenta = " + idCuenta
                    + " AND movimientos.saldo = " + idPrestamo 
                    + " AND movimientos.tipo = 1008" // 1008 = Interés de Préstamo
                    + " AND movimientos.estadoDeRegistro = 1");

            if (rst.next())
            {
                resultado = rst.getDouble(1);
            }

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

    public ObjParticipante buscaParticipanteConIdCuenta(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT p.idGrupo,p.idParticipante,p.claveParticipante,p.nombreParticipante,p.rfc,p.loginParticipante,p.passwordParticipante,p.fechaDeIngreso,p.idStatus,p.salarioBruto,p.salarioNeto,p.passwordOriginal,p.clabe,p.spei, c.idCuenta " +
									"\nFROM participantes p, cuentas c WHERE p.estadoDeRegistro = 1 AND p.idParticipante = " + idParticipante + " AND c.idParticipante=p.idParticipante");///*Cesar 270607*/
			if (rst.next()) {
				objParticipante = new ObjParticipante();
				objParticipante.setIdGrupo(rst.getInt(1));
				objParticipante.setIdParticipante(rst.getInt(2));
				objParticipante.setClave(rst.getString(3));
				objParticipante.setNombre(rst.getString(4));
				objParticipante.setRfc(rst.getString(5));
				objParticipante.setLogin(rst.getString(6));
				objParticipante.setPassword(rst.getString(7));
				objParticipante.setFechaIngreso(rst.getLong(8));
				objParticipante.setIdStatus(rst.getInt(9));
				objParticipante.setSalarioBruto(rst.getDouble(10));
				objParticipante.setSalarioNeto(rst.getDouble(11));
				objParticipante.setPasswordOriginal(rst.getString(12));
				objParticipante.setClabe(rst.getString(13));
				objParticipante.setSpei(rst.getString(14));
				objParticipante.setIdCuenta(rst.getInt(15));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipanteConIdCuenta(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}
    
    public Vector getPagosAPrestamo(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException
    {
        Vector movs = new Vector();
        try
        {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT * \nFROM movimientos WHERE "
                    + " idCuenta = " + idCuenta
                    + " AND saldo = " + idPrestamo 
                    + " AND estadoDeRegistro = 1"
                    + " AND (tipo=1018 or tipo=1019) ORDER BY fecha"); // 1018 = Prepago capital, 1019 = Prepago Intereses

            while (rst.next())
            {
                ObjMovimiento movimiento = new ObjMovimiento();
                movimiento.setFecha(rst.getLong(1));
                movimiento.setIdCuenta(rst.getInt(2));
                int tipo = rst.getInt(3);
                movimiento.setTipo(tipo);
                movimiento.setMonto(rst.getDouble(4));
                movimiento.setSaldo(rst.getDouble(5));
                if(tipo == 1018) {
                    movimiento.setDescripcion("Prepago Capital");
                } else if(tipo == 1019) {
                    movimiento.setDescripcion("Prepago Intereses");
                }
                movs.add(movimiento);
            }

        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return movs;
    }
    
    public double getTotalMovimientoPrestamos(int idParticipante, int idGrupo, int idPrestamo, int tipoBusqueda) throws SQLException, NamingException, RemoteException
    {
        double resultado = 0;
        try
        {
            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT sum(m.monto) AS monto \nFROM movimientos m, participantes p, cuentas c WHERE "
                    + " p.idGrupo = " + idGrupo
                    + " AND p.idParticipante = " + idParticipante 
                    + " AND p.estadoDeRegistro = 1 AND p.idParticipante = c.idParticipante AND c.estadoDeRegistro = 1"
                    + " AND c.idCuenta = m.idCuenta AND m.estadoDeRegistro = 1 AND m.tipo = " + tipoBusqueda + " AND m.saldo = " + idPrestamo);

            if (rst.next()){
                resultado = rst.getDouble("monto");
            }

        }
        catch (Exception e){
            e.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    public boolean tienePrestamoEnElMismoDiaDispersion(int idParticipante) throws SQLException, NamingException, RemoteException
    {
        long hoy = new java.util.Date().getTime(); //Día actual, en que se consulta
        boolean resultado = false;
        try
        {

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT m.* \nFROM movimientosDispersion m, cuentas c, participantes p " +
                            "WHERE p.idparticipante="+idParticipante+" AND p.idparticipante=c.idparticipante " +
                            "AND c.idcuenta=m.idcuenta AND m.saldo=11 AND m.estadoDeRegistro=1 " +
                            "AND m.fecha>="+HerramientasFecha.obtenInicioDia(hoy)+" AND m.fecha<="+HerramientasFecha.obtenFinDia(hoy)); 
                            //saldo=11 debido a que es el tipo de préstamo que se dio de alta en la dispersión
            
            if (rst.next())
            {
                resultado = true;
            }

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
    
    public boolean tieneLiquidacionDispersion(int idParticipante) throws SQLException, NamingException, RemoteException
    {
        boolean resultado = false;
        try
        {

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT m.* \nFROM movimientosDispersion m, cuentas c, participantes p " +
                            "WHERE p.idparticipante="+idParticipante+" AND p.idparticipante=c.idparticipante " +
                            "AND c.idcuenta=m.idcuenta AND m.saldo=10 AND m.estadoDeRegistro=1 "); 
                            //saldo=10 debido a que es el tipo de liquidación que se dio de alta en la dispersión
            
            if (rst.next())
            {
                resultado = true;
            }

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
    
    
    public Hashtable countPagosPrestamos (int idGrupo, String plan){
        
        Hashtable resultado = new Hashtable();
        String idPrestamo = "", pagos = "";
        try{

            getConexion();
            stmt = conn.createStatement();
            rst = stmt.executeQuery("SELECT count(m.idCuenta) AS PAGOS, m.saldo AS IDPRESTAMO \nFROM participantes p, cuentas c, movimientos m WHERE " +
                                    " p.idgrupo = " + idGrupo +
                                    " AND p.estadoderegistro = 1 AND p.idparticipante = c.idparticipante AND " +
                                    " c.estadoderegistro = 1 AND c.plan = " + plan +
                                    " AND c.idcuenta = m.idcuenta AND " +
                                    " m.estadoderegistro = 1 AND m.tipo = 1018 AND m.monto>0.1  GROUP BY m.saldo"); 
            
            while(rst.next()){
                idPrestamo = ""+rst.getInt("IDPRESTAMO");
                pagos = rst.getString("PAGOS");
                resultado.put(idPrestamo,pagos);
            }
        }
        catch (Exception e){
            e.printStackTrace();
        }
        finally{
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    /*Obtiene el saldo total del fondo para un grupo de Fondo de Ahorro*/
    public Hashtable obtenTotalesGrupoFA(int plan) throws SQLException,
            NamingException, RemoteException {
        Hashtable montos = new Hashtable();
        try {
            getConexion();
            stmt = conn.createStatement();

            ArrayList grupos = new ArrayList();
            rst = stmt.executeQuery("SELECT DISTINCT(grupos.idGrupo) \nFROM grupos,permisosGrupos,usuarios WHERE " +
                                        "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) \nFROM grupos,parametroscomerciales,permisosGrupos WHERE " +
                                        "                        parametroscomerciales.idtipoparametrocomercial = 163 AND " +
                                        "                        parametroscomerciales.estadoDeRegistro = 1 AND " +
                                        "                        parametroscomerciales.valor = 'No' AND " +
                                        "                        parametroscomerciales.idgrupo = grupos.idgrupo AND " +
                                        "                        permisosgrupos.estadoderegistro = 1 AND " +
                                        "                        permisosGrupos.plan = " + plan + 
                                        "                        AND grupos.idgrupo = permisosGrupos.idgrupo AND " +
                                        "                        grupos.estadoderegistro = 1 " +
                                        "                        ) AND " +
                                        "                        grupos.estadoderegistro = 1 AND " +
                                        "                        permisosGrupos.idgrupo = grupos.idgrupo AND " +
                                        "                        permisosGrupos.plan = " + plan +
                                        "                        AND permisosGrupos.estadoderegistro = 1 AND " +
                                        "                        permisosGrupos.idusuario = usuarios.idusuario AND " +
                                        "                        usuarios.tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA +
                                        "                        AND usuarios.estadoderegistro = 1");
            while (rst.next()) {
                grupos.add(""+rst.getInt(1));
            }

            for (int i = 0; i < grupos.size(); i++) {
                double monto = 0;
                String idGrupo = (String) grupos.get(i);
                rst = stmt.executeQuery(
                        "SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE "
                        + "participantes.estadoDeRegistro = 1 AND"
                        + " participantes.idGrupo = " + idGrupo
                        + " AND participantes.idParticipante = cuentas.idParticipante"
                        + " AND cuentas.idCuenta = movimientos.idCuenta"
                        + " AND (cuentas.estatus = '1' OR cuentas.estatus = '2' OR cuentas.estatus = '312' OR cuentas.estatus = '0')"
                        + " AND cuentas.estadoDeRegistro = 1"
                        + " AND (movimientos.tipo = 1001 OR movimientos.tipo = 1002 OR movimientos.tipo = 1003 OR movimientos.tipo = 1004 OR movimientos.tipo = 1005 OR movimientos.tipo = 1006 OR movimientos.tipo = 1018 OR movimientos.tipo = 1019 OR movimientos.tipo = 1011 OR movimientos.tipo = 1012 OR movimientos.tipo = 1020 OR movimientos.tipo = 1021 OR movimientos.tipo = 1022 OR movimientos.tipo = 1026 OR movimientos.tipo = 1027 OR movimientos.tipo = 1028 OR movimientos.tipo = 1025)"
                        + " AND movimientos.estadoDeRegistro = 1");
                if (rst.next()) {
                    monto = rst.getDouble(1);
                }
                rst = stmt.executeQuery(
                        "SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE"
                        + " participantes.estadoDeRegistro = 1 AND"
                        + " participantes.idGrupo = " + idGrupo
                        + " AND participantes.idParticipante = cuentas.idParticipante"
                        + " AND cuentas.idCuenta = movimientos.idCuenta"
                        + " AND (cuentas.estatus = '1' OR cuentas.estatus = '2')"
                        + " AND cuentas.estadoDeRegistro = 1"
                        + " AND (movimientos.tipo = 1007 OR movimientos.tipo = 1008 OR movimientos.tipo = 1009 OR movimientos.tipo = 1016 OR movimientos.tipo = 1017 OR movimientos.tipo = 1023 OR movimientos.tipo = 1024 OR movimientos.tipo = 1030 OR movimientos.tipo = 1031 OR movimientos.tipo = 1032 OR movimientos.tipo = 1034 OR movimientos.tipo=1029"
                        + " OR movimientos.tipo = 1035 OR movimientos.tipo = 1036 OR movimientos.tipo = 1037 OR movimientos.tipo = 1038 OR movimientos.tipo = 1039 OR movimientos.tipo = 1040 OR movimientos.tipo = 1041 OR movimientos.tipo = 1042 "
                        + " OR movimientos.tipo = 1043 OR movimientos.tipo = 1044 OR movimientos.tipo = 1045 OR movimientos.tipo = 1046) "
                        + " AND movimientos.estadoDeRegistro = 1");

                if (rst.next()) {
                    monto -= rst.getDouble(1);
                }

                //Para contar a los liquidados en Mov. en Transito
                rst = stmt.executeQuery(
                        "SELECT /*+ INDEX(movimientos ind01_movimientos)*/ SUM(movimientos.monto) \nFROM participantes,cuentas,movimientos WHERE"
                        + " participantes.estadoDeRegistro = 1 AND"
                        + " participantes.idGrupo = " + idGrupo
                        + " AND participantes.idParticipante = cuentas.idParticipante"
                        + " AND cuentas.idCuenta = movimientos.idCuenta"
                        + " AND (cuentas.estatus='3' OR cuentas.estatus>300)"
                        + " AND cuentas.estadoDeRegistro = 1"
                        + " AND (movimientos.tipo = 1011 OR movimientos.tipo = 1012)"
                        + " AND movimientos.estadoDeRegistro = 1");

                if (rst.next()) {
                    monto += rst.getDouble(1);
                }
                montos.put(idGrupo, ""+monto);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "double obtenTotalesGrupoFA()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return montos;
    }

}
