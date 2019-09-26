package sis.neg;

import java.util.*;
import sis.obj.*;
import sis.ejb.*;
import java.text.*;
import javax.naming.NamingException;
import sis.ejb.AccesoEJB;
import java.rmi.RemoteException;
import java.sql.SQLException;

public class NegReporteFiniquito {
	public NegReporteFiniquito() {}

		public Hashtable obtenTotalesPorPeriodo(Vector periodos, int idGrupo,String valoresReporte, String plan) throws
		RemoteException, NamingException, SQLException {

			Hashtable saldosTotalesPorPeriodos = new Hashtable();
			double ahorroLiq=0, recPrestamosLiq =0, apoEmpr = 0, apoEmpl = 0, apoVol = 0, intApoEmpr = 0, intApoEmpl = 0, intApoVol = 0, prestamo = 0, intPrestamo = 0, comision = 0, retiroEmpresa = 0,retiroParticipante = 0,retiroParticipanteVol = 0, movTrans = 0, intMovTrans =0, prepagoCapital = 0,prepagoIntereses = 0, pagoExcedido=0, intPagoExcedido =0, liquidacion=0,intRecibPres=0,apoExtr=0,intApoExtr=0,intRecPorDifLiquidacion=0,comisionDepExtr = 0, comisionSeguro = 0, comisionRetiro = 0, comisionAdmin=0, comision2=0, comision3=0, comision4=0, comision5=0, comisionLiq =0,premioAhorro = 0, retiroPagoExcedido = 0, retiroExtraordinarias = 0;
			Vector saldosPeriodos = new Vector();
			ObjSaldosMovimientosFA totalesAcumulados = new ObjSaldosMovimientosFA();
			String existeMovimiento = "";
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			Vector cuentasLiquidadas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtenFechasIdCuentasLiquidadas(idGrupo,(int)3,(int)1014,plan);

			NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
			DecimalFormat df = (DecimalFormat) nf;
			df.applyPattern("$###,###,###,##0.00");
			int k = 0;
			double saldosAportaciones = 0, saldosIntereses = 0, saldosFondoAc = 0, saldosALiquidar = 0;
			EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
			Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(idGrupo,plan);
			try {
				for (int i = 0; i < periodos.size(); i++) {
					k++;
					Vector cuentasPeriodo = new Vector();
					sis.obj.ObjPeriodo objPeriodo = new sis.obj.ObjPeriodo();
					objPeriodo = (ObjPeriodo) periodos.elementAt(i);
					ObjSaldosMovimientosFA objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFATodos(idGrupo,objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),tipoDeMovimientos);

					ObjSaldosMovimientosFA objSaldosLiquidados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoAhorroGrupoPorPeriodoFALiquidados(cuentasLiquidadas,objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),tipoDeMovimientos);


					double saldo = 0.0;
					saldo = objSaldosLiquidados.getSaldo();

					saldosAportaciones	= objSaldos.getSaldoAportaciones();
					saldosIntereses		= objSaldos.getSaldoIntereses();
					saldosFondoAc		+= objSaldos.getSaldoFondo() - saldo;
					saldosALiquidar		+= objSaldos.getSaldo()- saldo;


					apoEmpr					+= objSaldos.apoEmpresa;
					apoEmpl					+= objSaldos.apoEmpleado;
					apoVol					+= objSaldos.apoVoluntaria;
					apoExtr					+= objSaldos.aportacionExtraordinaria;
					intApoEmpr				+= objSaldos.intApoEmpresa;
					intApoEmpl				+= objSaldos.intApoEmpleado;
					intApoVol				+= objSaldos.intApoVoluntaria;
					intApoExtr				+= objSaldos.intAportacionExtraordinaria;
					prestamo				+= objSaldos.prestamo;
					intPrestamo				+= objSaldos.intPrestamo;
					comision				+= objSaldos.comision;
					comisionDepExtr			+= objSaldos.comisionDepositosExtr;
					comisionSeguro			+= objSaldos.comisionSeguro;
					comisionAdmin			+= objSaldos.comisionAdministracion;
					comision2			+= objSaldos.comision2;
					comision3			+= objSaldos.comision3;
					comision4			+= objSaldos.comision4;
					comision5			+= objSaldos.comision5;
					comisionRetiro			+= objSaldos.comisionRetiro;
					comisionLiq				+= objSaldos.comisionLiquidacion;
					retiroEmpresa			+= objSaldos.retiroEmpresa;
					retiroParticipante		+= objSaldos.retiroParticipante;
					retiroParticipanteVol	+= objSaldos.retiroParticipanteVol;
					retiroPagoExcedido      += objSaldos.retiroPagoExcedido;
					retiroExtraordinarias   += objSaldos.retiroExtraordinarias;
					movTrans				+= objSaldos.movTransito;
					intMovTrans				+= objSaldos.intMovTransito;
					prepagoCapital			+= objSaldos.prepagoCapital;
					prepagoIntereses		+= objSaldos.prepagoIntereses;
					liquidacion				+= objSaldos.liquidacion;
					pagoExcedido			+= objSaldos.pagoExcedido;
					intPagoExcedido			+= objSaldos.intPagoExcedido;
					intRecibPres			+= objSaldos.intRecibidosPorPrestamo;
					premioAhorro			+= objSaldos.premioAlAhorro;
					ahorroLiq				+= saldo;
					recPrestamosLiq			+= objSaldosLiquidados.getSaldoPrestamos();
					intRecPorDifLiquidacion += objSaldos.intRecPorDifLiquidacion;

					objSaldos.ahorroDeLiquidaciones						= saldo;
					objSaldos.saldoAportaciones							= saldosAportaciones;
					objSaldos.saldoIntereses							= saldosIntereses;
					objSaldos.saldoTotalDelFondo						= saldosFondoAc;
					objSaldos.saldoALiquidar							= saldosALiquidar;
					objSaldos.recuperacionDePrestamosPorLiquidaciones	= recPrestamosLiq;

					saldosPeriodos.addElement(objSaldos);
				}

				totalesAcumulados.apoEmpresa								= apoEmpr;
				totalesAcumulados.apoEmpleado								= apoEmpl;
				totalesAcumulados.apoVoluntaria								= apoVol;
				totalesAcumulados.aportacionExtraordinaria					= apoExtr;
				totalesAcumulados.intApoEmpresa								= intApoEmpr;
				totalesAcumulados.intApoEmpleado							= intApoEmpl;
				totalesAcumulados.intApoVoluntaria							= intApoVol;
				totalesAcumulados.intAportacionExtraordinaria				= intApoExtr;
				totalesAcumulados.saldoAportaciones							= apoEmpr+apoEmpl+apoVol;
				totalesAcumulados.saldoIntereses							= intApoEmpr+intApoEmpl+intApoVol;
				totalesAcumulados.prestamo									= prestamo;
				totalesAcumulados.intPrestamo								= intPrestamo;
				totalesAcumulados.comision									= comision;
				totalesAcumulados.comisionDepositosExtr						= comisionDepExtr;
				totalesAcumulados.comisionSeguro							= comisionSeguro;
				totalesAcumulados.comisionAdministracion					= comisionAdmin;
				totalesAcumulados.comision2             					= comision2;
				totalesAcumulados.comision3             					= comision3;
				totalesAcumulados.comision4             					= comision4;
				totalesAcumulados.comision5             					= comision5;
				totalesAcumulados.comisionRetiro							= comisionRetiro;
				totalesAcumulados.comisionLiquidacion						= comisionLiq;
				totalesAcumulados.prepagoCapital							= prepagoCapital;
				totalesAcumulados.prepagoIntereses							= prepagoIntereses;
				totalesAcumulados.saldoPrepago								= prepagoCapital + prepagoIntereses;
				totalesAcumulados.retiroEmpresa								= retiroEmpresa;
				totalesAcumulados.retiroParticipante						= retiroParticipante;
				totalesAcumulados.retiroParticipanteVol						= retiroParticipanteVol;
				totalesAcumulados.retiroPagoExcedido                        = retiroPagoExcedido;
				totalesAcumulados.retiroExtraordinarias                     = retiroExtraordinarias;
				totalesAcumulados.saldoRetiro								= retiroEmpresa + retiroParticipante + retiroParticipanteVol + retiroPagoExcedido + retiroExtraordinarias;
				totalesAcumulados.movTransito								= movTrans;
				totalesAcumulados.intMovTransito							= intMovTrans;
				totalesAcumulados.saldoTotalDelFondo						= saldosFondoAc;
				totalesAcumulados.saldoALiquidar 							= saldosALiquidar;
				totalesAcumulados.pagoExcedido 								= pagoExcedido;
				totalesAcumulados.intPagoExcedido 							= intPagoExcedido;
				totalesAcumulados.intRecibidosPorPrestamo					= intRecibPres;
				totalesAcumulados.premioAlAhorro							= premioAhorro;
				totalesAcumulados.liquidacion								= liquidacion;
				totalesAcumulados.ahorroDeLiquidaciones						= ahorroLiq;
				totalesAcumulados.recuperacionDePrestamosPorLiquidaciones	= recPrestamosLiq;
				totalesAcumulados.intRecPorDifLiquidacion					= intRecPorDifLiquidacion;


