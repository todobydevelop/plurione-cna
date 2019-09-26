package sis.mbd;

import sis.obj.ObjFahoAportacionExtr;
import java.sql.*;
import java.util.*;
import javax.naming.*;
import sis.obj.*;

public class MbdFahoAportacionExtr extends Mbd {
	public MbdFahoAportacionExtr() {
		super();
	}

	public Vector obtenerFahoAportacionExtrs() throws SQLException,
		NamingException {
		Vector listaFahoAportacionExtrs = null;
		try {
			getConexion();
			stmt = conn.createStatement();

			listaFahoAportacionExtrs = new Vector();

			String query = "SELECT * FROM faho_aportacion_extr";
			rst = stmt.executeQuery(query);

			while (rst.next()) {
				ObjFahoAportacionExtr objFahoAportacionExtr = new
					ObjFahoAportacionExtr();

				objFahoAportacionExtr.setCveEntidad(rst.getString("CVE_ENTIDAD"));
				objFahoAportacionExtr.setIdTransaccion(rst.getInt(
					"ID_TRANSACCION"));
				objFahoAportacionExtr.setFOperacion(rst.getDate("F_OPERACION"));
				objFahoAportacionExtr.setFLiquidacion(rst.getDate(
					"F_LIQUIDACION"));
				objFahoAportacionExtr.setTxReferencia1(rst.getString(
					"TX_REFERENCIA_1"));
				objFahoAportacionExtr.setTxReferencia2(rst.getString(
					"TX_REFERENCIA_2"));
				objFahoAportacionExtr.setBEnviaMonex(rst.getString(
					"B_ENVIA_MONEX"));
				objFahoAportacionExtr.setBCancelaMonex(rst.getString(
					"B_CANCELA_MONEX"));
				objFahoAportacionExtr.setFhEnviaMonex(rst.getDate(
					"FH_ENVIA_MONEX"));
				objFahoAportacionExtr.setFhCancelaMonex(rst.getDate(
					"FH_CANCELA_MONEX"));
				objFahoAportacionExtr.setBRegistraPlurione(rst.getString(
					"B_REGISTRA_PLURIONE"));
				objFahoAportacionExtr.setBCancelaPlurione(rst.getString(
					"B_CANCELA_PLURIONE"));
				objFahoAportacionExtr.setFhRegistraPlurione(rst.getDate(
					"FH_REGISTRA_PLURIONE"));
				objFahoAportacionExtr.setFhCancelaPlurione(rst.getDate(
					"FH_CANCELA_PLURIONE"));
				objFahoAportacionExtr.setIdBanco(rst.getInt("ID_BANCO"));
				objFahoAportacionExtr.setIdCuentaBanco(rst.getString(
					"ID_CUENTA_BANCO"));
				objFahoAportacionExtr.setDescBanco(rst.getString("DESC_BANCO"));
				objFahoAportacionExtr.setImpAportacion(rst.getFloat(
					"IMP_APORTACION"));
				objFahoAportacionExtr.setTxNota(rst.getString("TX_NOTA"));
				objFahoAportacionExtr.setSitInversion(rst.getString(
					"SIT_INVERSION"));
				objFahoAportacionExtr.setFhInversion(rst.getDate("FH_INVERSION"));
				objFahoAportacionExtr.setTxComentarioInversion(rst.getString(
					"TX_COMENTARIO_INVERSION"));
				objFahoAportacionExtr.setFolioOrden(rst.getInt("FOLIO_ORDEN"));
				objFahoAportacionExtr.setIdReferencia(rst.getInt(
					"ID_REFERENCIA"));
				objFahoAportacionExtr.setNomCajon(rst.getString("NOM_CAJON"));
				listaFahoAportacionExtrs.add(objFahoAportacionExtr);
			}
		} catch (Exception e) {
			e.printStackTrace();
			/*String metodo = "Vector obtenerFahoAportacionExtrs()";
			 throw new SQLException("\n Error BD: " + metodo);*/
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return listaFahoAportacionExtrs;
	}

	public void actualizaEstadoAportacionesExtraordinarias(long[] transacciones,
		long fecha, Hashtable parametros) throws SQLException,
		NamingException {
		try {
			getConexion();
			stmt = conn.createStatement();

			for (int i = 0; i < transacciones.length; i++) {
				consultaSQL = "UPDATE faho_aportacion_extr SET B_REGISTRA_PLURIONE = 'F', FH_CANCELA_PLURIONE = TO_DATE('" +
							  new java.sql.Date(fecha) +
							  "','YY-MM-DD') WHERE ID_TRANSACCION = " +
							  transacciones[i] +
							  " AND ABS(TX_REFERENCIA_1) = ABS(" +
							  (String) parametros.get("7") + ")";
				stmt.executeUpdate(consultaSQL);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
	}

	public void actualizaEstadoAportacionesExtraordinarias(int idTransaccion, long fecha, Hashtable parametros) throws SQLException, NamingException {
		try {
			getConexion();
			stmt = conn.createStatement();
				consultaSQL = "UPDATE faho_aportacion_extr SET B_REGISTRA_PLURIONE = 'F', FH_CANCELA_PLURIONE = TO_DATE('" +
							  new java.sql.Date(fecha) +
							  "','YY-MM-DD') WHERE ID_TRANSACCION = " +
							  idTransaccion +
							  " AND ABS(TX_REFERENCIA_1) = ABS(" +
							  (String) parametros.get("7") + ")";
				stmt.executeUpdate(consultaSQL);

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
	}

	public Hashtable obtenerFahoAportacionExtrs(String contrato, int idGrupo, Hashtable parametros, String plan) throws
		SQLException,
		NamingException {
		Hashtable resultados = new Hashtable();
		ResultSet rst2 = null;
		ResultSet rst3 = null;
		PreparedStatement ps2 = null;
		PreparedStatement ps3 = null;
		PreparedStatement ps4 = null;
		String claveParticipante = "";

		try {
			getConexion();
			stmt = conn.createStatement();
			ps = conn.prepareStatement(
				"SELECT ABS(digito) FROM digitosVerificadores WHERE digito = ? AND estadoDeRegistro = 1");
			ps2 = conn.prepareStatement("SELECT participantes.nombreParticipante, cuentas.idCuenta FROM participantes,cuentas WHERE " +
										" participantes.claveParticipante = ? AND participantes.idGrupo = ? " +
										" AND participantes.estadoDeRegistro = 1 " +
										" AND participantes.idParticipante = cuentas.idParticipante " +
										" AND cuentas.estadoDeRegistro = 1 " +
										" AND cuentas.plan = ? " +
										" AND cuentas.estatus = 1 ");
			ps3 = conn.prepareStatement("SELECT participantes.nombreParticipante, cuentas.idCuenta FROM participantes,cuentas,digitosVerificadores WHERE " +
										 " participantes.idGrupo = ? " +
										 " AND participantes.estadoDeRegistro = 1 " +
										 " AND participantes.idParticipante = cuentas.idParticipante " +
										 " AND cuentas.estadoDeRegistro = 1 " +
										 " AND cuentas.plan = ? " +
										 " AND cuentas.estatus = 1 " +
										 " AND digitosVerificadores.estadoDeRegistro = 1 " +
										 " AND digitosVerificadores.idparticipante = participantes.idparticipante " +
										 " AND digitosVerificadores.digito = ?");
			ps4 = conn.prepareStatement("SELECT participantes.nombreParticipante, cuentas.idCuenta FROM participantes,cuentas WHERE " +
										 " participantes.idGrupo = ? " +
										 " AND participantes.estadoDeRegistro = 1 " +
										 " AND participantes.claveParticipante = ? " +
										 " AND participantes.idParticipante = cuentas.idParticipante " +
										 " AND cuentas.estadoDeRegistro = 1 " +
										 " AND cuentas.plan = ? " +
										 " AND cuentas.estatus = 1 ");

			Vector listaIdentificados = new Vector();
			Vector listaNoIdentificados = new Vector();

			String query = "SELECT " +
						   " CVE_ENTIDAD, " +
						   " ID_TRANSACCION, " +
						   " F_OPERACION, " +
						   " F_LIQUIDACION, " +
						   " ABS(TX_REFERENCIA_1), " +
						   " TX_REFERENCIA_2, " +
						   " B_ENVIA_MONEX, " +
						   " B_CANCELA_MONEX, " +
						   " FH_ENVIA_MONEX, " +
						   " FH_CANCELA_MONEX, " +
						   " B_REGISTRA_PLURIONE, " +
						   " B_CANCELA_PLURIONE, " +
						   " FH_REGISTRA_PLURIONE, " +
						   " FH_CANCELA_PLURIONE, " +
						   " ID_BANCO, " +
						   " ID_CUENTA_BANCO, " +
						   " DESC_BANCO, " +
						   " IMP_APORTACION, " +
						   " TX_NOTA, " +
						   " SIT_INVERSION, " +
						   " FH_INVERSION, " +
						   " TX_COMENTARIO_INVERSION, " +
						   " FOLIO_ORDEN, " +
						   " ID_REFERENCIA, " +
						   " NOM_CAJON " +
						   " FROM faho_aportacion_extr WHERE TX_REFERENCIA_1 = ABS('" +
						   contrato + "') AND B_REGISTRA_PLURIONE = 'V'";

			rst = stmt.executeQuery(query);

			int consultaAUtilizar = 0;
			if(((String)parametros.get("75")).equals("claveParticipante")){
				consultaAUtilizar = 2;
			}else{
				consultaAUtilizar = 3;
			}

			while (rst.next()) {
				ObjFahoAportacionExtr objFahoAportacionExtr = new ObjFahoAportacionExtr();
				String referencia3 = rst.getString("TX_REFERENCIA_2");
				String referencia2 = "";
					try{
						referencia2 = ("" + Math.abs(Double.parseDouble(referencia3))).substring(0,("" + Math.abs(Double.parseDouble(referencia3))).length()-2);

					}catch(Exception es){
						referencia2 = referencia3;
					}
                                objFahoAportacionExtr.setNombre("");
				objFahoAportacionExtr.setCveEntidad(rst.getString("CVE_ENTIDAD"));
				objFahoAportacionExtr.setIdTransaccion(rst.getInt(
					"ID_TRANSACCION"));
				objFahoAportacionExtr.setFOperacion(rst.getDate("F_OPERACION"));
				objFahoAportacionExtr.setFLiquidacion(rst.getDate(
					"F_LIQUIDACION"));
				objFahoAportacionExtr.setTxReferencia1(rst.getString(
					"ABS(TX_REFERENCIA_1)"));
				objFahoAportacionExtr.setTxReferencia2(referencia2);
				objFahoAportacionExtr.setBEnviaMonex(rst.getString(
					"B_ENVIA_MONEX"));
				objFahoAportacionExtr.setBCancelaMonex(rst.getString(
					"B_CANCELA_MONEX"));
				objFahoAportacionExtr.setFhEnviaMonex(rst.getDate(
					"FH_ENVIA_MONEX"));
				objFahoAportacionExtr.setFhCancelaMonex(rst.getDate(
					"FH_CANCELA_MONEX"));
				objFahoAportacionExtr.setBRegistraPlurione(rst.getString(
					"B_REGISTRA_PLURIONE"));
				objFahoAportacionExtr.setBCancelaPlurione(rst.getString(
					"B_CANCELA_PLURIONE"));
				objFahoAportacionExtr.setFhRegistraPlurione(rst.getDate(
					"FH_REGISTRA_PLURIONE"));
				objFahoAportacionExtr.setFhCancelaPlurione(rst.getDate(
					"FH_CANCELA_PLURIONE"));
				objFahoAportacionExtr.setIdBanco(rst.getInt("ID_BANCO"));
				objFahoAportacionExtr.setIdCuentaBanco(rst.getString(
					"ID_CUENTA_BANCO"));
				objFahoAportacionExtr.setDescBanco(rst.getString("DESC_BANCO"));
				objFahoAportacionExtr.setImpAportacion(rst.getFloat(
					"IMP_APORTACION"));
				objFahoAportacionExtr.setTxNota(rst.getString("TX_NOTA"));
				objFahoAportacionExtr.setSitInversion(rst.getString(
					"SIT_INVERSION"));
				objFahoAportacionExtr.setFhInversion(rst.getDate("FH_INVERSION"));
				objFahoAportacionExtr.setTxComentarioInversion(rst.getString(
					"TX_COMENTARIO_INVERSION"));
				objFahoAportacionExtr.setFolioOrden(rst.getInt("FOLIO_ORDEN"));
				objFahoAportacionExtr.setIdReferencia(rst.getInt(
					"ID_REFERENCIA"));
				objFahoAportacionExtr.setNomCajon(rst.getString("NOM_CAJON"));
				try{
				ps.setLong(1, Long.parseLong(referencia2));

				rst2 = ps.executeQuery();
				if (rst2.next()) {
					if(consultaAUtilizar==2){
						ps2.setString(1,referencia2.substring(0,referencia2.length() - 1));
						ps2.setInt(2, idGrupo);
						ps2.setString(3, plan);
						rst3 = ps2.executeQuery();
						if (rst3.next()) {
							objFahoAportacionExtr.setNombre(rst3.getString(1));
							objFahoAportacionExtr.setCuenta(rst3.getInt(2));
						}
					}else if(consultaAUtilizar==3){
						ps3.setInt(1, idGrupo);
						ps3.setString(2, plan);
						ps3.setLong(3,Long.parseLong(referencia2));
						rst3 = ps3.executeQuery();
						if (rst3.next()) {
							objFahoAportacionExtr.setNombre(rst3.getString(1));
							objFahoAportacionExtr.setCuenta(rst3.getInt(2));
						}
					}

                                        if(!objFahoAportacionExtr.getNombre().equals("")){
                                            listaIdentificados.addElement(objFahoAportacionExtr);
                                        }else{
                                            listaNoIdentificados.addElement(objFahoAportacionExtr);
                                        }
				}else {
					ps4.setInt(1, idGrupo);
					ps4.setString(2, referencia3);
					ps4.setString(3, plan);
					rst3 = ps4.executeQuery();
					if(rst3.next()){
						objFahoAportacionExtr.setNombre(rst3.getString(1));
						objFahoAportacionExtr.setCuenta(rst3.getInt(2));

						if(!objFahoAportacionExtr.getNombre().equals("")){
                                                    listaIdentificados.addElement(objFahoAportacionExtr);
                                                }else{
                                                    listaNoIdentificados.addElement(objFahoAportacionExtr);
                                                }
                                                
					}else{
						listaNoIdentificados.addElement(objFahoAportacionExtr);
					}
				}
				}catch(Exception e){
					listaNoIdentificados.addElement(objFahoAportacionExtr);
				}
				}

			resultados.put("listaIdentificados", listaIdentificados);
			resultados.put("listaNoIdentificados", listaNoIdentificados);
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
			returnConexion(conn, ps2, rst2, stmt);
			returnConexion(conn, ps3, rst3, stmt);
			returnConexion(conn, ps4, rst3, stmt);
		}
		return resultados;
	}

    public Hashtable obtenerFahoAportacionExtrsReporte(String contrato, int idGrupo, Hashtable parametros, String plan,String fechaIni, String fechaFin) throws SQLException,NamingException{

        Hashtable resultados = new Hashtable();
	ResultSet rst2 = null;
	ResultSet rst3 = null;
	PreparedStatement ps2 = null;
	PreparedStatement ps3 = null;
	PreparedStatement ps4 = null;
        PreparedStatement ps5 = null;
	String claveParticipante = "";

	try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT ABS(digito) FROM digitosVerificadores WHERE digito = ? AND estadoDeRegistro = 1");
            ps2 = conn.prepareStatement("SELECT participantes.nombreParticipante, cuentas.idCuenta FROM participantes,cuentas WHERE " +
					" participantes.claveParticipante = ? AND participantes.idGrupo = ? " +
					" AND participantes.estadoDeRegistro = 1 " +
					" AND participantes.idParticipante = cuentas.idParticipante " +
					" AND cuentas.estadoDeRegistro = 1 " +
					" AND cuentas.plan = ? " +
					" AND cuentas.estatus = 1 ");
            ps3 = conn.prepareStatement("SELECT participantes.nombreParticipante, cuentas.idCuenta FROM participantes,cuentas,digitosVerificadores WHERE " +
                                        " participantes.idGrupo = ? " +
					" AND participantes.estadoDeRegistro = 1 " +
					" AND participantes.idParticipante = cuentas.idParticipante " +
					" AND cuentas.estadoDeRegistro = 1 " +
					" AND cuentas.plan = ? " +
					" AND cuentas.estatus = 1 " +
					" AND digitosVerificadores.estadoDeRegistro = 1 " +
					" AND digitosVerificadores.idparticipante = participantes.idparticipante " +
					" AND digitosVerificadores.digito = ?");
            ps4 = conn.prepareStatement("SELECT participantes.nombreParticipante, cuentas.idCuenta FROM participantes,cuentas WHERE " +
					" participantes.idGrupo = ? " +
					" AND participantes.estadoDeRegistro = 1 " +
					" AND participantes.claveParticipante = ? " +
					" AND participantes.idParticipante = cuentas.idParticipante " +
					" AND cuentas.estadoDeRegistro = 1 " +
					" AND cuentas.plan = ? " +
					" AND cuentas.estatus = 1 ");

            Vector listaDepositos = new Vector();

            ps5 = conn.prepareStatement("SELECT " +
			   " CVE_ENTIDAD, " +
			   " ID_TRANSACCION, " +
			   " F_OPERACION, " +
			   " F_LIQUIDACION, " +
			   " ABS(TX_REFERENCIA_1), " +
			   " TX_REFERENCIA_2, " +
			   " B_ENVIA_MONEX, " +
			   " B_CANCELA_MONEX, " +
			   " FH_ENVIA_MONEX, " +
			   " FH_CANCELA_MONEX, " +
			   " B_REGISTRA_PLURIONE, " +
			   " B_CANCELA_PLURIONE, " +
			   " FH_REGISTRA_PLURIONE, " +
			   " FH_CANCELA_PLURIONE, " +
			   " ID_BANCO, " +
			   " ID_CUENTA_BANCO, " +
			   " DESC_BANCO, " +
			   " IMP_APORTACION, " +
			   " TX_NOTA, " +
			   " SIT_INVERSION, " +
			   " FH_INVERSION, " +
			   " TX_COMENTARIO_INVERSION, " +
			   " FOLIO_ORDEN, " +
			   " ID_REFERENCIA, " +
			   " NOM_CAJON " +
			   " FROM faho_aportacion_extr WHERE TX_REFERENCIA_1 = ABS(?) AND F_OPERACION BETWEEN ? AND ?");
            
            ps5.setString(1, contrato);
            ps5.setDate(2,new java.sql.Date(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaIni)));
            ps5.setDate(3,new java.sql.Date(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaFin)));

            rst = ps5.executeQuery();

            int consultaAUtilizar = 0;
            if(((String)parametros.get("75")).equals("claveParticipante")){
                consultaAUtilizar = 2;
            }else{
                consultaAUtilizar = 3;
            }

            while(rst.next()){
                ObjFahoAportacionExtr objFahoAportacionExtr = new ObjFahoAportacionExtr();
		String referencia3 = rst.getString("TX_REFERENCIA_2");
		String referencia2 = "";
		
                try{
                    referencia2 = ("" + Math.abs(Double.parseDouble(referencia3))).substring(0,("" + Math.abs(Double.parseDouble(referencia3))).length()-2);
		}catch(Exception es){
                    referencia2 = referencia3;
		}
                                
                objFahoAportacionExtr.setNombre("");
		objFahoAportacionExtr.setCveEntidad(rst.getString("CVE_ENTIDAD"));
		objFahoAportacionExtr.setIdTransaccion(rst.getInt("ID_TRANSACCION"));
                objFahoAportacionExtr.setFOperacion(rst.getDate("F_OPERACION"));
		objFahoAportacionExtr.setFLiquidacion(rst.getDate("F_LIQUIDACION"));
                objFahoAportacionExtr.setTxReferencia1(rst.getString("ABS(TX_REFERENCIA_1)"));
                objFahoAportacionExtr.setTxReferencia2(referencia2);
		objFahoAportacionExtr.setBEnviaMonex(rst.getString("B_ENVIA_MONEX"));
                objFahoAportacionExtr.setBCancelaMonex(rst.getString("B_CANCELA_MONEX"));
                objFahoAportacionExtr.setFhEnviaMonex(rst.getDate("FH_ENVIA_MONEX"));
                objFahoAportacionExtr.setFhCancelaMonex(rst.getDate("FH_CANCELA_MONEX"));
                objFahoAportacionExtr.setBRegistraPlurione(rst.getString("B_REGISTRA_PLURIONE"));
                objFahoAportacionExtr.setBCancelaPlurione(rst.getString("B_CANCELA_PLURIONE"));
                objFahoAportacionExtr.setFhRegistraPlurione(rst.getDate("FH_REGISTRA_PLURIONE"));
                objFahoAportacionExtr.setFhCancelaPlurione(rst.getDate("FH_CANCELA_PLURIONE"));
                objFahoAportacionExtr.setIdBanco(rst.getInt("ID_BANCO"));
                objFahoAportacionExtr.setIdCuentaBanco(rst.getString("ID_CUENTA_BANCO"));
                objFahoAportacionExtr.setDescBanco(rst.getString("DESC_BANCO"));
		objFahoAportacionExtr.setImpAportacion(rst.getFloat("IMP_APORTACION"));
                objFahoAportacionExtr.setTxNota(rst.getString("TX_NOTA"));
		objFahoAportacionExtr.setSitInversion(rst.getString("SIT_INVERSION"));
                objFahoAportacionExtr.setFhInversion(rst.getDate("FH_INVERSION"));
		objFahoAportacionExtr.setTxComentarioInversion(rst.getString("TX_COMENTARIO_INVERSION"));
                objFahoAportacionExtr.setFolioOrden(rst.getInt("FOLIO_ORDEN"));
		objFahoAportacionExtr.setIdReferencia(rst.getInt("ID_REFERENCIA"));
                objFahoAportacionExtr.setNomCajon(rst.getString("NOM_CAJON"));
		
                try{
                    ps.setLong(1, Long.parseLong(referencia2));

                    rst2 = ps.executeQuery();
                    if(rst2.next()){
                        if(consultaAUtilizar==2){
                            ps2.setString(1,referencia2.substring(0,referencia2.length() - 1));
                            ps2.setInt(2, idGrupo);
                            ps2.setString(3, plan);
                            rst3 = ps2.executeQuery();
			
                            if(rst3.next()){
                                objFahoAportacionExtr.setNombre(rst3.getString(1));
				objFahoAportacionExtr.setCuenta(rst3.getInt(2));
                            }
			}else if(consultaAUtilizar==3){
                            ps3.setInt(1, idGrupo);
                            ps3.setString(2, plan);
                            ps3.setLong(3,Long.parseLong(referencia2));
                            rst3 = ps3.executeQuery();
                            if(rst3.next()){
                                objFahoAportacionExtr.setNombre(rst3.getString(1));
				objFahoAportacionExtr.setCuenta(rst3.getInt(2));
                            }
			}

                        if(!objFahoAportacionExtr.getNombre().equals("")){
                            listaDepositos.addElement(objFahoAportacionExtr);
                        }else{
                            listaDepositos.addElement(objFahoAportacionExtr);
                        }
                    }else{
			ps4.setInt(1, idGrupo);
			ps4.setString(2, referencia3);
			ps4.setString(3, plan);
			rst3 = ps4.executeQuery();
			
                        if(rst3.next()){
                            objFahoAportacionExtr.setNombre(rst3.getString(1));
                            objFahoAportacionExtr.setCuenta(rst3.getInt(2));

                            if(!objFahoAportacionExtr.getNombre().equals("")){
                                listaDepositos.addElement(objFahoAportacionExtr);
                            }else{
                                listaDepositos.addElement(objFahoAportacionExtr);
                            }
                        }else{
                            listaDepositos.addElement(objFahoAportacionExtr);
			}
                    }
		}catch(Exception e){
                    listaDepositos.addElement(objFahoAportacionExtr);
		}
            }

            resultados.put("listaDepositos", listaDepositos);
	}catch (Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst2, stmt);
            returnConexion(conn, ps3, rst3, stmt);
            returnConexion(conn, ps4, rst3, stmt);
            returnConexion(conn, ps5, rst3, stmt);
	}
	return resultados;
    }
        
        
	public Vector obtenerActivas(String contrato) throws SQLException, NamingException {
		Vector listaActivas = new Vector();

		try {
			getConexion();
			stmt = conn.createStatement();

			String query =
				 "SELECT * FROM faho_aportacion_extr WHERE TX_REFERENCIA_1 = ABS('" + contrato + "') AND B_REGISTRA_PLURIONE = 'V'";
			rst = stmt.executeQuery(query);

			while (rst.next()) {
				ObjFahoAportacionExtr objFahoAportacionExtr = new
					ObjFahoAportacionExtr();

				objFahoAportacionExtr.setCveEntidad(rst.getString("CVE_ENTIDAD"));
				objFahoAportacionExtr.setIdTransaccion(rst.getInt(
					"ID_TRANSACCION"));
				objFahoAportacionExtr.setFOperacion(rst.getDate("F_OPERACION"));
				objFahoAportacionExtr.setFLiquidacion(rst.getDate(
					"F_LIQUIDACION"));
				objFahoAportacionExtr.setTxReferencia1(rst.getString(
					"TX_REFERENCIA_1"));
				objFahoAportacionExtr.setTxReferencia2(rst.getString(
					"TX_REFERENCIA_2"));
				objFahoAportacionExtr.setBEnviaMonex(rst.getString(
					"B_ENVIA_MONEX"));
				objFahoAportacionExtr.setBCancelaMonex(rst.getString(
					"B_CANCELA_MONEX"));
				objFahoAportacionExtr.setFhEnviaMonex(rst.getDate(
					"FH_ENVIA_MONEX"));
				objFahoAportacionExtr.setFhCancelaMonex(rst.getDate(
					"FH_CANCELA_MONEX"));
				objFahoAportacionExtr.setBRegistraPlurione(rst.getString(
					"B_REGISTRA_PLURIONE"));
				objFahoAportacionExtr.setBCancelaPlurione(rst.getString(
					"B_CANCELA_PLURIONE"));
				objFahoAportacionExtr.setFhRegistraPlurione(rst.getDate(
					"FH_REGISTRA_PLURIONE"));
				objFahoAportacionExtr.setFhCancelaPlurione(rst.getDate(
					"FH_CANCELA_PLURIONE"));
				objFahoAportacionExtr.setIdBanco(rst.getInt("ID_BANCO"));
				objFahoAportacionExtr.setIdCuentaBanco(rst.getString(
					"ID_CUENTA_BANCO"));
				objFahoAportacionExtr.setDescBanco(rst.getString("DESC_BANCO"));
				objFahoAportacionExtr.setImpAportacion(rst.getFloat(
					"IMP_APORTACION"));
				objFahoAportacionExtr.setTxNota(rst.getString("TX_NOTA"));
				objFahoAportacionExtr.setSitInversion(rst.getString(
					"SIT_INVERSION"));
				objFahoAportacionExtr.setFhInversion(rst.getDate("FH_INVERSION"));
				objFahoAportacionExtr.setTxComentarioInversion(rst.getString(
					"TX_COMENTARIO_INVERSION"));
				objFahoAportacionExtr.setFolioOrden(rst.getInt("FOLIO_ORDEN"));
				objFahoAportacionExtr.setIdReferencia(rst.getInt(
					"ID_REFERENCIA"));
				objFahoAportacionExtr.setNomCajon(rst.getString("NOM_CAJON"));
				listaActivas.add(objFahoAportacionExtr);
			}

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector obtenerActivas()";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return listaActivas;
	}

        //SECCION DISPERSIONES
        	public Hashtable obtenerEstatusDispersiones(int folio, String contratoDefinido) throws SQLException, NamingException {

                Hashtable resultado = new Hashtable();

                Vector participantes = new Vector();
                String contrato = "";
                String fechaDispersion = "";

		try {
			getConexion();
			stmt = conn.createStatement();

			String query = "SELECT REF_NUM_CONTRATO, FH_DISPERSION FROM vw_faho_bit_dispersion WHERE vw_faho_bit_dispersion.FOLIO = " + folio;
			rst = stmt.executeQuery(query);

			if(rst.next()) {
				contrato = rst.getString("REF_NUM_CONTRATO");
                                fechaDispersion = rst.getString("FH_DISPERSION");
			}

                        if(contratoDefinido.trim().equals(contrato.trim())){
                        
                            query = "SELECT NOM_BENEFICIARIO,IMP_DISPERSION,CLABE_CUENTA,NOM_BANCO,DESC_SITUACION,DESC_DISPERSION FROM vw_faho_bit_dispersion WHERE vw_faho_bit_dispersion.FOLIO = " + folio;
                            rst = stmt.executeQuery(query);

                            while(rst.next()) {
                                ObjDetalleDispersion odd = new ObjDetalleDispersion();
                                odd.setNombreBeneficiaro(rst.getString("NOM_BENEFICIARIO"));
                                odd.setImporte(rst.getDouble(("IMP_DISPERSION")));
                                odd.setCuentaClabe(rst.getString("CLABE_CUENTA"));
                                odd.setBanco(rst.getString("NOM_BANCO"));
                                odd.setSituacion(rst.getString("DESC_SITUACION"));
                                odd.setDescripcion(rst.getString("DESC_DISPERSION"));
                                participantes.addElement(odd);
                            }
                        
                        }

                        resultado.put("participantes", participantes);
                        resultado.put("contrato", contrato);
                        resultado.put("fechaDispersion", fechaDispersion);

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtenerEstatusDispersiones(" + folio + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return resultado;
	}

}
