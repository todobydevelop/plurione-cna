package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import sis.neg.*;
import sis.ejb.*;
import java.rmi.RemoteException;
import javax.naming.NamingException;

public class MbdEstadoDeCuentaParticipante extends Mbd {
	public MbdEstadoDeCuentaParticipante() {
		super();
	}

	public Vector obtenTotalesPorFechasEnPeriodoEspecifico(long fechaInicio, long fechaFin, int idParticipante, int idGrupo, String plan) throws SQLException, RemoteException, NumberFormatException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector totalesPorPeriodo = new Vector();
		Vector fechasRegistradas = new Vector();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();

		ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = null;
        ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = null;
		ObjSaldosMovimientosFA osmfa = null;
        ObjSaldosMovimientosPP osmpp = null;
		ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);

                Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

                
		try {
			rst = stmt.executeQuery("SELECT distinct(fecha) FROM movimientos,participantes,cuentas WHERE participantes.idParticipante = " + idParticipante +
									" AND participantes.idParticipante = cuentas.idParticipante " +
									" AND movimientos.estadoDeRegistro = 1 " +
									" AND movimientos.idCuenta = cuentas.idCuenta "+
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idGrupo = " + idGrupo +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = " + plan +
									" AND fecha >= " + fechaInicio + " AND fecha <= " + fechaFin + " ORDER BY fecha ");
			while (rst.next()) {
				fechasRegistradas.addElement(rst.getString(1));
			}

			//Rangos para las fechas seleccionas
			for (int i = 0; i < fechasRegistradas.size(); i++) {
				fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
				fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
			}

			Iterator itFecha  = fechasInicioDia.iterator();
			Iterator itFecha2 = fechasFinDia.iterator();

			EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
			Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(idGrupo,plan);

			if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
				while (itFecha.hasNext() & itFecha2.hasNext()) {
					String fechas1 = (String) itFecha.next();
					String fechas2 = (String) itFecha2.next();
					osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFAConEstatus(idParticipante,objCuenta.getEstatus(),objCuenta.getIdCuenta(),idGrupo,Long.parseLong(fechas1),Long.parseLong (fechas2),tipoDeMovimientos);

					if (osmfa.apoEmpresa != 0 || osmfa.apoEmpleado != 0 || osmfa.apoVoluntaria != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Aportacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.apoEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.apoEmpleado);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.apoVoluntaria);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intApoEmpresa != 0 || osmfa.intApoEmpleado != 0 || osmfa.intApoVoluntaria != 0 || osmfa.intRecibidosPorPrestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Rendimientos");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intApoEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.intApoEmpleado);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.intApoVoluntaria);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.premioAlAhorro != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Premio al Ahorro");
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.premioAlAhorro);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.retiroEmpresa != 0 || osmfa.retiroParticipante != 0 || osmfa.retiroParticipanteVol != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Retiro");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.retiroEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.retiroParticipante);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.retiroParticipanteVol);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intPrestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Interes de Prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intPrestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comision != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comision);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionDepositosExtr != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision por Deposito Extraordinario");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionDepositosExtr);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionSeguro != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision por Seguro de Vida");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionSeguro);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.movTransito != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Mov. en Transito");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.movTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intMovTransito != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Int. Mov. en Transito");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intMovTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.liquidacion != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Liquidacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.liquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionLiquidacion != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision Liquidacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionLiquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prepagoCapital != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Capital");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prepagoCapital);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prepagoIntereses != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Intereses");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prepagoIntereses);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.pagoExcedido != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Excedido");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.pagoExcedido);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intPagoExcedido != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Intereses Pago Excedido");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intPagoExcedido);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intRecibidosPorPrestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Intereses recibidos por prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intRecibidosPorPrestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
				}
			}else if(plan.equals("2")){
                        while (itFecha.hasNext() & itFecha2.hasNext()) {
                            String fechas1 = (String) itFecha.next();
                            String fechas2 = (String) itFecha2.next();
                            osmpp = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(objCuenta.getIdCuenta(),idGrupo,Long.parseLong(fechas1),Long.parseLong (fechas2));

                            /* Publicando textos personalizados en los encabezados del Reporte */
                            String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
                            String txtAportacion = encabezadoReporte[0];
                            String txtInteres = encabezadoReporte[1];
                            String txtEmpresa = encabezadoReporte[4];
                            String txtBasica = encabezadoReporte[6];
                            String txtAdicional = encabezadoReporte[7];
                            String txtEmpresaBasica = txtEmpresa+" "+txtBasica;
                            String txtEmpresaAdicional = txtEmpresa+" "+txtAdicional;
                            /* Fin de la publicación de textos personalizados en los encabezados del Reporte */
                            
					if (osmpp.apoEmprBas != 0 || osmpp.apoEmprAdi != 0 || osmpp.apoEmplBas != 0 || osmpp.apoEmplAdi != 0 || osmpp.apoEmplCom != 0 || osmpp.apoEmplComExc != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento(txtAportacion);
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.apoEmprBas);
                        objMovimientosPorPeriodoPP.setEmpresaAdicional(osmpp.apoEmprAdi);
                        objMovimientosPorPeriodoPP.setEmpleadoBasica(osmpp.apoEmplBas);
                        objMovimientosPorPeriodoPP.setEmpleadoAdicional(osmpp.apoEmplAdi);
						objMovimientosPorPeriodoPP.setEmpleadoComplementaria(osmpp.apoEmplCom);
                        objMovimientosPorPeriodoPP.setEmpleadoComplementariaExcedida(osmpp.apoEmplComExc);

						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.intApoEmprBas != 0 || osmpp.intApoEmprAdi != 0 || osmpp.intApoEmplBas != 0 || osmpp.intApoEmplAdi != 0 || osmpp.intApoEmplCom != 0 || osmpp.intApoEmplComExc != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento(txtInteres);
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.intApoEmprBas);
                        objMovimientosPorPeriodoPP.setEmpresaAdicional(osmpp.intApoEmprAdi);
                        objMovimientosPorPeriodoPP.setEmpleadoBasica(osmpp.intApoEmplBas);
                        objMovimientosPorPeriodoPP.setEmpleadoAdicional(osmpp.intApoEmplAdi);
						objMovimientosPorPeriodoPP.setEmpleadoComplementaria(osmpp.intApoEmplCom);
                        objMovimientosPorPeriodoPP.setEmpleadoComplementariaExcedida(osmpp.intApoEmplComExc);

						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.transito != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Mov. en Tránsito");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.transito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.intTransito != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Int. Mov. en Tránsito");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.intTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.liquidacionEmpresaBasica != 0 || osmpp.liquidacionEmpresaAdicional != 0 || osmpp.liquidacionEmpleado != 0 || osmpp.intliquidacionEmpresaBasica != 0 || osmpp.intliquidacionEmpresaAdicional != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Liquidación");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.liquidacionEmpresaBasica+osmpp.liquidacionEmpresaAdicional+osmpp.liquidacionEmpleado+osmpp.intliquidacionEmpresaBasica+osmpp.intliquidacionEmpresaAdicional);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
                    if (osmpp.comisionPorAdministracion != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Comisión por Administración");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.comisionPorAdministracion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.comisionPorLiquidacion != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Comisión por Liquidación");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.comisionPorLiquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
				}
            }
		}catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
		returnConexion(conn,ps,rst,stmt);
		}
		return totalesPorPeriodo;
	}

	public Vector obtenTotalesPorFechasEnPeriodoEspecifico2(long fechaInicio, long fechaFin, int idParticipante, int idGrupo, int tipoUsuario, String plan) throws SQLException, RemoteException, NumberFormatException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector totalesPorPeriodo = new Vector();
		Vector fechasRegistradas = new Vector();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();

		ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = null;
        ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = null;
		ObjSaldosMovimientosFA osmfa = null;
        ObjSaldosMovimientosPP osmpp = null;
		Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
		ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);

		try {
			rst = stmt.executeQuery("SELECT distinct(fecha) FROM movimientos,participantes,cuentas WHERE participantes.idParticipante = " + idParticipante +
									" AND participantes.idParticipante = cuentas.idParticipante " +
									" AND movimientos.estadoDeRegistro = 1 " +
									" AND movimientos.idCuenta = cuentas.idCuenta "+
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idGrupo = " + idGrupo +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = " + plan +
									" AND fecha >= " + fechaInicio + " AND fecha <= " + fechaFin + " ORDER BY fecha ");
			while (rst.next()) {
				fechasRegistradas.addElement(rst.getString(1));
			}

			//Rangos para las fechas seleccionas
			for (int i = 0; i < fechasRegistradas.size(); i++) {
				fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
				fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
			}

			Iterator itFecha  = fechasInicioDia.iterator();
			Iterator itFecha2 = fechasFinDia.iterator();

			if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
				while (itFecha.hasNext() & itFecha2.hasNext()) {
					String fechas1 = (String) itFecha.next();
					String fechas2 = (String) itFecha2.next();
					osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA3(tipoUsuario,objCuenta.getIdCuenta(),Long.parseLong(fechas1),Long.parseLong (fechas2),parametros);

					if (osmfa.apoEmpresa != 0 || osmfa.apoEmpleado != 0 || osmfa.apoVoluntaria != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Aportacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.apoEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.apoEmpleado);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.apoVoluntaria);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intApoEmpresa != 0 || osmfa.intApoEmpleado != 0 || osmfa.intApoVoluntaria != 0 || osmfa.intRecibidosPorPrestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Rendimientos");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intApoEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.intApoEmpleado);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.intApoVoluntaria);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.premioAlAhorro != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Premio al Ahorro");
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.premioAlAhorro);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.retiroEmpresa != 0 || osmfa.retiroParticipante != 0 || osmfa.retiroParticipanteVol != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Retiro");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.retiroEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.retiroParticipante);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.retiroParticipanteVol);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intPrestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Interes de Prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intPrestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comision != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comision);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionDepositosExtr != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision por Deposito Extraordinario");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionDepositosExtr);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionSeguro != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision por Seguro de Vida");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionSeguro);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.movTransito != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Mov. en Transito");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.movTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intMovTransito != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Int. Mov. en Transito");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intMovTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.liquidacion != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Liquidacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.liquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionLiquidacion != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision Liquidacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionLiquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prepagoCapital != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Capital");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prepagoCapital);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prepagoIntereses != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Intereses");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prepagoIntereses);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.pagoExcedido != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Excedido");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.pagoExcedido);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intPagoExcedido != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Intereses Pago Excedido");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intPagoExcedido);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intRecibidosPorPrestamo != 0) {
						objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Intereses recibidos por prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intRecibidosPorPrestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
				}
			}else if(plan.equals("2")){
                        while (itFecha.hasNext() & itFecha2.hasNext()) {
                            String fechas1 = (String) itFecha.next();
                            String fechas2 = (String) itFecha2.next();
                            osmpp = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(objCuenta.getIdCuenta(),idGrupo,Long.parseLong(fechas1),Long.parseLong (fechas2));

                            
                            /* Publicando textos personalizados en los encabezados del Reporte */
                            String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
                            String txtAportacion = encabezadoReporte[0];
                            String txtInteres = encabezadoReporte[1];
                            String txtEmpresa = encabezadoReporte[4];
                            String txtBasica = encabezadoReporte[6];
                            String txtAdicional = encabezadoReporte[7];
                            String txtEmpresaBasica = txtEmpresa+" "+txtBasica;
                            String txtEmpresaAdicional = txtEmpresa+" "+txtAdicional;
                            /* Fin de la publicación de textos personalizados en los encabezados del Reporte */
                            
					if (osmpp.apoEmprBas != 0 || osmpp.apoEmprAdi != 0 || osmpp.apoEmplBas != 0 || osmpp.apoEmplAdi != 0 || osmpp.apoEmplCom != 0 || osmpp.apoEmplComExc != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento(txtAportacion);
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.apoEmprBas);
                        objMovimientosPorPeriodoPP.setEmpresaAdicional(osmpp.apoEmprAdi);
                        objMovimientosPorPeriodoPP.setEmpleadoBasica(osmpp.apoEmplBas);
                        objMovimientosPorPeriodoPP.setEmpleadoAdicional(osmpp.apoEmplAdi);
						objMovimientosPorPeriodoPP.setEmpleadoComplementaria(osmpp.apoEmplCom);
                        objMovimientosPorPeriodoPP.setEmpleadoComplementariaExcedida(osmpp.apoEmplComExc);

						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.intApoEmprBas != 0 || osmpp.intApoEmprAdi != 0 || osmpp.intApoEmplBas != 0 || osmpp.intApoEmplAdi != 0 || osmpp.intApoEmplCom != 0 || osmpp.intApoEmplComExc != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento(txtInteres);
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.intApoEmprBas);
                        objMovimientosPorPeriodoPP.setEmpresaAdicional(osmpp.intApoEmprAdi);
                        objMovimientosPorPeriodoPP.setEmpleadoBasica(osmpp.intApoEmplBas);
                        objMovimientosPorPeriodoPP.setEmpleadoAdicional(osmpp.intApoEmplAdi);
						objMovimientosPorPeriodoPP.setEmpleadoComplementaria(osmpp.intApoEmplCom);
                        objMovimientosPorPeriodoPP.setEmpleadoComplementariaExcedida(osmpp.intApoEmplComExc);

						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.transito != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Mov. en Tránsito");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.transito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.intTransito != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Int. Mov. en Tránsito");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.intTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.liquidacionEmpresaBasica != 0 || osmpp.liquidacionEmpresaAdicional != 0 || osmpp.liquidacionEmpleado != 0 || osmpp.intliquidacionEmpresaBasica != 0 || osmpp.intliquidacionEmpresaAdicional != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Liquidación");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.liquidacionEmpresaBasica+osmpp.liquidacionEmpresaAdicional+osmpp.liquidacionEmpleado+osmpp.intliquidacionEmpresaBasica+osmpp.intliquidacionEmpresaAdicional);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
                    if (osmpp.comisionPorAdministracion != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Comisión por Administración");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.comisionPorAdministracion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					if (osmpp.comisionPorLiquidacion != 0) {
						objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Comisión por Liquidación");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.comisionPorLiquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
				}
            }
		}catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
		returnConexion(conn,ps,rst,stmt);
		}
		return totalesPorPeriodo;
	}

}

