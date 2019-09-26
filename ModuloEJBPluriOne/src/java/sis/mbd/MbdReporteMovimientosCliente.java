package sis.mbd;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.sql.*;
import java.util.*;
import sis.obj.*;
import sis.neg.*;
import javax.naming.NamingException;

public class MbdReporteMovimientosCliente extends Mbd {
	public MbdReporteMovimientosCliente() {
	}

	public Hashtable obtenTotalesPorFechasEnPeriodoEspecifico(long fechaInicio,
		long fechaFin, Vector idCuentas) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable totalesPorPeriodo = new Hashtable();
		SortedSet fechas = new TreeSet();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();
		Vector fechasRegistradas = new Vector();
		Vector rangosfechas = new Vector();
		Vector fechas1 = new Vector();
		Vector fechas2 = new Vector();
		double monto = 0;
		double aportacionEmpresaBasica = 0;
		double aportacionEmpresaAdicional = 0;
		double aportacionEmpleadoBasica = 0;
		double aportacionEmpleadoAdicional = 0;
		double aportacionEmpleadoComplementaria = 0;
		double intereseAportacionEmpresaBasica = 0;
		double intereseAportacionEmpresaAdicional = 0;
		double intereseAportacionEmpleadoBasica = 0;
		double intereseAportacionEmpleadoAdicional = 0;
		double intereseAportacionEmpleadoComplementaria = 0;

		Vector aportacionEmpresaBasicaV = new Vector();
		Vector aportacionEmpresaAdicionalV = new Vector();
		Vector aportacionEmpleadoBasicaV = new Vector();
		Vector aportacionEmpleadoAdicionalV = new Vector();
		Vector aportacionEmpleadoComplementariaV = new Vector();
		Vector intereseAportacionEmpresaBasicaV = new Vector();
		Vector intereseAportacionEmpresaAdicionalV = new Vector();
		Vector intereseAportacionEmpleadoBasicaV = new Vector();
		Vector intereseAportacionEmpleadoAdicionalV = new Vector();
		Vector intereseAportacionEmpleadoComplementariaV = new Vector();

		try {

			for (int i = 0; i < idCuentas.size(); i++) {
				String idCuenta = (String) idCuentas.elementAt(i);
				rst = stmt.executeQuery(
					"SELECT distinct(fecha) FROM movimientos WHERE idCuenta = " +
					idCuenta + " AND fecha >= " + fechaInicio + " AND fecha <= " +
					fechaFin + " AND estadoDeRegistro = 1 ORDER BY fecha");
				while (rst.next()) {
					fechas.add(rst.getString(1));

				}
			}

			for (int i = 0; i < fechasRegistradas.size(); i++) {
				fechasInicioDia.add("" +
									HerramientasFecha.obtenInicioDia(Long.
					parseLong((String) fechasRegistradas.elementAt(i))));
				fechasFinDia.add("" +
								 HerramientasFecha.obtenFinDia(Long.
					parseLong((String) fechasRegistradas.elementAt(i))));
			}

			Iterator itFecha2 = fechasInicioDia.iterator();
			while (itFecha2.hasNext()) {
				fechas1.addElement((String) itFecha2.next());
			}

			Iterator itFecha3 = fechasFinDia.iterator();
			while (itFecha3.hasNext()) {
				fechas2.addElement((String) itFecha3.next());
			}

			for (int i = 0; i < fechas1.size(); i++) {

				aportacionEmpresaBasica = 0;
				aportacionEmpresaAdicional = 0;
				aportacionEmpleadoBasica = 0;
				aportacionEmpleadoAdicional = 0;
				aportacionEmpleadoComplementaria = 0;
				intereseAportacionEmpresaBasica = 0;
				intereseAportacionEmpresaAdicional = 0;
				intereseAportacionEmpleadoBasica = 0;
				intereseAportacionEmpleadoAdicional = 0;
				intereseAportacionEmpleadoComplementaria = 0;

				for (int j = 0; j < idCuentas.size(); j++) {
					String idCuenta = (String) idCuentas.elementAt(j);
					for (int tipoMovimiento = 1; tipoMovimiento <= 10;
											  tipoMovimiento++) {

						rst = stmt.executeQuery(
							"SELECT sum(monto) FROM movimientos WHERE idCuenta = '" +
							idCuenta + "' AND fecha >= '" +
							(String) fechas1.elementAt(i) + "' AND fecha <= '" +
							(String) fechas2.elementAt(i) + "' AND tipo = " +
							tipoMovimiento + " AND estadoDeRegistro = 1");

						if (rst.next()) {

							monto = rst.getDouble(1);
						} else {
							monto = 0;
						}

						if (tipoMovimiento == 1) {
							aportacionEmpresaBasica += monto;

						} else if (tipoMovimiento == 2) {
							aportacionEmpresaAdicional += monto;

						} else if (tipoMovimiento == 3) {
							aportacionEmpleadoBasica += monto;

						} else if (tipoMovimiento == 4) {
							aportacionEmpleadoAdicional += monto;

						} else if (tipoMovimiento == 5) {
							aportacionEmpleadoComplementaria += monto;

						} else if (tipoMovimiento == 6) {
							intereseAportacionEmpresaBasica += monto;

						} else if (tipoMovimiento == 7) {
							intereseAportacionEmpresaAdicional += monto;

						} else if (tipoMovimiento == 8) {
							intereseAportacionEmpleadoBasica += monto;

						} else if (tipoMovimiento == 9) {
							intereseAportacionEmpleadoAdicional += monto;

						} else if (tipoMovimiento == 10) {
							intereseAportacionEmpleadoComplementaria += monto;

						}

					}
				}
				aportacionEmpresaBasicaV.addElement(Double.valueOf("" +
					aportacionEmpresaBasica));
				aportacionEmpresaAdicionalV.addElement(Double.valueOf("" +
					aportacionEmpresaAdicional));
				aportacionEmpleadoBasicaV.addElement(Double.valueOf("" +
					aportacionEmpleadoBasica));
				aportacionEmpleadoAdicionalV.addElement(Double.valueOf("" +
					aportacionEmpleadoAdicional));
				aportacionEmpleadoComplementariaV.addElement(Double.valueOf("" +
					aportacionEmpleadoComplementaria));
				intereseAportacionEmpresaBasicaV.addElement(Double.valueOf("" +
					intereseAportacionEmpresaBasica));
				intereseAportacionEmpresaAdicionalV.addElement(Double.valueOf(
					"" + intereseAportacionEmpresaAdicional));
				intereseAportacionEmpleadoBasicaV.addElement(Double.valueOf("" +
					intereseAportacionEmpleadoBasica));
				intereseAportacionEmpleadoAdicionalV.addElement(Double.valueOf(
					"" + intereseAportacionEmpleadoAdicional));
				intereseAportacionEmpleadoComplementariaV.addElement(Double.
					valueOf("" + intereseAportacionEmpleadoComplementaria));

			}
			totalesPorPeriodo.put("aportacionEmpresaBasica",
								  aportacionEmpresaBasicaV);
			totalesPorPeriodo.put("aportacionEmpresaAdicional",
								  aportacionEmpresaAdicionalV);
			totalesPorPeriodo.put("aportacionEmpleadoBasica",
								  aportacionEmpleadoBasicaV);
			totalesPorPeriodo.put("aportacionEmpleadoAdicional",
								  aportacionEmpleadoAdicionalV);
			totalesPorPeriodo.put("aportacionEmpleadoComplementaria",
								  aportacionEmpleadoComplementariaV);
			totalesPorPeriodo.put("intereseAportacionEmpresaBasica",
								  intereseAportacionEmpresaBasicaV);
			totalesPorPeriodo.put("intereseAportacionEmpresaAdicional",
								  intereseAportacionEmpresaAdicionalV);
			totalesPorPeriodo.put("intereseAportacionEmpleadoBasica",
								  intereseAportacionEmpleadoBasicaV);
			totalesPorPeriodo.put("intereseAportacionEmpleadoAdicional",
								  intereseAportacionEmpleadoAdicionalV);
			totalesPorPeriodo.put("intereseAportacionEmpleadoComplementaria",
								  intereseAportacionEmpleadoComplementariaV);
			totalesPorPeriodo.put("fechasPorPeriodo", fechas1);
		}

		catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return totalesPorPeriodo;

	}

	public Vector obtenMovimientosParticipante(Vector idCuentas, long fecha) throws SQLException, NamingException {
		getConexion();

		stmt = conn.createStatement();

		double monto = 0, saldo = 0;
		double montoTotal = 0, saldoTotal = 0;
		String signo = "";

		SortedSet fechas = new TreeSet();
		Vector fechasSeleccionadas = new Vector();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();
		Vector fechas1 = new Vector();
		Vector fechas2 = new Vector();
		Vector resultados = new Vector();

		try {

			for (int i = 0; i < idCuentas.size(); i++) {
				String idCuenta = (String) idCuentas.elementAt(i);
				rst = stmt.executeQuery(
					"SELECT distinct(fecha) FROM movimientos WHERE idCuenta = " +
					idCuenta + " AND fecha <=" + fecha + " AND estadoDeRegistro = 1 ORDER BY fecha");
				while (rst.next()) {
					fechas.add(rst.getString(1));

				}
			}
			Iterator itFecha = fechas.iterator();
			while (itFecha.hasNext()) {
				fechasSeleccionadas.addElement((String) itFecha.next());
			}
			//Rangos para las fechas seleccionas
			for (int i = 0; i < fechasSeleccionadas.size(); i++) {
				fechasInicioDia.add("" +
									HerramientasFecha.obtenInicioDia(Long.
					parseLong((String) fechasSeleccionadas.elementAt(i))));
				fechasFinDia.add("" +
								 HerramientasFecha.obtenFinDia(Long.
					parseLong((String) fechasSeleccionadas.elementAt(i))));
			}

			Iterator itFecha2 = fechasInicioDia.iterator();
			while (itFecha2.hasNext()) {
				fechas1.addElement((String) itFecha2.next());

			}

			Iterator itFecha3 = fechasFinDia.iterator();
			while (itFecha3.hasNext()) {
				fechas2.addElement((String) itFecha3.next());

			}
			for (int i = 0; i < fechas1.size(); i++) {

				for (int k = 1; k <= 10; k++) {
montoTotal = 0;
saldoTotal = 0;
					cuentas:for (int j = 0; j < idCuentas.size(); j++) {
						String idCuenta = (String) idCuentas.elementAt(j);
rst = stmt.executeQuery(
							"SELECT sum(monto) FROM movimientos WHERE idCuenta = '" +
							idCuenta + "' AND fecha >= '" +
							(String) fechas1.elementAt(i) + "' AND fecha <= '" +
							(String) fechas2.elementAt(i) + "' AND tipo = " + k +
							" AND estadoDeRegistro = 1");
						if (rst.next()) {
							monto = rst.getDouble(1);
						}
						if (monto <= 0) {
							continue cuentas;
						} else {
							rst = stmt.executeQuery(
								"SELECT max(saldo) FROM movimientos WHERE idCuenta = '" +
								idCuenta + "' AND fecha <= '" +
								(String) fechas2.elementAt(i) + "' AND tipo = " +
								k + " AND estadoDeRegistro = 1");
							if (rst.next()) {
								saldo = rst.getDouble(1);
							}
							if (saldo <= 0) {
								saldo = 0;
							}

						}
						montoTotal += monto;
						saldoTotal += saldo;
					}


					ObjMovimiento objMovimiento = new ObjMovimiento();
					objMovimiento.setFecha(Long.parseLong((String) fechas1.elementAt(i)));
					objMovimiento.setTipo(k);
					objMovimiento.setSigno(signo);
					objMovimiento.setMonto(montoTotal);
					objMovimiento.setSaldo(saldoTotal);
					resultados.addElement(objMovimiento);

				}
			}

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultados;
	}


    public Vector obtenMovimientosParticipante(int idGrupo, long fechaIncio,long fechaFin, String plan) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

	double monto = 0, saldo = 0;
        long fechaAplicacion = 0;

	SortedSet fechas = new TreeSet();
	Vector fechasSeleccionadas = new Vector();
	SortedSet fechasInicioDia = new TreeSet();
	SortedSet fechasFinDia = new TreeSet();
	Vector fechas1 = new Vector();
	Vector fechas2 = new Vector();
	Vector resultados = new Vector();
	Vector tipoMovimiento = new Vector();
        Hashtable  clasificacionTipoMovimiento=new Hashtable();
	
        try{
            if(!(plan.equals("2"))){
                clasificacionTipoMovimiento.put("1001","+");//Aportacion Empresa
		clasificacionTipoMovimiento.put("1002","+");//Aportacion Empleado
		clasificacionTipoMovimiento.put("1003","+");//Aportacion Voluntaria
                clasificacionTipoMovimiento.put("1004","+");//Interes Aportacion Empresa - NO ESTABA
		clasificacionTipoMovimiento.put("1005","+");//Interes Aportacion Empleado
		clasificacionTipoMovimiento.put("1006","+");//Interes Aportacion Voluntaria
		clasificacionTipoMovimiento.put("1007","-");//Prestamo
		clasificacionTipoMovimiento.put("1008","-");//Interes de prestamo
		clasificacionTipoMovimiento.put("1009","-");//Comision prestamo
		clasificacionTipoMovimiento.put("1011","+");//Movimientos en transito
		clasificacionTipoMovimiento.put("1012","+");//Intereses movimientos en transito
		clasificacionTipoMovimiento.put("1014","-");//Liquidacion
		clasificacionTipoMovimiento.put("1016","-");//Retiro Empresa
		clasificacionTipoMovimiento.put("1017","-");//Retiro Empleado
		clasificacionTipoMovimiento.put("1018","+");//Pago capital
		clasificacionTipoMovimiento.put("1019","+");//Pago interes
		clasificacionTipoMovimiento.put("1020","+");//Pago excedido
		clasificacionTipoMovimiento.put("1021","+");//Interes de pago excedido
		clasificacionTipoMovimiento.put("1022","+");//Intereses recibidos por prestamo
		clasificacionTipoMovimiento.put("1023","-");//Retiro Empleado Voluntaria
		clasificacionTipoMovimiento.put("1024","-");//Retiro pago excedido
		clasificacionTipoMovimiento.put("1030","-");//Comision deposito extraordinario
		clasificacionTipoMovimiento.put("1031","-");//Comision por seguro
		clasificacionTipoMovimiento.put("1032","-");//Comision por administracion
		clasificacionTipoMovimiento.put("1033","-");//Comision por liquidacion
		clasificacionTipoMovimiento.put("1034","-");//Comision por retiro
		clasificacionTipoMovimiento.put("1029","-");//Retiro aportacion extraordinaria
		clasificacionTipoMovimiento.put("1025","+");//Premio al ahorro
		clasificacionTipoMovimiento.put("1026","+");//Aportacion extraordinaria
		clasificacionTipoMovimiento.put("1027","+");//Interes aportacion extraordinaria
		clasificacionTipoMovimiento.put("1028","+");//Interes recibido por diferencia en liquidacion
                clasificacionTipoMovimiento.put("1035","-");//Retiro interes empresa
                clasificacionTipoMovimiento.put("1036","-");//Retiro interes empleado
                clasificacionTipoMovimiento.put("1037","-");//Retiro de interes empleado voluntaria
                clasificacionTipoMovimiento.put("1038","-");//Retiro de interes pago excedido
                clasificacionTipoMovimiento.put("1039","-");//Retiro de interes recibido por prestamo
                clasificacionTipoMovimiento.put("1040","-");//Retiro de interes recibido por liquidacion
                clasificacionTipoMovimiento.put("1041","-");//Retiro premio al ahorro
                clasificacionTipoMovimiento.put("1043","-");//Comision 2 - NO ESTABA
                clasificacionTipoMovimiento.put("1044","-");//Comision 3 - NO ESTABA
                clasificacionTipoMovimiento.put("1045","-");//Comision 4 - NO ESTABA
                clasificacionTipoMovimiento.put("1046","-");//Comision 5 - NO ESTABA
            }else{
                clasificacionTipoMovimiento.put("1","+");//Aportación de la Empresa Básica
                clasificacionTipoMovimiento.put("2","+");//Aportación de la Empresa Adicional
                clasificacionTipoMovimiento.put("3","+");//Aportación del Empleado Básica
                clasificacionTipoMovimiento.put("4","+");//Aportación del Empleado Adicional
                clasificacionTipoMovimiento.put("5","+");//Aportación del Empleado Complementaria
                clasificacionTipoMovimiento.put("6","+");//Interés de la Aportación de la Empresa Básica
                clasificacionTipoMovimiento.put("7","+");//Interés de la Aportación de la Empresa Adicional
                clasificacionTipoMovimiento.put("8","+");//Interés de la Aportación del Empleado Básica
                clasificacionTipoMovimiento.put("9","+");//Interés de la Aportación del Empleado Adicional
                clasificacionTipoMovimiento.put("10","+");//Interés de la Aportación del Empleado Complementaria
                clasificacionTipoMovimiento.put("13","+");//Aportación del Empleado Complementaria Excedida
                clasificacionTipoMovimiento.put("15","+");//Interés de la Aportación del Empleado Complementaria Excedida
                clasificacionTipoMovimiento.put("17","+");//Movimientos en Tránsito
                clasificacionTipoMovimiento.put("18","+");//Intereses de Movimientos en Tránsito
                clasificacionTipoMovimiento.put("19","-");//Liquidación Empleado
                clasificacionTipoMovimiento.put("20","-");//Liquidación Empresa Básica
                clasificacionTipoMovimiento.put("21","-");//Liquidación Empresa Adicional
                clasificacionTipoMovimiento.put("22","-");//Liquidación Intereses Empresa Básica
                clasificacionTipoMovimiento.put("23","-");//Liquidación Intereses Empresa Adicional
                clasificacionTipoMovimiento.put("24","-");//Comisión por Liquidación
                clasificacionTipoMovimiento.put("25","-");//Comisión por Administración
            }
	
            String signo = "";

            rst = stmt.executeQuery("SELECT DISTINCT(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE" +
                                    " participantes.idGrupo ='" + idGrupo + "'" +
                                    " AND participantes.estadoDeRegistro = 1" +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.estadoDeRegistro = 1" +
                                    " AND cuentas.plan= '" + plan + "'" +
                                    " AND cuentas.idCuenta = movimientos.idCuenta" +
                                    " AND movimientos.estadoDeRegistro = 1" +
                                    " AND movimientos.fecha between " + HerramientasFecha.obtenInicioDia(fechaIncio) +" AND "+HerramientasFecha.obtenFinDia(fechaFin)+" ORDER BY movimientos.fecha");
            
            while(rst.next()){
                fechas.add(rst.getString(1));
            }

            rst = stmt.executeQuery("SELECT distinct(tipo) FROM participantes,cuentas,movimientos WHERE" +
                                    " participantes.idGrupo ='" + idGrupo + "'" +
                                    " AND participantes.estadoDeRegistro = 1" +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.estadoDeRegistro = 1" +
                                    " AND cuentas.plan= '" + plan + "'" +
                                    " AND movimientos.estadoDeRegistro = 1" +
                                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                                    " AND movimientos.fecha between " + HerramientasFecha.obtenInicioDia(fechaIncio) +" AND "+HerramientasFecha.obtenFinDia(fechaFin)  +
                                    " ORDER BY movimientos.tipo");
            
            while(rst.next()){
                tipoMovimiento.add(rst.getString(1));
            }

            Iterator itFecha = fechas.iterator();
            while (itFecha.hasNext()){
                fechasSeleccionadas.addElement((String) itFecha.next());
            }
	
            //Rangos para las fechas seleccionas
            for(int i=0; i<fechasSeleccionadas.size(); i++){
                fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong((String) fechasSeleccionadas.elementAt(i))));
                fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong((String) fechasSeleccionadas.elementAt(i))));
            }

            Iterator itFecha2 = fechasInicioDia.iterator();
            while(itFecha2.hasNext()){
                fechas1.addElement((String) itFecha2.next());
            }

            Iterator itFecha3 = fechasFinDia.iterator();
            while(itFecha3.hasNext()){
                fechas2.addElement((String) itFecha3.next());
            }
	
            saldo = 0;
            
            for(int i=0; i<fechas1.size(); i++){
                for(int k=0; k<tipoMovimiento.size(); k++) {
                    monto = 0;
                    fechaAplicacion = 0;

                    rst = stmt.executeQuery("SELECT sum(monto), fechaAplicacion FROM movimientos,cuentas,participantes" +
                                            " WHERE cuentas.idCuenta = movimientos.idCuenta" +
                                            " AND movimientos.estadoDeRegistro = 1" +
                                            " AND participantes.idGrupo ='" + idGrupo + "'" +
                                            " AND participantes.estadoDeRegistro = 1" +
                                            " AND cuentas.idParticipante = participantes.idParticipante" +
                                            " AND cuentas.estadoDeRegistro = 1" +
                                            " AND cuentas.plan= " + plan +
                                            " AND fecha>='" + (String) fechas1.elementAt(i) +
                                            "' AND fecha <= '" + (String) fechas2.elementAt(i) +
                                            "' AND tipo = '" + (String)tipoMovimiento.elementAt(k) +"' GROUP BY fechaAplicacion");
                   
                    while(rst.next()){
                        monto = rst.getDouble(1);
                        fechaAplicacion = rst.getLong(2);
                        
                        signo=(String)clasificacionTipoMovimiento.get(String.valueOf((String)tipoMovimiento.elementAt(k)));
                        if(signo == null)signo = "+";
                        if(signo.equals("+")){
                            saldo+=monto;
                        }else{
                            signo.equals("-");
                            saldo-=monto;
                        }
			
                        ObjMovimiento objMovimiento = new ObjMovimiento();
                        objMovimiento.setFecha(Long.parseLong((String) fechas2.elementAt(i)));
                        objMovimiento.setTipo((Integer.valueOf((String)tipoMovimiento.elementAt(k))).intValue());
                        objMovimiento.setMonto(monto);
                        objMovimiento.setSigno(signo);
                        objMovimiento.setSaldo(saldo);
                        objMovimiento.setFechaAplicacion(fechaAplicacion);
                        resultados.addElement(objMovimiento);
                    }
		}
            }
	}catch(SQLException e){
            System.out.println("Error Consulta : " + consultaSQL);
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultados;
    }

	public Vector obtenMovimientosParticipanteSeg(int idGrupo, long fechaIncio,long fechaFin, String plan,String patronClasificacion) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		double monto = 0, saldo = 0;
                long fechaAplicacion = 0;

		SortedSet fechas = new TreeSet();
		Vector fechasSeleccionadas = new Vector();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();
		Vector fechas1 = new Vector();
		Vector fechas2 = new Vector();
		Vector resultados = new Vector();
		Vector tipoMovimiento = new Vector();
        Hashtable  clasificacionTipoMovimiento=new Hashtable();
		try {
        if(!(plan.equals("2"))){
                clasificacionTipoMovimiento.put("1001","+");//Aportacion Empresa
		clasificacionTipoMovimiento.put("1002","+");//Aportacion Empleado
		clasificacionTipoMovimiento.put("1003","+");//Aportacion Voluntaria
                clasificacionTipoMovimiento.put("1004","+");//Interes Aportacion Empresa - NO ESTABA
		clasificacionTipoMovimiento.put("1005","+");//Interes Aportacion Empleado
		clasificacionTipoMovimiento.put("1006","+");//Interes Aportacion Voluntaria
		clasificacionTipoMovimiento.put("1007","-");//Prestamo
		clasificacionTipoMovimiento.put("1008","-");//Interes de prestamo
		clasificacionTipoMovimiento.put("1009","-");//Comision prestamo
		clasificacionTipoMovimiento.put("1011","+");//Movimientos en transito
		clasificacionTipoMovimiento.put("1012","+");//Intereses movimientos en transito
		clasificacionTipoMovimiento.put("1014","-");//Liquidacion
		clasificacionTipoMovimiento.put("1016","-");//Retiro Empresa
		clasificacionTipoMovimiento.put("1017","-");//Retiro Empleado
		clasificacionTipoMovimiento.put("1018","+");//Pago capital
		clasificacionTipoMovimiento.put("1019","+");//Pago interes
		clasificacionTipoMovimiento.put("1020","+");//Pago excedido
		clasificacionTipoMovimiento.put("1021","+");//Interes de pago excedido
		clasificacionTipoMovimiento.put("1022","+");//Intereses recibidos por prestamo
		clasificacionTipoMovimiento.put("1023","-");//Retiro Empleado Voluntaria
		clasificacionTipoMovimiento.put("1024","-");//Retiro pago excedido
		clasificacionTipoMovimiento.put("1030","-");//Comision deposito extraordinario
		clasificacionTipoMovimiento.put("1031","-");//Comision por seguro
		clasificacionTipoMovimiento.put("1032","-");//Comision por administracion
		clasificacionTipoMovimiento.put("1033","-");//Comision por liquidacion
		clasificacionTipoMovimiento.put("1034","-");//Comision por retiro
		clasificacionTipoMovimiento.put("1029","-");//Retiro aportacion extraordinaria
		clasificacionTipoMovimiento.put("1025","+");//Premio al ahorro
		clasificacionTipoMovimiento.put("1026","+");//Aportacion extraordinaria
		clasificacionTipoMovimiento.put("1027","+");//Interes aportacion extraordinaria
		clasificacionTipoMovimiento.put("1028","+");//Interes recibido por diferencia en liquidacion
                clasificacionTipoMovimiento.put("1035","-");//Retiro interes empresa
                clasificacionTipoMovimiento.put("1036","-");//Retiro interes empleado
                clasificacionTipoMovimiento.put("1037","-");//Retiro de interes empleado voluntaria
                clasificacionTipoMovimiento.put("1038","-");//Retiro de interes pago excedido
                clasificacionTipoMovimiento.put("1039","-");//Retiro de interes recibido por prestamo
                clasificacionTipoMovimiento.put("1040","-");//Retiro de interes recibido por liquidacion
                clasificacionTipoMovimiento.put("1041","-");//Retiro premio al ahorro
                clasificacionTipoMovimiento.put("1043","-");//Comision 2 - NO ESTABA
                clasificacionTipoMovimiento.put("1044","-");//Comision 3 - NO ESTABA
                clasificacionTipoMovimiento.put("1045","-");//Comision 4 - NO ESTABA
                clasificacionTipoMovimiento.put("1046","-");//Comision 5 - NO ESTABA
        }else{
                clasificacionTipoMovimiento.put("1","+");//Aportación de la Empresa Básica
                clasificacionTipoMovimiento.put("2","+");//Aportación de la Empresa Adicional
                clasificacionTipoMovimiento.put("3","+");//Aportación del Empleado Básica
                clasificacionTipoMovimiento.put("4","+");//Aportación del Empleado Adicional
                clasificacionTipoMovimiento.put("5","+");//Aportación del Empleado Complementaria
                clasificacionTipoMovimiento.put("6","+");//Interés de la Aportación de la Empresa Básica
                clasificacionTipoMovimiento.put("7","+");//Interés de la Aportación de la Empresa Adicional
                clasificacionTipoMovimiento.put("8","+");//Interés de la Aportación del Empleado Básica
                clasificacionTipoMovimiento.put("9","+");//Interés de la Aportación del Empleado Adicional
                clasificacionTipoMovimiento.put("10","+");//Interés de la Aportación del Empleado Complementaria
                clasificacionTipoMovimiento.put("13","+");//Aportación del Empleado Complementaria Excedida
                clasificacionTipoMovimiento.put("15","+");//Interés de la Aportación del Empleado Complementaria Excedida
                clasificacionTipoMovimiento.put("17","+");//Movimientos en Tránsito
                clasificacionTipoMovimiento.put("18","+");//Intereses de Movimientos en Tránsito
                clasificacionTipoMovimiento.put("19","-");//Liquidación Empleado
                clasificacionTipoMovimiento.put("20","-");//Liquidación Empresa Básica
                clasificacionTipoMovimiento.put("21","-");//Liquidación Empresa Adicional
                clasificacionTipoMovimiento.put("22","-");//Liquidación Intereses Empresa Básica
                clasificacionTipoMovimiento.put("23","-");//Liquidación Intereses Empresa Adicional
                clasificacionTipoMovimiento.put("24","-");//Comisión por Liquidación
                clasificacionTipoMovimiento.put("25","-");//Comisión por Administración
        }
			String signo = "";

			rst = stmt.executeQuery("SELECT DISTINCT(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE" +
							  " participantes.idGrupo ='" + idGrupo + "'" +
                                                          " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
							  " AND participantes.estadoDeRegistro = 1" +
							  " AND participantes.idParticipante = cuentas.idParticipante" +
							  " AND cuentas.estadoDeRegistro = 1" +
							  " AND cuentas.plan= '" + plan + "'" +
							  " AND cuentas.idCuenta = movimientos.idCuenta" +
							  " AND movimientos.estadoDeRegistro = 1" +
							  " AND movimientos.fecha between " + HerramientasFecha.obtenInicioDia(fechaIncio) +" AND "+HerramientasFecha.obtenFinDia(fechaFin)+" ORDER BY movimientos.fecha");
			while (rst.next()) {
				fechas.add(rst.getString(1));
			}

			rst = stmt.executeQuery("SELECT distinct(tipo) FROM participantes,cuentas,movimientos WHERE" +
							  " participantes.idGrupo ='" + idGrupo + "'" +
                                                          " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
							  " AND participantes.estadoDeRegistro = 1" +
							  " AND participantes.idParticipante = cuentas.idParticipante" +
							  " AND cuentas.estadoDeRegistro = 1" +
							  " AND cuentas.plan= '" + plan + "'" +
							  " AND movimientos.estadoDeRegistro = 1" +
							  " AND cuentas.idCuenta = movimientos.idCuenta " +
							  " AND movimientos.fecha between " + HerramientasFecha.obtenInicioDia(fechaIncio) +" AND "+HerramientasFecha.obtenFinDia(fechaFin)  +
							  " ORDER BY movimientos.tipo");
			while (rst.next()) {
				tipoMovimiento.add(rst.getString(1));
			}

			Iterator itFecha = fechas.iterator();
			while (itFecha.hasNext()) {
				fechasSeleccionadas.addElement((String) itFecha.next());
			}
			//Rangos para las fechas seleccionas
			for (int i = 0; i < fechasSeleccionadas.size(); i++) {
				fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong((String) fechasSeleccionadas.elementAt(i))));
				fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong((String) fechasSeleccionadas.elementAt(i))));
			}

			Iterator itFecha2 = fechasInicioDia.iterator();
			while (itFecha2.hasNext()) {
				fechas1.addElement((String) itFecha2.next());
			}

			Iterator itFecha3 = fechasFinDia.iterator();
			while (itFecha3.hasNext()) {
				fechas2.addElement((String) itFecha3.next());

			}
			saldo = 0;
			for (int i = 0; i < fechas1.size(); i++) {
				for (int k = 0; k < tipoMovimiento.size(); k++) {
					monto = 0;
                                        fechaAplicacion = 0;

					rst = stmt.executeQuery("SELECT sum(monto), fechaAplicacion FROM movimientos,cuentas,participantes" +
											" WHERE cuentas.idCuenta = movimientos.idCuenta" +
											" AND movimientos.estadoDeRegistro = 1" +
											" AND participantes.idGrupo ='" + idGrupo + "'" +
                                                                                        " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
											" AND participantes.estadoDeRegistro = 1" +
											" AND cuentas.idParticipante = participantes.idParticipante" +
											" AND cuentas.estadoDeRegistro = 1" +
											" AND cuentas.plan= " + plan +
											" AND fecha>='" + (String) fechas1.elementAt(i) +
											"' AND fecha <= '" + (String) fechas2.elementAt(i) +
											"' AND tipo = '" + (String)tipoMovimiento.elementAt(k) +"' GROUP BY fechaAplicacion");
					while (rst.next()) {
						monto = rst.getDouble(1);
                                                fechaAplicacion = rst.getLong(2);
                                                
                                                signo=(String)clasificacionTipoMovimiento.get(String.valueOf((String)tipoMovimiento.elementAt(k)));
						if(signo == null)signo = "+";
						if(signo.equals("+")){
							saldo+=monto;}else{
								signo.equals("-");
								saldo-=monto;
						}
						ObjMovimiento objMovimiento = new ObjMovimiento();
						objMovimiento.setFecha(Long.parseLong((String) fechas2.elementAt(i)));
						objMovimiento.setTipo((Integer.valueOf((String)tipoMovimiento.elementAt(k))).intValue());
						objMovimiento.setMonto(monto);
						objMovimiento.setSigno(signo);
						objMovimiento.setSaldo(saldo);
                                                objMovimiento.setFechaAplicacion(fechaAplicacion);
						resultados.addElement(objMovimiento);
					}
				}
			}
		} catch (SQLException e) {
				System.out.println("Error Consulta : " + consultaSQL);
				throw e;
			} finally {
				returnConexion(conn,ps,rst,stmt);
			}
			return resultados;
		}

		public Vector obtenMovimientosParticipante(int idGrupo, long fecha, String plan) throws SQLException,
				NamingException {
				getConexion();

				 stmt = conn.createStatement();

				double monto = 0, saldo = 0;

				SortedSet fechas = new TreeSet();
				Vector fechasSeleccionadas = new Vector();
				SortedSet fechasInicioDia = new TreeSet();
				SortedSet fechasFinDia = new TreeSet();
				Vector fechas1 = new Vector();
				Vector fechas2 = new Vector();
				Vector resultados = new Vector();
				Vector tipoMovimiento = new Vector();

				try {

					rst = stmt.executeQuery("SELECT DISTINCT(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE" +
									  " participantes.idGrupo ='" + idGrupo + "'" +
									  " AND participantes.estadoDeRegistro = 1" +
									  " AND participantes.idParticipante = cuentas.idParticipante" +
									  " AND cuentas.estadoDeRegistro = 1" +
									  " AND cuentas.plan= '" + plan + "'" +
									  " AND cuentas.idCuenta = movimientos.idCuenta" +
									  " AND movimientos.estadoDeRegistro = 1" +
									  " AND movimientos.fecha <= " + fecha + " ORDER BY movimientos.fecha");
					while (rst.next()) {
						fechas.add(rst.getString(1));
					}

					rst = stmt.executeQuery("SELECT distinct(tipo) FROM participantes,cuentas,movimientos WHERE" +
									  " participantes.idGrupo ='" + idGrupo + "'" +
									  " AND participantes.estadoDeRegistro = 1" +
									  " AND participantes.idParticipante = cuentas.idParticipante" +
									  " AND cuentas.estadoDeRegistro = 1" +
									  " AND cuentas.plan= '" + plan + "'" +
									  " AND movimientos.estadoDeRegistro = 1" +
									  " AND cuentas.idCuenta = movimientos.idCuenta ORDER BY movimientos.tipo");
					while (rst.next()) {
						tipoMovimiento.add(rst.getString(1));
					}

					Iterator itFecha = fechas.iterator();
					while (itFecha.hasNext()) {
						fechasSeleccionadas.addElement((String) itFecha.next());
					}
					//Rangos para las fechas seleccionas
					for (int i = 0; i < fechasSeleccionadas.size(); i++) {
						fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong((String) fechasSeleccionadas.elementAt(i))));
						fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong((String) fechasSeleccionadas.elementAt(i))));
					}

					Iterator itFecha2 = fechasInicioDia.iterator();
					while (itFecha2.hasNext()) {
						fechas1.addElement((String) itFecha2.next());
					}

					Iterator itFecha3 = fechasFinDia.iterator();
					while (itFecha3.hasNext()) {
						fechas2.addElement((String) itFecha3.next());

					}
					for (int i = 0; i < fechas1.size(); i++) {
						for (int k = 0; k < tipoMovimiento.size(); k++) {
							monto = 0;
							saldo = 0;
							rst = stmt.executeQuery("SELECT sum(monto) FROM movimientos,cuentas,participantes" +
													" WHERE cuentas.idCuenta = movimientos.idCuenta" +
													" AND movimientos.estadoDeRegistro = 1" +
													" AND participantes.idGrupo ='" + idGrupo + "'" +
													" AND participantes.estadoDeRegistro = 1" +
													" AND cuentas.idParticipante = participantes.idParticipante" +
													" AND cuentas.estadoDeRegistro = 1" +
													" AND cuentas.plan= " + plan +
													" AND fecha>='" + (String) fechas1.elementAt(i) +
													"' AND fecha <= '" + (String) fechas2.elementAt(i) +
													"' AND tipo = '" + (String)tipoMovimiento.elementAt(k) +"'" );
							if (rst.next()) {
								monto = rst.getDouble(1);
							}
							if (monto > 0) {
								rst = stmt.executeQuery("SELECT sum(monto) FROM movimientos,cuentas,participantes" +
														" WHERE cuentas.idCuenta = movimientos.idCuenta" +
														" AND movimientos.estadoDeRegistro = 1" +
														" AND participantes.idGrupo ='" + idGrupo + "'" +
														" AND participantes.estadoDeRegistro = 1" +
														" AND cuentas.idParticipante = participantes.idParticipante" +
														" AND cuentas.estadoDeRegistro = 1" +
														" AND cuentas.plan= " + plan +
														" AND fecha <= '" + (String) fechas2.elementAt(i) +
														"' AND tipo = '" + (String)tipoMovimiento.elementAt(k) +"'");
								if (rst.next()) {
									saldo = rst.getDouble(1);
								}
								ObjMovimiento objMovimiento = new ObjMovimiento();
								objMovimiento.setFecha(Long.parseLong((String) fechas2.elementAt(i)));
								objMovimiento.setTipo((Integer.valueOf((String)tipoMovimiento.elementAt(k))).intValue());
								objMovimiento.setMonto(monto);
								objMovimiento.setSaldo(saldo);
								resultados.addElement(objMovimiento);
							}
						}
					}
				} catch (SQLException e) {
						System.out.println("Error Consulta : " + consultaSQL);
						throw e;
					} finally {
						returnConexion(conn,ps,rst,stmt);
					}
					return resultados;
		}
                
    //Datos para el reporte de Información de Movimientos Estadísticos
    public Vector obtieneMovimientosEstadisticos(int anioVigencia) throws SQLException, NamingException
    {
        Vector dias = HerramientasFecha.getInicioFinDeCadaMesDelAnio(anioVigencia);
        long[] inicio = (long[]) dias.elementAt(0); //Días primero de cada mes
        long[] fin = (long[]) dias.elementAt(1);    //Últimos días de cada mes
        getConexion();
        stmt = conn.createStatement();
        Vector resultados = new Vector();
        try
        {
            ocs = conn.prepareCall("{ ? = call PO_UTILERIAS_GRUPO.obtieneMovimientosEstadisticos(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?) }");
            ocs.registerOutParameter(1, Types.VARCHAR);
            for(int i=0; i<12; i++) {
                ocs.setLong((i+1)*2, inicio[i]);
                ocs.setLong(((i+1)*2)+1, fin[i]);
            }
            ocs.execute();
            String cad = ocs.getString(1);
            resultados = getArchivo(cad);
        }
        catch (Exception e2)
        {
            e2.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultados;
    }
    
    private Vector getArchivo(String nombre)
    {
        Vector datosArchivo = new Vector();
        java.sql.Clob miClob = null;
        InputStreamReader isr = null;
        BufferedReader reader = null;
        try
        {
            getConexion();
            stmt = conn.createStatement();
            consultaSQL = "SELECT archivosTemporales.archivo FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
            rst = stmt.executeQuery(consultaSQL);
            while (rst.next())
            {
                try
                {
                    miClob = rst.getClob(1);
                }
                catch (Exception e)
                {
                    System.out.println("El error es en el clob: " + e.getMessage());
                }
                java.io.InputStream in = miClob.getAsciiStream();
                isr = new InputStreamReader(in);
                reader = new BufferedReader(isr);
            }

            consultaSQL = "DELETE FROM archivosTemporales WHERE archivosTemporales.nombre = '" + nombre + "'";
            stmt.execute(consultaSQL);

            if (reader != null)
            {
                String linea = null;
                while ((linea = reader.readLine()) != null)
                {
                    ObjReporteEstadistico objReporteEstadistico = new ObjReporteEstadistico();
                    int[] cantidadesPorMes = new int[12];
                    StringTokenizer lineaPartida = new StringTokenizer(linea, ";");

                    objReporteEstadistico.setConcepto(lineaPartida.nextToken());
                    for(int i=0; i<12; i++) {
                        cantidadesPorMes[i] = Integer.parseInt(lineaPartida.nextToken());
                    }
                    objReporteEstadistico.setCantidadesPorMes(cantidadesPorMes);
                    objReporteEstadistico.setTotal(Integer.parseInt(lineaPartida.nextToken()));
                    objReporteEstadistico.setPlan(Integer.parseInt(lineaPartida.nextToken()));
                    objReporteEstadistico.setIdsGrupos(lineaPartida.nextToken());

                    datosArchivo.addElement(objReporteEstadistico);
                }
                reader.close(); // Cierra archivo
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
        return datosArchivo;
    }

    /*Reporte Estadístico Sin PL-SQL------------------------------------------*/

    //Datos para el reporte de Información de Movimientos Estadísticos
    public Vector obtieneMovimientosEstadisticos2(int anioVigencia,String plan) throws SQLException, NamingException
    {
        Vector dias = HerramientasFecha.getInicioFinDeCadaMesDelAnio(anioVigencia);
        long[] inicio = (long[]) dias.elementAt(0); //Días primero de cada mes
        long[] fin = (long[]) dias.elementAt(1);    //Últimos días de cada mes
        getConexion();
        
        stmt = conn.createStatement();
        ResultSet rst2 =  null;
        
        Vector resultados = new Vector();
        
        String concepto = "", movimiento = "";
        
        double mes_01 = 0;
        double mes_02 = 0;
        double mes_03 = 0;
        double mes_04 = 0;
        double mes_05 = 0;
        double mes_06 = 0;
        double mes_07 = 0;
        double mes_08 = 0;
        double mes_09 = 0;
        double mes_10 = 0;
        double mes_11 = 0;
        double mes_12 = 0;
        double total = 0;
        
        
        int suma1007 = 0;
        int suma1014 = 0;
        int suma1016 = 0;
        int suma1017 = 0;
        int suma1023 = 0;
        int suma1024 = 0;
        int suma1029 = 0;
        
        int tipo = 0;
        int idGrupo = 0;
        
        ps = conn.prepareStatement("SELECT /*+ INDEX(movimientos ind01_movimientos)*/ count(m.idCuenta),tipo " +
                                    "        FROM participantes p, cuentas c, movimientos m WHERE " +
                                    "        p.estadoderegistro = 1 AND " +
                                    "        p.idgrupo = ? AND " +
                                    "        p.idparticipante = c.idparticipante AND " +
                                    "        c.estadoderegistro = 1 AND " +
                                    "        c.idcuenta = m.idCuenta AND " +
                                    "        c.plan = ? AND " +
                                    "        m.estadoderegistro = 1 AND m.tipo IN(1007,1014,1016,1017,1023,1024,1029) AND m.monto>0 AND m.fecha >= ? AND m.fecha <= ?");
        
        try{
                rst = stmt.executeQuery("SELECT distinct(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
                                    "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) FROM grupos,parametroscomerciales,permisosGrupos WHERE " +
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
                                    "                        AND usuarios.estadoderegistro = 1 ORDER BY usuarios.nombre");
            
            while(rst.next()){
                
                idGrupo = rst.getInt(1);
            
                for(int i=0; i<inicio.length; i++){
                
                    suma1007 = 0;
                    suma1014 = 0;
                    suma1016 = 0;
                    suma1017 = 0;
                    suma1023 = 0;
                    suma1024 = 0;
                    suma1029 = 0;
                    
                    ps.setInt(1, idGrupo);
                    ps.setString(2, plan);
                    ps.setLong(3, inicio[i]);
                    ps.setLong(4, fin[i]);
                
                    rst2 = ps.executeQuery();
                    
                    while(rst2.next()){
                        tipo = rst2.getInt(2);
                    
                        if(tipo ==  1007){
                            suma1007 = rst2.getInt(1);
                        }else if(tipo ==  1014){
                            suma1014 = rst2.getInt(1);
                        }else if(tipo ==  1016){
                            suma1016 = rst2.getInt(1);
                        }else if(tipo ==  1017){
                            suma1017 = rst2.getInt(1);
                        }else if(tipo ==  1023){
                            suma1023 = rst2.getInt(1);
                        }else if(tipo ==  1024){
                            suma1024 = rst2.getInt(1);
                        }else if(tipo ==  1029){
                            suma1029 = rst2.getInt(1);
                        }   
                    }
                    
                    if(i==0){
                        mes_01  += suma1007;
                        mes_01  += suma1014;
                        mes_01  += suma1016;
                        mes_01  += suma1017;
                        mes_01  += suma1023;
                        mes_01  += suma1024;
                        mes_01  += suma1029;
                    }else if(i==1){
                        mes_02  += suma1007;
                        mes_02  += suma1014;
                        mes_02  += suma1016;
                        mes_02  += suma1017;
                        mes_02  += suma1023;
                        mes_02  += suma1024;
                        mes_02  += suma1029;
                    }else if(i==2){
                        mes_03  += suma1007;
                        mes_03  += suma1014;
                        mes_03  += suma1016;
                        mes_03  += suma1017;
                        mes_03  += suma1023;
                        mes_03  += suma1024;
                        mes_03  += suma1029;
                    }else if(i==3){
                        mes_04  += suma1007;
                        mes_04  += suma1014;
                        mes_04  += suma1016;
                        mes_04  += suma1017;
                        mes_04  += suma1023;
                        mes_04  += suma1024;
                        mes_04  += suma1029;
                    }else if(i==4){
                        mes_05  += suma1007;
                        mes_05  += suma1014;
                        mes_05  += suma1016;
                        mes_05  += suma1017;
                        mes_05  += suma1023;
                        mes_05  += suma1024;
                        mes_05  += suma1029;
                    }else if(i==5){
                        mes_06  += suma1007;
                        mes_06  += suma1014;
                        mes_06  += suma1016;
                        mes_06  += suma1017;
                        mes_06  += suma1023;
                        mes_06  += suma1024;
                        mes_06  += suma1029;
                    }else if(i==6){
                        mes_07  += suma1007;
                        mes_07  += suma1014;
                        mes_07  += suma1016;
                        mes_07  += suma1017;
                        mes_07  += suma1023;
                        mes_07  += suma1024;
                        mes_07  += suma1029;
                    }else if(i==7){
                        mes_08  += suma1007;
                        mes_08  += suma1014;
                        mes_08  += suma1016;
                        mes_08  += suma1017;
                        mes_08  += suma1023;
                        mes_08  += suma1024;
                        mes_08  += suma1029;
                    }else if(i==8){
                        mes_09  += suma1007;
                        mes_09  += suma1014;
                        mes_09  += suma1016;
                        mes_09  += suma1017;
                        mes_09  += suma1023;
                        mes_09  += suma1024;
                        mes_09  += suma1029;
                    }else if(i==9){
                        mes_10  += suma1007;
                        mes_10  += suma1014;
                        mes_10  += suma1016;
                        mes_10  += suma1017;
                        mes_10  += suma1023;
                        mes_10  += suma1024;
                        mes_10  += suma1029;
                    }else if(i==10){
                        mes_11  += suma1007;
                        mes_11  += suma1014;
                        mes_11  += suma1016;
                        mes_11  += suma1017;
                        mes_11  += suma1023;
                        mes_11  += suma1024;
                        mes_11  += suma1029;
                    }else if(i==12){
                        mes_12  += suma1007;
                        mes_12  += suma1014;
                        mes_12  += suma1016;
                        mes_12  += suma1017;
                        mes_12  += suma1023;
                        mes_12  += suma1024;
                        mes_12  += suma1029;
                    }
                    
                }
                
           
                    
                /*
                concepto    = "Préstamos";
                movimiento  = "1007";
                mes_01  = getMovs(plan[i], movimiento, inicio[0], fin[0]);
                System.out.println("OKA");
                mes_02  = getMovs(plan[i], movimiento, inicio[1], fin[1]);
                mes_03  = getMovs(plan[i], movimiento, inicio[2], fin[2]);
                mes_04  = getMovs(plan[i], movimiento, inicio[3], fin[3]);
                mes_05  = getMovs(plan[i], movimiento, inicio[4], fin[4]);
                mes_06  = getMovs(plan[i], movimiento, inicio[5], fin[5]);
                mes_07  = getMovs(plan[i], movimiento, inicio[6], fin[6]);
                mes_08  = getMovs(plan[i], movimiento, inicio[7], fin[7]);
                mes_09  = getMovs(plan[i], movimiento, inicio[8], fin[8]);
                mes_10  = getMovs(plan[i], movimiento, inicio[9], fin[9]);
                mes_11  = getMovs(plan[i], movimiento, inicio[10], fin[10]);
                mes_12  = getMovs(plan[i], movimiento, inicio[11], fin[11]);
                
                
                total = mes_01 + mes_02 + mes_03 + mes_04 + mes_05 + mes_06 +
                        mes_07 + mes_08 + mes_09 + mes_10 + mes_11 + mes_12;
                
                resultados.add(concepto+";"+mes_01+";"+mes_02+";"+mes_03+";"+mes_04+";"+mes_05+";"+mes_06+";"
                                           +mes_07+";"+mes_08+";"+mes_09+";"+mes_10+";"+mes_11+";"+mes_12+";"+total+";1;0");
                
                System.out.println("OK1");
                concepto    = "Retiros";
                
                mes_01  = getMovsR(plan[i], inicio[0], fin[0]);
                mes_02  = getMovsR(plan[i], inicio[1], fin[1]);
                mes_03  = getMovsR(plan[i], inicio[2], fin[2]);
                mes_04  = getMovsR(plan[i], inicio[3], fin[3]);
                mes_05  = getMovsR(plan[i], inicio[4], fin[4]);
                mes_06  = getMovsR(plan[i], inicio[5], fin[5]);
                mes_07  = getMovsR(plan[i], inicio[6], fin[6]);
                mes_08  = getMovsR(plan[i], inicio[7], fin[7]);
                mes_09  = getMovsR(plan[i], inicio[8], fin[8]);
                mes_10  = getMovsR(plan[i], inicio[9], fin[9]);
                mes_11  = getMovsR(plan[i], inicio[10], fin[10]);
                mes_12  = getMovsR(plan[i], inicio[11], fin[11]);
                
                total = mes_01 + mes_02 + mes_03 + mes_04 + mes_05 + mes_06 +
                        mes_07 + mes_08 + mes_09 + mes_10 + mes_11 + mes_12;
                
                resultados.add(concepto+";"+mes_01+";"+mes_02+";"+mes_03+";"+mes_04+";"+mes_05+";"+mes_06+";"
                                           +mes_07+";"+mes_08+";"+mes_09+";"+mes_10+";"+mes_11+";"+mes_12+";"+total+";1;0");
                
                System.out.println("OK2");
                concepto    = "Liquidaciones";
                
                movimiento  = "1014";
                mes_01  = getMovs(plan[i], movimiento, inicio[0], fin[0]);
                mes_02  = getMovs(plan[i], movimiento, inicio[1], fin[1]);
                mes_03  = getMovs(plan[i], movimiento, inicio[2], fin[2]);
                mes_04  = getMovs(plan[i], movimiento, inicio[3], fin[3]);
                mes_05  = getMovs(plan[i], movimiento, inicio[4], fin[4]);
                mes_06  = getMovs(plan[i], movimiento, inicio[5], fin[5]);
                mes_07  = getMovs(plan[i], movimiento, inicio[6], fin[6]);
                mes_08  = getMovs(plan[i], movimiento, inicio[7], fin[7]);
                mes_09  = getMovs(plan[i], movimiento, inicio[8], fin[8]);
                mes_10  = getMovs(plan[i], movimiento, inicio[9], fin[9]);
                mes_11  = getMovs(plan[i], movimiento, inicio[10], fin[10]);
                mes_12  = getMovs(plan[i], movimiento, inicio[11], fin[11]);
                
                total = mes_01 + mes_02 + mes_03 + mes_04 + mes_05 + mes_06 +
                        mes_07 + mes_08 + mes_09 + mes_10 + mes_11 + mes_12;
                
                resultados.add(concepto+";"+mes_01+";"+mes_02+";"+mes_03+";"+mes_04+";"+mes_05+";"+mes_06+";"
                                           +mes_07+";"+mes_08+";"+mes_09+";"+mes_10+";"+mes_11+";"+mes_12+";"+total+";1;0");
                System.out.println("OK3");
                }
            */
            
        }
            
        }catch (Exception e2)
        {
            e2.printStackTrace();
        }
        finally
        {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultados;
    }
    
    public double getMovs(String plan,String movimientos,long fechaInicio, long fechaFin)throws SQLException, NamingException {

        double resultado = 0;
        getConexion();
        stmt = conn.createStatement();

        try{

            rst = stmt.executeQuery("SELECT count(m.idCuenta) " +
                                    "        FROM participantes p,cuentas c,movimientos m " +
                                    "                   WHERE p.estadoDeRegistro = 1 AND p.idgrupo " +
                                    "                   IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
                                    "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) FROM grupos,parametroscomerciales,permisosGrupos WHERE " +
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
                                    "                        AND usuarios.estadoderegistro = 1 " +
                                    "                    ) " +
                                    "                   AND p.idParticipante = c.idParticipante AND " +
                                    "                   c.plan = " + plan +
                                    "                   AND c.estadoDeRegistro = 1 AND c.idCuenta = m.idCuenta AND " +
                                    "                   m.estadoDeRegistro = 1 " +
                                    "                   AND m.tipo IN(" + movimientos + ") AND m.fecha >= " + fechaInicio + " AND m.fecha <= " + fechaFin);
            
            if(rst.next()){
                resultado = rst.getInt(1);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    return resultado;
    }

    public double getMovsR(String plan,long fechaInicio, long fechaFin)throws SQLException, NamingException {

        double resultado = 0;
        getConexion();
        stmt = conn.createStatement();

        try{

            rst = stmt.executeQuery("SELECT count(m.idCuenta) " +
                                    "        FROM participantes p,cuentas c,movimientos m " +
                                    "                   WHERE p.estadoDeRegistro = 1 AND p.idgrupo " +
                                    "                   IN(SELECT DISTINCT(grupos.idGrupo) FROM grupos,permisosGrupos,usuarios WHERE " +
                                    "                        grupos.idgrupo IN(SELECT DISTINCT(parametroscomerciales.idGrupo) FROM grupos,parametroscomerciales,permisosGrupos WHERE " +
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
                                    "                        AND usuarios.estadoderegistro = 1 " +
                                    "                    ) " +
                                    "                   AND p.idParticipante = c.idParticipante AND " +
                                    "                   c.plan = " + plan +
                                    "                   AND c.estadoDeRegistro = 1 AND c.idCuenta = m.idCuenta AND " +
                                    "                   m.estadoDeRegistro = 1 AND " +
                                    "                   (m.tipo = 1016 OR m.tipo = 1017 OR m.tipo = 1023 OR m.tipo = 1024 OR m.tipo = 1029) AND m.fecha >= " + fechaInicio + " AND m.fecha <= " + fechaFin);
            
            if(rst.next()){
                resultado = rst.getInt(1);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
        }
    return resultado;
    }    

    
    
}