				if(apoEmpr != 0 & valoresReporte.charAt(0)=='0'){
					existeMovimiento += "\n  Aportacion Empresa: " + df.format(apoEmpr);
				}
				if(intApoEmpr != 0 & valoresReporte.charAt(1)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empresa: " + df.format(intApoEmpr);
				}
				if(apoEmpl != 0 & valoresReporte.charAt(2)=='0'){
					existeMovimiento += "\n  Aportacion Empleado: " + df.format(apoEmpl);
				}
				if(intApoEmpl != 0 & valoresReporte.charAt(3)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empleado: " + df.format(intApoEmpl);
				}
				if(apoVol != 0 & valoresReporte.charAt(4)=='0'){
					existeMovimiento += "\n  Aportacion Voluntaria: " + df.format(apoVol);
				}
				if(intApoVol != 0 & valoresReporte.charAt(5)=='0'){
					existeMovimiento += "\n  Interes Aportacion Voluntaria: " + df.format(intApoVol);
				}
				if(prestamo != 0 & valoresReporte.charAt(8)=='0'){
					existeMovimiento += "\n  Prestamo: " + df.format(prestamo);
				}
				if(intPrestamo != 0 & valoresReporte.charAt(9)=='0'){
					existeMovimiento += "\n  Interes de Prestamos: " + df.format(intPrestamo);
				}
				if(comisionDepExtr != 0 & valoresReporte.charAt(10)=='0'){
					existeMovimiento += "\n  Comision por Deposito Extraordinario: " + df.format(comisionDepExtr);
				}
				if(comision != 0 & valoresReporte.charAt(33)=='0'){
					existeMovimiento += "\n  Comision: " + df.format(comision);
				}
				if(prepagoCapital != 0 & valoresReporte.charAt(11)=='0'){
					existeMovimiento += "\n  Pago Capital: " + df.format(prepagoCapital);
				}
				if(prepagoIntereses != 0 & valoresReporte.charAt(12)=='0'){
					existeMovimiento += "\n  Pago Intereses: " + df.format(prepagoIntereses);
				}
				if(retiroEmpresa != 0 & valoresReporte.charAt(14)=='0'){
					existeMovimiento += "\n  Retiro Empresa: " + df.format(retiroEmpresa);
				}
				if(retiroParticipante != 0 & valoresReporte.charAt(15)=='0'){
					existeMovimiento += "\n  Retiro Participante: " + df.format(retiroParticipante);
				}
				if(retiroParticipante != 0 & valoresReporte.charAt(22)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroParticipanteVol);
				}
				if(retiroPagoExcedido != 0 & valoresReporte.charAt(43)=='0'){
					existeMovimiento += "\n  Retiro Participante Pago Excedido: " + df.format(retiroPagoExcedido);
				}
				if(retiroExtraordinarias != 0 & valoresReporte.charAt(32)=='0'){
					existeMovimiento += "\n  Retiro Extraodrinarias: " + df.format(retiroExtraordinarias);
			    }
				if(movTrans != 0 & valoresReporte.charAt(17)=='0'){
					existeMovimiento += "\n  Movimientos en Transito: " + df.format(movTrans);
				}
				if(intMovTrans != 0 & valoresReporte.charAt(18)=='0'){
					existeMovimiento += "\n  Intereses Movimientos en Transito: " + df.format(intMovTrans);
				}
				if(pagoExcedido != 0 & valoresReporte.charAt(19)=='0'){
					existeMovimiento += "\n  Pago Excedido: " + df.format(pagoExcedido);
				}
				if(intPagoExcedido != 0 & valoresReporte.charAt(20)=='0'){
					existeMovimiento += "\n  Intereses Pago Excedido: " + df.format(intPagoExcedido);
				}
				if(intRecibPres != 0 & valoresReporte.charAt(21)=='0'){
					existeMovimiento += "\n  Intereses recibidos por Prestamo: " + df.format(intRecibPres);
				}

				saldosTotalesPorPeriodos.put("movimientosExistentes",existeMovimiento);
				saldosTotalesPorPeriodos.put("totalesAcumulados",totalesAcumulados);
				saldosTotalesPorPeriodos.put("saldosPeriodos",saldosPeriodos);
			}
			catch (Exception e) {
				e.printStackTrace();
			}
			return saldosTotalesPorPeriodos;
		}


		public Hashtable obtenTotalesPorPeriodo2(Vector periodos, int idGrupo,String valoresReporte, String plan, Vector tipoDeMovimientos, Hashtable parametros) throws RemoteException, NamingException, SQLException {

		Hashtable saldosTotalesPorPeriodos = new Hashtable();

		int k = 0;
		double ahorroLiq=0, recPrestamosLiq =0, apoEmpr = 0, apoEmpl = 0, apoVol = 0, intApoEmpr = 0, intApoEmpl = 0, intApoVol = 0, prestamo = 0, intPrestamo = 0, comision = 0, retiroEmpresa = 0,retiroParticipante = 0,retiroParticipanteVol = 0, retiroExtra=0, movTrans = 0, intMovTrans =0, prepagoCapital = 0,prepagoIntereses = 0, pagoExcedido=0, intPagoExcedido =0, liquidacion=0,intRecibPres=0,apoExtr=0,intApoExtr=0,intRecPorDifLiquidacion=0, comisionDepExtr = 0, saldoInteresesTP = 0, saldoInteresesTPAc = 0, comisionSeguro =0 , comisionRetiro = 0, comisionAdmin =0, comision2 =0, comision3 =0, comision4 =0, comision5 =0, comisionLiq =0, premioAhorro =0, retiroPagoExcedido = 0;
		double saldosAportaciones = 0, saldosIntereses = 0, saldosFondoAc = 0, saldosALiquidar = 0, saldoPrestamos = 0;

		Vector saldosPeriodos = new Vector();
		ObjSaldosMovimientosFA totalesAcumulados = new ObjSaldosMovimientosFA();
		String existeMovimiento = "";

		Vector cuentasLiquidadas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtenFechasIdCuentasLiquidadas(idGrupo,(int)3,(int)1014,plan);

		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");

		try {
			EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

			for (int i = 0; i < periodos.size(); i++) {
				k++;
				Vector cuentasPeriodo = new Vector();
				sis.obj.ObjPeriodo objPeriodo = new sis.obj.ObjPeriodo();
				objPeriodo = (ObjPeriodo) periodos.elementAt(i);
				ObjSaldosMovimientosFA objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFATodos(idGrupo,objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),tipoDeMovimientos);

				for(int j=0; j<cuentasLiquidadas.size();j++){
					ObjCuentaLiquidada objCuentaLiquidada = (ObjCuentaLiquidada)cuentasLiquidadas.elementAt(j);
					if((objCuentaLiquidada.fecha >= objPeriodo.getFechaInicio()) & (objCuentaLiquidada.fecha <= objPeriodo.getFechaFin())){
							objCuentaLiquidada.realizarAjuste = true;
						}else{
							objCuentaLiquidada.realizarAjuste = false;
						}
						cuentasPeriodo.addElement(objCuentaLiquidada);
					}

				ObjSaldosMovimientosFA objSaldosLiquidados = ejbMovimientos.obtenSaldoAhorroGrupoPorPeriodoFALiquidados(cuentasPeriodo,0,objPeriodo.getFechaFin(),tipoDeMovimientos);
				saldoInteresesTP	= objSaldos.getSaldoIntereses();
				saldoInteresesTPAc += saldoInteresesTP;

				apoExtr					+= objSaldos.aportacionExtraordinaria;
				comisionDepExtr			+= objSaldos.comisionDepositosExtr;
				saldosAportaciones	= objSaldos.getSaldoAportaciones();
				if(((String)parametros.get("25")).equals("No")){ //Si la empresa liquida sin intereses
					saldosIntereses			= objSaldos.getSaldoIntereses() - objSaldos.intAportacionExtraordinaria - objSaldosLiquidados.getSaldoIntereses();
					intApoEmpr				+= objSaldos.intApoEmpresa - objSaldosLiquidados.intApoEmpresa;
					intApoEmpl				+= objSaldos.intApoEmpleado - objSaldosLiquidados.intApoEmpleado;
					intApoVol				+= objSaldos.intApoVoluntaria - objSaldosLiquidados.intApoVoluntaria;
					intApoExtr				+= objSaldos.intAportacionExtraordinaria - objSaldosLiquidados.intAportacionExtraordinaria;
					intRecibPres			+= objSaldos.intRecibidosPorPrestamo - objSaldosLiquidados.intRecibidosPorPrestamo;
					objSaldos.intApoEmpresa					-= objSaldosLiquidados.intApoEmpresa;
					objSaldos.intApoEmpleado				-= objSaldosLiquidados.intApoEmpleado;
					objSaldos.intApoVoluntaria				-= objSaldosLiquidados.intApoVoluntaria;
					objSaldos.intAportacionExtraordinaria	-= objSaldosLiquidados.intAportacionExtraordinaria;
					objSaldos.intRecibidosPorPrestamo 		-= objSaldosLiquidados.intRecibidosPorPrestamo;
				}else{
					saldosIntereses		= objSaldos.getSaldoIntereses();
					intApoEmpr				+= objSaldos.intApoEmpresa;
					intApoEmpl				+= objSaldos.intApoEmpleado;
					intApoVol				+= objSaldos.intApoVoluntaria;
					intApoExtr				+= objSaldos.intAportacionExtraordinaria;
					intRecibPres			+= objSaldos.intRecibidosPorPrestamo;
				}

				saldosFondoAc		+= objSaldos.getSaldoFondo() + objSaldos.premioAlAhorro + objSaldos.intRecibidosPorPrestamo + objSaldos.getSaldoExcedido() + objSaldos.intRecPorDifLiquidacion - objSaldos.liquidacion;
				saldoPrestamos		+= objSaldos.prestamo + objSaldos.intPrestamo + objSaldos.comision -objSaldos.prepagoCapital -objSaldos.prepagoIntereses;
				saldosALiquidar		+= objSaldos.getSaldo() - objSaldos.liquidacion;

				/***Para la Verificacion de Movimientos Existentes***/
				apoEmpr					+= objSaldos.apoEmpresa;
				apoEmpl					+= objSaldos.apoEmpleado;
				apoVol					+= objSaldos.apoVoluntaria;

				prestamo				+= objSaldos.prestamo;
				intPrestamo				+= objSaldos.intPrestamo;
				comision				+= objSaldos.comision;

				premioAhorro			+= objSaldos.premioAlAhorro;

				comisionSeguro			+= objSaldos.comisionSeguro;
				comisionAdmin			+= objSaldos.comisionAdministracion;
				comision2			+= objSaldos.comision2;
				comision3			+= objSaldos.comision3;
				comision4			+= objSaldos.comision4;
				comision5			+= objSaldos.comision5;
				comisionRetiro			+= objSaldos.comisionRetiro;
				comisionLiq				+= objSaldos.comisionLiquidacion;
				retiroEmpresa			+= objSaldos.retiroEmpresa;
				retiroParticipante		+= objSaldos.retiroParticipante;
				retiroParticipanteVol	+= objSaldos.retiroParticipanteVol;
				retiroPagoExcedido      += objSaldos.retiroPagoExcedido;
				retiroExtra				+= objSaldos.retiroExtraordinarias;
				movTrans				+= objSaldos.movTransito;
				intMovTrans				+= objSaldos.intMovTransito;
				prepagoCapital			+= objSaldos.prepagoCapital;
				prepagoIntereses		+= objSaldos.prepagoIntereses;
				liquidacion				+= objSaldos.liquidacion;

				pagoExcedido			+= objSaldos.pagoExcedido;
				intPagoExcedido			+= objSaldos.intPagoExcedido;

				ahorroLiq				+= objSaldosLiquidados.getSaldoAportaciones() + objSaldosLiquidados.getSaldoIntereses();
				recPrestamosLiq			+= objSaldosLiquidados.getSaldoFondo() - objSaldosLiquidados.getSaldoPrestamos();
				intRecPorDifLiquidacion += objSaldos.intRecPorDifLiquidacion;

				objSaldos.ahorroDeLiquidaciones						= objSaldosLiquidados.liquidacion;
				objSaldos.saldoAportaciones							= saldosAportaciones;
				objSaldos.saldoIntereses							= saldosIntereses;
				objSaldos.saldoInteresesTP							= saldoInteresesTP;
				objSaldos.saldoTotalDelFondo						= saldosFondoAc ;
				objSaldos.saldoPrestamos							= saldoPrestamos;
				objSaldos.saldoPrepago								= objSaldos.getSaldoPrepago();
				objSaldos.saldoALiquidar							= saldosALiquidar;
				objSaldos.recuperacionDePrestamosPorLiquidaciones	= recPrestamosLiq;

				saldosPeriodos.addElement(objSaldos);
			}

			totalesAcumulados.apoEmpresa								= apoEmpr;
			totalesAcumulados.apoEmpleado								= apoEmpl;
			totalesAcumulados.apoVoluntaria								= apoVol;
			totalesAcumulados.aportacionExtraordinaria					= apoExtr;
			totalesAcumulados.intApoEmpresa								= intApoEmpr;
			totalesAcumulados.intApoEmpleado							= intApoEmpl;
			totalesAcumulados.intApoVoluntaria							= intApoVol;
			totalesAcumulados.intAportacionExtraordinaria				= intApoExtr;
			totalesAcumulados.saldoAportaciones							= apoEmpr+apoEmpl+apoVol+apoExtr;
			totalesAcumulados.saldoIntereses							= intApoEmpr+intApoEmpl+intApoVol+intApoExtr;
			totalesAcumulados.saldoInteresesTP							= saldoInteresesTPAc;
			totalesAcumulados.saldoPrestamos							= saldoPrestamos;
			totalesAcumulados.prestamo									= prestamo;
			totalesAcumulados.intPrestamo								= intPrestamo;
			totalesAcumulados.comision									= comision;
			totalesAcumulados.comisionDepositosExtr						= comisionDepExtr;
			totalesAcumulados.comisionSeguro							= comisionSeguro;
			totalesAcumulados.comisionAdministracion					= comisionAdmin;
			totalesAcumulados.comision2             					= comision2;
			totalesAcumulados.comision3             					= comision3;
			totalesAcumulados.comision4             					= comision4;
			totalesAcumulados.comision5             					= comision5;
			totalesAcumulados.comisionRetiro							= comisionRetiro;
			totalesAcumulados.comisionLiquidacion						= comisionLiq;
			totalesAcumulados.prepagoCapital							= prepagoCapital;
			totalesAcumulados.prepagoIntereses							= prepagoIntereses;
			totalesAcumulados.saldoPrepago								= prepagoCapital + prepagoIntereses;
			totalesAcumulados.retiroEmpresa								= retiroEmpresa;
			totalesAcumulados.retiroParticipante						= retiroParticipante;
			totalesAcumulados.retiroExtraordinarias						= retiroExtra;
			totalesAcumulados.retiroParticipanteVol						= retiroParticipanteVol;
			totalesAcumulados.retiroPagoExcedido                        = retiroPagoExcedido;
			totalesAcumulados.saldoRetiro								= retiroEmpresa + retiroParticipante + retiroParticipanteVol+retiroExtra + retiroPagoExcedido;
			totalesAcumulados.movTransito								= movTrans;
			totalesAcumulados.intMovTransito							= intMovTrans;
			totalesAcumulados.saldoTotalDelFondo						= saldosFondoAc;
			totalesAcumulados.saldoALiquidar 							= saldosALiquidar;
			totalesAcumulados.pagoExcedido 								= pagoExcedido;
			totalesAcumulados.intPagoExcedido 							= intPagoExcedido;
			totalesAcumulados.intRecibidosPorPrestamo					= intRecibPres;
			totalesAcumulados.premioAlAhorro							= premioAhorro;
			totalesAcumulados.liquidacion								= liquidacion;
			totalesAcumulados.ahorroDeLiquidaciones						= ahorroLiq;
			totalesAcumulados.recuperacionDePrestamosPorLiquidaciones	= recPrestamosLiq;
			totalesAcumulados.intRecPorDifLiquidacion					= intRecPorDifLiquidacion;

			if(apoEmpr != 0 & valoresReporte.charAt(0)=='0'){
				existeMovimiento += "\n  Aportacion Empresa: " + df.format(apoEmpr);
			}
			if(intApoEmpr != 0 & valoresReporte.charAt(1)=='0'){
				existeMovimiento += "\n  Interes Aportacion Empresa: " + df.format(intApoEmpr);
			}
			if(apoEmpl != 0 & valoresReporte.charAt(2)=='0'){
				existeMovimiento += "\n  Aportacion Empleado: " + df.format(apoEmpl);
			}
			if(intApoEmpl != 0 & valoresReporte.charAt(3)=='0'){
				existeMovimiento += "\n  Interes Aportacion Empleado: " + df.format(intApoEmpl);
			}
			if(apoVol != 0 & valoresReporte.charAt(4)=='0'){
				existeMovimiento += "\n  Aportacion Voluntaria: " + df.format(apoVol);
			}
			if(intApoVol != 0 & valoresReporte.charAt(5)=='0'){
				existeMovimiento += "\n  Interes Aportacion Voluntaria: " + df.format(intApoVol);
			}
			if(prestamo != 0 & valoresReporte.charAt(8)=='0'){
				existeMovimiento += "\n  Prestamo: " + df.format(prestamo);
			}
			if(intPrestamo != 0 & valoresReporte.charAt(9)=='0'){
				existeMovimiento += "\n  Interes de Prestamos: " + df.format(intPrestamo);
			}
			if(comision != 0 & valoresReporte.charAt(10)=='0'){
				existeMovimiento += "\n  Comision: " + df.format(comision);
			}
			if(comisionDepExtr != 0 & valoresReporte.charAt(33)=='0'){
				existeMovimiento += "\n  Comision por Deposito Extraordinario: " + df.format(comisionDepExtr);
			}
			if(prepagoCapital != 0 & valoresReporte.charAt(11)=='0'){
				existeMovimiento += "\n  Pago Capital: " + df.format(prepagoCapital);
			}
			if(prepagoIntereses != 0 & valoresReporte.charAt(12)=='0'){
				existeMovimiento += "\n  Pago Intereses: " + df.format(prepagoIntereses);
			}
			if(retiroEmpresa != 0 & valoresReporte.charAt(14)=='0'){
				existeMovimiento += "\n  Retiro Empresa: " + df.format(retiroEmpresa);
			}
			if(retiroParticipante != 0 & valoresReporte.charAt(15)=='0'){
				existeMovimiento += "\n  Retiro Participante: " + df.format(retiroParticipante);
			}
			if(retiroParticipanteVol != 0 & valoresReporte.charAt(22)=='0'){
				existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroParticipanteVol);
			}
			if(retiroPagoExcedido != 0 & valoresReporte.charAt(43)=='0'){
					existeMovimiento += "\n  Retiro Participante Pago Excedido: " + df.format(retiroPagoExcedido);
			}
			if(retiroExtra != 0 & valoresReporte.charAt(32)=='0'){
				existeMovimiento += "\n  Retiro Extraodrinarias: " + df.format(retiroExtra);
			}
			if(movTrans != 0 & valoresReporte.charAt(17)=='0'){
				existeMovimiento += "\n  Movimientos en Transito: " + df.format(movTrans);
			}
			if(intMovTrans != 0 & valoresReporte.charAt(18)=='0'){
				existeMovimiento += "\n  Intereses Movimientos en Transito: " + df.format(intMovTrans);
			}
			if(pagoExcedido != 0 & valoresReporte.charAt(19)=='0'){
				existeMovimiento += "\n  Pago Excedido: " + df.format(pagoExcedido);
			}
			if(intPagoExcedido != 0 & valoresReporte.charAt(20)=='0'){
				existeMovimiento += "\n  Intereses Pago Excedido: " + df.format(intPagoExcedido);
			}
			if(intRecibPres != 0 & valoresReporte.charAt(21)=='0'){
				existeMovimiento += "\n  Intereses recibidos por Prestamo: " + df.format(intRecibPres);
			}

			saldosTotalesPorPeriodos.put("movimientosExistentes",existeMovimiento);
			saldosTotalesPorPeriodos.put("totalesAcumulados",totalesAcumulados);
			saldosTotalesPorPeriodos.put("saldosPeriodos",saldosPeriodos);
		}
		catch (Exception e) {
		}
			return saldosTotalesPorPeriodos;
		}


	public Vector obtenTotalesPorPeriodoParticipante(Vector periodos, int idParticipante, int idGrupo) {
		Vector totalesPorPeriodo = new Vector();


		try {
			for (int i = 0; i < periodos.size(); i++) {
				ObjPeriodo objPeriodo = new ObjPeriodo();
				objPeriodo = (ObjPeriodo) periodos.elementAt(i);
				ObjSaldosMovimientosFA objSaldosMovimientosFA = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(idParticipante,idGrupo,objPeriodo.getFechaInicio(),objPeriodo.getFechaFin());
				totalesPorPeriodo.addElement(objSaldosMovimientosFA);
			}
		}
		catch (Exception e) {
		}
		return totalesPorPeriodo;
		}

	public Hashtable obtenTotalesParticipantePorPorPeriodo2(Vector periodos, int idParticipante, int tipoUsuario, String valoresReporte,Hashtable parametros,String plan,int idGrupo) throws
		RemoteException, NamingException, SQLException {

			Hashtable saldosTotalesPorPeriodos = new Hashtable();
			double apoEmpr = 0, apoEmpl = 0, apoVol = 0,apoExtr =0, intApoEmpr = 0, intApoEmpl = 0, intApoVol = 0, intApoExtr =0, prestamo = 0, intPrestamo = 0, comision = 0, retiroEmpresa = 0,retiroParticipante = 0,retiroParticipanteVol = 0, retiroExtraordinarias=0, movTrans = 0, intMovTrans =0, prepagoCapital = 0,prepagoIntereses = 0, pagoExcedido=0, intPagoExcedido =0, liquidacion=0,intRecibPres=0,comisionDepExtr =0, comisionSeguro = 0,comisionAdmin=0,comision2=0,comision3=0,comision4=0,comision5=0,comisionLiq=0,comisionRetiro = 0,premioAhorro=0, intRecPorDifLiquidacion = 0, retiroPagoExcedido = 0;
			double retiroIntEmpresa = 0,retiroIntEmpleado = 0, retiroIntEmpleadoVol = 0, retiroIntPagoExcedido = 0, retiroIntRecXPres = 0, retiroIntRecXLiq = 0, retiroPremioAlAhorro = 0;
                        Vector saldosPeriodos = new Vector();
			ObjSaldosMovimientosFA totalesAcumulados = new ObjSaldosMovimientosFA();
			String existeMovimiento = "";

			NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
			DecimalFormat df = (DecimalFormat) nf;
			df.applyPattern("$###,###,###,##0.00");

			double saldosAportaciones = 0, saldosIntereses = 0, saldosFondoAc = 0, saldosALiquidar = 0;

			ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);
			ObjSaldosMovimientosFA contenidoClasificacion = new ObjSaldosMovimientosFA();

			try {
                            boolean sePublicanExt = false;
                            if (tipoUsuario == 3 || tipoUsuario == 4) {
                                if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                                    sePublicanExt = true;
                                }
                            } else {
                                sePublicanExt = true;
                            }
				for (int i = 0; i < periodos.size(); i++) {
					sis.obj.ObjPeriodo objPeriodo = new sis.obj.ObjPeriodo();
					objPeriodo = (ObjPeriodo) periodos.elementAt(i);
					ObjSaldosMovimientosFA objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha2(objCuenta.getIdCuenta(),objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),parametros,idGrupo,plan,idParticipante);

					/*Linea que puede sacarse del for y quedo mas abajo haciendo uso de otro metodo
					  Carlos Olaguibert 12 mayo 2008*/
					/*if(i==0){
						contenidoClasificacion = objSaldos;
					}

					// Se obtienen los datos de la clasificacion*/

					if(sePublicanExt)
					{
						saldosAportaciones	= objSaldos.getSaldoAportaciones();
						saldosIntereses = objSaldos.getSaldoIntereses();
						saldosFondoAc += objSaldos.getSaldoFondo();
						saldosALiquidar += objSaldos.getSaldo();
						apoExtr			+= objSaldos.aportacionExtraordinaria;
						intApoExtr		+= objSaldos.intAportacionExtraordinaria;
					}else
					{
						saldosAportaciones  = objSaldos.getSaldoAportaciones() - objSaldos.aportacionExtraordinaria;
						saldosIntereses     = objSaldos.getSaldoIntereses() - objSaldos.intAportacionExtraordinaria;
						saldosFondoAc	    += objSaldos.getSaldoFondo() - objSaldos.aportacionExtraordinaria - objSaldos.intAportacionExtraordinaria;
						saldosALiquidar	    += objSaldos.getSaldo() - objSaldos.aportacionExtraordinaria - objSaldos.intAportacionExtraordinaria;
						apoExtr			    += 0;
						intApoExtr		    += 0;
						objSaldos.aportacionExtraordinaria = 0;
						objSaldos.intAportacionExtraordinaria = 0;
					}
					//***Para la Verificacion de Movimientos Existentes***
					apoEmpr					+= objSaldos.apoEmpresa;
					apoEmpl					+= objSaldos.apoEmpleado;
					apoVol					+= objSaldos.apoVoluntaria;

					intApoEmpr				+= objSaldos.intApoEmpresa;
					intApoEmpl				+= objSaldos.intApoEmpleado;
					intApoVol				+= objSaldos.intApoVoluntaria;

					prestamo				+= objSaldos.prestamo;
					intPrestamo				+= objSaldos.intPrestamo;
					comision				+= objSaldos.comision;
					comisionDepExtr			+= objSaldos.comisionDepositosExtr;
					comisionSeguro			+= objSaldos.comisionSeguro;
					comisionAdmin			+= objSaldos.comisionAdministracion;
					comision2			+= objSaldos.comision2;
					comision3			+= objSaldos.comision3;
					comision4			+= objSaldos.comision4;
					comision5			+= objSaldos.comision5;
					comisionRetiro			+= objSaldos.comisionRetiro;
					comisionLiq				+= objSaldos.comisionLiquidacion;
					retiroEmpresa			+= objSaldos.retiroEmpresa;
					retiroParticipante		+= objSaldos.retiroParticipante;
					retiroParticipanteVol	+= objSaldos.retiroParticipanteVol;
					retiroPagoExcedido      += objSaldos.retiroPagoExcedido;
					retiroExtraordinarias	+= objSaldos.retiroExtraordinarias;
                                        
                                        retiroIntEmpresa                        += objSaldos.retiroIntEmpresa;
                                        retiroIntEmpleado                       += objSaldos.retiroIntEmpleado;
                                        retiroIntEmpleadoVol                    += objSaldos.retiroIntEmpleadoVol;
                                        retiroIntPagoExcedido                   += objSaldos.retiroIntPagoExcedido;
                                        retiroIntRecXPres                       += objSaldos.retiroIntRecXPres;
                                        retiroIntRecXLiq                        += objSaldos.retiroIntRecXLiq;
                                        retiroPremioAlAhorro                    += objSaldos.retiroPremioAlAhorro;
                                        
					movTrans				+= objSaldos.movTransito;
					intMovTrans				+= objSaldos.intMovTransito;
					prepagoCapital			+= objSaldos.prepagoCapital;
					prepagoIntereses		+= objSaldos.prepagoIntereses;
					liquidacion				+= objSaldos.liquidacion;
					pagoExcedido			+= objSaldos.pagoExcedido;
					intPagoExcedido			+= objSaldos.intPagoExcedido;
					intRecibPres			+= objSaldos.intRecibidosPorPrestamo;
					premioAhorro			+= objSaldos.premioAlAhorro;
					intRecPorDifLiquidacion += objSaldos.intRecPorDifLiquidacion;

					objSaldos.saldoAportaciones			= saldosAportaciones;
					objSaldos.saldoIntereses			= saldosIntereses;
					objSaldos.saldoTotalDelFondo		= saldosFondoAc;
					objSaldos.saldoALiquidar			= saldosALiquidar;
					saldosPeriodos.addElement(objSaldos);
				}

				totalesAcumulados.apoEmpresa					= apoEmpr;
				totalesAcumulados.apoEmpleado					= apoEmpl;
				totalesAcumulados.apoVoluntaria					= apoVol;
				totalesAcumulados.aportacionExtraordinaria		= apoExtr;
				totalesAcumulados.intApoEmpresa					= intApoEmpr;
				totalesAcumulados.intApoEmpleado				= intApoEmpl;
				totalesAcumulados.intApoVoluntaria				= intApoVol;
				totalesAcumulados.intAportacionExtraordinaria	= intApoExtr;
				totalesAcumulados.saldoAportaciones				= apoEmpr+apoEmpl+apoVol+apoExtr;
				totalesAcumulados.saldoIntereses				= intApoEmpr+intApoEmpl+intApoVol+intApoExtr;
				totalesAcumulados.prestamo						= prestamo;
				totalesAcumulados.intPrestamo					= intPrestamo;
				totalesAcumulados.comision						= comision;
				totalesAcumulados.comisionDepositosExtr 		= comisionDepExtr;
				totalesAcumulados.comisionSeguro 				= comisionSeguro;
				totalesAcumulados.comisionAdministracion 		= comisionAdmin;
				totalesAcumulados.comision2              		= comision2;
				totalesAcumulados.comision3              		= comision3;
				totalesAcumulados.comision4              		= comision4;
				totalesAcumulados.comision5              		= comision5;
				totalesAcumulados.comisionRetiro 				= comisionRetiro;
				totalesAcumulados.comisionLiquidacion 			= comisionLiq;
				totalesAcumulados.prepagoCapital				= prepagoCapital;
				totalesAcumulados.prepagoIntereses				= prepagoIntereses;
				totalesAcumulados.saldoPrepago					= prepagoCapital + prepagoIntereses;
				totalesAcumulados.retiroEmpresa					= retiroEmpresa;
				totalesAcumulados.retiroParticipante			= retiroParticipante;
				totalesAcumulados.retiroParticipanteVol			= retiroParticipanteVol;
				totalesAcumulados.retiroPagoExcedido            = retiroPagoExcedido;
				totalesAcumulados.retiroExtraordinarias			= retiroExtraordinarias;
                                
                                totalesAcumulados.retiroIntEmpresa		= retiroIntEmpresa;
                                totalesAcumulados.retiroIntEmpleado		= retiroIntEmpleado;
                                totalesAcumulados.retiroIntEmpleadoVol		= retiroIntEmpleadoVol;
                                totalesAcumulados.retiroIntPagoExcedido		= retiroIntPagoExcedido;
                                totalesAcumulados.retiroIntRecXPres		= retiroIntRecXPres;
                                totalesAcumulados.retiroIntRecXLiq		= retiroIntRecXLiq;
                                totalesAcumulados.retiroPremioAlAhorro		= retiroPremioAlAhorro;
                                
				totalesAcumulados.saldoRetiro					= retiroEmpresa + retiroParticipante + retiroParticipanteVol + retiroExtraordinarias + retiroPagoExcedido+
                                                                                                  retiroIntEmpresa+retiroIntEmpleado+retiroIntEmpleadoVol+retiroIntPagoExcedido+
                                                                                                  retiroIntRecXPres+retiroIntRecXLiq+retiroPremioAlAhorro;
				totalesAcumulados.movTransito					= movTrans;
				totalesAcumulados.intMovTransito				= intMovTrans;
				totalesAcumulados.saldoTotalDelFondo			= saldosFondoAc;
				totalesAcumulados.saldoALiquidar 				= saldosALiquidar;
				totalesAcumulados.pagoExcedido 					= pagoExcedido;
				totalesAcumulados.intPagoExcedido 				= intPagoExcedido;
				totalesAcumulados.intRecibidosPorPrestamo		= intRecibPres;
				totalesAcumulados.premioAlAhorro				= premioAhorro;
				totalesAcumulados.liquidacion					= liquidacion;
				totalesAcumulados.intRecPorDifLiquidacion		= intRecPorDifLiquidacion;

				/*Linea agregada por lo que se saco del for de la parte de arriba
				 Carlos Olaguibert 12 de mayo del 2008*/
				contenidoClasificacion = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo,plan,idParticipante);

				totalesAcumulados.region						= contenidoClasificacion.region;
				totalesAcumulados.sucursal						= contenidoClasificacion.sucursal;
				totalesAcumulados.nomina						= contenidoClasificacion.nomina;
				totalesAcumulados.contrato						= contenidoClasificacion.contrato;
				totalesAcumulados.tipoParticipante				= contenidoClasificacion.tipoParticipante;
				totalesAcumulados.puesto						= contenidoClasificacion.puesto;

				if(apoEmpr != 0 & valoresReporte.charAt(0)=='0'){
					existeMovimiento += "\n  Aportacion Empresa: " + df.format(apoEmpr);
				}
				if(intApoEmpr != 0 & valoresReporte.charAt(1)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empresa: " + df.format(intApoEmpr);
				}
				if(apoEmpl != 0 & valoresReporte.charAt(2)=='0'){
					existeMovimiento += "\n  Aportacion Empleado: " + df.format(apoEmpl);
				}
				if(intApoEmpl != 0 & valoresReporte.charAt(3)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empleado: " + df.format(intApoEmpl);
				}
				if(apoVol != 0 & valoresReporte.charAt(4)=='0'){
					existeMovimiento += "\n  Aportacion Voluntaria: " + df.format(apoVol);
				}
				if(intApoVol != 0 & valoresReporte.charAt(5)=='0'){
					existeMovimiento += "\n  Interes Aportacion Voluntaria: " + df.format(intApoVol);
				}
				if(prestamo != 0 & valoresReporte.charAt(8)=='0'){
					existeMovimiento += "\n  Prestamo: " + df.format(prestamo);
				}
				if(intPrestamo != 0 & valoresReporte.charAt(9)=='0'){
					existeMovimiento += "\n  Interes de Prestamos: " + df.format(intPrestamo);
				}
				if(comision != 0 & valoresReporte.charAt(10)=='0'){
					existeMovimiento += "\n  Comision: " + df.format(comision);
				}
				if(comisionDepExtr != 0 & valoresReporte.charAt(33)=='0'){
					existeMovimiento += "\n  Comision por Deposito Extraordinario: " + df.format(comisionDepExtr);
				}
				if(prepagoCapital != 0 & valoresReporte.charAt(11)=='0'){
					existeMovimiento += "\n  Pago Capital: " + df.format(prepagoCapital);
				}
				if(prepagoIntereses != 0 & valoresReporte.charAt(12)=='0'){
					existeMovimiento += "\n  Pago Intereses: " + df.format(prepagoIntereses);
				}
				if(retiroEmpresa != 0 & valoresReporte.charAt(14)=='0'){
					existeMovimiento += "\n  Retiro Empresa: " + df.format(retiroEmpresa);
				}
				if(retiroParticipante != 0 & valoresReporte.charAt(15)=='0'){
					existeMovimiento += "\n  Retiro Participante: " + df.format(retiroParticipante);
				}
				if(retiroPagoExcedido != 0 & valoresReporte.charAt(43)=='0'){
					existeMovimiento += "\n  Retiro Participante Pago Excedido: " + df.format(retiroPagoExcedido);
				}
				if(retiroParticipanteVol != 0 & valoresReporte.charAt(22)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroParticipanteVol);
				}
				if(retiroExtraordinarias != 0 & valoresReporte.charAt(32)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroExtraordinarias);
				}
                                
                                if(retiroIntEmpresa != 0 & valoresReporte.charAt(47)=='0'){
					existeMovimiento += "\n  Retiro Interes Empresa: " + df.format(retiroIntEmpresa);
				}
                                if(retiroIntEmpleado != 0 & valoresReporte.charAt(48)=='0'){
					existeMovimiento += "\n  Retiro Interes Empleado: " + df.format(retiroIntEmpleado);
				}
                                if(retiroIntEmpleadoVol != 0 & valoresReporte.charAt(49)=='0'){
					existeMovimiento += "\n  Retiro Interes Voluntaria: " + df.format(retiroIntEmpleadoVol);
				}
                                if(retiroIntPagoExcedido != 0 & valoresReporte.charAt(50)=='0'){
					existeMovimiento += "\n  Retiro Interes Pago Excedido: " + df.format(retiroIntPagoExcedido);
				}
                                if(retiroIntRecXPres != 0 & valoresReporte.charAt(51)=='0'){
					existeMovimiento += "\n  Retiro Interes Rec. por Préstamo: " + df.format(retiroIntRecXPres);
				}
                                if(retiroIntRecXLiq != 0 & valoresReporte.charAt(52)=='0'){
					existeMovimiento += "\n  Retiro Interes Rec. por Liquidación: " + df.format(retiroIntRecXLiq);
				}
                                if(retiroPremioAlAhorro != 0 & valoresReporte.charAt(53)=='0'){
					existeMovimiento += "\n  Retiro Premio al Ahorro: " + df.format(retiroPremioAlAhorro);
				}
                                
				if(movTrans != 0 & valoresReporte.charAt(17)=='0'){
					existeMovimiento += "\n  Movimientos en Transito: " + df.format(movTrans);
				}
				if(intMovTrans != 0 & valoresReporte.charAt(18)=='0'){
					existeMovimiento += "\n  Intereses Movimientos en Transito: " + df.format(intMovTrans);
				}
				if(pagoExcedido != 0 & valoresReporte.charAt(19)=='0'){
					existeMovimiento += "\n  Pago Excedido: " + df.format(pagoExcedido);
				}
				if(intPagoExcedido != 0 & valoresReporte.charAt(20)=='0'){
					existeMovimiento += "\n  Intereses Pago Excedido: " + df.format(intPagoExcedido);
				}
				if(intRecibPres != 0 & valoresReporte.charAt(21)=='0'){
					existeMovimiento += "\n  Intereses recibidos por Prestamo: " + df.format(intRecibPres);
				}

				saldosTotalesPorPeriodos.put("movimientosExistentes",existeMovimiento);
				saldosTotalesPorPeriodos.put("totalesAcumulados",totalesAcumulados);
				saldosTotalesPorPeriodos.put("saldosPeriodos",saldosPeriodos);
			}
			catch (Exception e) {
			}
			return saldosTotalesPorPeriodos;
		}

		/*Procedimiento modificado y agregado por carlos Olaguibert 05/mayo/2008
		 Elimina una consulta de Cuenta del metodo anterior, cuando la cuenta ya es conocida.*/
		public Hashtable obtenTotalesParticipantePorPorPeriodo2(Vector periodos, int idParticipante, int tipoUsuario, ObjCuenta objCuenta, String valoresReporte,Hashtable parametros,String plan,int idGrupo, int estatus) throws
		RemoteException, NamingException, SQLException {

			Hashtable saldosTotalesPorPeriodos = new Hashtable();
			double apoEmpr = 0, apoEmpl = 0, apoVol = 0,apoExtr =0, intApoEmpr = 0, intApoEmpl = 0, intApoVol = 0, intApoExtr =0, prestamo = 0, intPrestamo = 0, comision = 0, retiroEmpresa = 0,retiroParticipante = 0,retiroParticipanteVol = 0, retiroExtraordinarias=0, movTrans = 0, intMovTrans =0, prepagoCapital = 0,prepagoIntereses = 0, pagoExcedido=0, intPagoExcedido =0, liquidacion=0,intRecibPres=0,comisionDepExtr =0, comisionSeguro = 0,comisionAdmin=0,comision2=0,comision3=0,comision4=0,comision5=0,comisionLiq=0,comisionRetiro = 0,premioAhorro=0, intRecPorDifLiquidacion = 0, retiroPagoExcedido = 0;
                        double retiroIntEmpresa = 0, retiroIntEmpleado = 0, retiroIntEmpleadoVol = 0, retiroIntPagoExcedido = 0, retiroIntRecXPres = 0, retiroIntRecXLiq = 0, retiroPremioAlAhorro = 0;
			Vector saldosPeriodos = new Vector();
			ObjSaldosMovimientosFA totalesAcumulados = new ObjSaldosMovimientosFA();
			String existeMovimiento = "";

			NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
			DecimalFormat df = (DecimalFormat) nf;
			df.applyPattern("$###,###,###,##0.00");

			double saldosAportaciones = 0, saldosIntereses = 0, saldosFondoAc = 0, saldosALiquidar = 0;

			ObjSaldosMovimientosFA contenidoClasificacion = new ObjSaldosMovimientosFA();

			try {
                            boolean sePublicanExt = false;
                            if (tipoUsuario == 3 || tipoUsuario == 4) {
                                if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                                    sePublicanExt = true;
                                }
                            } else {
                                sePublicanExt = true;
                            }
				for (int i = 0; i < periodos.size(); i++) {
					sis.obj.ObjPeriodo objPeriodo = new sis.obj.ObjPeriodo();
					objPeriodo = (ObjPeriodo) periodos.elementAt(i);

                    ObjSaldosMovimientosFA objSaldos = null;
                    if(estatus == 2){
                         int identificadores[] = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaCuentasParticipantesActivos(idParticipante,idGrupo);
                         objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha3(identificadores,objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),parametros);
                    }else{
                         objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha3(objCuenta.getIdCuenta(),objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),parametros);
                    }

					// Se obtienen los datos de la clasificacion

                                    if (sePublicanExt) {
                                        saldosAportaciones = objSaldos.getSaldoAportaciones();
                                        saldosIntereses = objSaldos.getSaldoIntereses();
                                        saldosFondoAc += objSaldos.getSaldoFondo();
                                        saldosALiquidar += objSaldos.getSaldo();
                                        apoExtr += objSaldos.aportacionExtraordinaria;
                                        intApoExtr += objSaldos.intAportacionExtraordinaria;
                                        retiroExtraordinarias += objSaldos.retiroExtraordinarias;
                                    } else {
                                        saldosAportaciones = objSaldos.getSaldoAportaciones() - objSaldos.aportacionExtraordinaria;
                                        saldosIntereses = objSaldos.getSaldoIntereses() - objSaldos.intAportacionExtraordinaria;
                                        saldosFondoAc += objSaldos.getSaldoFondo() - objSaldos.aportacionExtraordinaria - objSaldos.intAportacionExtraordinaria;
                                        saldosALiquidar += objSaldos.getSaldo() - objSaldos.aportacionExtraordinaria - objSaldos.intAportacionExtraordinaria + objSaldos.retiroExtraordinarias;
                                        retiroExtraordinarias += 0;
                                        apoExtr += 0;
                                        intApoExtr += 0;
                                        objSaldos.aportacionExtraordinaria = 0;
                                        objSaldos.intAportacionExtraordinaria = 0;
                                        objSaldos.retiroExtraordinarias = 0;
                                    }
					/***Para la Verificacion de Movimientos Existentes***/
					apoEmpr					+= objSaldos.apoEmpresa;
					apoEmpl					+= objSaldos.apoEmpleado;
					apoVol					+= objSaldos.apoVoluntaria;

					intApoEmpr				+= objSaldos.intApoEmpresa;
					intApoEmpl				+= objSaldos.intApoEmpleado;
					intApoVol				+= objSaldos.intApoVoluntaria;

					prestamo				+= objSaldos.prestamo;
					intPrestamo				+= objSaldos.intPrestamo;
					comision				+= objSaldos.comision;
					comisionDepExtr			+= objSaldos.comisionDepositosExtr;
					comisionSeguro			+= objSaldos.comisionSeguro;
					comisionAdmin			+= objSaldos.comisionAdministracion;
					comision2			+= objSaldos.comision2;
					comision3			+= objSaldos.comision3;
					comision4			+= objSaldos.comision4;
					comision5			+= objSaldos.comision5;
					comisionRetiro			+= objSaldos.comisionRetiro;
					comisionLiq				+= objSaldos.comisionLiquidacion;
					retiroEmpresa			+= objSaldos.retiroEmpresa;
					retiroParticipante		+= objSaldos.retiroParticipante;
					retiroParticipanteVol	+= objSaldos.retiroParticipanteVol;
					retiroPagoExcedido      += objSaldos.retiroPagoExcedido;
                                        
                                        retiroIntEmpresa			+= objSaldos.retiroIntEmpresa;
                                        retiroIntEmpleado			+= objSaldos.retiroIntEmpleado;
                                        retiroIntEmpleadoVol			+= objSaldos.retiroIntEmpleadoVol;
                                        retiroIntPagoExcedido			+= objSaldos.retiroIntPagoExcedido;
                                        retiroIntRecXPres			+= objSaldos.retiroIntRecXPres;
                                        retiroIntRecXLiq			+= objSaldos.retiroIntRecXLiq;
                                        retiroPremioAlAhorro			+= objSaldos.retiroPremioAlAhorro;
                                        
					movTrans				+= objSaldos.movTransito;
					intMovTrans				+= objSaldos.intMovTransito;
					prepagoCapital			+= objSaldos.prepagoCapital;
					prepagoIntereses		+= objSaldos.prepagoIntereses;
					liquidacion				+= objSaldos.liquidacion;
					pagoExcedido			+= objSaldos.pagoExcedido;
					intPagoExcedido			+= objSaldos.intPagoExcedido;
					intRecibPres			+= objSaldos.intRecibidosPorPrestamo;
					premioAhorro			+= objSaldos.premioAlAhorro;
					intRecPorDifLiquidacion += objSaldos.intRecPorDifLiquidacion;

					objSaldos.saldoAportaciones			= saldosAportaciones;
					objSaldos.saldoIntereses			= saldosIntereses;
					objSaldos.saldoTotalDelFondo		= saldosFondoAc;
					objSaldos.saldoALiquidar			= saldosALiquidar;

                                        

					saldosPeriodos.addElement(objSaldos);
				}

				totalesAcumulados.apoEmpresa					= apoEmpr;
				totalesAcumulados.apoEmpleado					= apoEmpl;
				totalesAcumulados.apoVoluntaria					= apoVol;
				totalesAcumulados.aportacionExtraordinaria		= apoExtr;
				totalesAcumulados.intApoEmpresa					= intApoEmpr;
				totalesAcumulados.intApoEmpleado				= intApoEmpl;
				totalesAcumulados.intApoVoluntaria				= intApoVol;
				totalesAcumulados.intAportacionExtraordinaria	= intApoExtr;
				totalesAcumulados.saldoAportaciones				= apoEmpr+apoEmpl+apoVol+apoExtr;
				totalesAcumulados.saldoIntereses				= intApoEmpr+intApoEmpl+intApoVol+intApoExtr;
				totalesAcumulados.prestamo						= prestamo;
				totalesAcumulados.intPrestamo					= intPrestamo;
				totalesAcumulados.comision						= comision;
				totalesAcumulados.comisionDepositosExtr 		= comisionDepExtr;
				totalesAcumulados.comisionSeguro 				= comisionSeguro;
				totalesAcumulados.comisionAdministracion 		= comisionAdmin;
				totalesAcumulados.comision2              		= comision2;
				totalesAcumulados.comision3              		= comision3;
				totalesAcumulados.comision4              		= comision4;
				totalesAcumulados.comision5              		= comision5;
				totalesAcumulados.comisionRetiro 				= comisionRetiro;
				totalesAcumulados.comisionLiquidacion 			= comisionLiq;
				totalesAcumulados.prepagoCapital				= prepagoCapital;
				totalesAcumulados.prepagoIntereses				= prepagoIntereses;
				totalesAcumulados.saldoPrepago					= prepagoCapital + prepagoIntereses;
				totalesAcumulados.retiroEmpresa					= retiroEmpresa;
				totalesAcumulados.retiroParticipante			= retiroParticipante;
				totalesAcumulados.retiroParticipanteVol			= retiroParticipanteVol;
				totalesAcumulados.retiroPagoExcedido            = retiroPagoExcedido;
				totalesAcumulados.retiroExtraordinarias			= retiroExtraordinarias;
                                
                                totalesAcumulados.retiroIntEmpresa		= retiroIntEmpresa;
                                totalesAcumulados.retiroIntEmpleado		= retiroIntEmpleado;
                                totalesAcumulados.retiroIntEmpleadoVol		= retiroIntEmpleadoVol;
                                totalesAcumulados.retiroIntPagoExcedido		= retiroIntPagoExcedido;
                                totalesAcumulados.retiroIntRecXPres		= retiroIntRecXPres;
                                totalesAcumulados.retiroIntRecXLiq		= retiroIntRecXLiq;
                                totalesAcumulados.retiroPremioAlAhorro		= retiroPremioAlAhorro;
                                
				totalesAcumulados.saldoRetiro					= retiroEmpresa + retiroParticipante + retiroParticipanteVol + retiroExtraordinarias + retiroPagoExcedido +
                                                                                                  retiroIntEmpresa+retiroIntEmpleado+retiroIntEmpleadoVol+retiroIntPagoExcedido+
                                                                                                  retiroIntRecXPres+retiroIntRecXLiq+retiroPremioAlAhorro;
				totalesAcumulados.movTransito					= movTrans;
				totalesAcumulados.intMovTransito				= intMovTrans;
				totalesAcumulados.saldoTotalDelFondo			= saldosFondoAc;
				totalesAcumulados.saldoALiquidar 				= saldosALiquidar;
				totalesAcumulados.pagoExcedido 					= pagoExcedido;
				totalesAcumulados.intPagoExcedido 				= intPagoExcedido;
				totalesAcumulados.intRecibidosPorPrestamo		= intRecibPres;
				totalesAcumulados.premioAlAhorro				= premioAhorro;
				totalesAcumulados.liquidacion					= liquidacion;
				totalesAcumulados.intRecPorDifLiquidacion		= intRecPorDifLiquidacion;

	            if (!(((String) (parametros.get("93"))).equals("No")))
					contenidoClasificacion = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo,plan,idParticipante);
				else
					contenidoClasificacion = new ObjSaldosMovimientosFA();

				totalesAcumulados.region						= contenidoClasificacion.region;
				totalesAcumulados.sucursal						= contenidoClasificacion.sucursal;
				totalesAcumulados.nomina						= contenidoClasificacion.nomina;
				totalesAcumulados.contrato						= contenidoClasificacion.contrato;
				totalesAcumulados.tipoParticipante				= contenidoClasificacion.tipoParticipante;
				totalesAcumulados.puesto						= contenidoClasificacion.puesto;

				if(apoEmpr != 0 & valoresReporte.charAt(0)=='0'){
					existeMovimiento += "\n  Aportacion Empresa: " + df.format(apoEmpr);
				}
				if(intApoEmpr != 0 & valoresReporte.charAt(1)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empresa: " + df.format(intApoEmpr);
				}
				if(apoEmpl != 0 & valoresReporte.charAt(2)=='0'){
					existeMovimiento += "\n  Aportacion Empleado: " + df.format(apoEmpl);
				}
				if(intApoEmpl != 0 & valoresReporte.charAt(3)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empleado: " + df.format(intApoEmpl);
				}
				if(apoVol != 0 & valoresReporte.charAt(4)=='0'){
					existeMovimiento += "\n  Aportacion Voluntaria: " + df.format(apoVol);
				}
				if(intApoVol != 0 & valoresReporte.charAt(5)=='0'){
					existeMovimiento += "\n  Interes Aportacion Voluntaria: " + df.format(intApoVol);
				}
				if(prestamo != 0 & valoresReporte.charAt(8)=='0'){
					existeMovimiento += "\n  Prestamo: " + df.format(prestamo);
				}
				if(intPrestamo != 0 & valoresReporte.charAt(9)=='0'){
					existeMovimiento += "\n  Interes de Prestamos: " + df.format(intPrestamo);
				}
				if(comision != 0 & valoresReporte.charAt(10)=='0'){
					existeMovimiento += "\n  Comision: " + df.format(comision);
				}
				if(comisionDepExtr != 0 & valoresReporte.charAt(33)=='0'){
					existeMovimiento += "\n  Comision por Deposito Extraordinario: " + df.format(comisionDepExtr);
				}
				if(prepagoCapital != 0 & valoresReporte.charAt(11)=='0'){
					existeMovimiento += "\n  Pago Capital: " + df.format(prepagoCapital);
				}
				if(prepagoIntereses != 0 & valoresReporte.charAt(12)=='0'){
					existeMovimiento += "\n  Pago Intereses: " + df.format(prepagoIntereses);
				}
				if(retiroEmpresa != 0 & valoresReporte.charAt(14)=='0'){
					existeMovimiento += "\n  Retiro Empresa: " + df.format(retiroEmpresa);
				}
				if(retiroParticipante != 0 & valoresReporte.charAt(15)=='0'){
					existeMovimiento += "\n  Retiro Participante: " + df.format(retiroParticipante);
				}
				if(retiroParticipanteVol != 0 & valoresReporte.charAt(22)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroParticipanteVol);
				}
				if(retiroPagoExcedido != 0 & valoresReporte.charAt(43)=='0'){
					existeMovimiento += "\n  Retiro Participante Pago Excedido: " + df.format(retiroPagoExcedido);
				}
				if(retiroExtraordinarias != 0 & valoresReporte.charAt(32)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroExtraordinarias);
				}
                                
                                if(retiroIntEmpresa != 0 & valoresReporte.charAt(47)=='0'){
					existeMovimiento += "\n  Retiro Interes Empresa: " + df.format(retiroIntEmpresa);
				}
                                if(retiroIntEmpleado != 0 & valoresReporte.charAt(48)=='0'){
					existeMovimiento += "\n  Retiro Interes Empleado: " + df.format(retiroIntEmpleado);
				}
                                if(retiroIntEmpleadoVol != 0 & valoresReporte.charAt(49)=='0'){
					existeMovimiento += "\n  Retiro Interes Voluntaria: " + df.format(retiroIntEmpleadoVol);
				}
                                if(retiroIntPagoExcedido != 0 & valoresReporte.charAt(50)=='0'){
					existeMovimiento += "\n  Retiro Interes Pago Excedido: " + df.format(retiroIntPagoExcedido);
				}
                                if(retiroIntRecXPres != 0 & valoresReporte.charAt(51)=='0'){
					existeMovimiento += "\n  Retiro Interes Rec. por Préstamo: " + df.format(retiroIntRecXPres);
				}
                                if(retiroIntRecXLiq != 0 & valoresReporte.charAt(52)=='0'){
					existeMovimiento += "\n  Retiro Interes Rec. por Liquidación: " + df.format(retiroIntRecXLiq);
				}
                                if(retiroPremioAlAhorro != 0 & valoresReporte.charAt(53)=='0'){
					existeMovimiento += "\n  Retiro Premio al Ahorro: " + df.format(retiroPremioAlAhorro);
				}
                                
				if(movTrans != 0 & valoresReporte.charAt(17)=='0'){
					existeMovimiento += "\n  Movimientos en Transito: " + df.format(movTrans);
				}
				if(intMovTrans != 0 & valoresReporte.charAt(18)=='0'){
					existeMovimiento += "\n  Intereses Movimientos en Transito: " + df.format(intMovTrans);
				}
				if(pagoExcedido != 0 & valoresReporte.charAt(19)=='0'){
					existeMovimiento += "\n  Pago Excedido: " + df.format(pagoExcedido);
				}
				if(intPagoExcedido != 0 & valoresReporte.charAt(20)=='0'){
					existeMovimiento += "\n  Intereses Pago Excedido: " + df.format(intPagoExcedido);
				}
				if(intRecibPres != 0 & valoresReporte.charAt(21)=='0'){
					existeMovimiento += "\n  Intereses recibidos por Prestamo: " + df.format(intRecibPres);
				}

				saldosTotalesPorPeriodos.put("movimientosExistentes",existeMovimiento);
				saldosTotalesPorPeriodos.put("totalesAcumulados",totalesAcumulados);
				saldosTotalesPorPeriodos.put("saldosPeriodos",saldosPeriodos);
			}
			catch (Exception e) {
			}
			return saldosTotalesPorPeriodos;
		}



                public Hashtable obtenTotalesParticipantePorPorPeriodo2Info(Vector periodos, int idParticipante, int tipoUsuario, ObjCuenta objCuenta, String valoresReporte,Hashtable parametros,String plan,int idGrupo, int estatus) throws
		RemoteException, NamingException, SQLException {

			Hashtable saldosTotalesPorPeriodos = new Hashtable();
			double apoEmpr = 0, apoEmpl = 0, apoVol = 0,apoExtr =0, intApoEmpr = 0, intApoEmpl = 0, intApoVol = 0, intApoExtr =0, prestamo = 0, intPrestamo = 0, comision = 0, retiroEmpresa = 0,retiroParticipante = 0,retiroParticipanteVol = 0, retiroExtraordinarias=0, movTrans = 0, intMovTrans =0, prepagoCapital = 0,prepagoIntereses = 0, pagoExcedido=0, intPagoExcedido =0, liquidacion=0,intRecibPres=0,comisionDepExtr =0, comisionSeguro = 0,comisionAdmin=0,comision2=0,comision3=0,comision4=0,comision5=0,comisionLiq=0,comisionRetiro = 0,premioAhorro=0, intRecPorDifLiquidacion = 0, retiroPagoExcedido = 0;
			Vector saldosPeriodos = new Vector();
			ObjSaldosMovimientosFA totalesAcumulados = new ObjSaldosMovimientosFA();
			String existeMovimiento = "";

			NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
			DecimalFormat df = (DecimalFormat) nf;
			df.applyPattern("$###,###,###,##0.00");

			double saldosAportaciones = 0, saldosIntereses = 0, saldosFondoAc = 0, saldosALiquidar = 0;

			ObjSaldosMovimientosFA contenidoClasificacion = new ObjSaldosMovimientosFA();

			try {
                            boolean sePublicanExt = false;
                            if (tipoUsuario == 3 || tipoUsuario == 4) {
                                if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                                    sePublicanExt = true;
                                }
                            } else {
                                sePublicanExt = true;
                            }
				for (int i = 0; i < periodos.size(); i++) {
					sis.obj.ObjPeriodo objPeriodo = new sis.obj.ObjPeriodo();
					objPeriodo = (ObjPeriodo) periodos.elementAt(i);

                    ObjSaldosMovimientosFA objSaldos = null;
                    if(estatus == 2){
                         int identificadores[] = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaCuentasParticipantesActivos(idParticipante,idGrupo);
                         objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha3Info(identificadores,objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),parametros);
                    }else{
                         objSaldos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipanteConFecha3Info(objCuenta.getIdCuenta(),objPeriodo.getFechaInicio(),objPeriodo.getFechaFin(),parametros);
                    }

					// Se obtienen los datos de la clasificacion

                                    if (sePublicanExt) {
                                        saldosAportaciones = objSaldos.getSaldoAportaciones();
                                        saldosIntereses = objSaldos.getSaldoIntereses();
                                        saldosFondoAc += objSaldos.getSaldoFondo();
                                        saldosALiquidar += objSaldos.getSaldo();
                                        apoExtr += objSaldos.aportacionExtraordinaria;
                                        intApoExtr += objSaldos.intAportacionExtraordinaria;
                                        retiroExtraordinarias += objSaldos.retiroExtraordinarias;
                                    } else {
                                        saldosAportaciones = objSaldos.getSaldoAportaciones() - objSaldos.aportacionExtraordinaria;
                                        saldosIntereses = objSaldos.getSaldoIntereses() - objSaldos.intAportacionExtraordinaria;
                                        saldosFondoAc += objSaldos.getSaldoFondo() - objSaldos.aportacionExtraordinaria - objSaldos.intAportacionExtraordinaria;
                                        saldosALiquidar += objSaldos.getSaldo() - objSaldos.aportacionExtraordinaria - objSaldos.intAportacionExtraordinaria + objSaldos.retiroExtraordinarias;
                                        retiroExtraordinarias += 0;
                                        apoExtr += 0;
                                        intApoExtr += 0;
                                        objSaldos.aportacionExtraordinaria = 0;
                                        objSaldos.intAportacionExtraordinaria = 0;
                                        objSaldos.retiroExtraordinarias = 0;
                                    }
					/***Para la Verificacion de Movimientos Existentes***/
					apoEmpr					+= objSaldos.apoEmpresa;
					apoEmpl					+= objSaldos.apoEmpleado;
					apoVol					+= objSaldos.apoVoluntaria;

					intApoEmpr				+= objSaldos.intApoEmpresa;
					intApoEmpl				+= objSaldos.intApoEmpleado;
					intApoVol				+= objSaldos.intApoVoluntaria;

					prestamo				+= objSaldos.prestamo;
					intPrestamo				+= objSaldos.intPrestamo;
					comision				+= objSaldos.comision;
					comisionDepExtr			+= objSaldos.comisionDepositosExtr;
					comisionSeguro			+= objSaldos.comisionSeguro;
					comisionAdmin			+= objSaldos.comisionAdministracion;
					comision2			+= objSaldos.comision2;
					comision3			+= objSaldos.comision3;
					comision4			+= objSaldos.comision4;
					comision5			+= objSaldos.comision5;
					comisionRetiro			+= objSaldos.comisionRetiro;
					comisionLiq				+= objSaldos.comisionLiquidacion;
					retiroEmpresa			+= objSaldos.retiroEmpresa;
					retiroParticipante		+= objSaldos.retiroParticipante;
					retiroParticipanteVol	+= objSaldos.retiroParticipanteVol;
					retiroPagoExcedido      += objSaldos.retiroPagoExcedido;
					movTrans				+= objSaldos.movTransito;
					intMovTrans				+= objSaldos.intMovTransito;
					prepagoCapital			+= objSaldos.prepagoCapital;
					prepagoIntereses		+= objSaldos.prepagoIntereses;
					liquidacion				+= objSaldos.liquidacion;
					pagoExcedido			+= objSaldos.pagoExcedido;
					intPagoExcedido			+= objSaldos.intPagoExcedido;
					intRecibPres			+= objSaldos.intRecibidosPorPrestamo;
					premioAhorro			+= objSaldos.premioAlAhorro;
					intRecPorDifLiquidacion += objSaldos.intRecPorDifLiquidacion;

					objSaldos.saldoAportaciones			= saldosAportaciones;
					objSaldos.saldoIntereses			= saldosIntereses;
					objSaldos.saldoTotalDelFondo		= saldosFondoAc;
					objSaldos.saldoALiquidar			= saldosALiquidar;
					saldosPeriodos.addElement(objSaldos);
				}

				totalesAcumulados.apoEmpresa					= apoEmpr;
				totalesAcumulados.apoEmpleado					= apoEmpl;
				totalesAcumulados.apoVoluntaria					= apoVol;
				totalesAcumulados.aportacionExtraordinaria		= apoExtr;
				totalesAcumulados.intApoEmpresa					= intApoEmpr;
				totalesAcumulados.intApoEmpleado				= intApoEmpl;
				totalesAcumulados.intApoVoluntaria				= intApoVol;
				totalesAcumulados.intAportacionExtraordinaria	= intApoExtr;
				totalesAcumulados.saldoAportaciones				= apoEmpr+apoEmpl+apoVol+apoExtr;
				totalesAcumulados.saldoIntereses				= intApoEmpr+intApoEmpl+intApoVol+intApoExtr;
				totalesAcumulados.prestamo						= prestamo;
				totalesAcumulados.intPrestamo					= intPrestamo;
				totalesAcumulados.comision						= comision;
				totalesAcumulados.comisionDepositosExtr 		= comisionDepExtr;
				totalesAcumulados.comisionSeguro 				= comisionSeguro;
				totalesAcumulados.comisionAdministracion 		= comisionAdmin;
				totalesAcumulados.comision2              		= comision2;
				totalesAcumulados.comision3              		= comision3;
				totalesAcumulados.comision4              		= comision4;
				totalesAcumulados.comision5              		= comision5;
				totalesAcumulados.comisionRetiro 				= comisionRetiro;
				totalesAcumulados.comisionLiquidacion 			= comisionLiq;
				totalesAcumulados.prepagoCapital				= prepagoCapital;
				totalesAcumulados.prepagoIntereses				= prepagoIntereses;
				totalesAcumulados.saldoPrepago					= prepagoCapital + prepagoIntereses;
				totalesAcumulados.retiroEmpresa					= retiroEmpresa;
				totalesAcumulados.retiroParticipante			= retiroParticipante;
				totalesAcumulados.retiroParticipanteVol			= retiroParticipanteVol;
				totalesAcumulados.retiroPagoExcedido            = retiroPagoExcedido;
				totalesAcumulados.retiroExtraordinarias			= retiroExtraordinarias;
				totalesAcumulados.saldoRetiro					= retiroEmpresa + retiroParticipante + retiroParticipanteVol + retiroExtraordinarias + retiroPagoExcedido;
				totalesAcumulados.movTransito					= movTrans;
				totalesAcumulados.intMovTransito				= intMovTrans;
				totalesAcumulados.saldoTotalDelFondo			= saldosFondoAc;
				totalesAcumulados.saldoALiquidar 				= saldosALiquidar;
				totalesAcumulados.pagoExcedido 					= pagoExcedido;
				totalesAcumulados.intPagoExcedido 				= intPagoExcedido;
				totalesAcumulados.intRecibidosPorPrestamo		= intRecibPres;
				totalesAcumulados.premioAlAhorro				= premioAhorro;
				totalesAcumulados.liquidacion					= liquidacion;
				totalesAcumulados.intRecPorDifLiquidacion		= intRecPorDifLiquidacion;

	            if (!(((String) (parametros.get("93"))).equals("No")))
					contenidoClasificacion = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo,plan,idParticipante);
				else
					contenidoClasificacion = new ObjSaldosMovimientosFA();

				totalesAcumulados.region						= contenidoClasificacion.region;
				totalesAcumulados.sucursal						= contenidoClasificacion.sucursal;
				totalesAcumulados.nomina						= contenidoClasificacion.nomina;
				totalesAcumulados.contrato						= contenidoClasificacion.contrato;
				totalesAcumulados.tipoParticipante				= contenidoClasificacion.tipoParticipante;
				totalesAcumulados.puesto						= contenidoClasificacion.puesto;

				if(apoEmpr != 0 & valoresReporte.charAt(0)=='0'){
					existeMovimiento += "\n  Aportacion Empresa: " + df.format(apoEmpr);
				}
				if(intApoEmpr != 0 & valoresReporte.charAt(1)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empresa: " + df.format(intApoEmpr);
				}
				if(apoEmpl != 0 & valoresReporte.charAt(2)=='0'){
					existeMovimiento += "\n  Aportacion Empleado: " + df.format(apoEmpl);
				}
				if(intApoEmpl != 0 & valoresReporte.charAt(3)=='0'){
					existeMovimiento += "\n  Interes Aportacion Empleado: " + df.format(intApoEmpl);
				}
				if(apoVol != 0 & valoresReporte.charAt(4)=='0'){
					existeMovimiento += "\n  Aportacion Voluntaria: " + df.format(apoVol);
				}
				if(intApoVol != 0 & valoresReporte.charAt(5)=='0'){
					existeMovimiento += "\n  Interes Aportacion Voluntaria: " + df.format(intApoVol);
				}
				if(prestamo != 0 & valoresReporte.charAt(8)=='0'){
					existeMovimiento += "\n  Prestamo: " + df.format(prestamo);
				}
				if(intPrestamo != 0 & valoresReporte.charAt(9)=='0'){
					existeMovimiento += "\n  Interes de Prestamos: " + df.format(intPrestamo);
				}
				if(comision != 0 & valoresReporte.charAt(10)=='0'){
					existeMovimiento += "\n  Comision: " + df.format(comision);
				}
				if(comisionDepExtr != 0 & valoresReporte.charAt(33)=='0'){
					existeMovimiento += "\n  Comision por Deposito Extraordinario: " + df.format(comisionDepExtr);
				}
				if(prepagoCapital != 0 & valoresReporte.charAt(11)=='0'){
					existeMovimiento += "\n  Pago Capital: " + df.format(prepagoCapital);
				}
				if(prepagoIntereses != 0 & valoresReporte.charAt(12)=='0'){
					existeMovimiento += "\n  Pago Intereses: " + df.format(prepagoIntereses);
				}
				if(retiroEmpresa != 0 & valoresReporte.charAt(14)=='0'){
					existeMovimiento += "\n  Retiro Empresa: " + df.format(retiroEmpresa);
				}
				if(retiroParticipante != 0 & valoresReporte.charAt(15)=='0'){
					existeMovimiento += "\n  Retiro Participante: " + df.format(retiroParticipante);
				}
				if(retiroParticipanteVol != 0 & valoresReporte.charAt(22)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroParticipanteVol);
				}
				if(retiroPagoExcedido != 0 & valoresReporte.charAt(43)=='0'){
					existeMovimiento += "\n  Retiro Participante Pago Excedido: " + df.format(retiroPagoExcedido);
				}
				if(retiroExtraordinarias != 0 & valoresReporte.charAt(32)=='0'){
					existeMovimiento += "\n  Retiro Participante Voluntaria: " + df.format(retiroExtraordinarias);
				}
				if(movTrans != 0 & valoresReporte.charAt(17)=='0'){
					existeMovimiento += "\n  Movimientos en Transito: " + df.format(movTrans);
				}
				if(intMovTrans != 0 & valoresReporte.charAt(18)=='0'){
					existeMovimiento += "\n  Intereses Movimientos en Transito: " + df.format(intMovTrans);
				}
				if(pagoExcedido != 0 & valoresReporte.charAt(19)=='0'){
					existeMovimiento += "\n  Pago Excedido: " + df.format(pagoExcedido);
				}
				if(intPagoExcedido != 0 & valoresReporte.charAt(20)=='0'){
					existeMovimiento += "\n  Intereses Pago Excedido: " + df.format(intPagoExcedido);
				}
				if(intRecibPres != 0 & valoresReporte.charAt(21)=='0'){
					existeMovimiento += "\n  Intereses recibidos por Prestamo: " + df.format(intRecibPres);
				}

				saldosTotalesPorPeriodos.put("movimientosExistentes",existeMovimiento);
				saldosTotalesPorPeriodos.put("totalesAcumulados",totalesAcumulados);
				saldosTotalesPorPeriodos.put("saldosPeriodos",saldosPeriodos);
			}
			catch (Exception e) {
			}
			return saldosTotalesPorPeriodos;
		}


		/**********/

		public Hashtable obtenSaldosParticipanteAFecha(long fecha, Vector idCuentas, int idGrupo, int tipoUsuario) throws NamingException, NumberFormatException {

		Hashtable totales = new Hashtable();
		Vector cuentasActivas = new Vector();
		Vector cuentasInactivas = new Vector();

		ObjSaldosMovimientosFA totalesActivos = new ObjSaldosMovimientosFA();
		ObjSaldosMovimientosFA totalesInactivos = new ObjSaldosMovimientosFA();

		try {
                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
                    boolean sePublicanExt = false;
                    if (tipoUsuario == 3 || tipoUsuario == 4) {
                        if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
                            sePublicanExt = true;
                        }
                    } else {
                        sePublicanExt = true;
                    }

            EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

			for (int i = 0; i < idCuentas.size(); i++) {
				ObjCuenta objCuenta = (ObjCuenta) idCuentas.elementAt(i);
				ObjSaldosMovimientosFA osmfa = emr.obtenSaldosParticipantePorPeriodoFA(objCuenta.getIdParticipante(),idGrupo,0,fecha,objCuenta.getIdCuenta(),objCuenta.getEstatus());
				osmfa.nombre = objCuenta.getNombre();
				osmfa.identificador = objCuenta.getIdCuenta();
				if (objCuenta.getEstatus() == 1 | objCuenta.getEstatus() == 312) {

					if(sePublicanExt){

					totalesActivos.apoEmpresa					+= osmfa.apoEmpresa;
					totalesActivos.apoEmpleado					+= osmfa.apoEmpleado;
					totalesActivos.apoVoluntaria				+= osmfa.apoVoluntaria;
					totalesActivos.aportacionExtraordinaria		+= osmfa.aportacionExtraordinaria;
					totalesActivos.intApoEmpresa				+= osmfa.intApoEmpresa;
					totalesActivos.intApoEmpleado				+= osmfa.intApoEmpleado;
					totalesActivos.intApoVoluntaria				+= osmfa.intApoVoluntaria;
					totalesActivos.intAportacionExtraordinaria	+= osmfa.intAportacionExtraordinaria;
					totalesActivos.prestamo						+= osmfa.prestamo;
					totalesActivos.intPrestamo					+= osmfa.intPrestamo;
					totalesActivos.comision						+= osmfa.comision;
					totalesActivos.prepagoCapital				+= osmfa.prepagoCapital;
					totalesActivos.prepagoIntereses				+= osmfa.prepagoIntereses;
					totalesActivos.retiroEmpresa				+= osmfa.retiroEmpresa;
					totalesActivos.retiroParticipante			+= osmfa.retiroParticipante;
					totalesActivos.retiroParticipanteVol		+= osmfa.retiroParticipanteVol;
					totalesActivos.retiroExtraordinarias		+= osmfa.retiroExtraordinarias;
					totalesActivos.movTransito					+= osmfa.movTransito;
					totalesActivos.intMovTransito				+= osmfa.intMovTransito;
					totalesActivos.pagoExcedido 				+= osmfa.pagoExcedido;
					totalesActivos.intPagoExcedido 				+= osmfa.intPagoExcedido;
					totalesActivos.intRecibidosPorPrestamo		+= osmfa.intRecibidosPorPrestamo;
					totalesActivos.premioAlAhorro				+= osmfa.premioAlAhorro;
					totalesActivos.comisionDepositosExtr		+= osmfa.comisionDepositosExtr;
					totalesActivos.comisionSeguro				+= osmfa.comisionSeguro;
					totalesActivos.comisionAdministracion		+= osmfa.comisionAdministracion;
					totalesActivos.comision2                        += osmfa.comision2;
					totalesActivos.comision3                        += osmfa.comision3;
					totalesActivos.comision4                        += osmfa.comision4;
					totalesActivos.comision5                        += osmfa.comision5;
					totalesActivos.comisionRetiro				+= osmfa.comisionRetiro;

					cuentasActivas.addElement(osmfa);
				}else{
					totalesActivos.apoEmpresa					+= osmfa.apoEmpresa;
					totalesActivos.apoEmpleado					+= osmfa.apoEmpleado;
					totalesActivos.apoVoluntaria				+= osmfa.apoVoluntaria;
					totalesActivos.aportacionExtraordinaria		+= 0;
					totalesActivos.intApoEmpresa				+= osmfa.intApoEmpresa;
					totalesActivos.intApoEmpleado				+= osmfa.intApoEmpleado;
					totalesActivos.intApoVoluntaria				+= osmfa.intApoVoluntaria;
					totalesActivos.intAportacionExtraordinaria	+= 0;
					totalesActivos.prestamo						+= osmfa.prestamo;
					totalesActivos.intPrestamo					+= osmfa.intPrestamo;
					totalesActivos.comision						+= osmfa.comision;
					totalesActivos.prepagoCapital				+= osmfa.prepagoCapital;
					totalesActivos.prepagoIntereses				+= osmfa.prepagoIntereses;
					totalesActivos.retiroEmpresa				+= osmfa.retiroEmpresa;
					totalesActivos.retiroParticipante			+= osmfa.retiroParticipante;
					totalesActivos.retiroParticipanteVol		+= osmfa.retiroParticipanteVol;
					totalesActivos.retiroExtraordinarias		+= osmfa.retiroExtraordinarias;
					totalesActivos.movTransito					+= osmfa.movTransito;
					totalesActivos.intMovTransito				+= osmfa.intMovTransito;
					totalesActivos.pagoExcedido 				+= osmfa.pagoExcedido;
					totalesActivos.intPagoExcedido 				+= osmfa.intPagoExcedido;
					totalesActivos.intRecibidosPorPrestamo		+= osmfa.intRecibidosPorPrestamo;
					totalesActivos.premioAlAhorro				+= osmfa.premioAlAhorro;
					totalesActivos.comisionDepositosExtr		+= 0;
					totalesActivos.comisionSeguro				+= osmfa.comisionSeguro;
					totalesActivos.comisionAdministracion		+= osmfa.comisionAdministracion;
					totalesActivos.comision2        		+= osmfa.comision2;
					totalesActivos.comision3        		+= osmfa.comision3;
					totalesActivos.comision4        		+= osmfa.comision4;
					totalesActivos.comision5        		+= osmfa.comision5;
					totalesActivos.comisionRetiro				+= osmfa.comisionRetiro;
				}
				}else {
					if(sePublicanExt){

						totalesInactivos.apoEmpresa						+= osmfa.apoEmpresa;
						totalesInactivos.apoEmpleado					+= osmfa.apoEmpleado;
						totalesInactivos.apoVoluntaria					+= osmfa.apoVoluntaria;
						totalesInactivos.aportacionExtraordinaria 		+= osmfa.aportacionExtraordinaria;
						totalesInactivos.intApoEmpresa					+= osmfa.intApoEmpresa;
						totalesInactivos.intApoEmpleado					+= osmfa.intApoEmpleado;
						totalesInactivos.intApoVoluntaria				+= osmfa.intApoVoluntaria;
						totalesInactivos.intAportacionExtraordinaria	+= osmfa.intAportacionExtraordinaria;
						totalesInactivos.prestamo						+= osmfa.prestamo;
						totalesInactivos.intPrestamo					+= osmfa.intPrestamo;
						totalesInactivos.comision						+= osmfa.comision;
						totalesInactivos.prepagoCapital					+= osmfa.prepagoCapital;
						totalesInactivos.prepagoIntereses				+= osmfa.prepagoIntereses;
						totalesInactivos.retiroEmpresa					+= osmfa.retiroEmpresa;
						totalesInactivos.retiroParticipante				+= osmfa.retiroParticipante;
						totalesInactivos.retiroParticipanteVol			+= osmfa.retiroParticipanteVol;
						totalesInactivos.retiroExtraordinarias			+= osmfa.retiroExtraordinarias;
						totalesInactivos.movTransito					+= osmfa.movTransito;
						totalesInactivos.intMovTransito					+= osmfa.intMovTransito;
						totalesInactivos.pagoExcedido 					+= osmfa.pagoExcedido;
						totalesInactivos.intPagoExcedido 				+= osmfa.intPagoExcedido;
						totalesInactivos.intRecibidosPorPrestamo		+= osmfa.intRecibidosPorPrestamo;
						totalesInactivos.comisionDepositosExtr			+= osmfa.comisionDepositosExtr;
						totalesInactivos.premioAlAhorro					+= osmfa.premioAlAhorro;
						totalesInactivos.comisionSeguro					+= osmfa.comisionSeguro;
						totalesInactivos.comisionAdministracion			+= osmfa.comisionAdministracion;
						totalesInactivos.comision2      			+= osmfa.comision2;
						totalesInactivos.comision3      			+= osmfa.comision3;
						totalesInactivos.comision4      			+= osmfa.comision4;
						totalesInactivos.comision5      			+= osmfa.comision5;
						totalesInactivos.comisionRetiro					+= osmfa.comisionRetiro;
						totalesInactivos.comisionLiquidacion			+= osmfa.comisionLiquidacion;
						cuentasInactivas.addElement(osmfa);
				}else{
					totalesInactivos.apoEmpresa						+= osmfa.apoEmpresa;
					totalesInactivos.apoEmpleado					+= osmfa.apoEmpleado;
					totalesInactivos.apoVoluntaria					+= osmfa.apoVoluntaria;
					totalesInactivos.aportacionExtraordinaria 		+= 0;
					totalesInactivos.intApoEmpresa					+= osmfa.intApoEmpresa;
					totalesInactivos.intApoEmpleado					+= osmfa.intApoEmpleado;
					totalesInactivos.intApoVoluntaria				+= osmfa.intApoVoluntaria;
					totalesInactivos.intAportacionExtraordinaria	+= 0;
					totalesInactivos.prestamo						+= osmfa.prestamo;
					totalesInactivos.intPrestamo					+= osmfa.intPrestamo;
					totalesInactivos.comision						+= osmfa.comision;
					totalesInactivos.prepagoCapital					+= osmfa.prepagoCapital;
					totalesInactivos.prepagoIntereses				+= osmfa.prepagoIntereses;
					totalesInactivos.retiroEmpresa					+= osmfa.retiroEmpresa;
					totalesInactivos.retiroParticipante				+= osmfa.retiroParticipante;
					totalesInactivos.retiroParticipanteVol			+= osmfa.retiroParticipanteVol;
					totalesInactivos.retiroExtraordinarias			+= 0;
					totalesInactivos.movTransito					+= osmfa.movTransito;
					totalesInactivos.intMovTransito					+= osmfa.intMovTransito;
					totalesInactivos.pagoExcedido 					+= osmfa.pagoExcedido;
					totalesInactivos.intPagoExcedido 				+= osmfa.intPagoExcedido;
					totalesInactivos.intRecibidosPorPrestamo		+= osmfa.intRecibidosPorPrestamo;
					totalesInactivos.comisionDepositosExtr			+= 0;
					totalesInactivos.premioAlAhorro					+= osmfa.premioAlAhorro;
					totalesInactivos.comisionSeguro					+= osmfa.comisionSeguro;
					totalesInactivos.comisionAdministracion			+= osmfa.comisionAdministracion;
					totalesInactivos.comision2      			+= osmfa.comision2;
					totalesInactivos.comision3      			+= osmfa.comision3;
					totalesInactivos.comision4      			+= osmfa.comision4;
					totalesInactivos.comision5      			+= osmfa.comision5;
					totalesInactivos.comisionRetiro					+= osmfa.comisionRetiro;
					totalesInactivos.comisionLiquidacion			+= osmfa.comisionLiquidacion;
				}
				}
				totales.put("cuentasActivas", cuentasActivas);
				totales.put("cuentasInactivas", cuentasInactivas);
			}
			totales.put("totalesActivos", totalesActivos);
			totales.put("totalesInactivos", totalesInactivos);

		}catch (Exception e) {
		}
		return totales;
	}
    public Vector obtenDatosReporteAcumulados(int idGrupo, String patronClasificacion) throws NamingException,SQLException,RemoteException{
        Vector datos =new Vector();
        Hashtable respuestaReporte = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenDatosReporteAcumulados(idGrupo,patronClasificacion);
        Iterator it = respuestaReporte.keySet().iterator();
        ObjReporteAcumulados ora = new ObjReporteAcumulados();
        ora.setClave("NO. EMPLEADO");
        ora.setNombre("NOMBRE");
        ora.setUbicacion("UBICACION");
        ora.setNombreArchivo("PERIODO DE PAGO");
        ora.setAportacionEmpleado("APORTACIONES EMPLEADO");
        ora.setAportacionEmpresa("APORTACIONES EMPRESA");
        ora.setSaldoAportacionEmpleado("SALDO APORTACIONES EMPLEADO");
        ora.setSaldoAportacionEmpresa("SALDO APORTACIONES EMPRESA");
        ora.setIntereses("INTERESES DEVENGADOS");
        ora.setInteresesRecibidosPorPrestamo("INTERESES RECIBIDOS POR PRESTAMOS");
        ora.setPrestamos("PRESTAMOS");
        ora.setPrepagoCapital("PAGO CAPITAL");
        ora.setPrepagoInteres("PAGO INTERESES");
        ora.setSaldoDePrestamo("SALDO DE PRESTAMOS");
        ora.setLiquidacionEmpresa("LIQUIDACION EMPRESA");
        ora.setLiquidacionEmpleado("LIQUIDACION EMPLEADO");
        int clave = (8>ora.getClave().length())?8:ora.getClave().length(),
            nombre = (70>ora.getNombre().length())?70:ora.getNombre().length(),
            ubicacion = (70>ora.getUbicacion().length())?70:ora.getUbicacion().length(),
            archivo = (30>ora.getNombreArchivo().length())?30:ora.getNombreArchivo().length(),
            apEmpleado = (10>ora.getAportacionEmpleado().length())?10:ora.getAportacionEmpleado().length(),
            apEmpresa = (10>ora.getAportacionEmpresa().length())?10:ora.getAportacionEmpresa().length(),
            saldoAEmpl = (10>ora.getSaldoAportacionEmpleado().length())?10:ora.getSaldoAportacionEmpleado().length(),
            saldoAEmpr = (10>ora.getSaldoAportacionEmpresa().length())?10:ora.getSaldoAportacionEmpresa().length(),
            intereses = (10>ora.getIntereses().length())?10:ora.getIntereses().length(),
            interesesRPP = (10>ora.getInteresesRecibidosPorPrestamo().length())?10:ora.getInteresesRecibidosPorPrestamo().length(),
            prestamos = (10>ora.getPrestamos().length())?10:ora.getPrestamos().length(),
            prepagos = (10>ora.getPrepagoCapital().length())?10:ora.getPrepagoCapital().length(),
            prepagosIntereses = (10>ora.getPrepagoInteres().length())?10:ora.getPrepagoInteres().length(),
            recuperacionPrestamo = (10>ora.getSaldoDePrestamo().length())?10:ora.getSaldoDePrestamo().length(),
            liqEmpresa = (10>ora.getLiquidacionEmpresa().length())?10:ora.getLiquidacionEmpresa().length(),
            liqEmpl = (10>ora.getLiquidacionEmpleado().length())?10:ora.getLiquidacionEmpleado().length();
        ora.setClave(HerramientasStrings.ajustaANCaracteresTruncando(ora.getClave(), clave, ' ', false));
        ora.setNombre(HerramientasStrings.ajustaANCaracteresTruncando(ora.getNombre(), nombre, ' ', true));
        ora.setUbicacion(HerramientasStrings.ajustaANCaracteresTruncando(ora.getUbicacion(), ubicacion, ' ', true));
        ora.setNombreArchivo(HerramientasStrings.ajustaANCaracteresTruncando(ora.getNombreArchivo(), archivo, ' ', true));
        ora.setAportacionEmpleado(HerramientasStrings.ajustaANCaracteresTruncando(ora.getAportacionEmpleado(), apEmpleado, ' ', false));
        ora.setAportacionEmpresa(HerramientasStrings.ajustaANCaracteresTruncando(ora.getAportacionEmpresa(), apEmpresa, ' ', false));
        ora.setSaldoAportacionEmpleado(HerramientasStrings.ajustaANCaracteresTruncando(ora.getSaldoAportacionEmpleado(), saldoAEmpl, ' ', false));
        ora.setSaldoAportacionEmpresa(HerramientasStrings.ajustaANCaracteresTruncando(ora.getSaldoAportacionEmpresa(), saldoAEmpr, ' ', false));
        ora.setIntereses(HerramientasStrings.ajustaANCaracteresTruncando(ora.getIntereses(), intereses, ' ', false));
        ora.setInteresesRecibidosPorPrestamo(HerramientasStrings.ajustaANCaracteresTruncando(ora.getInteresesRecibidosPorPrestamo(), interesesRPP, ' ', false));
        ora.setPrestamos(HerramientasStrings.ajustaANCaracteresTruncando(ora.getPrestamos(), prestamos, ' ', false));
        ora.setPrepagoCapital(HerramientasStrings.ajustaANCaracteresTruncando(ora.getPrepagoCapital(), prepagos, ' ', false));
        ora.setPrepagoInteres(HerramientasStrings.ajustaANCaracteresTruncando(ora.getPrepagoInteres(), prepagosIntereses, ' ', false));
        ora.setSaldoDePrestamo(HerramientasStrings.ajustaANCaracteresTruncando(ora.getSaldoDePrestamo(), recuperacionPrestamo, ' ', false));
        ora.setLiquidacionEmpresa(HerramientasStrings.ajustaANCaracteresTruncando(ora.getLiquidacionEmpresa(), liqEmpresa, ' ', false));
        ora.setLiquidacionEmpleado(HerramientasStrings.ajustaANCaracteresTruncando(ora.getLiquidacionEmpleado(), liqEmpl, ' ', false));
        datos.add(ora);
        while(it.hasNext()){
            String id = (String)it.next();
            Vector tmp[] = (Vector[])respuestaReporte.get(id);
            double saldoApoEmpl = 0,saldoApoEmpr = 0, inter = 0,saldoPrestamos =0;
            for(int i = tmp[0].size()-1; i>=0;i--){
                saldoApoEmpl += ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).apoEmpleado;
                saldoApoEmpr += ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).apoEmpresa;
                inter = ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).intApoEmpleado +
                        ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).intApoEmpresa +
                        ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).intApoVoluntaria +
                        ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).intAportacionExtraordinaria +
                        ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).intPagoExcedido;
                saldoPrestamos += ((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).prestamo-((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).prepagoCapital;
                ObjReporteAcumulados rep = new ObjReporteAcumulados();
                rep.setClave(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasStrings.ajustaANCaracteresTruncando((String)tmp[0].elementAt(i), 8, '0', false),clave,' ',false));
                rep.setNombre(HerramientasStrings.ajustaANCaracteresTruncando((String)tmp[1].elementAt(i), nombre, ' ', true));
                rep.setUbicacion(HerramientasStrings.ajustaANCaracteresTruncando((String)tmp[2].elementAt(i), ubicacion, ' ', true));
                rep.setNombreArchivo(HerramientasStrings.ajustaANCaracteresTruncando((String)tmp[4].elementAt(i), archivo, ' ', true));
                rep.setAportacionEmpleado(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).apoEmpleado), apEmpleado, ' ', false));
                rep.setAportacionEmpresa(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).apoEmpresa), apEmpresa, ' ', false));
                rep.setSaldoAportacionEmpleado(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(saldoApoEmpl), saldoAEmpl, ' ', false));
                rep.setSaldoAportacionEmpresa(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(saldoApoEmpr), saldoAEmpr, ' ', false));
                rep.setIntereses(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(inter), intereses, ' ', false));
                rep.setInteresesRecibidosPorPrestamo(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).intRecibidosPorPrestamo), interesesRPP, ' ', false));
                rep.setPrestamos(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).prestamo), prestamos, ' ', false));
                rep.setPrepagoCapital(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).prepagoCapital), prepagos, ' ', false));
                rep.setPrepagoInteres(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).prepagoIntereses), prepagosIntereses, ' ', false));
                rep.setSaldoDePrestamo(HerramientasStrings.ajustaANCaracteresTruncando(HerramientasFormato.formatoNumeroS$(saldoPrestamos), recuperacionPrestamo, ' ', false));
                rep.setLiquidacionEmpresa(HerramientasStrings.ajustaANCaracteresTruncando((((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).liquidacion>0)?HerramientasFormato.formatoNumeroS$(saldoApoEmpr):HerramientasFormato.formatoNumeroS$(0), liqEmpresa, ' ', false));
                rep.setLiquidacionEmpleado(HerramientasStrings.ajustaANCaracteresTruncando((((ObjSaldosMovimientosFA)tmp[3].elementAt(i)).liquidacion>0)?HerramientasFormato.formatoNumeroS$(saldoApoEmpl):HerramientasFormato.formatoNumeroS$(0), liqEmpl, ' ', false));
                datos.add(rep);
             }
        }
        return datos;
    }

    public Hashtable obtenerPeriodosReporte (String periodicidad, long fechaInicioFondo, long fechaSeleccionada){
        Hashtable resultado = new Hashtable();
        Vector periodos = new Vector();
        /*
         NOTA IMPORTANTE
         * Se adiciona un dia a la fecha de inicio de fondo para que no se tomen en cuenta los saldos iniciales
         */
        Date fechaInicioFondoDate = sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(fechaInicioFondo), 1);
        fechaInicioFondo = fechaInicioFondoDate.getTime();


        String cadFechaInicio = "";
        String cadFechaFin = "";
        String cadPeriodo = "";

        	if((periodicidad!=null)&&(periodicidad).equals("Quincenal")){
		//Si el reporte es quincenal
		int numeroQuincenas = HerramientasFecha.calculaNumeroQuincenas(new Date(fechaInicioFondo),new Date(fechaSeleccionada));

		for (int i=0; i<numeroQuincenas; i++){
			String numPeriodos = HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate);

			long fechaInicio = 0;

                        if(i==0){
                            fechaInicio = HerramientasFecha.obtenInicioDia(fechaInicioFondoDate.getTime());
                        }else{
                            fechaInicio = HerramientasFecha.obtenInicioDia( HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime());
                        }
                        //long fechaInicio = HerramientasFecha.obtenInicioDia( HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime());

                        long fechaFin =  HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaQuincena(fechaInicioFondoDate).getTime());

			cadFechaInicio+=fechaInicio+",";
			cadFechaFin+=fechaFin+",";
			cadPeriodo+=numPeriodos+",";

			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(fechaInicio);
			objPeriodo.setFechaFin(fechaFin);
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaQuincenaSiguiente(fechaInicioFondoDate);
		}
	}else{
		//Si el reporte es mensual
		int numeroMeses = HerramientasFecha.calculaNumeroMeses(new Date(fechaInicioFondo),new Date(fechaSeleccionada));
		for (int i=0; i<=numeroMeses; i++){
			ObjPeriodo objPeriodo = new ObjPeriodo();
                        long fechaInicio = 0;
                        if(i==0){
                            fechaInicio = HerramientasFecha.obtenInicioDia(fechaInicioFondoDate.getTime());
                        }else{
                            fechaInicio = HerramientasFecha.obtenInicioDia(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
                        }
			
			cadFechaInicio+=fechaInicio+",";
			objPeriodo.setFechaInicio(fechaInicio);
			if(i==numeroMeses){
				long fechaFin = HerramientasFecha.obtenFinDia(fechaSeleccionada);
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}else{
				long fechaFin = HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}

			String numPeriodos = HerramientasFecha.obtenPeriodo(fechaInicioFondoDate);
			cadPeriodo+=numPeriodos+",";

			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate) + " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

	}

        resultado.put("VectorPeriodos", periodos);
        resultado.put("cadFechaInicio", cadFechaInicio);
        resultado.put("cadFechaFin", cadFechaFin);
        resultado.put("cadPeriodo", cadPeriodo);

        return resultado;
    }

    public Hashtable obtenerPeriodosReporteNormal (String periodicidad, long fechaInicioFondo, long fechaSeleccionada){
        Hashtable resultado = new Hashtable();
        Vector periodos = new Vector();
        /*
         NOTA IMPORTANTE
         * Se adiciona un dia a la fecha de inicio de fondo para que no se tomen en cuenta los saldos iniciales
         */
        Date fechaInicioFondoDate = new Date(fechaInicioFondo);
        fechaInicioFondo = fechaInicioFondoDate.getTime();


        String cadFechaInicio = "";
        String cadFechaFin = "";
        String cadPeriodo = "";

        	if((periodicidad!=null)&&(periodicidad).equals("Quincenal")){
		//Si el reporte es quincenal
		int numeroQuincenas = HerramientasFecha.calculaNumeroQuincenas(new Date(fechaInicioFondo),new Date(fechaSeleccionada));

		for (int i=0; i<numeroQuincenas; i++){
			String numPeriodos = HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate);

			long fechaInicio = 0;

                        if(i==0){
                            fechaInicio = HerramientasFecha.obtenInicioDia(fechaInicioFondoDate.getTime());
                        }else{
                            fechaInicio = HerramientasFecha.obtenInicioDia( HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime());
                        }
                        //long fechaInicio = HerramientasFecha.obtenInicioDia( HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime());

                        long fechaFin =  HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaQuincena(fechaInicioFondoDate).getTime());

			cadFechaInicio+=fechaInicio+",";
			cadFechaFin+=fechaFin+",";
			cadPeriodo+=numPeriodos+",";

			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(fechaInicio);
			objPeriodo.setFechaFin(fechaFin);
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaQuincenaSiguiente(fechaInicioFondoDate);
		}
	}else{
		//Si el reporte es mensual
		int numeroMeses = HerramientasFecha.calculaNumeroMeses(new Date(fechaInicioFondo),new Date(fechaSeleccionada));
		for (int i=0; i<=numeroMeses; i++){
			ObjPeriodo objPeriodo = new ObjPeriodo();
                        long fechaInicio = 0;
                        if(i==0){
                            fechaInicio = HerramientasFecha.obtenInicioDia(fechaInicioFondoDate.getTime());
                        }else{
                            fechaInicio = HerramientasFecha.obtenInicioDia(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
                        }

			cadFechaInicio+=fechaInicio+",";
			objPeriodo.setFechaInicio(fechaInicio);
			if(i==numeroMeses){
				long fechaFin = HerramientasFecha.obtenFinDia(fechaSeleccionada);
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}else{
				long fechaFin = HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}

			String numPeriodos = HerramientasFecha.obtenPeriodo(fechaInicioFondoDate);
			cadPeriodo+=numPeriodos+",";

			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate) + " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

	}

        resultado.put("VectorPeriodos", periodos);
        resultado.put("cadFechaInicio", cadFechaInicio);
        resultado.put("cadFechaFin", cadFechaFin);
        resultado.put("cadPeriodo", cadPeriodo);

        return resultado;
    }

    public ObjSaldosMovimientosFA obtenerInformacionClasificacion(Hashtable parametros, int idGrupo, String plan, int idParticipante, sis.ejb.EjbMovimientosRemote emr) throws SQLException, NamingException, RemoteException{
        
        ObjSaldosMovimientosFA contenidoClasificacion = new ObjSaldosMovimientosFA();
	contenidoClasificacion = emr.obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo,plan,idParticipante);
        return contenidoClasificacion;
    }
    
}
