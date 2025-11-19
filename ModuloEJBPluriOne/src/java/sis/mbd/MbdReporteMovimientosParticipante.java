package sis.mbd;

import java.rmi.RemoteException;
import java.sql.*;
import java.util.*;
import sis.obj.*;
import sis.neg.*;
import javax.naming.NamingException;

public class MbdReporteMovimientosParticipante extends Mbd {
	public MbdReporteMovimientosParticipante() {
	}
	public Vector obtenMovimientosParticipante(int idParticipante, long fecha, String plan) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		double	monto = 0, saldo = 0;
		int idCuenta = 0;
		Vector fechasRegistradas = new Vector();
		SortedSet fechasInicioDia = new TreeSet();
		SortedSet fechasFinDia = new TreeSet();
		Vector resultados = new Vector();
		Vector tipoMovimiento = new Vector();

		try {
			rst = stmt.executeQuery("SELECT idCuenta FROM cuentas where idParticipante = " + idParticipante + " AND plan = '" + plan + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				idCuenta = rst.getInt(1);
			}

			rst = stmt.executeQuery("SELECT distinct(fecha) FROM movimientos WHERE idCuenta = " + idCuenta + " AND fecha <= " + fecha + " AND estadoDeRegistro = 1 ORDER BY fecha ");
			while (rst.next()) {
				fechasRegistradas.addElement(rst.getString(1));
			}

			rst = stmt.executeQuery("SELECT distinct(tipo) FROM movimientos WHERE idCuenta = '" + idCuenta + "' AND estadoDeRegistro = 1 ORDER BY tipo");
			while (rst.next()) {
				tipoMovimiento.add(rst.getString(1));
			}

			//Rangos para las fechas seleccionas
			for (int i = 0; i < fechasRegistradas.size(); i++) {
				fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
				fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
			}

			Iterator itFecha  = fechasInicioDia.iterator();
			Iterator itFecha2 = fechasFinDia.iterator();

			//if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
				while (itFecha.hasNext() & itFecha2.hasNext()) {
					String fechas1 = (String) itFecha.next();
					String fechas2 = (String) itFecha2.next();

				for (int k = 0; k < tipoMovimiento.size(); k++) {
					 monto = 0;
					 saldo = 0;
					rst = stmt.executeQuery("SELECT sum(monto) FROM movimientos WHERE idCuenta = " + idCuenta + " AND tipo = '" + (String)tipoMovimiento.elementAt(k) + "' AND fecha >= '" + Long.parseLong(fechas1) + "' AND fecha <= '" + Long.parseLong(fechas2) + "' AND estadoDeRegistro = 1");
					if (rst.next()) {
						monto = rst.getDouble(1);
					}
					if (monto > 0) {
						rst = stmt.executeQuery("SELECT sum(monto) FROM movimientos WHERE idCuenta = " + idCuenta + " AND tipo = '" + (String)tipoMovimiento.elementAt(k) +"' AND fecha <= '" + Long.parseLong(fechas2) + "' AND estadoDeRegistro = 1");
						if (rst.next()) {
							saldo += rst.getDouble(1);
						}

							ObjMovimiento objMovimiento = new ObjMovimiento();
							objMovimiento.setFecha(Long.parseLong(fechas1));
							objMovimiento.setIdCuenta(idCuenta);
							objMovimiento.setTipo((Integer.valueOf((String)tipoMovimiento.elementAt(k))).intValue());
							objMovimiento.setMonto(monto);
							objMovimiento.setSaldo(saldo);
							resultados.addElement(objMovimiento);
						}
					}
				}
			//}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultados;
	}
	
