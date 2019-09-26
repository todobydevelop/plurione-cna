package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import sis.neg.*;
import java.rmi.RemoteException;
import javax.naming.NamingException;

public class MbdEstadoDeCuentaCliente extends Mbd {
	public MbdEstadoDeCuentaCliente() {
		super();
	}

	public Vector obtenTotalesPorFechasEnPeriodoEspecifico(long fechaInicio,long fechaSeleccionada, int idGrupo, String plan) throws SQLException, RemoteException, NumberFormatException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector totalesPorPeriodo = new Vector();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();
		Vector fechasRegistradas = new Vector();
                Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

		try {

			rst = stmt.executeQuery("SELECT DISTINCT(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE " +
							  "participantes.idGrupo ='" + idGrupo + "'" +
							  " AND participantes.estadoDeRegistro = 1 " +
							  " AND participantes.idParticipante = cuentas.idParticipante" +
							  " AND cuentas.plan = '" + plan + "'" +
							  " AND cuentas.estadoDeRegistro = 1 " +
							  " AND cuentas.idCuenta = movimientos.idCuenta" +
							  " AND movimientos.estadoDeRegistro = 1 " +
							  " AND fecha >= '" + fechaInicio + "' AND fecha <= '" + fechaSeleccionada + "'");
			while (rst.next()) {
				fechasRegistradas.addElement(rst.getString(1));
			}
			//Rangos para las fechas seleccionas
			for (int i = 0; i < fechasRegistradas.size(); i++) {
				fechasInicioDia.add("" +HerramientasFecha.obtenInicioDia(Long.parseLong((String) fechasRegistradas.elementAt(i))));
				fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong((String) fechasRegistradas.elementAt(i))));
			}

			Iterator itFecha  = fechasInicioDia.iterator();
			Iterator itFecha2 = fechasFinDia.iterator();

			if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
				while (itFecha.hasNext() && itFecha2.hasNext()) {
					String fechas1 = (String) itFecha.next();
					String fechas2 = (String) itFecha2.next();

					ObjSaldosMovimientosFA osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,Long.parseLong(fechas1),Long.parseLong (fechas2));

					if (osmfa.apoEmpresa != 0 || osmfa.apoEmpleado != 0 || osmfa.apoVoluntaria != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Aportacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.apoEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.apoEmpleado);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.apoVoluntaria);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intApoEmpresa != 0 || osmfa.intApoEmpleado != 0 || osmfa.intApoVoluntaria != 0 || osmfa.intRecibidosPorPrestamo != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Rendimientos");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intApoEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.intApoEmpleado);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.intApoVoluntaria);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.retiroEmpresa != 0 || osmfa.retiroParticipante != 0 || osmfa.retiroParticipanteVol != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Retiro");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.retiroEmpresa);
						objMovimientosPorPeriodoFA.setEmpleado(osmfa.retiroParticipante);
						objMovimientosPorPeriodoFA.setVoluntaria(osmfa.retiroParticipanteVol);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prestamo != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intPrestamo != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Interes de Prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intPrestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comision != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comision);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionDepositosExtr != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision por Deposito Extraordinario");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionDepositosExtr);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionSeguro != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision por Seguro de Vida");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionSeguro);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.movTransito != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Mov. en Transito");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.movTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intMovTransito != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Int. Mov. en Transito");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intMovTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.liquidacion != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Liquidacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.liquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.comisionLiquidacion != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Comision Liquidacion");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.comisionLiquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}

					if (osmfa.prepagoCapital != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Capital");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prepagoCapital);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.prepagoIntereses != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Intereses");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.prepagoIntereses);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.pagoExcedido != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Pago Excedido");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.pagoExcedido);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intPagoExcedido != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Intereses Pago Excedido");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intPagoExcedido);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.intRecibidosPorPrestamo != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Intereses recibidos por prestamo");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.intRecibidosPorPrestamo);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}
					if (osmfa.premioAlAhorro != 0) {
						ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
						objMovimientosPorPeriodoFA.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoFA.setMovimiento("Premio al Ahorro");
						objMovimientosPorPeriodoFA.setEmpresa(osmfa.premioAlAhorro);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoFA);
					}

				}
			}else if(plan.equals("2")){
                            
                            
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
                            
                            
                            
                            
                            
                MbdMovimientos mbdMovimientos = new MbdMovimientos();
				while (itFecha.hasNext() && itFecha2.hasNext()) {
					String fechas1 = (String) itFecha.next();
					String fechas2 = (String) itFecha2.next();

					ObjSaldosMovimientosPP osmpp = mbdMovimientos.obtenSaldosGrupoPorPeriodoPPActivos(idGrupo,Long.parseLong(fechas1),Long.parseLong (fechas2),"1");
					ObjSaldosMovimientosPP osmppLiquidados = mbdMovimientos.obtenSaldosGrupoPorPeriodoPPActivos(idGrupo,Long.parseLong(fechas1),Long.parseLong (fechas2),"3");
                    //Aportaciones
					if (osmpp.apoEmprBas != 0 || osmpp.apoEmprAdi != 0 || osmpp.apoEmplBas != 0 || osmpp.apoEmplAdi != 0 || osmpp.apoEmplCom != 0 || osmpp.apoEmplComExc != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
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
					//Rendimientos
					if (osmpp.intApoEmprBas != 0 || osmpp.intApoEmprAdi != 0 || osmpp.intApoEmplBas != 0 || osmpp.intApoEmplAdi != 0 || osmpp.intApoEmplCom != 0 || osmpp.intApoEmplComExc != 0 ) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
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
					//Movimientos en transito
					if (osmpp.transito != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Mov. en Tránsito");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.transito+osmppLiquidados.transito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);

					}
					//Intereses de movimientos en transito
					if (osmpp.intTransito != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Int. Mov. en Tránsito");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.intTransito+osmppLiquidados.intTransito);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
                    if (osmpp.comisionPorAdministracion != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Comisión por Administración");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmpp.comisionPorAdministracion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
					//Liquidaciones
					if (osmppLiquidados.liquidacionEmpleado != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Liquidación Empleado");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmppLiquidados.liquidacionEmpleado);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
                    if (osmppLiquidados.liquidacionEmpresaBasica != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Liquidacion " + txtEmpresaBasica);
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmppLiquidados.liquidacionEmpresaBasica);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
                    if (osmppLiquidados.liquidacionEmpresaAdicional != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Liquidación " + txtEmpresaAdicional);
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmppLiquidados.liquidacionEmpresaAdicional);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}
                    if (osmppLiquidados.comisionPorLiquidacion != 0) {
						ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
						objMovimientosPorPeriodoPP.setFecha(Long.parseLong(fechas1));
						objMovimientosPorPeriodoPP.setMovimiento("Comisión por Liquidación");
						objMovimientosPorPeriodoPP.setEmpresaBasica(osmppLiquidados.comisionPorLiquidacion);
						totalesPorPeriodo.addElement(objMovimientosPorPeriodoPP);
					}

				}
			}
		}

		catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return totalesPorPeriodo;

	}

	public Vector obtenMontosPorPeriodoEspecificoPP(long fechaInicio, long fechaFin, Vector idCuentas) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector montosPorPeriodo = new Vector();
		try {
			for (int i = 0; i < idCuentas.size(); i++) {
				String idCuenta = (String) idCuentas.elementAt(i);

				ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
				for (int j = 1; j <= 10; j++) {

					rst = stmt.executeQuery("SELECT sum(monto) FROM movimientos WHERE idCuenta = " + idCuenta +
						" AND fecha >= " + fechaInicio + " AND fecha <= " + fechaFin +
						" AND tipo = " + j + " AND estadoDeRegistro = 1");
					while (rst.next()) {

						if (j == 1) {
							objSaldosMovimientosPP.apoEmprBas = rst.getDouble(1);
						} else if (j == 2) {
							objSaldosMovimientosPP.apoEmprAdi = rst.getDouble(1);
						} else if (j == 3) {
							objSaldosMovimientosPP.apoEmplBas = rst.getDouble(1);
						} else if (j == 4) {
							objSaldosMovimientosPP.apoEmplAdi = rst.getDouble(1);
						} else if (j == 5) {
							objSaldosMovimientosPP.apoEmplCom = rst.getDouble(1);
						} else if (j == 6) {
							objSaldosMovimientosPP.intApoEmprBas = rst.getDouble(1);
						} else if (j == 7) {
							objSaldosMovimientosPP.intApoEmprAdi = rst.getDouble(1);
						} else if (j == 8) {
							objSaldosMovimientosPP.intApoEmplBas = rst.getDouble(1);
						} else if (j == 9) {
							objSaldosMovimientosPP.intApoEmplAdi = rst.getDouble(1);
						} else if (j == 10) {
							objSaldosMovimientosPP.intApoEmplCom = rst.getDouble(1);
						}
					}
				}
				montosPorPeriodo.addElement(objSaldosMovimientosPP);
			}
		}
		catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return montosPorPeriodo;
	}

	public Vector obtenMontosPP(long fechaFin, Vector idCuentas) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector montosPorPeriodo = new Vector();
		try {
			for (int i = 0; i < idCuentas.size(); i++) {
				String idCuenta = (String) idCuentas.elementAt(i);

				ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
				for (int j = 1; j <= 10; j++) {

					rst = stmt.executeQuery(
						"SELECT sum(monto) FROM movimientos WHERE idCuenta = " + idCuenta +
						" AND fecha <= " + fechaFin + " AND tipo = " + j + " AND estadoDeRegistro = 1");
					while (rst.next()) {

						if (j == 1) {
							objSaldosMovimientosPP.apoEmprBas = rst.getDouble(1);
						} else if (j == 2) {
							objSaldosMovimientosPP.apoEmprAdi = rst.getDouble(1);
						} else if (j == 3) {
							objSaldosMovimientosPP.apoEmplBas = rst.getDouble(1);
						} else if (j == 4) {
							objSaldosMovimientosPP.apoEmplAdi = rst.getDouble(1);
						} else if (j == 5) {
							objSaldosMovimientosPP.apoEmplCom = rst.getDouble(1);
						} else if (j == 6) {
							objSaldosMovimientosPP.intApoEmprBas = rst.getDouble(1);
						} else if (j == 7) {
							objSaldosMovimientosPP.intApoEmprAdi = rst.getDouble(1);
						} else if (j == 8) {
							objSaldosMovimientosPP.intApoEmplBas = rst.getDouble(1);
						} else if (j == 9) {
							objSaldosMovimientosPP.intApoEmplAdi = rst.getDouble(1);
						} else if (j == 10) {
							objSaldosMovimientosPP.intApoEmplCom = rst.getDouble(1);
						}
					}
				}
				montosPorPeriodo.addElement(objSaldosMovimientosPP);
			}
		}
		catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return montosPorPeriodo;
	}

	public Hashtable obtenTotalesDeMovimientosDetallePensiones(Vector idCuentas) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable totalesPorPeriodo = new Hashtable();
		double monto = 0;
		String tipoMov = null;
		String tipoFon = null;

		try {
// Para cada una de las cuentas
			for (int i = 0; i < idCuentas.size(); i++) {
				String idCuenta = (String) idCuentas.elementAt(i);
				Vector movimientosExistentes = new Vector();

// Obtiene los distintos movimientos
				rst = stmt.executeQuery("SELECT distinct(tipo) FROM movimientos WHERE idCuenta = '" + idCuenta + "' AND estadoDeRegistro = 1 ORDER BY tipo");
				while (rst.next()) {
					movimientosExistentes.addElement(Integer.valueOf(rst.getString(1)));
				}

// De cada uno de los movimientos obtiene los montos
				for (int j = 0; j < movimientosExistentes.size(); j++) {

					int tipoMovimiento = ( (Integer) movimientosExistentes.elementAt(j)).intValue();
					rst = stmt.executeQuery("SELECT SUM(monto) FROM movimientos WHERE idCuenta = '" + idCuenta +
						"' AND tipo = " + tipoMovimiento + " AND estadoDeRegistro = 1");
					monto = 0;
					if (rst.next()) {
						monto = rst.getDouble(1);
					}

					rst = stmt.executeQuery("SELECT tipoMovimiento FROM tipoMovimiento WHERE idTipoMovimiento = '" + tipoMovimiento + "' AND estadoDeRegistro = 1");
					if (rst.next()) {
						tipoMov = rst.getString(1);
					}

					if (totalesPorPeriodo.containsKey(tipoMov)) {
						double v1 = ( (Double) (totalesPorPeriodo.get(tipoMov))).doubleValue() + monto;
						totalesPorPeriodo.put(tipoMov, Double.valueOf("" + v1));
					} else {
						totalesPorPeriodo.put(tipoMov, new Double(monto));
					}

					rst = stmt.executeQuery("SELECT fondos.detalleFondo FROM relacionFondos,fondos WHERE relacionFondos.idMovimiento = '" + tipoMovimiento + "' AND relacionFondos.estadoDeRegistro = 1 and fondos.idFondo=relacionFondos.idFondo AND fondos.estadoDeRegistro = 1");
					if (rst.next()) {
						tipoFon = rst.getString(1);
					}
					if (totalesPorPeriodo.containsKey(tipoFon)) {
						double v1 = ( (Double) (totalesPorPeriodo.get(tipoFon))).doubleValue() + monto;
						totalesPorPeriodo.put(tipoFon, Double.valueOf("" + v1));
					} else {
						totalesPorPeriodo.put(tipoFon, new Double(monto));
					}
				}
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return totalesPorPeriodo;
	}

}
