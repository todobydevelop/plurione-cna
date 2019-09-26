package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.neg.*;
import sis.obj.*;
import javax.naming.NamingException;
import java.rmi.RemoteException;

public class MbdDeshacerMovimientos extends Mbd{
	public MbdDeshacerMovimientos() {
	}

    public long[] obtenMesesDeMovimientos(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();

	stmt = conn.createStatement();

	long [] meses = null;
	int numeroDeMeses = 0;
	long fechaInicio = 0, fechaFin = 0;

	try{
            rst = stmt.executeQuery("SELECT min(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE " +
                                    "participantes.idGrupo ='" + idGrupo + "'" +
                                    " AND participantes.estadoDeRegistro = 1 " +
                                    " AND participantes.idParticipante = cuentas.idParticipante"+
                                    " AND cuentas.plan = '" + plan + "'" +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                                    " AND movimientos.estadoDeRegistro = 1 ");

            if(rst.next()){
                fechaInicio = rst.getLong(1);
            }

            rst = stmt.executeQuery("SELECT max(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE " +
                                    "participantes.idGrupo ='" + idGrupo + "'" +
                                    " AND participantes.estadoDeRegistro = 1 " +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.plan='" + plan + "'" +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND cuentas.idCuenta = movimientos.idCuenta" +
                                    " AND movimientos.estadoDeRegistro = 1");

            if(rst.next()){
                fechaFin = rst.getLong(1);
            }

            numeroDeMeses = (HerramientasFecha.calculaNumeroMeses(new java.util.Date(fechaInicio),new java.util.Date(fechaFin)))+1;

            meses = new long[numeroDeMeses];
            meses[0] = fechaInicio;

            for(int i=1; i<numeroDeMeses; i++){
                meses[i] = HerramientasFecha.obtenPrimerDiaMesSiguiente(new java.util.Date(fechaInicio)).getTime();
		fechaInicio = meses[i];
            }

	}catch (SQLException e){
            System.out.println("Error Consulta : " + consultaSQL);
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return meses;
    }

    /**
     * 
     * @param idGrupo
     * @param plan
     * @return
     * @throws SQLException
     * @throws NamingException
     * Se encarga de obtener en que meses se ingresaron movimientos retroactivos
     */

    public long[] obtenMesesDeMovimientosR(int idGrupo, String plan) throws SQLException, NamingException {
        getConexion();

	stmt = conn.createStatement();

	long [] meses = null;
	int numeroDeMeses = 0;
	long fechaInicio = 0, fechaFin = 0;

	try{
            rst = stmt.executeQuery("SELECT min(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE " +
                                    "participantes.idGrupo ='" + idGrupo + "'" +
                                    " AND participantes.estadoDeRegistro = 1 " +
                                    " AND participantes.idParticipante = cuentas.idParticipante"+
                                    " AND cuentas.plan = '" + plan + "'" +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND cuentas.idCuenta = movimientos.idCuenta " +
                                    " AND movimientos.estadoDeRegistro = 1 ");

            if(rst.next()){
                fechaInicio = rst.getLong(1);
            }

            rst = stmt.executeQuery("SELECT max(movimientos.fecha) FROM participantes,cuentas,movimientos WHERE " +
                                    "participantes.idGrupo ='" + idGrupo + "'" +
                                    " AND participantes.estadoDeRegistro = 1 " +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.plan='" + plan + "'" +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND cuentas.idCuenta = movimientos.idCuenta" +
                                    " AND movimientos.estadoDeRegistro = 1");

            if(rst.next()){
                fechaFin = rst.getLong(1);
            }

            numeroDeMeses = (HerramientasFecha.calculaNumeroMeses(new java.util.Date(fechaInicio),new java.util.Date(fechaFin)))+1;

            meses = new long[numeroDeMeses];
            meses[0] = fechaInicio;

            for(int i=1; i<numeroDeMeses; i++){
                meses[i] = HerramientasFecha.obtenPrimerDiaMesSiguiente(new java.util.Date(fechaInicio)).getTime();
		fechaInicio = meses[i];
            }

	}catch (SQLException e){
            System.out.println("Error Consulta : " + consultaSQL);
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return meses;
    }

    public Vector obtenMovimientosDiariosPorMes(long fecha, int ID_GRUPO, String plan, String estadoDeRegistro) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

	Vector resultados = new Vector();
	long fechaInicio = 0, fechaFin = 0, finDia = 0;

	fechaInicio = HerramientasFecha.obtenInicioDia(HerramientasFecha.obtenPrimerDiaMes(new java.util.Date(fecha)).getTime());
	fechaFin = HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaMes(new java.util.Date(fecha)).getTime());

	try{
            ps = conn.prepareStatement("SELECT distinct (MOVIMIENTOS.fecha) fecha , tipo tipo,'M' tabla FROM PARTICIPANTES,CUENTAS,MOVIMIENTOS,TIPOMOVIMIENTO WHERE " +
						 " PARTICIPANTES.IDGRUPO = ? " +
						 " AND PARTICIPANTES.ESTADODEREGISTRO = 1 " +
						 " AND PARTICIPANTES.IDPARTICIPANTE = CUENTAS.IDPARTICIPANTE " +
						 " AND CUENTAS.plan= ? " +
						 " AND CUENTAS.IDCUENTA = MOVIMIENTOS.IDCUENTA " +
						 " AND CUENTAS.ESTADODEREGISTRO = 1 " +
						 " AND MOVIMIENTOS.fecha >= ? " +
						 " AND MOVIMIENTOS.fecha <= ? " +
						 " AND MOVIMIENTOS.ESTADODEREGISTRO = " + estadoDeRegistro +
                         " AND MOVIMIENTOS.TIPO = TIPOMOVIMIENTO.IDTIPOMOVIMIENTO " +
                         " AND TIPOMOVIMIENTO.ESTADODEREGISTRO = 1 " +
                         " UNION " +
                         " SELECT distinct(CUENTAEMPRESA.fecha)fecha ,CUENTAEMPRESA.tipo tipo,'C' tabla " +
                         " FROM CUENTAEMPRESA " +
                         " WHERE IDGRUPO = ? " +
                         " AND ESTADODEREGISTRO = 1 " +
     					 " AND fecha >= ? " +
     					 " AND fecha <= ? " +
						 " ORDER BY fecha ASC");

            ps.setInt(1,ID_GRUPO);
            ps.setString(2,plan);
            ps.setLong(3,fechaInicio);
            ps.setLong(4,fechaFin);
	    ps.setInt(5,ID_GRUPO);
            ps.setLong(6,fechaInicio);
            ps.setLong(7,fechaFin);
            rst = ps.executeQuery();

            boolean rs1 = rst.next();
            while(rs1){
                finDia = HerramientasFecha.obtenFinDia(rst.getLong(1));
		ObjMovimientosPorFecha objMovimientosPorFecha = new	ObjMovimientosPorFecha();
		objMovimientosPorFecha.fecha = rst.getLong(1);
                objMovimientosPorFecha.tabla = rst.getString(3);

                if(objMovimientosPorFecha.tabla.equals("C")){
                    objMovimientosPorFecha.tipo = Integer.parseInt("110"+rst.getString(2));
                }else{
                    objMovimientosPorFecha.tipo = rst.getInt(2);
                }
		resultados.addElement(objMovimientosPorFecha);
		rs1 = rst.next();
            }
	}catch(SQLException e){
            e.printStackTrace();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultados;
    }

    public boolean eliminarMovimientosHistoricos(long fecha,int idGrupo, String plan) throws SQLException, NamingException, RemoteException {
        boolean resultado = false;
        getConexion();

        try{
            stmt = conn.createStatement();
            stmt.executeUpdate("UPDATE movimientos SET estadoDeRegistro = 2 WHERE estadoDeRegistro = 4 AND " +
                    " idCuenta IN(SELECT distinct(idCuenta) FROM participantes,cuentas WHERE " +
                    " participantes.idGrupo = " + idGrupo +
                    " AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND participantes.estadoDeRegistro = 1 " +
                    " AND cuentas.estadoDeRegistro = 1) AND fecha >= " + sis.neg.HerramientasFecha.obtenInicioDia(fecha));
            resultado = true;

        }catch(Exception e){
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }

	public String eliminarMovimientos(long fecha,int idGrupo, String plan) throws SQLException, NamingException, RemoteException {
		getConexion();

		 stmt = conn.createStatement();
		 ps = conn.prepareStatement("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = ? AND fecha >= ?");
		String eliminar = "";
		Vector cuentas = new Vector();


		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);


		try {
			//Cambia el estatus de la cuenta con estado inactivo a estado activo
			consultaSQL = "SELECT movimientos.idCuenta FROM participantes,cuentas,movimientos WHERE " +
						  "participantes.idGrupo ='"  + idGrupo + "'" +
						  " AND participantes.estadoDeRegistro = 1 " +
						  " AND participantes.idParticipante = cuentas.idParticipante" +
						  " AND cuentas.plan='" + plan + "'" +
						  " AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
						  " AND cuentas.estadoDeRegistro = 1 " +
						  " AND cuentas.idCuenta = movimientos.idCuenta" +
						  " AND movimientos.fecha >= " + fecha +
						  " AND movimientos.estadoDeRegistro = 1";
			rst = stmt.executeQuery(consultaSQL);
			while(rst.next()){
				cuentas.addElement(rst.getString(1));
			}

			for(int i=0; i<cuentas.size();i++){
				consultaSQL = "UPDATE cuentas SET estatus = 1 WHERE cuentas.idCuenta = '" + (String)cuentas.elementAt(i) + "'";
				stmt.executeUpdate(consultaSQL);
			}

			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				Vector cuentaValidas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos (idGrupo,plan);
				for (int i = 0; i < cuentaValidas.size(); i++) {
					int idCuenta = Integer.parseInt((String)cuentaValidas.elementAt(i));

					//Busca los idBeneficiario
					Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idCuenta, "Beneficiario");
					Vector listaBeneficiarios = new Vector();
					for (int j = 0; j < listaObjPC.size(); j++) {
						int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(j)).getValor());
						String idCuentaBeneficiario = "" + idCuenta + "000" + idBeneficiario;
						ps.setLong(1,Long.parseLong(idCuentaBeneficiario));
						ps.setLong(2,fecha);
						ps.executeUpdate();
					}

				}
			}

			//Elimina los movimientos realizados en la fecha indicada
			consultaSQL = "UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.idCuenta IN(" +
					   "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,movimientos WHERE " +
					   "participantes.idGrupo ='"  + idGrupo + "'" +
					   " AND participantes.estadoDeRegistro = 1 " +
					   " AND participantes.idParticipante = cuentas.idParticipante" +
					   " AND cuentas.plan='" + plan + "'" +
					   " AND cuentas.estadoDeRegistro = 1 " +
					   " AND cuentas.idCuenta = movimientos.idCuenta" +
					   " AND movimientos.fecha >= " + fecha + ") AND movimientos.fecha >= " + fecha +
					   " AND movimientos.estadoDeRegistro = 1";

			stmt.executeUpdate(consultaSQL);
			//Elimina los prestamos realizados en esa fecha
			consultaSQL = "UPDATE prestamos SET estadoDeRegistro = 2 WHERE prestamos.idCuenta IN (" +
						  "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,prestamos WHERE" +
						  " participantes.idGrupo = " + idGrupo +
						  " AND participantes.estadoDeRegistro = 1 " +
						  " AND participantes.idParticipante = cuentas.idParticipante" +
						  " AND cuentas.plan = '" + plan + "'" +
						  " AND cuentas.estadoDeRegistro = 1 " +
						  " AND cuentas.idCuenta = prestamos.idCuenta" +
						  " AND prestamos.fecha >= " + fecha + ") AND prestamos.fecha >= " + fecha +
                          " AND prestamos.tipo<>3 " +
						  " AND prestamos.estadoDeRegistro = 1";
			stmt.executeUpdate(consultaSQL);
                        
                        /*
                        consultaSQL = "UPDATE prestamosSegmentados SET estadoDeRegistro = 2 WHERE prestamosSegmentados.idCuenta IN (" +
						  "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,prestamos WHERE" +
						  " participantes.idGrupo = " + idGrupo +
						  " AND participantes.estadoDeRegistro = 1 " +
						  " AND participantes.idParticipante = cuentas.idParticipante" +
						  " AND cuentas.plan = '" + plan + "'" +
						  " AND cuentas.estadoDeRegistro = 1 " +
						  " AND cuentas.idCuenta = prestamos.idCuenta" +
						  " AND prestamos.fecha >= " + fecha + ") AND prestamosSegmentados.fecha >= " + fecha +
						  " AND prestamosSegmentados.estadoDeRegistro = 1";
			stmt.executeUpdate(consultaSQL);
                                */

            consultaSQL = "UPDATE prestamos SET estatus = "+NegConstantes.SolicitudPrestamos.PENDIENTE+" WHERE PRESTAMOS.IDCUENTA IN (" +
						  "SELECT DISTINCT(CUENTAS.IDCUENTA) FROM PARTICIPANTES,CUENTAS,PRESTAMOS WHERE" +
						  " PARTICIPANTES.IDGRUPO = " + idGrupo +
						  " AND PARTICIPANTES.ESTADODEREGISTRO = 1 " +
						  " AND PARTICIPANTES.IDPARTICIPANTE = CUENTAS.IDPARTICIPANTE" +
						  " AND PRESTAMOS.tipo = 3 "+
						  " AND CUENTAS.plan = '" + plan + "'" +
						  " AND CUENTAS.ESTADODEREGISTRO = 1 " +
						  " AND CUENTAS.IDCUENTA = PRESTAMOS.IDCUENTA" +
						  " AND PRESTAMOS.fechaAplicacion >= " + fecha + ") AND PRESTAMOS.fechaAplicacion >= " + fecha +
						  " AND PRESTAMOS.ESTADODEREGISTRO = 1";
            stmt.executeUpdate(consultaSQL);
            
            //Actualizar estatus de Retiros
            consultaSQL = "UPDATE retiros SET estatus = "+NegConstantes.SolicitudRetiros.PENDIENTE+" WHERE retiros.IDCUENTA IN (" +
						  "SELECT DISTINCT(CUENTAS.IDCUENTA) FROM PARTICIPANTES,CUENTAS,retiros WHERE" +
						  " PARTICIPANTES.IDGRUPO = " + idGrupo +
						  " AND PARTICIPANTES.ESTADODEREGISTRO = 1 " +
						  " AND PARTICIPANTES.IDPARTICIPANTE = CUENTAS.IDPARTICIPANTE" +
						  " AND retiros.tipo IN( "+ NegConstantes.SolicitudRetiros.RECHAZADA +"," + NegConstantes.SolicitudRetiros.APROBADA + ")" +
						  " AND CUENTAS.plan = '" + plan + "'" +
						  " AND CUENTAS.ESTADODEREGISTRO = 1 " +
						  " AND CUENTAS.IDCUENTA = retiros.IDCUENTA" +
						  " AND retiros.fecha_Aplicacion >= " + fecha + ") AND retiros.fecha_Aplicacion >= " + fecha +
						  " AND retiros.ESTADODEREGISTRO = 1";
            stmt.executeUpdate(consultaSQL);
            

			//Elimina los intereseses de una fecha indicada
			consultaSQL = "UPDATE intereses SET estadoDeRegistro = 2 WHERE fecha >= " + fecha + " AND idGrupo = " + idGrupo + " AND plan = '" + plan + "'";
			stmt.executeUpdate(consultaSQL);


			consultaSQL = "UPDATE digitosVerificadores SET estadoDeRegistro = 2 WHERE digitosVerificadores.idParticipante IN("+
									  "SELECT participantes.idParticipante FROM participantes WHERE fechadeingreso >= " + fecha + " AND idGrupo = " + idGrupo + " AND estadoDeRegistro =1)";
			stmt.executeUpdate(consultaSQL);

			consultaSQL = "UPDATE cuentaEmpresa SET estadoDeRegistro = 2 WHERE fecha >= " + fecha + " AND idGrupo = " + idGrupo;
			stmt.executeUpdate(consultaSQL);

			consultaSQL = "UPDATE beneficiarios SET estadoDeRegistro = 2 WHERE beneficiarios.idCuenta IN (" +
									  "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE" +
									  " participantes.idGrupo = " + idGrupo +
									  " AND participantes.estadoDeRegistro = 1 " +
									  " AND participantes.idParticipante = cuentas.idParticipante" +
									  " AND cuentas.plan = '" + plan + "'" +
									  " AND cuentas.estadoDeRegistro = 1 " +
									  " AND cuentas.fechaIngreso >= " + fecha + ")";
			stmt.executeUpdate(consultaSQL);

			consultaSQL = "UPDATE parametrosCuentas SET estadoDeRegistro = 2 WHERE parametrosCuentas.idCuenta IN (" +
									  "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE" +
									  " participantes.idGrupo = " + idGrupo +
									  " AND participantes.estadoDeRegistro = 1 " +
									  " AND participantes.idParticipante = cuentas.idParticipante" +
									  " AND cuentas.plan = '" + plan + "'" +
									  " AND cuentas.estadoDeRegistro = 1 " +
									  " AND cuentas.fechaIngreso >= " + fecha + ")";
			stmt.executeUpdate(consultaSQL);


			consultaSQL = "UPDATE seguros SET estadoDeRegistro = 2 WHERE seguros.idCuenta IN (" +
									  "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE" +
									  " participantes.idGrupo = " + idGrupo +
									  " AND participantes.estadoDeRegistro = 1 " +
									  " AND participantes.idParticipante = cuentas.idParticipante" +
									  " AND cuentas.plan = '" + plan + "'" +
									  " AND cuentas.estadoDeRegistro = 1 " +
									  " AND cuentas.fechaIngreso >= " + fecha + ")";
			stmt.executeUpdate(consultaSQL);


			consultaSQL =   "UPDATE cuentas SET estadoDeRegistro = 2 WHERE cuentas.idCuenta IN (" +
                                        "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE" +
                                        " participantes.idGrupo = " + idGrupo +
                                        " AND participantes.estadoDeRegistro = 1 " +
                                        " AND participantes.idParticipante = cuentas.idParticipante" +
                                        " AND cuentas.plan = '" + plan + "'" +
                                        " AND cuentas.estadoDeRegistro = 1 " +
                                        " AND participantes.fechaDeIngreso >= " + fecha +
                                        " AND cuentas.idCuenta NOT IN (" +
                                            " SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,movimientos WHERE " +
                                            " participantes.idGrupo = " + idGrupo +
                                            " AND participantes.estadoDeRegistro = 1 " +
                                            " AND participantes.idParticipante = cuentas.idParticipante " +
                                            " AND participantes.fechaDeIngreso >= " + fecha +
                                            " AND cuentas.plan = '" + plan + "'" +
                                            " AND cuentas.estadoDeRegistro = 1 " +
                                            " AND movimientos.estadoderegistro = 1 " + 
                                            " AND movimientos.idcuenta = cuentas.idcuenta " +
                                            " AND movimientos.tipo IN(1001,1002,1003,1004,1005,1006,1007,1008,1,2,3,4,5,6,7,8,9,10) AND movimientos.monto > 0 " +
                                            " AND movimientos.fecha < " + fecha + "))";
			stmt.executeUpdate(consultaSQL);

                        if(plan.equals("2")){
                            
                            Vector participantes = new Vector();
                            consultaSQL = "SELECT p.idParticipante FROM participantes p,cuentas c WHERE p.estadoDeRegistro = 1 AND c.fechaingreso >= " + fecha + " AND p.idParticipante = c.idParticipante AND c.estadoDeRegistro = 1 AND p.idGrupo = " + idGrupo;
                            rst = stmt.executeQuery(consultaSQL);
                            while(rst.next()){
                                participantes.addElement(rst.getString(1));
                            }
		
                            for(int i=0; i<participantes.size(); i++){
                                String idParticipante = (String) participantes.elementAt(i);
                                consultaSQL =
                                    "UPDATE clasificacionParticipante SET estadoDeRegistro = 2 WHERE idParticipante=" + idParticipante;
                                stmt.executeUpdate(consultaSQL);
                                consultaSQL =
                                    "UPDATE participantes SET estadoDeRegistro = 2 WHERE idParticipante=" + idParticipante;
                                stmt.executeUpdate(consultaSQL);
                            }
                            
                            
                        }else{
                        
			Vector participantes = new Vector();
			consultaSQL = "SELECT idParticipante FROM participantes WHERE estadoDeRegistro = 1 AND fechadeingreso >= " + fecha + " AND idGrupo = " + idGrupo;
			rst = stmt.executeQuery(consultaSQL);
			while(rst.next()){
				participantes.addElement(rst.getString(1));
			}
			for(int i=0; i<participantes.size(); i++){
				String idParticipante = (String) participantes.elementAt(i);
				consultaSQL =
					"UPDATE clasificacionParticipante SET estadoDeRegistro = 2 WHERE idParticipante=" + idParticipante;
				stmt.executeUpdate(consultaSQL);
			}

			consultaSQL = "UPDATE participantes SET estadoDeRegistro = 2 WHERE fechadeingreso >= " + fecha + " AND idGrupo = " + idGrupo +
                                      " AND participantes.idParticipante NOT IN (" +
                                      " SELECT DISTINCT(participantes.idParticipante) FROM participantes,cuentas,movimientos WHERE " +
                                      " participantes.idGrupo = " + idGrupo +
                                      " AND participantes.estadoDeRegistro = 1 " +
                                      " AND participantes.fechaDeIngreso >= " + fecha +
                                      " AND participantes.idParticipante = cuentas.idParticipante " +
                                      " AND cuentas.plan = '" + plan + "'" +
                                      " AND cuentas.estadoDeRegistro = 1 " +
                                      " AND movimientos.estadoderegistro = 1 " + 
                                      " AND movimientos.idcuenta = cuentas.idcuenta " +
                                      " AND movimientos.tipo IN(1001,1002,1003,1004,1005,1006,1007,1008,1,2,3,4,5,6,7,8,9,10) AND movimientos.monto > 0 " +
                                      " AND movimientos.fecha < " + fecha + ")"
                                ;
			stmt.executeUpdate(consultaSQL);
                        
                        
                        }            
                        

            if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                consultaSQL = "UPDATE faho_aportacion_extr SET B_REGISTRA_PLURIONE = 'V' WHERE ABS(TX_REFERENCIA_1) = ABS(" + (String)parametros.get("7") + ") AND FH_CANCELA_PLURIONE >= TO_DATE('" + HerramientasFecha.fechaDiaMesAnio(new java.sql.Date(fecha)) + "','DD-MM-YY')";
                stmt.executeUpdate(consultaSQL);
            }
            
			//Se eliminan los movimientos de la tabla cuentaEmpresa correspondientes con el idGrupo y la fecha ingresada
			consultaSQL = "UPDATE cuentaEmpresa SET estadoDeRegistro = 2 WHERE idGrupo="+ idGrupo +" AND fecha >="+ fecha;
			stmt.executeUpdate(consultaSQL);

		}catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			eliminar = "Error en sql: " + consultaSQL;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return eliminar;
	}
        
    public String eliminarMovimientosPensiones(long fecha,int idGrupo, String plan) throws SQLException, NamingException, RemoteException {

        getConexion();

            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE movimientos SET estadoDeRegistro = 2 WHERE idCuenta = ? AND fecha >= ?");
            String eliminar = "";
            Vector cuentas = new Vector();

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            try{
		
                //Cambia el estatus de la cuenta con estado inactivo a estado activo
		consultaSQL = "SELECT movimientos.idCuenta FROM participantes,cuentas,movimientos WHERE " +
						  "participantes.idGrupo ='"  + idGrupo + "'" +
						  " AND participantes.estadoDeRegistro = 1 " +
						  " AND participantes.idParticipante = cuentas.idParticipante" +
						  " AND cuentas.plan='" + plan + "'" +
						  " AND (cuentas.estatus='3' OR cuentas.estatus>300)" +
						  " AND cuentas.estadoDeRegistro = 1 " +
						  " AND cuentas.idCuenta = movimientos.idCuenta" +
						  " AND movimientos.fecha >= " + fecha +
						  " AND movimientos.estadoDeRegistro = 1";
		rst = stmt.executeQuery(consultaSQL);
		while(rst.next()){
                    cuentas.addElement(rst.getString(1));
		}

		for(int i=0; i<cuentas.size();i++){
                    consultaSQL = "UPDATE cuentas SET estatus = 1 WHERE cuentas.idCuenta = '" + (String)cuentas.elementAt(i) + "'";
                    stmt.executeUpdate(consultaSQL);
		}

		//Elimina los movimientos realizados en la fecha indicada
		consultaSQL = "UPDATE movimientos SET estadoDeRegistro = 2 WHERE movimientos.idCuenta IN(" +
					   "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,movimientos WHERE " +
					   "participantes.idGrupo ='"  + idGrupo + "'" +
					   " AND participantes.estadoDeRegistro = 1 " +
					   " AND participantes.idParticipante = cuentas.idParticipante" +
					   " AND cuentas.plan='" + plan + "'" +
					   " AND cuentas.estadoDeRegistro = 1 " +
					   " AND cuentas.idCuenta = movimientos.idCuenta" +
					   " AND movimientos.fecha >= " + fecha + ") AND movimientos.fecha >= " + fecha +
					   " AND movimientos.estadoDeRegistro = 1";

		stmt.executeUpdate(consultaSQL);
                       

		//Elimina los intereseses de una fecha indicada
		consultaSQL = "UPDATE intereses SET estadoDeRegistro = 2 WHERE fecha >= " + fecha + " AND idGrupo = " + idGrupo + " AND plan = '" + plan + "'";
		stmt.executeUpdate(consultaSQL);

		consultaSQL = "UPDATE cuentaEmpresa SET estadoDeRegistro = 2 WHERE fecha >= " + fecha + " AND idGrupo = " + idGrupo;
		stmt.executeUpdate(consultaSQL);

		consultaSQL = "UPDATE parametrosCuentas SET estadoDeRegistro = 2 WHERE parametrosCuentas.idCuenta IN (" +
									  "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE" +
									  " participantes.idGrupo = " + idGrupo +
									  " AND participantes.estadoDeRegistro = 1 " +
									  " AND participantes.idParticipante = cuentas.idParticipante" +
									  " AND cuentas.plan = '" + plan + "'" +
									  " AND cuentas.estadoDeRegistro = 1 " +
									  " AND cuentas.fechaIngreso >= " + fecha + ")";
		stmt.executeUpdate(consultaSQL);

		consultaSQL =   "UPDATE cuentas SET estadoDeRegistro = 2 WHERE cuentas.idCuenta IN (" +
                                        "SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas WHERE" +
                                        " participantes.idGrupo = " + idGrupo +
                                        " AND participantes.estadoDeRegistro = 1 " +
                                        " AND participantes.idParticipante = cuentas.idParticipante" +
                                        " AND cuentas.plan = '" + plan + "'" +
                                        " AND cuentas.estadoDeRegistro = 1 " +
                                        " AND cuentas.fechaingreso >= " + fecha +
                                        " AND cuentas.idCuenta NOT IN (" +
                                            " SELECT DISTINCT(cuentas.idCuenta) FROM participantes,cuentas,movimientos WHERE " +
                                            " participantes.idGrupo = " + idGrupo +
                                            " AND participantes.estadoDeRegistro = 1 " +
                                            " AND participantes.idParticipante = cuentas.idParticipante " +
                                            " AND cuentas.fechaingreso >= " + fecha +
                                            " AND cuentas.plan = '" + plan + "'" +
                                            " AND cuentas.estadoDeRegistro = 1 " +
                                            " AND movimientos.estadoderegistro = 1 " + 
                                            " AND movimientos.idcuenta = cuentas.idcuenta " +
                                            " AND movimientos.tipo IN(1001,1002,1003,1004,1005,1006,1007,1008,1,2,3,4,5,6,7,8,9,10) AND movimientos.monto > 0 " +
                                            " AND movimientos.fecha < " + fecha + "))";
		stmt.executeUpdate(consultaSQL);

		Vector participantes = new Vector();
		consultaSQL = "SELECT p.idParticipante FROM participantes p,cuentas c WHERE p.estadoDeRegistro = 1 AND c.fechaingreso >= " + fecha + " AND p.idParticipante = c.idParticipante AND c.estadoDeRegistro = 1 AND p.idGrupo = " + idGrupo;
		rst = stmt.executeQuery(consultaSQL);
		while(rst.next()){
                    participantes.addElement(rst.getString(1));
		}
		
                for(int i=0; i<participantes.size(); i++){
                    String idParticipante = (String) participantes.elementAt(i);
                    consultaSQL =
				"UPDATE participantes SET estadoDeRegistro = 2 WHERE idParticipante=" + idParticipante;
                    stmt.executeUpdate(consultaSQL);
		}


           
		//Se eliminan los movimientos de la tabla cuentaEmpresa correspondientes con el idGrupo y la fecha ingresada
		consultaSQL = "UPDATE cuentaEmpresa SET estadoDeRegistro = 2 WHERE idGrupo="+ idGrupo +" AND fecha >="+ fecha;
		stmt.executeUpdate(consultaSQL);

            }catch (SQLException e){
                System.out.println("Error Consulta : " + consultaSQL);
		eliminar = "Error en sql: " + consultaSQL;
            }finally{
                returnConexion(conn,ps,rst,stmt);
            }
	return eliminar;
    }
        
}