    public Vector obtenMovimientosParticipante(int idParticipante, long fechaInicio,long fechaFin, String plan,String esParticipante,int estatus, int idGrupo) throws SQLException, NamingException, RemoteException {
	getConexion();
        stmt = conn.createStatement();

	double	monto = 0, saldo = 0;
	int idCuenta = 0, tipo = 0;
        long fechaAplicacion = 0;
	
        Vector fechasRegistradas    = new Vector();
	SortedSet fechasInicioDia   = new TreeSet();
	SortedSet fechasFinDia      = new TreeSet();
	Vector resultados           = new Vector();
	Vector tipoMovimiento       = new Vector();

	try{

            Hashtable  clasificacionTipoMovimiento=new Hashtable();
            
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
            String idCuentas = "";

            if(estatus == 2){
                int cuentas[] = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaCuentasParticipantesActivos(idParticipante, idGrupo);
                for(int i=0;i<cuentas.length;i++){
                    idCuentas += cuentas[i] + ",";
                }idCuentas = idCuentas.substring(0,idCuentas.length()-1);
            }else{
                rst = stmt.executeQuery("SELECT idCuenta FROM cuentas where idParticipante = " + idParticipante + " AND plan = '" + plan + "' AND estadoDeRegistro = 1");
                if(rst.next()){
                    idCuentas = rst.getString(1);
                }
            }

            /*
            rst = stmt.executeQuery("SELECT distinct(fecha) FROM movimientos WHERE idCuenta IN( " + idCuentas + ") AND fecha between " + HerramientasFecha.obtenInicioDia(fechaInicio)+" AND "+HerramientasFecha.obtenFinDia(fechaFin) + " AND estadoDeRegistro IN(1,3) ORDER BY fecha ");
	    while(rst.next()){
                fechasRegistradas.addElement(rst.getString(1));
            }

            rst = stmt.executeQuery("SELECT distinct(tipo) FROM movimientos WHERE idCuenta IN(" + idCuentas + ") AND estadoDeRegistro IN(1,3) ORDER BY tipo");
            while(rst.next()){
                tipoMovimiento.add(rst.getString(1));
            }

            //Rangos para las fechas seleccionas
            for(int i=0; i<fechasRegistradas.size(); i++){
                fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
                fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
            }

            Iterator itFecha  = fechasInicioDia.iterator();
            Iterator itFecha2 = fechasFinDia.iterator();

            while(itFecha.hasNext() & itFecha2.hasNext()){
                String fechas1 = (String) itFecha.next();
                String fechas2 = (String) itFecha2.next();

		for(int k=0; k<tipoMovimiento.size(); k++){
                    monto = 0;
                    fechaAplicacion = 0;
		
                    rst = stmt.executeQuery("SELECT sum(monto),fechaAplicacion FROM movimientos WHERE idCuenta IN( " + idCuentas + ") AND tipo = '" + (String)tipoMovimiento.elementAt(k) + "' AND fecha >= '" + Long.parseLong(fechas1) + "' AND fecha <= '" + Long.parseLong(fechas2) + "' AND estadoDeRegistro IN(1,3) GROUP BY fechaAplicacion");
                    if(rst.next()){
                        monto = rst.getDouble(1);
                        fechaAplicacion = rst.getLong(2);
                    }
		
                    if(monto != 0){
                        tipo = (Integer.valueOf((String)tipoMovimiento.elementAt(k))).intValue();

                        ObjMovimiento objMovimiento = new ObjMovimiento();
			objMovimiento.setFecha(Long.parseLong(fechas1));
			objMovimiento.setIdCuenta(idCuenta);
			objMovimiento.setTipo(tipo);
                        objMovimiento.setFechaAplicacion(fechaAplicacion);

                        signo=(String)clasificacionTipoMovimiento.get(String.valueOf((String)tipoMovimiento.elementAt(k)));
			
                        if(signo == null)signo = "+";
			if(signo.equals("+")){
                            saldo+=monto;}else{
                            signo.equals("-");
                            saldo-=monto;
			}

                        objMovimiento.setMonto(monto);
                        objMovimiento.setSigno(signo);
                        objMovimiento.setSaldo(saldo);
			resultados.addElement(objMovimiento);
                    }
		}
            }
            */
            
            
            rst = stmt.executeQuery("SELECT fecha, idCuenta, tipo, monto, fechaAplicacion FROM movimientos WHERE idCuenta IN(" + idCuentas + ") AND estadoDeRegistro = 1 AND monto != 0 AND fecha between " + HerramientasFecha.obtenInicioDia(fechaInicio) +" AND " + HerramientasFecha.obtenFinDia(fechaFin) + " ORDER BY fecha ASC");
            while(rst.next()){
                
                signo=(String)clasificacionTipoMovimiento.get(rst.getString("tipo"));
			
                if(signo == null)signo = "+";
                
                ObjMovimiento objMovimiento = new ObjMovimiento();
                objMovimiento.setFecha(rst.getLong("fecha"));
		objMovimiento.setIdCuenta(rst.getInt("idCuenta"));
		objMovimiento.setTipo(rst.getInt("tipo"));
                objMovimiento.setFechaAplicacion(rst.getLong("fechaAplicacion"));
                objMovimiento.setMonto(rst.getDouble("monto"));
                
                if(signo.equals("+")){
                    saldo+=objMovimiento.getMonto();
                }else{
                    saldo-=objMovimiento.getMonto();
		}
                
                objMovimiento.setSigno(signo);
                objMovimiento.setSaldo(saldo);
		resultados.addElement(objMovimiento);
                 
            }
            
            
        }catch(SQLException e){
            System.out.println("Error en sql: " );
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    return resultados;
    }

	public Vector obtenMovimientosParticipante(int idParticipante, long fechaInicio,long fechaFin, String plan,String esParticipante) throws SQLException,
	NamingException {
	getConexion();

	 stmt = conn.createStatement();

	double	monto = 0, saldo = 0;
	int idCuenta = 0, tipo = 0;
	Vector fechasRegistradas = new Vector();
	SortedSet fechasInicioDia = new TreeSet();
	SortedSet fechasFinDia = new TreeSet();
	Vector resultados = new Vector();
	Vector tipoMovimiento = new Vector();


	try {

		Hashtable  clasificacionTipoMovimiento=new Hashtable();
        if(!(plan.equals("2"))){
			clasificacionTipoMovimiento.put("1001","+");
			clasificacionTipoMovimiento.put("1002","+");
			clasificacionTipoMovimiento.put("1003","+");
			clasificacionTipoMovimiento.put("1005","+");
			clasificacionTipoMovimiento.put("1006","+");
			clasificacionTipoMovimiento.put("1007","-");
			clasificacionTipoMovimiento.put("1008","-");
			clasificacionTipoMovimiento.put("1009","-");
			clasificacionTipoMovimiento.put("1011","+");
			clasificacionTipoMovimiento.put("1012","+");
			clasificacionTipoMovimiento.put("1014","-");
			clasificacionTipoMovimiento.put("1016","-");
			clasificacionTipoMovimiento.put("1017","-");
			clasificacionTipoMovimiento.put("1018","+");
			clasificacionTipoMovimiento.put("1019","+");
			clasificacionTipoMovimiento.put("1020","+");
			clasificacionTipoMovimiento.put("1021","+");
			clasificacionTipoMovimiento.put("1022","+");
			clasificacionTipoMovimiento.put("1023","-");
			clasificacionTipoMovimiento.put("1024","-");
			clasificacionTipoMovimiento.put("1030","-");
			clasificacionTipoMovimiento.put("1031","-");
			clasificacionTipoMovimiento.put("1032","-");
			clasificacionTipoMovimiento.put("1033","-");
			clasificacionTipoMovimiento.put("1034","-");
			clasificacionTipoMovimiento.put("1029","-");
			clasificacionTipoMovimiento.put("1025","+");
			clasificacionTipoMovimiento.put("1026","+");
			clasificacionTipoMovimiento.put("1027","+");
			clasificacionTipoMovimiento.put("1028","+");
        }else{
            clasificacionTipoMovimiento.put("1","+");
            clasificacionTipoMovimiento.put("2","+");
            clasificacionTipoMovimiento.put("3","+");
            clasificacionTipoMovimiento.put("4","+");
            clasificacionTipoMovimiento.put("5","+");
            clasificacionTipoMovimiento.put("6","+");
            clasificacionTipoMovimiento.put("7","+");
            clasificacionTipoMovimiento.put("8","+");
            clasificacionTipoMovimiento.put("9","+");
            clasificacionTipoMovimiento.put("10","+");
            clasificacionTipoMovimiento.put("13","+");
            clasificacionTipoMovimiento.put("15","+");

            clasificacionTipoMovimiento.put("17","+");
            clasificacionTipoMovimiento.put("18","+");

            clasificacionTipoMovimiento.put("19","-");
            clasificacionTipoMovimiento.put("20","-");
            clasificacionTipoMovimiento.put("21","-");
            clasificacionTipoMovimiento.put("22","-");
            clasificacionTipoMovimiento.put("23","-");
            clasificacionTipoMovimiento.put("24","-");
            clasificacionTipoMovimiento.put("25","-");
        }
		String signo = "";

		rst = stmt.executeQuery("SELECT idCuenta FROM cuentas where idParticipante = " + idParticipante + " AND plan = '" + plan + "' AND estadoDeRegistro = 1");
		if (rst.next()) {
			idCuenta = rst.getInt(1);
		}

		rst = stmt.executeQuery("SELECT distinct(fecha) FROM movimientos WHERE idCuenta = " + idCuenta + " AND fecha between " + HerramientasFecha.obtenInicioDia(fechaInicio)+" AND "+HerramientasFecha.obtenFinDia(fechaFin) + " AND estadoDeRegistro = 1 ORDER BY fecha ");
	    while (rst.next()) {
			fechasRegistradas.addElement(rst.getString(1));
		}

		rst = stmt.executeQuery("SELECT distinct(tipo) FROM movimientos WHERE idCuenta = '" + idCuenta + "' AND estadoDeRegistro = 1 ORDER BY tipo");
		while (rst.next()) {
			tipoMovimiento.add(rst.getString(1));
		}

		//Rangos para las fechas seleccionas
		for (int i = 0; i < fechasRegistradas.size(); i++) {
			fechasInicioDia.add("" + HerramientasFecha.obtenInicioDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
			fechasFinDia.add("" + HerramientasFecha.obtenFinDia(Long.parseLong( (String) fechasRegistradas.elementAt(i))));
		}

		Iterator itFecha  = fechasInicioDia.iterator();
		Iterator itFecha2 = fechasFinDia.iterator();

		//if(plan.equals("1")||plan.equals("3")){
			while (itFecha.hasNext() & itFecha2.hasNext()) {
				String fechas1 = (String) itFecha.next();
				String fechas2 = (String) itFecha2.next();

			for (int k = 0; k < tipoMovimiento.size(); k++) {
				 monto = 0;
				rst = stmt.executeQuery("SELECT sum(monto) FROM movimientos WHERE idCuenta = " + idCuenta + " AND tipo = '" + (String)tipoMovimiento.elementAt(k) + "' AND fecha >= '" + Long.parseLong(fechas1) + "' AND fecha <= '" + Long.parseLong(fechas2) + "' AND estadoDeRegistro = 1");
				if (rst.next()) {
					monto = rst.getDouble(1);
				}
				if (monto != 0) {
                    tipo = (Integer.valueOf((String)tipoMovimiento.elementAt(k))).intValue();
                    if(!(esParticipante.equals("false") & tipo==NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA))
                    {
                    ObjMovimiento objMovimiento = new ObjMovimiento();
					objMovimiento.setFecha(Long.parseLong(fechas1));
					objMovimiento.setIdCuenta(idCuenta);
					objMovimiento.setTipo(tipo);


                    signo=(String)clasificacionTipoMovimiento.get(String.valueOf((String)tipoMovimiento.elementAt(k)));
					if(signo == null)signo = "+";
					if(signo.equals("+")){
						saldo+=monto;}else{
							signo.equals("-");
							saldo-=monto;
					}

                    objMovimiento.setMonto(monto);
                    objMovimiento.setSigno(signo);
    				objMovimiento.setSaldo(saldo);
					resultados.addElement(objMovimiento);
					}}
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

        
}
