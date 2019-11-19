package sis.mbd;

import java.rmi.RemoteException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;
import javax.naming.NamingException;
import sis.dat.*;
import sis.neg.*;
import sis.obj.*;

public class MbdParticipantes extends Mbd {

	public MbdParticipantes() throws NamingException {
		super();
	}

	public ObjParticipante buscaParticipante(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
                    ps = conn.prepareStatement("SELECT p.idGrupo,p.idParticipante,p.claveParticipante,p.nombreParticipante,p.rfc,p.loginParticipante,p.passwordParticipante,p.fechaDeIngreso,p.idStatus,p.salarioBruto,p.salarioNeto,p.passwordOriginal,p.clabe,p.spei,c.idCuenta " +
                                                "FROM participantes p, cuentas c WHERE p.estadoDeRegistro = 1 AND p.idParticipante = ?" +
                                                " AND  p.idParticipante = c.idParticipante AND c.estadoDeRegistro = 1");
                    ps.setInt(1, idParticipante);
                    rst = ps.executeQuery();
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
			String metodo = "ObjParticipante buscaParticipante(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}

	public ObjParticipante buscaParticipantePorCuenta(int idCuenta) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
							  "FROM participantes,cuentas WHERE " +
							  "participantes.estadoDeRegistro = 1 AND " +
							  "participantes.idParticipante = cuentas.idParticipante AND " +
							  "cuentas.idCuenta= " + idCuenta +
							  " AND cuentas.estadoDeRegistro = 1");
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
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipantePorCuenta(" + idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}

	public ObjParticipante buscaParticipantePorClave(String claveParticipante,int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			/* Select modificado por Carlos Olaguibert 18/junio/2008
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									" FROM participantes WHERE estadoDeRegistro = 1 AND claveParticipante='" + claveParticipante + "' AND idGrupo =" + idGrupo );
			*/
			rst = stmt.executeQuery("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto " +
									    "FROM participantes, cuentas "+
										"WHERE participantes.estadoDeRegistro = 1 "+
										     "AND participantes.claveParticipante= '" + claveParticipante + "' " +
											 "AND participantes.idGrupo = " + idGrupo + " " +
											 "AND cuentas.idparticipante = participantes.idparticipante " +
											 "AND cuentas.estatus = 1 "+
											 "AND cuentas.estadoderegistro = 1 ");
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
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipantePorClave(" + claveParticipante + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}
        
        public ObjParticipante buscaIdParticipanteYCuentaPorClave(String claveParticipante,int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idParticipante, cuentas.idCuenta " +
									    "FROM participantes, cuentas "+
										"WHERE participantes.estadoDeRegistro = 1 "+
										     "AND participantes.claveParticipante= '" + claveParticipante + "' " +
											 "AND participantes.idGrupo = " + idGrupo + " " +
											 "AND cuentas.idparticipante = participantes.idparticipante " +
											 "AND cuentas.estatus = 1 "+
											 "AND cuentas.estadoderegistro = 1 ");
			if (rst.next()) {
				objParticipante = new ObjParticipante();
				objParticipante.setIdParticipante(rst.getInt(1));
				objParticipante.setIdCuenta(rst.getInt(2));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipantePorClave(" + claveParticipante + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}

	public boolean buscaClaveParticipante(String claveParticipante,int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									"FROM participantes WHERE estadoDeRegistro = 1 AND claveParticipante='" + claveParticipante + "' AND idGrupo =" + idGrupo );
			if (rst.next()) {
				existe = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean buscaClaveParticipante(" + claveParticipante + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public boolean buscaParticipante(String login) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									"FROM participantes WHERE estadoDeRegistro = 1 AND loginParticipante = '" + login + "'");
			if (rst.next()) {
				existe = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean buscaParticipante(" + login + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public boolean buscaIdParticipante(String id) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									"FROM participantes WHERE estadoDeRegistro = 1 AND idParticipante = '" + id + "'");
			if (rst.next()) {
				existe = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "buscaIdParticipante(" + id + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

        
	public boolean buscaIdParticipanteActivo(String id, String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
                    
                    String consultaPatron = "";
                
                    if(null != patronClasificacion){
                        consultaPatron = " AND p.passwordOriginal LIKE '" + patronClasificacion + "%' ";
                    }
                    
			rst = stmt. executeQuery("SELECT idCuenta FROM cuentas, participantes p WHERE idParticipante = '" + id + "' AND estadoDeRegistro = 1 AND estatus = 1 "
                                                + " AND p.idParticipante = cuentas.idParticipante AND p.estadoDeRegistro = 1 " + consultaPatron);
			if (rst.next()) {
				existe = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "buscaIdParticipante(" + id + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}
        
    public Hashtable buscaParticipantesActivosporId(int idGrupo,String plan) throws SQLException, NamingException{
        getConexion();
        stmt = conn.createStatement();

	Hashtable resultado = new Hashtable();
        try{
            rst = stmt. executeQuery("SELECT cuentas.idParticipante FROM participantes,cuentas WHERE participantes.idGrupo = " + idGrupo + 
                    " AND participantes.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = " + plan);
            while(rst.next()){
                resultado.put(rst.getString(1),rst.getString(1));
            }
        }catch (Exception e){
            e.printStackTrace();
            String metodo = "buscaParticipantesActivosporId(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo );
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
        return resultado;
    }        
    
    public Hashtable buscaParticipantesActivosporClave(int idGrupo,String plan) throws SQLException, NamingException{
        getConexion();
        stmt = conn.createStatement();

	Hashtable resultado = new Hashtable();
        try{
            rst = stmt. executeQuery("SELECT participantes.claveParticipante FROM participantes,cuentas WHERE participantes.idGrupo = " + idGrupo + 
                    " AND participantes.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante " +
                    " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = " + plan);
            while(rst.next()){
                resultado.put(rst.getString(1),rst.getString(1));
            }
        }catch (Exception e){
            e.printStackTrace();
            String metodo = "buscaParticipantesActivosporClave(" + idGrupo + ")";
            throw new SQLException("\n Error BD: " + metodo );
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
        return resultado;
    }       

	public boolean buscaClaveParticipante(int clave, int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									"FROM participantes WHERE estadoDeRegistro = 1 AND claveParticipante=" + clave + " AND idGrupo = " + idGrupo);
			if (rst.next()) {
				existe = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "buscaClaveParticipante(" + clave + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public String traeLogin(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		String login = null;
		try {
			rst = stmt.executeQuery("SELECT loginParticipante FROM participantes WHERE estadoDeRegistro = 1 AND idParticipante = " + idParticipante);
			if (rst.next()) {
				login = rst.getString(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "String traeLogin(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return login;
	}
        
        
        public Hashtable traerLosBancos() throws SQLException, NamingException,RemoteException{
            Hashtable hashtable = new Hashtable();
            getConexion();
            try {
                stmt = conn.createStatement();
                rst =stmt.executeQuery("SELECT ID_INSTITUCION,NOM_INSTITUCION FROM CATALOGO_BANCOS WHERE ESTADO_DE_REGISTRO = 1");
                while(rst.next()){
                   String idInstitucion = String.valueOf(rst.getInt(1));
                   String nombreInstitucion = rst.getString(2);
                   hashtable.put(idInstitucion, nombreInstitucion);
                }
            } catch (Exception ex) {
                
            } finally {
                returnConexion(conn, ps, rst, stmt);
            }
            
            return hashtable;
        }
        
        
        public Hashtable traerLosBancosPorNombre() throws SQLException, NamingException,RemoteException{
            Hashtable hashtable = new Hashtable();
            getConexion();
            try {
                stmt = conn.createStatement();
                rst =stmt.executeQuery("SELECT ID_INSTITUCION,NOM_INSTITUCION FROM CATALOGO_BANCOS WHERE ESTADO_DE_REGISTRO = 1");
                while(rst.next()){
                   String idInstitucion = String.valueOf(rst.getInt(1));
                   String nombreInstitucion = rst.getString(2);
                   hashtable.put(nombreInstitucion, idInstitucion);
                }
            } catch (Exception ex) {
                
            } finally {
                returnConexion(conn, ps, rst, stmt);
            }
            
            return hashtable;
        }


	public boolean existeOtroLoginIgual(String login, int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			rst = stmt.executeQuery("SELECT loginParticipante FROM participantes WHERE estadoDeRegistro = 1 AND loginParticipante = '" + login + "' AND idParticipante <>" + idParticipante);
			if (rst.next()) {
				existe = true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "boolean existeOtroLoginIgual(" + login + "," + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public ObjParticipante buscaParticipante(String login, String password) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			password = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(password);
			rst = stmt.executeQuery("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto, " +
							  "participantes.passwordOriginal, cuentas.idCuenta " +
							  "FROM participantes,cuentas WHERE " +
                                                          " participantes.idParticipante = cuentas.idParticipante AND " +
                                                          " cuentas.estadoDeRegistro = 1 AND " +
                                                          " cuentas.estatus = 1 AND participantes.estadoDeRegistro = 1 AND participantes.loginParticipante = '" + login + "' AND participantes.passwordParticipante = '" + password + "'");
			
             if(rst.next()) {

                    objParticipante = new ObjParticipante();
                    objParticipante.setIdGrupo(rst.getInt(1));
                    objParticipante.setIdParticipante(rst.getInt(2));
                    objParticipante.setClave(rst.getString(3));
                    objParticipante.setNombre(rst.getString(4));
                    objParticipante.setRfc(rst.getString(5));
                    objParticipante.setLogin(rst.getString(6));
                    objParticipante.setPassword(rst.getString(7));
                    objParticipante.setFechaIngreso(rst.getLong(8));
                    objParticipante.setSalarioBruto(rst.getDouble(10));
                    objParticipante.setSalarioNeto(rst.getDouble(11));
                    objParticipante.setPasswordOriginal(rst.getString(12));
                    objParticipante.setIdCuenta(rst.getInt(13));
			}

		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipante(" + login + "," + password + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}

	public ObjParticipante buscaParticipanteConGrupo(String login, String password, String idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			password = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(password);
			rst = stmt.executeQuery("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto " +
							  "FROM participantes,cuentas WHERE " +
                                                          " participantes.idParticipante = cuentas.idParticipante AND " +
                                                          " cuentas.estadoDeRegistro = 1 AND " +
                                                          " cuentas.estatus = 1 AND participantes.estadoDeRegistro = 1 AND participantes.loginParticipante = '" + login + "' AND participantes.passwordParticipante = '" + password + "' AND idGrupo = " + idGrupo);
			
             if(rst.next()) {

                    objParticipante = new ObjParticipante();
                    objParticipante.setIdGrupo(rst.getInt(1));
                    objParticipante.setIdParticipante(rst.getInt(2));
                    objParticipante.setClave(rst.getString(3));
                    objParticipante.setNombre(rst.getString(4));
                    objParticipante.setRfc(rst.getString(5));
                    objParticipante.setLogin(rst.getString(6));
                    objParticipante.setPassword(rst.getString(7));
                    objParticipante.setFechaIngreso(rst.getLong(8));
                    objParticipante.setSalarioBruto(rst.getDouble(10));
                    objParticipante.setSalarioNeto(rst.getDouble(11));
			}


		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipante(" + login + "," + password + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}
        
	public int[] buscaIdParticipantesActivos(int idParticipante, int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int identificadores[] = null;
		try {

			rst = stmt.executeQuery("SELECT COUNT(idParticipante) FROM participantes WHERE participantes.loginparticipante IN (SELECT loginparticipante FROM participantes WHERE idParticipante = " + idParticipante + " AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo + ") AND estadoDeRegistro = 1 AND idGrupo =" + idGrupo);

            if(rst.next()){
                identificadores = new int[rst.getInt(1)];
            }

   			rst = stmt.executeQuery("SELECT idParticipante FROM participantes WHERE participantes.loginparticipante IN (SELECT loginparticipante FROM participantes WHERE idParticipante = " + idParticipante + " AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo + ") AND estadoDeRegistro = 1 AND idGrupo =" + idGrupo);
            int i=0;
            while(rst.next()){
                identificadores[i] = rst.getInt(1);
                i++;
            }


		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return identificadores;
	}

	public Vector traerTodosLosParticipantes() throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {

			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									"FROM participantes WHERE estadoDeRegistro = 1");
			while (rst.next()) {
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
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantes()";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	public Vector traerTodosLosParticipantes(String[] lista) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			for (int i = 0; i < lista.length; i++) {
				rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
										"FROM participantes WHERE estadoDeRegistro = 1 AND idParticipante = " + lista[i]);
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
					administradores.addElement(objParticipante);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantes(String[] lista)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	public Vector traerListaParticipantesGrupoPaginado(int idGrupo, String plan, int pagina, int tamanioDePagina, String orden, String estatus) throws SQLException, NamingException {
			getConexion();

			stmt = conn.createStatement();

			Vector administradores = new Vector();
			ObjListaParticipantes objListaParticipantes = null;
			String query = "SELECT * FROM( SELECT idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus,loginParticipante,passwordParticipante,clabe,valor, rownum rn"+
					" FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus,participantes.loginParticipante,participantes.passwordParticipante,participantes.clabe,informacionParticipantes.valor "+
					" FROM participantes,cuentas,informacionParticipantes WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN(" + estatus + ") AND cuentas.plan = "+ plan + " AND cuentas.estadoDeRegistro = 1 " +
                    " AND participantes.idparticipante  = informacionParticipantes.idparticipante(+) AND informacionParticipantes.id_tipo(+) = 2 AND informacionParticipantes.estadoderegistro(+) = 1 ORDER BY participantes." + orden + "))"+
					" WHERE rn >= " + pagina * tamanioDePagina + " AND rn <= " + ((pagina * tamanioDePagina)+tamanioDePagina);

			try {
				rst = stmt.executeQuery(query);
				while (rst.next()) {
					objListaParticipantes = new ObjListaParticipantes();
					objListaParticipantes.setIdParticipante(rst.getInt(1));
					objListaParticipantes.setNombre(rst.getString(2));
					objListaParticipantes.setClaveParticipante(rst.getString(3));
					objListaParticipantes.setEstatus(rst.getInt(4));
					objListaParticipantes.setIdCuenta(rst.getInt(5));
					objListaParticipantes.setEstatusCuenta(rst.getInt(6));
                    objListaParticipantes.setLogin(rst.getString(7));
                    objListaParticipantes.setPassword(rst.getString(8));
                    objListaParticipantes.setClabe(rst.getString("clabe"));
                    objListaParticipantes.setBanco(rst.getString("valor"));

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

	public Vector traerListaParticipantesGrupoPaginadoSeg(int idGrupo, String plan, int pagina, int tamanioDePagina, String orden, String estatus,String patronClasificacion) throws SQLException, NamingException {
			getConexion();

			stmt = conn.createStatement();

			Vector administradores = new Vector();
			ObjListaParticipantes objListaParticipantes = null;
			String query = "SELECT * FROM( SELECT idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus,loginParticipante,passwordParticipante,clabe,valor, rownum rn"+
					" FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus,participantes.loginParticipante,participantes.passwordParticipante,participantes.clabe,informacionParticipantes.valor "+
					" FROM participantes,cuentas,informacionParticipantes WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN(" + estatus + ") AND cuentas.plan = "+ plan + " AND cuentas.estadoDeRegistro = 1 " +
                    " AND participantes.idparticipante  = informacionParticipantes.idparticipante(+) AND informacionParticipantes.id_tipo(+) = 2 AND informacionParticipantes.estadoderegistro(+) = 1 ORDER BY participantes." + orden + "))"+
					" WHERE rn >= " + pagina * tamanioDePagina + " AND rn <= " + ((pagina * tamanioDePagina)+tamanioDePagina);

			try {
				rst = stmt.executeQuery(query);
				while (rst.next()) {
					objListaParticipantes = new ObjListaParticipantes();
					objListaParticipantes.setIdParticipante(rst.getInt(1));
					objListaParticipantes.setNombre(rst.getString(2));
					objListaParticipantes.setClaveParticipante(rst.getString(3));
					objListaParticipantes.setEstatus(rst.getInt(4));
					objListaParticipantes.setIdCuenta(rst.getInt(5));
					objListaParticipantes.setEstatusCuenta(rst.getInt(6));
                    objListaParticipantes.setLogin(rst.getString(7));
                    objListaParticipantes.setPassword(rst.getString(8));
                    objListaParticipantes.setClabe(rst.getString("clabe"));
                    objListaParticipantes.setBanco(rst.getString("valor"));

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


	public Vector traerListaParticipantesGrupoPaginado(int idGrupo, String plan, int pagina, int tamanioDePagina, String criterioDeBusqueda, String criterio, String orden,String estatus) throws SQLException, NamingException {
		getConexion();

		stmt = conn.createStatement();
		String query = null;
		Vector administradores = new Vector();
		ObjListaParticipantes objListaParticipantes = null;

		if(criterioDeBusqueda.equals("porNombre"))
		{
			query = "SELECT * FROM( SELECT idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus, rownum rn"+
					" FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus"+
					" FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND UPPER(participantes.nombreparticipante) LIKE '"+criterio+"%' AND participantes.idGrupo = " + idGrupo +
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN(" + estatus + ") AND cuentas.plan = "+ plan +" AND cuentas.estadoDeRegistro = 1 ORDER BY participantes." + orden + "))"+
					" WHERE rn >= " + pagina * tamanioDePagina + " AND rn <= " + ((pagina * tamanioDePagina)+tamanioDePagina);

		}
		else if(criterioDeBusqueda.equals("porClave"))
		{
			query = "SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus FROM participantes,cuentas "+
					"WHERE participantes.estadoDeRegistro = 1 AND participantes.claveParticipante = '"+criterio+"' AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN(" + estatus + ") AND cuentas.estadoDeRegistro = 1 "+
					"AND cuentas.plan = "+plan;

		}

		if(query != null)
		{
			try {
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
				returnConexion(conn, ps, rst, stmt);
			}
		}else
			returnConexion(conn, ps, rst, stmt);
		return administradores;
	}

	public Vector traerListaParticipantesGrupoPaginadoSeg(int idGrupo, String plan, int pagina, int tamanioDePagina, String criterioDeBusqueda, String criterio, String orden,String estatus,String patronClasificacion) throws SQLException, NamingException {
		getConexion();

		stmt = conn.createStatement();
		String query = null;
		Vector administradores = new Vector();
		ObjListaParticipantes objListaParticipantes = null;

		if(criterioDeBusqueda.equals("porNombre"))
		{
			query = "SELECT * FROM( SELECT idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus, rownum rn"+
					" FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus"+
					" FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND UPPER(participantes.nombreparticipante) LIKE '"+criterio+"%' AND participantes.idGrupo = " + idGrupo + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN(" + estatus + ") AND cuentas.plan = "+ plan +" AND cuentas.estadoDeRegistro = 1 ORDER BY participantes." + orden + "))"+
					" WHERE rn >= " + pagina * tamanioDePagina + " AND rn <= " + ((pagina * tamanioDePagina)+tamanioDePagina);

		}
		else if(criterioDeBusqueda.equals("porClave"))
		{
			query = "SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus FROM participantes,cuentas "+
					"WHERE participantes.estadoDeRegistro = 1 AND participantes.claveParticipante = '"+criterio+"' AND participantes.idGrupo = "+idGrupo  + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN(" + estatus + ") AND cuentas.estadoDeRegistro = 1 "+
					"AND cuentas.plan = "+plan;

		}

		if(query != null)
		{
			try {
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
				returnConexion(conn, ps, rst, stmt);
			}
		}else
			returnConexion(conn, ps, rst, stmt);
		return administradores;
	}

	public Vector traerTodosLosParticipantesDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei, participantes.passwordOriginal " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' ORDER BY participantes.nombreparticipante ASC");
			while (rst.next()) {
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
				objParticipante.setSpei(rst.getString(12));
                                objParticipante.setPasswordOriginal(rst.getString(13));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,null,rst,stmt);
		}
		return administradores;
	}

        public Vector traerParticipantesActDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException {
            System.out.println("EMPIEZA EL METODO traerParticipantesActDeUnGrupo");
		getConexion();
                System.out.println("traerParticipantesActDeUnGrupo DESPUÉS DE GETCONEXION");
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
                System.out.println("ANTES DEL SELECT DE traerParticipantesActDeUnGrupo");
		try {
                    System.out.println("DENTRO DEL TRY DE traerParticipantesActDeUnGrupo");
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei, participantes.passwordOriginal, participantes.CLABE " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' AND cuentas.estatus = 1 ORDER BY participantes.nombreparticipante ASC");
                        System.out.println("DESPUES DE LA CONSULTA traerParticipantesActDeUnGrupo");
			while (rst.next()) {
                            System.out.println("DENTRO DEL WHILE DE traerParticipantesActDeUnGrupo");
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
				objParticipante.setSpei(rst.getString(12));
                                objParticipante.setPasswordOriginal(rst.getString(13));
                                objParticipante.setClabe(rst.getString(14));
				administradores.addElement(objParticipante);
                                System.out.println("ELEMENTOS  DE traerParticipantesActDeUnGrupo "+objParticipante.getClave());
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,null,rst,stmt);
		}
		return administradores;
	}
        
        public Hashtable traerNombreBancos(int idGrupo) throws SQLException,NamingException,RemoteException{
            Hashtable listaBancos = new Hashtable();
            getConexion();
            stmt = conn.createStatement();
            try {
                rst = stmt.executeQuery("SELECT par.IDPARTICIPANTE, cat.NOM_INSTITUCION  " +
                    "     FROM INFORMACIONPARTICIPANTES inf, PARTICIPANTES par, CUENTAS cu , CATALOGO_BANCOS cat" +
                    "          WHERE inf.IDPARTICIPANTE = par.IDPARTICIPANTE AND cu.IDPARTICIPANTE = par.IDPARTICIPANTE  " +
                    "          AND inf.VALOR = cat.ID_INSTITUCION AND inf.ID_TIPO = 2 AND par.IDGRUPO = " + idGrupo +
                    "          AND cu.ESTATUS = 1 AND par.ESTADODEREGISTRO = 1 AND cu.ESTADODEREGISTRO = 1");
            
                while(rst.next()){
                    String idParticipante = String.valueOf(rst.getInt(1));
                    listaBancos.put(idParticipante, rst.getString(2));
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            } finally {
                returnConexion(conn, ps, rst, stmt);
            }
            
            return listaBancos;
        }

	public Vector traerTodosLosParticipantesDeUnGrupoEstatus(int idGrupo, String plan,String estatus) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei, participantes.passwordOriginal " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus IN("+ estatus +") AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' ORDER BY participantes.nombreparticipante ASC");
			while (rst.next()) {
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
				objParticipante.setSpei(rst.getString(12));
                                objParticipante.setPasswordOriginal(rst.getString(13));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,null,rst,stmt);
		}
		return administradores;
	}

	public Vector traerTodosLosParticipantesDeUnGrupoSeg(int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei, participantes.passwordOriginal " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' ORDER BY participantes.nombreparticipante ASC");
			while (rst.next()) {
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
				objParticipante.setSpei(rst.getString(12));
                                objParticipante.setPasswordOriginal(rst.getString(13));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupoSeg(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,null,rst,stmt);
		}
		return administradores;
	}

	public Vector traerParticipantesActDeUnGrupoSeg(int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei, participantes.passwordOriginal " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' AND cuentas.estatus = 1 ORDER BY participantes.nombreparticipante ASC");
			while (rst.next()) {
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
				objParticipante.setSpei(rst.getString(12));
                                objParticipante.setPasswordOriginal(rst.getString(13));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupoSeg(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,null,rst,stmt);
		}
		return administradores;
	}

    public Vector participantesBaseDePrestamos(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' AND participantes.nombreparticipante NOT LIKE '%prestamo%' ORDER BY participantes.nombreparticipante ASC");
			while (rst.next()) {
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
				objParticipante.setSpei(rst.getString(12));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,null,rst,stmt);
		}
		return administradores;
	}

	public Vector [] traerTodosLosParticipantesYcuentasDeUnGrupoFiltro(int idGrupo, String plan,ArrayList arrayIds) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();
		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;
		StringBuffer query =new StringBuffer() ;
		try {
			query.append("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante,");
			query.append("participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus,");
			query.append(" participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha ");
			query.append("FROM participantes,cuentas,((select idcuenta, null as fecha from ((select idcuenta from participantes, cuentas ");
			query.append("WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND ");
			query.append("cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+") ");
			query.append("minus (select idcuenta from movimientos)))");
			query.append("union ");
			query.append("SELECT idcuenta,max(fecha) as fecha FROM movimientos GROUP BY idcuenta order by idcuenta) s WHERE participantes.estadoDeRegistro = 1 AND ");
			query.append("participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND ");
			query.append("cuentas.plan = "+plan+"  and cuentas.idcuenta = s.idcuenta ");
		// si hay id participantes
		if(arrayIds.size()>0){
			query.append("AND participantes.idParticipante in(");
			for(int i=0;i<arrayIds.size();i++){
			query.append(arrayIds.get(i));
			if(i==arrayIds.size()-1){
			continue;
			}else{
				query.append(",");
			}
			}
			query.append(")");
		}
			query.append(" ORDER BY participantes.nombreparticipante ASC");
			//System.out.println("query:"+query.toString());

			rst = stmt.executeQuery(query.toString());

			while (rst.next()) {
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
				//Agrega Participante
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				//Agrega Cuenta
				administradores[1].addElement(objCuenta);
				//Agrega fecha ultimo movimiento
				administradores[2].addElement(new Long(rst.getLong(16)));
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerTodosLosParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}
	/* Metodo agregado por Carlos Olaguibert el dia 30 de abril del 2008
		 */
	/**
		 * Metodo que devuelve los datos de todas las cuentas y los participantes
		 * de un grupo dado
	 * */
	public Vector [] traerTodosLosParticipantesYcuentasDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		ps = conn.prepareStatement("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
								          "FROM participantes,cuentas,((select idcuenta, null as fecha "+
										                                    "from ((select idcuenta "+
																			          "from participantes, cuentas "+
																					  "WHERE participantes.estadoDeRegistro = 1 "+
																					  "AND participantes.idGrupo = ? "+
																					  "AND participantes.idParticipante = cuentas.idParticipante "+
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																					        "from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																							       "AND p.idParticipante = c.idParticipante " +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																			          ") "+
																       ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																	           "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																			         "AND p.idparticipante = c.idparticipante "+
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE participantes.estadoDeRegistro = 1 "+
											       "AND participantes.idGrupo = ? "+
											       "AND participantes.idParticipante = cuentas.idParticipante "+
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND participantes.estadoderegistro = 1 "+
												   "AND cuentas.estatus = 1  "+
												   "AND cuentas.plan = ?  "+
												   "and cuentas.idcuenta = s.idcuenta "+
											"ORDER BY participantes.nombreparticipante ASC ");
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);

		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();
		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;
		try {
			rst =  ps.executeQuery();
						 /*stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
									"FROM participantes,cuentas,((select idcuenta, null as fecha from ((select idcuenta from participantes, cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+") "+
									"minus " +
									"(select idcuenta from movimientos))) "+
									"union "+
									"SELECT idcuenta,max(fecha) as fecha FROM movimientos GROUP BY idcuenta order by idcuenta) s WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+"  and cuentas.idcuenta = s.idcuenta ORDER BY participantes.nombreparticipante ASC");*/

			while (rst.next()) {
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
				//Agrega Participante
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				//Agrega Cuenta
				administradores[1].addElement(objCuenta);
				//Agrega fecha ultimo movimiento
				administradores[2].addElement(new Long(rst.getLong(16)));
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerTodosLosParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}
        
	public Vector [] traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(int idGrupo, String plan,String orden) throws SQLException, NamingException {
		getConexion();
		ps = conn.prepareStatement("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
								          "FROM participantes,cuentas,((select idcuenta, null as fecha "+
										                                    "from ((select idcuenta "+
																			          "from participantes, cuentas "+
																					  "WHERE participantes.estadoDeRegistro = 1 "+
																					  "AND participantes.idGrupo = ? "+
																					  "AND participantes.idParticipante = cuentas.idParticipante "+
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																					        "from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																							       "AND p.idParticipante = c.idParticipante " +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																			          ") "+
																       ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																	           "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																			         "AND p.idparticipante = c.idparticipante "+
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE participantes.estadoDeRegistro = 1 "+
											       "AND participantes.idGrupo = ? "+
											       "AND participantes.idParticipante = cuentas.idParticipante "+
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND participantes.estadoderegistro = 1 "+
												   "AND cuentas.estatus = 1  "+
												   "AND cuentas.plan = ?  "+
												   "and cuentas.idcuenta = s.idcuenta "+
											"ORDER BY participantes." + orden);
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);

		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();
		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;
		try {
			rst =  ps.executeQuery();
						 /*stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
									"FROM participantes,cuentas,((select idcuenta, null as fecha from ((select idcuenta from participantes, cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+") "+
									"minus " +
									"(select idcuenta from movimientos))) "+
									"union "+
									"SELECT idcuenta,max(fecha) as fecha FROM movimientos GROUP BY idcuenta order by idcuenta) s WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+"  and cuentas.idcuenta = s.idcuenta ORDER BY participantes.nombreparticipante ASC");*/

			while (rst.next()) {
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
				//Agrega Participante
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				//Agrega Cuenta
				administradores[1].addElement(objCuenta);
				//Agrega fecha ultimo movimiento
				administradores[2].addElement(new Long(rst.getLong(16)));
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerTodosLosParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}
        
	/* Metodo agregado por Jorge Luis el dia 13 de mayo del 2008
		 */
		/**
			 * Metodo que devuelve los datos de todas las cuentas y los participantes
			 * de un grupo dado por gaginas
	 * */
	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltro(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds) throws SQLException, NamingException {
		getConexion();
		StringBuffer query =new StringBuffer();
		query.append( "SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ("+
									"SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
										  "FROM participantes,cuentas,((select idcuenta, null as fecha "+
																			"from ((select idcuenta "+
																					  "from participantes, cuentas "+
																					  "WHERE participantes.estadoDeRegistro = 1 "+
																					  "AND participantes.idGrupo = ? "+
																					  "AND participantes.idParticipante = cuentas.idParticipante "+
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																							"from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																								   "AND p.idParticipante = c.idParticipante " +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																					  ") "+
																	   ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																			   "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																					 "AND p.idparticipante = c.idparticipante "+
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE participantes.estadoDeRegistro = 1 "+
												   "AND participantes.idGrupo = ? "+
												   "AND participantes.idParticipante = cuentas.idParticipante "+
												   "AND cuentas.estatus = 1 "+
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND participantes.estadoderegistro = 1 "+
												   "AND cuentas.plan = ?  "+
												   "and cuentas.idcuenta = s.idcuenta ");
			if (arrayIds.size() > 0) {
			  query.append("AND cuentas.idParticipante in(");
			  for (int i = 0; i < arrayIds.size(); i++) {
				  query.append(arrayIds.get(i));
				  if (i == arrayIds.size() - 1) {
					  continue;
				  } else {
					  query.append(",");
				  }
			  }
			  query.append(")");
		  }
		query.append(" ORDER BY participantes.nombreparticipante ASC) a) where rn >= ? AND rn <= ? ");
		ps = conn.prepareStatement(query.toString());
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);
		ps.setInt(9,pagInicio);
		ps.setInt(10,pagFinal);

		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();

		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;

		try {
		rst = ps.executeQuery();
			while (rst.next()) {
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
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				administradores[1].addElement(objCuenta);
				administradores[2].addElement(new Long(rst.getLong(16)));

			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}

	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String orden) throws SQLException, NamingException {
		getConexion();
		StringBuffer query =new StringBuffer();
		query.append( "SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ("+
									"SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
										  "FROM participantes,cuentas,((select idcuenta, null as fecha "+
																			"from ((select idcuenta "+
																					  "from participantes, cuentas "+
																					  "WHERE participantes.estadoDeRegistro = 1 "+
																					  "AND participantes.idGrupo = ? "+
																					  "AND participantes.idParticipante = cuentas.idParticipante "+
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																							"from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																								   "AND p.idParticipante = c.idParticipante " +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																					  ") "+
																	   ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																			   "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																					 "AND p.idparticipante = c.idparticipante "+
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE participantes.estadoDeRegistro = 1 "+
												   "AND participantes.idGrupo = ? "+
												   "AND participantes.idParticipante = cuentas.idParticipante "+
												   "AND cuentas.estatus = 1 "+
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND participantes.estadoderegistro = 1 "+
												   "AND cuentas.plan = ?  "+
												   "and cuentas.idcuenta = s.idcuenta ");
			if (arrayIds.size() > 0) {
			  query.append("AND cuentas.idParticipante in(");
			  for (int i = 0; i < arrayIds.size(); i++) {
				  query.append(arrayIds.get(i));
				  if (i == arrayIds.size() - 1) {
					  continue;
				  } else {
					  query.append(",");
				  }
			  }
			  query.append(")");
		  }
		query.append(" ORDER BY participantes." + orden + " ) a) where rn >= ? AND rn <= ?" );
		ps = conn.prepareStatement(query.toString());
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);
		ps.setInt(9,pagInicio);
		ps.setInt(10,pagFinal);

		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();

		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;

		try {
		rst = ps.executeQuery();
			while (rst.next()) {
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
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				administradores[1].addElement(objCuenta);
				administradores[2].addElement(new Long(rst.getLong(16)));

			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}
        

	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroN(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consultaIds) throws SQLException, NamingException {
		getConexion();
		StringBuffer query =new StringBuffer();
		query.append( "SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ("+
									"SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
										  "FROM participantes,cuentas,((select idcuenta, null as fecha "+
																			"from ((select idcuenta "+
																					  "from participantes, cuentas "+
																					  "WHERE participantes.estadoDeRegistro = 1 "+
																					  "AND participantes.idGrupo = ? "+
																					  "AND participantes.idParticipante = cuentas.idParticipante "+
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																							"from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																								   "AND p.idParticipante = c.idParticipante " +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																					  ") "+
																	   ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																			   "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																					 "AND p.idparticipante = c.idparticipante "+
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE participantes.estadoDeRegistro = 1 "+
												   "AND participantes.idGrupo = ? "+
												   "AND participantes.idParticipante = cuentas.idParticipante "+
												   "AND cuentas.estatus = 1 "+
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND participantes.estadoderegistro = 1 "+
												   "AND cuentas.plan = ?  "+
												   "and cuentas.idcuenta = s.idcuenta ");
			if (!consultaIds.equals("")) {
			  query.append("AND cuentas.idParticipante in(" + consultaIds + ") ");
                	  }
		query.append(" ORDER BY participantes.nombreparticipante ASC) a) where rn >= ? AND rn <= ? ");
		ps = conn.prepareStatement(query.toString());
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);
		ps.setInt(9,pagInicio);
		ps.setInt(10,pagFinal);

		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();

		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;

		try {
		rst = ps.executeQuery();
			while (rst.next()) {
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
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				administradores[1].addElement(objCuenta);
				administradores[2].addElement(new Long(rst.getLong(16)));

			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}
        
	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consultaIds,String orden) throws SQLException, NamingException {
		getConexion();
		StringBuffer query =new StringBuffer();
		query.append( "SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ("+
									"SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
										  "FROM participantes,cuentas,((select idcuenta, null as fecha "+
																			"from ((select idcuenta "+
																					  "from participantes, cuentas "+
																					  "WHERE participantes.estadoDeRegistro = 1 "+
																					  "AND participantes.idGrupo = ? "+
																					  "AND participantes.idParticipante = cuentas.idParticipante "+
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																							"from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																								   "AND p.idParticipante = c.idParticipante " +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																					  ") "+
																	   ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																			   "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																					 "AND p.idparticipante = c.idparticipante "+
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE participantes.estadoDeRegistro = 1 "+
												   "AND participantes.idGrupo = ? "+
												   "AND participantes.idParticipante = cuentas.idParticipante "+
												   "AND cuentas.estatus = 1 "+
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND participantes.estadoderegistro = 1 "+
												   "AND cuentas.plan = ?  "+
												   "and cuentas.idcuenta = s.idcuenta ");
			if (!consultaIds.equals("")) {
			  query.append("AND cuentas.idParticipante in(" + consultaIds + ") ");
                	  }
		query.append(" ORDER BY participantes."+ orden + " ) a) where rn >= ? AND rn <= ?" );
		ps = conn.prepareStatement(query.toString());
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);
		ps.setInt(9,pagInicio);
		ps.setInt(10,pagFinal);

		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();

		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;

		try {
		rst = ps.executeQuery();
			while (rst.next()) {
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
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				administradores[1].addElement(objCuenta);
				administradores[2].addElement(new Long(rst.getLong(16)));

			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}

	/* Metodo agregado por Carlos Olaguibert el dia 30 de abril del 2008
		 */
		/**
			 * Metodo que devuelve los datos de todas las cuentas y los participantes
			 * de un grupo dado por gaginas
	 * */
	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(int idGrupo, String plan, int pagInicio, int pagFinal, String patronClasificacion) throws SQLException, NamingException {
		getConexion();
                
                String consultaPatron = "";
                
                if(null != patronClasificacion){
                    consultaPatron = " AND p.passwordOriginal LIKE '" + patronClasificacion + "%' ";
                }
                
		ps = conn.prepareStatement("SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ("+
									"SELECT p.idGrupo, p.idParticipante, p.claveParticipante, p.nombreParticipante, p.rfc, p.loginParticipante, p.passwordParticipante, p.fechaDeIngreso, p.idStatus, p.salarioBruto, p.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
										  "FROM participantes p,cuentas,((select idcuenta, null as fecha "+
																			"from ((select idcuenta "+
																					  "from participantes p, cuentas "+
																					  "WHERE p.estadoDeRegistro = 1 "+
																					  "AND p.idGrupo = ? "+
																					  "AND p.idParticipante = cuentas.idParticipante " + consultaPatron +
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																							"from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																								   "AND p.idParticipante = c.idParticipante " + consultaPatron +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																					  ") "+
																	   ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																			   "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																					 "AND p.idparticipante = c.idparticipante "+ consultaPatron +
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE p.estadoDeRegistro = 1 "+
												   "AND p.idGrupo = ? "+
												   "AND p.idParticipante = cuentas.idParticipante " + consultaPatron +
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND p.estadoderegistro = 1 "+
												   "AND cuentas.plan = ?  "+
												   "AND cuentas.estatus = 1 "+
												   "and cuentas.idcuenta = s.idcuenta "+
											"ORDER BY p.nombreparticipante ASC "+
									") a) where rn >= ?"+
									" AND rn <= ?");
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);
		ps.setInt(9,pagInicio);
		ps.setInt(10,pagFinal);
		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();

		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;
		try {
			rst = ps.executeQuery();
						 /*stmt.executeQuery("SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ( SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
									"FROM participantes,cuentas,((select idcuenta, null as fecha from ((select idcuenta from participantes, cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+") "+
									"minus " +
									"(select idcuenta from movimientos))) "+
									"union "+
									"SELECT idcuenta,max(fecha) as fecha FROM movimientos GROUP BY idcuenta order by idcuenta) s WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+"  and cuentas.idcuenta = s.idcuenta ORDER BY participantes.nombreparticipante ASC) a) where rn >= " + pagInicio + " AND rn <= " + pagFinal);*/
			while (rst.next()) {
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
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				administradores[1].addElement(objCuenta);
				administradores[2].addElement(new Long(rst.getLong(16)));

			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}
        
	public Vector [] traerSeccionParticipantesYcuentasDeUnGrupo_Orden(int idGrupo, String plan, int pagInicio, int pagFinal, String patronClasificacion,String orden) throws SQLException, NamingException {
		getConexion();
                
                String consultaPatron = "";
                
                if(null != patronClasificacion){
                    consultaPatron = " AND p.passwordOriginal LIKE '" + patronClasificacion + "%' ";
                }
                
		ps = conn.prepareStatement("SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ("+
									"SELECT p.idGrupo, p.idParticipante, p.claveParticipante, p.nombreParticipante, p.rfc, p.loginParticipante, p.passwordParticipante, p.fechaDeIngreso, p.idStatus, p.salarioBruto, p.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
										  "FROM participantes p,cuentas,((select idcuenta, null as fecha "+
																			"from ((select idcuenta "+
																					  "from participantes p, cuentas "+
																					  "WHERE p.estadoDeRegistro = 1 "+
																					  "AND p.idGrupo = ? "+
																					  "AND p.idParticipante = cuentas.idParticipante " + consultaPatron +
																					  "AND cuentas.estatus = 1 "+
																					  "AND cuentas.estadoDeRegistro = 1 "+
																					  "AND cuentas.plan = ?) "+
																					"minus "+
																					 "(select m.idcuenta "+
																							"from movimientos m, cuentas c, participantes p "+
																							"where p.idgrupo = ? "+
																								   "AND p.idParticipante = c.idParticipante " + consultaPatron +
																								   "AND p.estadoDeRegistro = 1 "+
																								   "AND c.estatus = 1 "+
																								   "AND c.estadoDeRegistro = 1 "+
																								   "AND m.estadoderegistro = 1 "+
																								   "AND m.idcuenta = c.idcuenta "+
																								   "AND c.plan = ?) "+
																					  ") "+
																	   ") "+
																	   "union "+
																	   "SELECT m.idcuenta,max(m.fecha) as fecha "+
																			   "FROM movimientos m, cuentas c, participantes p "+
																			   "WHERE p.idgrupo = ? "+
																					 "AND p.idparticipante = c.idparticipante "+ consultaPatron +
																					 "AND c.idcuenta = m.idcuenta "+
																					 "AND c.estatus = 1 "+
																					 "AND m.estadoderegistro = 1 "+
																					 "AND p.estadoderegistro = 1 "+
																					 "AND c.estadoderegistro = 1 "+
																					 "AND c.plan = ? "+
																				"GROUP BY m.idcuenta "+
																		") s "+
											"WHERE p.estadoDeRegistro = 1 "+
												   "AND p.idGrupo = ? "+
												   "AND p.idParticipante = cuentas.idParticipante " + consultaPatron +
												   "AND cuentas.estadoDeRegistro = 1 "+
												   "AND p.estadoderegistro = 1 "+
												   "AND cuentas.plan = ?  "+
												   "AND cuentas.estatus = 1 "+
												   "and cuentas.idcuenta = s.idcuenta "+
											"ORDER BY p."+ orden +
									") a) where rn >= ?"+
									" AND rn <= ?");
		ps.setInt(1,idGrupo);
		ps.setString(2,plan);
		ps.setInt(3,idGrupo);
		ps.setString(4,plan);
		ps.setInt(5,idGrupo);
		ps.setString(6,plan);
		ps.setInt(7,idGrupo);
		ps.setString(8,plan);
		ps.setInt(9,pagInicio);
		ps.setInt(10,pagFinal);
		Vector administradores [] = new Vector[3];
		administradores [0] =  new Vector();
		administradores [1] =  new Vector();
		administradores [2] =  new Vector();

		ObjParticipante objParticipante = null;
		ObjCuenta objCuenta;
		try {
			rst = ps.executeQuery();
						 /*stmt.executeQuery("SELECT * FROM (" +
									" SELECT a.*, rownum rn FROM ( SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "+
									"FROM participantes,cuentas,((select idcuenta, null as fecha from ((select idcuenta from participantes, cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+") "+
									"minus " +
									"(select idcuenta from movimientos))) "+
									"union "+
									"SELECT idcuenta,max(fecha) as fecha FROM movimientos GROUP BY idcuenta order by idcuenta) s WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = "+idGrupo+" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = "+plan+"  and cuentas.idcuenta = s.idcuenta ORDER BY participantes.nombreparticipante ASC) a) where rn >= " + pagInicio + " AND rn <= " + pagFinal);*/
			while (rst.next()) {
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
				administradores[0].addElement(objParticipante);

				objCuenta = new ObjCuenta();

				objCuenta.setIdCuenta(rst.getInt(12));
				objCuenta.setIdParticipante(rst.getInt(2));
				objCuenta.setFechaIngreso(rst.getLong(13));
				objCuenta.setEstatus(rst.getInt(14));
				objCuenta.setPlan(rst.getInt(15));
				administradores[1].addElement(objCuenta);
				administradores[2].addElement(new Long(rst.getLong(16)));

			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;

	}

	public Vector traerListaParticipantesSeleccionadaPorId(Vector participantes, int idGrupo) throws SQLException, NamingException {
		getConexion();

		ps = conn.prepareStatement("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto,cuentas.idCuenta " +
                                           " FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = ? AND participantes.idParticipante = ? "+
                                           " AND participantes.idParticipante=cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.estatus = 1");
		ps.setInt(1,idGrupo);

		Vector lista = new Vector();
		ObjParticipante objParticipante = null;
		try {
			for(int i = 0; i < participantes.size(); i++ ){
				ps.setString(2,(String)participantes.elementAt(i));
				rst = ps.executeQuery();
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
                                        objParticipante.setIdCuenta(rst.getInt(12));
					lista.addElement(objParticipante);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerListaParticipantesSeleccionadaPorId(Vector participantes," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return lista;
	}

	//Metodo realizado por Optimizacion de Consultas utilizando dos Tablas (Participantes-Movimientos)
	public Vector traerListaParticipantesPorIdConInfMov(Vector participantes, int idGrupo, int tipo) throws SQLException, NamingException {
		getConexion();

		ps = conn.prepareStatement("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto,cuentas.idCuenta " +
								   " FROM participantes, cuentas, movimientos WHERE " +
								   " participantes.idGrupo = ? " +
								   " AND participantes.idParticipante = ? " +
								   " AND participantes.estadoDeRegistro = 1 " +
								   " AND participantes.idParticipante = cuentas.idParticipante " +
								   " AND cuentas.estadoDeRegistro = 1 " +
								   " AND cuentas.idCuenta = movimientos.idCuenta " +
								   " AND movimientos.estadoDeRegistro = 1 ");

		PreparedStatement ps2 = conn.prepareStatement("SELECT SUM(movimientos.monto) " +
								   " FROM movimientos WHERE " +
								   " movimientos.idCuenta = ? " +
								   " AND movimientos.tipo = ? " +
								   " AND movimientos.estadoDeRegistro = 1 ");
		ResultSet rst2 = null;

		ps.setInt(1,idGrupo);
		int idCuenta = 0;

		Vector lista = new Vector();

		ObjListaParticipantesInfMov objListPartInfMov = null;
		try {
			for(int i = 0; i < participantes.size(); i++ ){
				ps.setString(2,(String)participantes.elementAt(i));
				rst = ps.executeQuery();
				if (rst.next()) {
					objListPartInfMov = new ObjListaParticipantesInfMov();
					objListPartInfMov.setIdGrupo(rst.getInt(1));
					objListPartInfMov.setIdParticipante(rst.getInt(2));
					objListPartInfMov.setClave(rst.getString(3));
					objListPartInfMov.setNombre(rst.getString(4));
					objListPartInfMov.setRfc(rst.getString(5));
					objListPartInfMov.setLogin(rst.getString(6));
					objListPartInfMov.setPassword(rst.getString(7));
					objListPartInfMov.setFechaIngreso(rst.getLong(8));
					objListPartInfMov.setIdStatus(rst.getInt(9));
					objListPartInfMov.setSalarioBruto(rst.getDouble(10));
					objListPartInfMov.setSalarioNeto(rst.getDouble(11));

					ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
					//osmfa.intPrestamo = rst.getDouble(12);
					idCuenta = rst.getInt(12);
					osmfa.idCuenta = idCuenta;


					ps2.setInt(1,idCuenta);
					ps2.setInt(2,tipo);
					//


					rst2 = ps2.executeQuery();
					if (rst2.next()) {
						osmfa.intPrestamo = rst2.getDouble(1);
					}

					objListPartInfMov.setOsmfa(osmfa);
					lista.addElement(objListPartInfMov);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerListaParticipantesPorIdConInfMov(Vector participantes," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
			returnConexion(conn,ps2,rst2,stmt);
		}
		return lista;
	}

	public Vector traerListaParticipantesGrupo(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjListaParticipantes objListaParticipantes = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus FROM participantes,cuentas " +
									"WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.plan = '" + plan + "' AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.idParticipante");
			while (rst.next()) {
				objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes.setIdParticipante(rst.getInt(1));
				objListaParticipantes.setNombre(rst.getString(2));
				objListaParticipantes.setEstatus(rst.getInt(3));
				objListaParticipantes.setIdCuenta(rst.getInt(4));
				objListaParticipantes.setEstatusCuenta(rst.getInt(5));
				administradores.addElement(objListaParticipantes);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerListaParticipantesGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	public Vector traerTodosLosParticipantesActivosDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei " +
									"FROM participantes,cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante=cuentas.idParticipante" +
									" AND cuentas.plan=" + plan +
									" AND (cuentas.estatus<> 3 OR cuentas.estatus > 300) AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante");
			while (rst.next()) {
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
                objParticipante.setSpei(rst.getString(12));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
        
        public Vector getClavesActivasDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		Vector claves = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.claveParticipante " +
									"FROM participantes, cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.plan=" + plan +
									" AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
			while (rst.next()) {
				String claveP = "";
				claveP = rst.getString(1);
				claves.addElement(claveP);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector getClavesActivasDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return claves;
	}

        public Vector traerTodosLosParticipantesActivosDeUnGrupoPorClaveASC(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei " +
									"FROM participantes,cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante=cuentas.idParticipante" +
									" AND cuentas.plan=" + plan +
									" AND (cuentas.estatus<> 3 OR cuentas.estatus > 300) AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.claveParticipante ASC");
			while (rst.next()) {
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
                objParticipante.setSpei(rst.getString(12));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupoPorClaveASC(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

    	public Hashtable traerTodosLosParticipantesDeUnGrupo(int idGrupo, String plan, String estatus) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable resultado = new Hashtable();
		ObjParticipante objParticipante = null;
		try {
                    ps = conn.prepareStatement("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei, cuentas.idCuenta " +
									"FROM participantes,cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo = ?"+
									" AND participantes.idParticipante=cuentas.idParticipante" +
									" AND cuentas.plan=?"+
									" AND cuentas.estatus IN(" + estatus + ") AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante ASC");
                    ps.setInt(1,idGrupo);
                    ps.setString(2,plan);
                    rst = ps.executeQuery();
			while (rst.next()) {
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
                                objParticipante.setSpei(rst.getString(12));
                                objParticipante.setIdCuenta(rst.getInt("idCuenta"));
				resultado.put(""+ objParticipante.getClave(), objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}


	public Vector traerTodosLosParticipantesActivosDeUnGrupoPorLetra(int idGrupo, String plan,String letra) throws SQLException, NamingException {
	getConexion();
	stmt = conn.createStatement();

	Vector administradores = new Vector();
	ObjParticipante objParticipante = null;
	try {
		rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
								"FROM participantes,cuentas WHERE " +
								"participantes.estadoDeRegistro = 1 AND " +
								"participantes.idGrupo = " + idGrupo +
								" AND participantes.idParticipante=cuentas.idParticipante" +
								" AND cuentas.plan=" + plan +
								" AND (cuentas.estatus<> 3 AND cuentas.estatus<300)"+
								" AND participantes.nombreparticipante like '"+letra+"%'"+
								" AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante");
		while (rst.next()) {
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
			administradores.addElement(objParticipante);
		}
	} catch (SQLException e) {
		e.printStackTrace();
		String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupo(" + idGrupo + "," + plan + ")";
		throw new SQLException("\n Error BD: " + metodo );
	} finally {
		returnConexion(conn,ps,rst,stmt);
	}
	return administradores;
}
public Vector traerTodosLosParticipantesActivosDeUnGrupoPorClave(int idGrupo, String plan,String clave) throws SQLException, NamingException {
getConexion();
stmt = conn.createStatement();

Vector administradores = new Vector();
ObjParticipante objParticipante = null;
try {
	rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
							"FROM participantes,cuentas WHERE " +
							"participantes.estadoDeRegistro = 1 AND " +
							"participantes.idGrupo = " + idGrupo +
							" AND participantes.idParticipante=cuentas.idParticipante" +
							" AND cuentas.plan=" + plan +
							" AND (cuentas.estatus<> 3 AND cuentas.estatus<300)"+
							" AND participantes.CLAVEPARTICIPANTE like '"+clave+"%'"+
							" AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante");
	while (rst.next()) {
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
		administradores.addElement(objParticipante);
	}
} catch (SQLException e) {
	e.printStackTrace();
	String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupo(" + idGrupo + "," + plan + ")";
	throw new SQLException("\n Error BD: " + metodo );
} finally {
	returnConexion(conn,ps,rst,stmt);
}
return administradores;
}


	public Vector traerTodosLosParticipantesActivosDeUnGrupoConOrden(int idGrupo, String plan, String orden, String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		Vector administradores = new Vector();
		ObjListaParticipantes objListaParticipantes = null;
                
                String consultaPatron = "";
                
                if(null != patronClasificacion){
                    consultaPatron = " AND p.passwordOriginal LIKE '" + patronClasificacion + "%' ";
                }
                
		try {
			rst = stmt.executeQuery("SELECT p.idParticipante, p.claveParticipante, p.nombreParticipante, p.idStatus, cuentas.idCuenta, cuentas.estatus" +
									" FROM participantes p,cuentas WHERE " +
									"p.estadoDeRegistro = 1 AND " +
									"p.idGrupo = " + idGrupo + consultaPatron +
									" AND p.idParticipante = cuentas.idParticipante" +
									" AND cuentas.plan = " + plan +
									" AND (cuentas.estatus = 1 OR cuentas.estatus = 312) AND cuentas.estadoDeRegistro = 1 ORDER BY p." + orden);

			while (rst.next()) {
				objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes.setIdParticipante(rst.getInt(1));
				objListaParticipantes.setClaveParticipante(rst.getString(2));
				objListaParticipantes.setNombre(rst.getString(3));
				objListaParticipantes.setEstatus(rst.getInt(4));
				objListaParticipantes.setIdCuenta(rst.getInt(5));
				objListaParticipantes.setEstatusCuenta(rst.getInt(6));
				administradores.addElement(objListaParticipantes);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupoConOrden(" + idGrupo + "," + plan + "," + orden + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	public Vector traerTodosLosParticipantesActivosDeUnGrupoPaginado(int idGrupo,String plan,int pagina, int tamanioDePagina,String orden) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjListaParticipantes objListaParticipantes = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idParticipante,nombreParticipante,idStatus,idCuenta,estatus" +
									" FROM participantes,cuentas WHERE" +
									" participantes.estadoDeRegistro = 1 AND " +
									" participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.plan = " + plan +
									" AND cuentas.estadoDeRegistro = 1" +
									" AND (cuentas.estatus<> 3 AND cuentas.estatus<300) ORDER BY participantes." + orden + " LIMIT " + pagina * tamanioDePagina + "," + tamanioDePagina);
			while (rst.next()) {
				objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes.setIdParticipante(rst.getInt(1));
				objListaParticipantes.setNombre(rst.getString(2));
				objListaParticipantes.setEstatus(rst.getInt(3));
				objListaParticipantes.setIdCuenta(rst.getInt(4));
				objListaParticipantes.setEstatusCuenta(rst.getInt(5));
				administradores.addElement(objListaParticipantes);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnGrupoPaginado(" + idGrupo + "," + plan + "," + pagina + "," + tamanioDePagina + "," + orden + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	public Vector traerListaParticipantesActivos(int idGrupo,String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
//Verifical la Caja de Ahorro Flexible
		Vector administradores = new Vector();
		ObjListaParticipantes objListaParticipantes = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idParticipante,nombreParticipante,idStatus,idCuenta,estatus" +
							  " FROM participantes,cuentas WHERE" +
							  " participantes.estadoDeRegistro = 1 AND " +
							  " participantes.idGrupo = " + idGrupo +
							  " AND participantes.idParticipante = cuentas.idParticipante" +
							  " AND cuentas.plan = " + plan +
							  " AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante ASC");
			while (rst.next()) {
				objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes.setIdParticipante(rst.getInt(1));
				objListaParticipantes.setNombre(rst.getString(2));
				objListaParticipantes.setEstatus(rst.getInt(3));
				objListaParticipantes.setIdCuenta(rst.getInt(4));
				objListaParticipantes.setEstatusCuenta(rst.getInt(5));
				administradores.addElement(objListaParticipantes);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerListaParticipantesActivos(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

	public Vector traerTodosLosParticipantesConPrestamo(int estatusPrestamo, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector administradores = new Vector();
		Vector participantes = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT DISTINCT(prestamos.idCuenta) FROM participantes,cuentas,prestamos WHERE" +
									" participantes.estadoDeRegistro = 1 AND" +
									" participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.plan = '" + plan + "'" +
									" AND cuentas.idCuenta = prestamos.idCuenta" +
									" AND cuentas.estadoDeRegistro = 1" +
									" AND prestamos.estatus = " + estatusPrestamo + " AND prestamos.estadoDeRegistro = 1 ORDER BY prestamos.idCuenta ASC");
			while (rst.next()) {
				participantes.addElement(rst.getString(1));
			}
			for(int i=0; i<participantes.size();i++){
				String idParticipante = (String)participantes.elementAt(i);
				rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
										"FROM participantes WHERE estadoDeRegistro = 1 AND participantes.idParticipante = '" + idParticipante + "' AND idGrupo = " + idGrupo);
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
					administradores.addElement(objParticipante);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesConPrestamo(" + estatusPrestamo + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

        public Vector traerTodosLosParticipantesEliminadosDeUnGrupo(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector participantesEliminados = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT p.idGrupo,p.idParticipante,p.claveParticipante,p.nombreParticipante FROM participantes p" +
                                " WHERE p.estadoderegistro=5 " +
                                " AND p.idGrupo = " + idGrupo +
                                " ORDER BY p.nombreParticipante ASC");
			while (rst.next()) {
				objParticipante = new ObjParticipante();
				objParticipante.setIdGrupo(rst.getInt(1));
				objParticipante.setIdParticipante(rst.getInt(2));
				objParticipante.setClave(rst.getString(3));
				objParticipante.setNombre(rst.getString(4));
				participantesEliminados.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesEliminadosDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return participantesEliminados;
	}

	public String actualizaParticipante(ObjParticipante objParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		String mensaje = "";
		try {
			stmt.executeUpdate("UPDATE participantes SET " +
							   "idGrupo='" + objParticipante.getIdGrupo() + "'," +
							   "claveParticipante='" + objParticipante.getClave() + "'," +
							   "nombreParticipante='" + objParticipante.getNombre() + "'," +
							   "rfc='" + objParticipante.getRfc() + "'," +
							   "loginParticipante='" + objParticipante.getLogin() + "'," +
							   "passwordParticipante='" + objParticipante.getPassword() + "'," +
							   "fechaDeIngreso='" + objParticipante.getFechaIngreso() + "'," +
							   "idStatus='" + objParticipante.getIdStatus() + "'," +
							   "salarioBruto='" + objParticipante.getSalarioBruto() + "'," +
							   "salarioNeto='" + objParticipante.getSalarioNeto() + "' " +
							   "WHERE idParticipante=" + objParticipante.getIdParticipante());
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "String actualizaParticipante(ObjParticipante objParticipante)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return mensaje;
	}

	public void eliminaParticipante(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE participantes SET estadoDeRegistro = 2 WHERE idParticipante=" + idParticipante);
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "void eliminaParticipante(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public Vector obtenParticipantes(int idGrupo, int plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector participantes = new Vector();
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto " +
									"FROM participantes, cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.plan = " + plan +
									" AND cuentas.estadoDeRegistro = 1" +
									" ORDER BY participantes.idParticipante");

			while (rst.next()) {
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
				participantes.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector obtenParticipantes(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return participantes;
	}

	public Vector obtenParticipante(int idParticipante, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector participantes = new Vector();
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
									"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND cuentas.idParticipante=participantes.idParticipante AND participantes.idParticipante=" + idParticipante + " AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "'");
			if (rst.next()) {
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
				participantes.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector obtenParticipante(" + idParticipante + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return participantes;
	}

    public int obtenNumeroParticipantes(int idGrupo, String plan) throws SQLException, NamingException{
        getConexion();
	stmt = conn.createStatement();

	int numParticipantes = 0;
	try{
            rst = stmt.executeQuery("SELECT /*+ index(cuentas ind01_cuentas) */ COUNT(participantes.idParticipante) FROM participantes, cuentas WHERE " +
                                    "participantes.estadoDeRegistro = 1 AND " +
                                    "participantes.idGrupo = " + idGrupo +
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.estadoDeRegistro = 1 " +
				" AND cuentas.plan = '" + plan + "'");
            if(rst.next()){
                numParticipantes = rst.getInt(1);
            }
	}catch(SQLException e){
            e.printStackTrace();
            String metodo = "int obtenNumeroParticipantes(" + idGrupo + "," + plan + ")";
            throw new SQLException("\n Error BD: " + metodo );
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    return numParticipantes;
    }

    public int obtenNumeroParticipantesDeSegmento(int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException{
        getConexion();
	stmt = conn.createStatement();

	int numParticipantes = 0;
	try{
            rst = stmt.executeQuery("SELECT /*+ index(cuentas ind01_cuentas) */ COUNT(participantes.idParticipante) FROM participantes, cuentas WHERE " +
                                    "participantes.estadoDeRegistro = 1 AND " +
                                    "participantes.idGrupo = " + idGrupo +
                                    " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
                                    " AND participantes.idParticipante = cuentas.idParticipante" +
                                    " AND cuentas.estadoDeRegistro = 1 " +
                                    " AND cuentas.plan = '" + plan + "'");
            if(rst.next()){
                numParticipantes = rst.getInt(1);
            }
	}catch(SQLException e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
    return numParticipantes;
    }

	public Vector obtenIdCuentas(Vector participantes) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector idCuentas = new Vector();
		try {
			for (int i = 0; i < participantes.size(); i++) {
				ObjParticipante objParticipante = (ObjParticipante) participantes.elementAt(i);
				rst = stmt.executeQuery("SELECT idCuenta FROM cuentas WHERE estadoDeRegistro = 1 AND idParticipante=" + objParticipante.getIdParticipante());
				if (rst.next()) {
					idCuentas.addElement(rst.getString(1));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector obtenIdCuentas(Vector participantes)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idCuentas;
	}

	public void cambiarParticipantesAGrupo(String lista[],String idGrupoNuevo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		try {
			for(int i =0;i<lista.length;i++){
				stmt.executeUpdate("UPDATE participantes SET idGrupo='" + idGrupoNuevo + "' WHERE idParticipante=" + lista[i]);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "void cambiarParticipantesAGrupo(String lista[]," + idGrupoNuevo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public int numeroParticipantesActivos(int idGrupo,String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int numero = 0;
		try {
                    ps = conn.prepareStatement("SELECT COUNT(participantes.idParticipante) FROM participantes,cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.idParticipante=cuentas.idParticipante AND " +
									"participantes.idGrupo=? AND " +
									"cuentas.plan=?" +
                                                                        " AND cuentas.estatus = " + sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos +
									" AND cuentas.estadoDeRegistro = 1");
                    ps.setInt(1, idGrupo);
                    ps.setString(numero, plan);
			rst = ps.executeQuery();
			if(rst.next()){
				numero = rst.getInt(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "int numeroParticipantesActivos(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return numero;
	}

    public int numeroParticipantesActivosAFecha(int idGrupo,String plan,long fecha) throws SQLException, NamingException{
        getConexion();
	stmt = conn.createStatement();

	int numero = 0;

        try{
            rst = stmt.executeQuery("SELECT /*+ index(cuentas ind01_cuentas) */ COUNT(participantes.idParticipante) FROM participantes,cuentas WHERE " +
                                    "participantes.estadoDeRegistro = 1 AND " +
                                    "participantes.idParticipante=cuentas.idParticipante AND " +
                                    "participantes.idGrupo=" + idGrupo + " AND " +
                                    "participantes.fechaDeIngreso <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha) + " AND " +
                                    "cuentas.plan=" + plan +
                                    /*" AND cuentas.estatus = " + sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos +*/
                                    " AND cuentas.estadoDeRegistro = 1");



            if(rst.next()){
                numero = rst.getInt(1);
            }

            rst = stmt.executeQuery("SELECT /*+ index(cuentas ind01_cuentas) */ COUNT(DISTINCT(participantes.idParticipante)) FROM participantes,cuentas,movimientos WHERE " +
                                    " participantes.estadoDeRegistro = 1 AND " +
                                    " participantes.idParticipante=cuentas.idParticipante AND " +
                                    " participantes.idGrupo = " + idGrupo + " AND " +
                                    " participantes.fechaDeIngreso <= " + sis.neg.HerramientasFecha.obtenFinDia(fecha) + " AND " +
                                    " cuentas.plan = " + plan + " AND " +
                                    " cuentas.estadoDeRegistro = 1 AND cuentas.idcuenta = movimientos.idcuenta AND " +
                                    " movimientos.estadoderegistro = 1 AND movimientos.tipo IN(1014) AND movimientos.fecha <=" + sis.neg.HerramientasFecha.obtenFinDia(fecha));

            if(rst.next()){
                numero -= rst.getInt(1);
            }
	}catch(SQLException e){
            e.printStackTrace();
            String metodo = "int numeroParticipantesActivos(" + idGrupo + "," + plan + ")";
            throw new SQLException("\n Error BD: " + metodo );
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return numero;
    }

	public boolean buscaClaveParticipante2(String claveParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			String claveParticipante2 = claveParticipante;
			for(int i = 0; i<claveParticipante.length();i++)
			{
				if(claveParticipante.charAt(i) == '0'){
					claveParticipante2 = new String(claveParticipante.substring(i+1));
				}else {break;}
		}
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
									"FROM participantes WHERE estadoDeRegistro = 1 AND claveParticipante = '" + claveParticipante2 + "'");
			if (rst.next()) {
				existe = true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "buscaClaveParticipante2(" + claveParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public boolean siEncontroPagina(int idGrupo, String plan, int pagina, int tamanioDePagina) throws SQLException,
		NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean encontro = false;
		try {
			if (pagina < 0) {
				pagina = 0;
			}
			rst = stmt.executeQuery("SELECT * FROM " +
									"(SELECT rownum rn, bitacora.idBitacora, bitacora.idGrupo, bitacora.idUsuario, usuarios.nombre, bitacora.hora, bitacora.tipoMovimiento, bitacora.status FROM usuarios,bitacora WHERE usuarios.estadoDeRegistro=1 AND bitacora.estadoDeRegistro=1 AND usuarios.idUsuario=bitacora.idUsuario and bitacora.idGrupo=" +
									idGrupo + " ORDER BY bitacora.hora DESC)" +
									" WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + (pagina * tamanioDePagina + 1));
			if (rst.next()) {
				encontro = true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "boolean siEncontroPagina(" + idGrupo + "," + plan + "," + pagina + "," + tamanioDePagina + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return encontro;
	}

	public int traerNumeroDePaginas(int tamanioDePagina, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		String query = "SELECT COUNT(*) FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + "AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "'";


		int valor = 0;
		try {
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

	public int traerNumeroDePaginasSeg(int tamanioDePagina, int idGrupo, String plan,String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		String query = "SELECT COUNT(*) FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "'";


		int valor = 0;
		try {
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


	public int traerNumeroDePaginas(int tamanioDePagina, int idGrupo, String plan, String criterioDeBusqueda, String criterio) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		String query = null;

		if(criterioDeBusqueda.equals("porNombre"))
			query = "SELECT COUNT(*) FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.nombreparticipante LIKE '" +
					criterio + "%' AND participantes.idGrupo = " + idGrupo +
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = " +
					plan;

		int valor = 0;
		if(query != null)
		{
			try {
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
				String metodo = "int traerNumeroDePaginas(" + tamanioDePagina + "," + idGrupo + "," + plan + "," + criterioDeBusqueda + "," + criterio + ")";
				throw new SQLException("\n Error BD: " + metodo );
			} finally {
				returnConexion(conn, ps, rst, stmt);
			}
		}
		else
		{
			returnConexion(conn, ps, rst, stmt);
		}
		return valor;
	}

	public int traerNumeroDePaginasSeg(int tamanioDePagina, int idGrupo, String plan, String criterioDeBusqueda, String criterio,String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		String query = null;

		if(criterioDeBusqueda.equals("porNombre"))
			query = "SELECT COUNT(*) FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.nombreparticipante LIKE '" +
					criterio + "%' AND participantes.idGrupo = " + idGrupo + " AND participantes.passwordoriginal LIKE '" + patronClasificacion + "%' "+
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = " +
					plan;

		int valor = 0;
		if(query != null)
		{
			try {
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
				String metodo = "int traerNumeroDePaginas(" + tamanioDePagina + "," + idGrupo + "," + plan + "," + criterioDeBusqueda + "," + criterio + ")";
				throw new SQLException("\n Error BD: " + metodo );
			} finally {
				returnConexion(conn, ps, rst, stmt);
			}
		}
		else
		{
			returnConexion(conn, ps, rst, stmt);
		}
		return valor;
	}


	public ObjParticipanteCuenta buscaParticipanteConCuenta(String claveParticipante,int idGrupo, String plan, String identificador) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipanteCuenta objParticipanteCuenta = null;
		try {

			if(identificador.equals("claveParticipante")){
				rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta" +
										" FROM participantes,cuentas WHERE" +
										" participantes.estadoDeRegistro = 1 AND" +
										" participantes.claveParticipante='" + claveParticipante + "'" +
										" AND participantes.idGrupo =" + idGrupo +
										" AND participantes.idParticipante = cuentas.idParticipante" +
										" AND cuentas.estadoDeRegistro = 1" +
										" AND cuentas.estatus = 1 " +
										" AND cuentas.plan ='" + plan + "'");
			}else{
				rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta" +
										" FROM participantes,cuentas WHERE" +
										" participantes.estadoDeRegistro = 1 AND" +
										" participantes.idParticipante='" + claveParticipante + "'" +
										" AND participantes.idGrupo =" + idGrupo +
										" AND participantes.idParticipante = cuentas.idParticipante" +
										" AND cuentas.estadoDeRegistro = 1" +
										" AND cuentas.plan ='" + plan + "'");
			}

			while (rst.next()) {
				objParticipanteCuenta = new ObjParticipanteCuenta();
				objParticipanteCuenta.setIdGrupo(rst.getInt(1));
				objParticipanteCuenta.setIdParticipante(rst.getInt(2));
				objParticipanteCuenta.setClave(rst.getString(3));
				objParticipanteCuenta.setNombre(rst.getString(4));
				objParticipanteCuenta.setRfc(rst.getString(5));
				objParticipanteCuenta.setLogin(rst.getString(6));
				objParticipanteCuenta.setPassword(rst.getString(7));
				objParticipanteCuenta.setFechaIngreso(rst.getLong(8));
				objParticipanteCuenta.setIdStatus(rst.getInt(9));
				objParticipanteCuenta.setSalarioBruto(rst.getDouble(10));
				objParticipanteCuenta.setSalarioNeto(rst.getDouble(11));
				objParticipanteCuenta.setIdCuenta(rst.getInt(12));
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "ObjParticipanteCuenta buscaParticipanteConCuenta(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipanteCuenta;
	}

	public int buscaIdParticipantePorClave(String claveParticipante,int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int idParticipante = 0;
		try {
			rst = stmt.executeQuery("SELECT participantes.idParticipante FROM participantes,cuentas WHERE " +
									"participantes.estadoDeRegistro = 1 AND " +
									"participantes.claveParticipante = '" + claveParticipante + "'" +
									" AND participantes.idGrupo = " + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1" +
									" AND cuentas.plan ='" + plan + "'");
			if (rst.next()) {
				idParticipante = rst.getInt(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "int buscaIdParticipantePorClave(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idParticipante;
	}

	public ObjParticipante buscaObjParticipantePorClave(String claveParticipante,int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta " +
									" FROM participantes,cuentas WHERE" +
									" participantes.estadoDeRegistro = 1 AND " +
									" participantes.claveParticipante = '" + claveParticipante + "'" +
									" AND participantes.idGrupo =" + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1" +
                                                                        " AND cuentas.estatus = 1 " +
									" AND cuentas.plan ='" + plan + "'");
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
                                objParticipante.setIdCuenta(rst.getInt(12));
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaObjParticipantePorClave(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}
        
	public Hashtable buscaObjParticipantesPorClave(int idGrupo, String plan) throws SQLException, NamingException {
                Hashtable resultado = new Hashtable();
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta " +
									" FROM participantes,cuentas WHERE" +
									" participantes.estadoDeRegistro = 1 " +
									" AND participantes.idGrupo =" + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1" +
                                                                        " AND cuentas.estatus = 1 " +
									" AND cuentas.plan ='" + plan + "'");
			while(rst.next()) {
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
                                objParticipante.setIdCuenta(rst.getInt(12));
                                resultado.put(""+objParticipante.getClave(),objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaObjParticipantesPorClave("+ idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}        
        

	public boolean buscaClaveParticipante(String claveParticipante,int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
									"FROM participantes,cuentas WHERE" +
									" participantes.estadoDeRegistro = 1 AND" +
									" participantes.claveParticipante = '" + claveParticipante + "'" +
									" AND participantes.idGrupo =" + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1" +
									" AND cuentas.plan = '" + plan +"'");
			if (rst.next()) {
				existe = true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "boolean buscaClaveParticipante(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public boolean buscaClaveParticipanteActivo(String claveParticipante,int idGrupo, String plan, String patronClasificacion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
                    
                    String consultaPatron = "";
                
                    if(null != patronClasificacion){
                        consultaPatron = " AND participantes.passwordOriginal LIKE '" + patronClasificacion + "%' ";
                    }
                    
			rst = stmt.executeQuery("SELECT cuentas.idCuenta " +
									"FROM participantes,cuentas WHERE" +
									" participantes.estadoDeRegistro = 1 AND" +
									" participantes.claveParticipante = '" + claveParticipante + "'" +
									" AND participantes.idGrupo =" + idGrupo + consultaPatron +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1" +
									" AND cuentas.plan = '" + plan +"'" +
									" AND cuentas.estatus = 1");
			if (rst.next()) {
				existe = true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "boolean buscaClaveParticipanteActivo(" + claveParticipante + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public boolean buscaClaveParticipante(int clave, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean existe = false;
		try {
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
									"FROM participantes,cuentas WHERE" +
									" participantes.estadoDeRegistro = 1 AND" +
									" participantes.claveParticipante=" + clave +
									" AND participantes.idGrupo =" + idGrupo +
									" AND participantes.idParticipante = cuentas.idParticipante" +
									" AND cuentas.estadoDeRegistro = 1" +
									" AND cuentas.plan ='" + plan + "'");
			if (rst.next()) {
				existe = true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "boolean buscaClaveParticipante(" + clave + "," + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public Vector traerTodosLosParticipantesConPrestamoConOrdenYRef(int estatusPrestamo, int idGrupo, String plan, String orden) throws SQLException, NamingException {
			getConexion();
			stmt = conn.createStatement();

			Vector administradores = new Vector();
			Vector participantes = new Vector();
			ObjParticipanteConPrestamo op = null;
                        ObjParticipante objParticipante = null;
			String ordenSelect = "";
			try {

				if(HerramientasStrings.contains(orden, "id")){
					ordenSelect = "participantes.idParticipante";
				}else if(HerramientasStrings.contains(orden, "clave")) {
					ordenSelect = "participantes.claveParticipante";
				}else{
					ordenSelect = "participantes.nombreParticipante";
				}

				rst = stmt.executeQuery("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto, " +
                                        " prestamos.id, prestamos.monto, prestamos.tasa, prestamos.fecha " +
                                        " FROM participantes,cuentas,prestamos WHERE" +
										" participantes.estadoDeRegistro = 1 AND" +
										" participantes.idGrupo = " + idGrupo +
										" AND participantes.idParticipante = cuentas.idParticipante" +
										" AND cuentas.plan = '" + plan + "'" +
										" AND cuentas.estatus = 1 " +
										" AND cuentas.idCuenta = prestamos.idCuenta" +
										" AND cuentas.estadoDeRegistro = 1" +
										" AND prestamos.estatus = " + estatusPrestamo + " AND prestamos.estadoDeRegistro = 1 ORDER BY participantes." + orden);
				while (rst.next()) {
                                        op = new ObjParticipanteConPrestamo();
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

                                                op.setObjParticipante(objParticipante);

                                                op.setIdPrestamo(rst.getInt(12));
                                                op.setMonto(rst.getDouble(13));
                                                op.setTasa(rst.getDouble(14));
                                                op.setFecha(rst.getLong(15));
                                                
						administradores.addElement(op);
				}

			} catch (SQLException e) {
				e.printStackTrace();
				String metodo = "Vector traerTodosLosParticipantesConPrestamo(" + estatusPrestamo + "," + idGrupo + "," + plan + "," + orden + ")";
				throw new SQLException("\n Error BD: " + metodo );
			} finally {
				returnConexion(conn,ps,rst,stmt);
			}
			return administradores;
	}

	public Vector traerTodosLosParticipantesConPrestamoConOrden(int estatusPrestamo, int idGrupo, String plan, String orden) throws SQLException, NamingException {
			getConexion();
			stmt = conn.createStatement();

			Vector administradores = new Vector();
			Vector participantes = new Vector();
			ObjParticipante objParticipante = null;
                        ObjParticipanteConPrestamo op = null;
			String ordenSelect = "";
			try {

				if(HerramientasStrings.contains(orden, "id")){
					ordenSelect = "participantes.idParticipante";
				}else if(HerramientasStrings.contains(orden, "clave")) {
					ordenSelect = "participantes.claveParticipante";
				}else{
					ordenSelect = "participantes.nombreParticipante";
				}

				rst = stmt.executeQuery("SELECT DISTINCT(prestamos.idCuenta), " + ordenSelect + " FROM participantes,cuentas,prestamos WHERE" +
										" participantes.estadoDeRegistro = 1 AND" +
										" participantes.idGrupo = " + idGrupo +
										" AND participantes.idParticipante = cuentas.idParticipante" +
										" AND cuentas.plan = '" + plan + "'" +
										" AND cuentas.estatus = 1 " +
										" AND cuentas.idCuenta = prestamos.idCuenta" +
										" AND cuentas.estadoDeRegistro = 1" +
										" AND prestamos.estatus = " + estatusPrestamo + " AND prestamos.estadoDeRegistro = 1 ORDER BY participantes." + orden);
				while (rst.next()) {
					participantes.addElement(rst.getString(1));
				}
				for(int i=0; i<participantes.size();i++){
					String idCuenta = (String)participantes.elementAt(i);
					rst = stmt.executeQuery("SELECT participantes.idGrupo,participantes.idParticipante,participantes.claveParticipante,participantes.nombreParticipante,participantes.rfc,participantes.loginParticipante,participantes.passwordParticipante,participantes.fechaDeIngreso,participantes.idStatus,participantes.salarioBruto,participantes.salarioNeto " +
											"FROM participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND participantes.idGrupo = " + idGrupo + " AND cuentas.estadoDeRegistro = 1 AND cuentas.idCuenta = '" + idCuenta +"' ORDER BY participantes." + orden);
					if (rst.next()) {
                                            op = new ObjParticipanteConPrestamo();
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

                                                op.setObjParticipante(objParticipante);

						administradores.addElement(op);
					}
				}
			} catch (SQLException e) {
				e.printStackTrace();
				String metodo = "Vector traerTodosLosParticipantesConPrestamo(" + estatusPrestamo + "," + idGrupo + "," + plan + "," + orden + ")";
				throw new SQLException("\n Error BD: " + metodo );
			} finally {
				returnConexion(conn,ps,rst,stmt);
			}
			return administradores;
	}

	/***Ernesto******/
	public Vector traerParticipantesDeUnGrupoUltimaAportacion(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		long fecha = 0;
                long fechaUltima = 0;
		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT max(cuentas.fechaingreso) " +
									"FROM participantes,cuentas " +
									"WHERE participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante " +
									" AND cuentas.estadoDeRegistro = 1 " +
									"AND cuentas.plan = '" + plan + "'");
			if(rst.next()){
				fecha = rst.getLong(1);
			}
                        fechaUltima = HerramientasFecha.obtenFinDia(fecha);
			rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, participantes.spei " +
									"FROM participantes,cuentas " +
									"WHERE participantes.idGrupo = " + idGrupo +
									" AND participantes.estadoDeRegistro = 1 " +
									" AND participantes.idParticipante = cuentas.idParticipante " +
									" AND cuentas.estadoDeRegistro = 1 " +
									" AND cuentas.plan = '" + plan + "'" +
									" AND cuentas.fechaingreso >= " + fecha + " AND cuentas.fechaingreso <= "+ fechaUltima +
									" ORDER BY participantes.nombreparticipante ASC");
			while (rst.next()) {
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
				objParticipante.setSpei(rst.getString(12));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesDeUnGrupo(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
	/***Ernesto*****/

	//Selene 21-05-07
	//Agregar este metodo
	public ObjParticipante buscaParticipante(int idGrupo, String idEmpleado, boolean buscarPorClave) throws SQLException, NamingException {
		ObjParticipante objParticipante = null;
		if(buscarPorClave == true)
			objParticipante = buscaParticipantePorClave(idEmpleado,idGrupo);
		else
			objParticipante = buscaParticipante(Integer.parseInt(idEmpleado));
		return objParticipante;
	}
	//
	/*
	public ObjParticipante buscaParticipante(String login, String password) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery("SELECT idGrupo,idParticipante,claveParticipante,nombreParticipante,rfc,loginParticipante,passwordParticipante,fechaDeIngreso,idStatus,salarioBruto,salarioNeto " +
							  "FROM participantes WHERE loginParticipante = '" + login.toUpperCase() + "' AND passwordParticipante = '" + password.toUpperCase() + "'");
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
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaParticipante(" + login + "," + password + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objParticipante;
	}
*/
	//Selene22-05-07
//descripcion: Agregar este metodo
		public ObjParticipante buscaObjParticipante(int idGrupo, String idEmpleado, String plan, boolean buscarPorClave) throws SQLException, NamingException
		{
			ObjParticipante objParticipante = null;
			if(buscarPorClave == true)
				objParticipante = buscaObjParticipantePorClave(idEmpleado,idGrupo,plan);
			else
				objParticipante = buscaObjParticipantePorId(idEmpleado,idGrupo,plan);
			return objParticipante;
		}
                
		public Hashtable buscaObjParticipantes(int idGrupo, String plan, boolean buscarPorClave) throws SQLException, NamingException
		{
			Hashtable resultado = new Hashtable();
			if(buscarPorClave == true)
				resultado = buscaObjParticipantesPorClave(idGrupo,plan);
			else
				resultado = buscaObjParticipantesPorId(idGrupo,plan);
			return resultado;
		}                
//

		//Selene22-05-07
//descripcion: Agregar este metodo
			public ObjParticipante buscaObjParticipantePorId(String idParticipante,int idGrupo, String plan) throws SQLException, NamingException {
				getConexion();
				stmt = conn.createStatement();

				ObjParticipante objParticipante = null;
				try {
					rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta " +
											" FROM participantes,cuentas WHERE" +
											" participantes.estadoDeRegistro = 1 " +
											" AND participantes.idParticipante = " + idParticipante +
											" AND participantes.idGrupo =" + idGrupo +
											" AND participantes.idParticipante = cuentas.idParticipante" +
											" AND cuentas.estadoDeRegistro = 1 " +
											" AND cuentas.estatus = 1 " +
											" AND cuentas.plan ='" + plan + "'");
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
                                                objParticipante.setIdCuenta(rst.getInt(12));
					}
				} catch (SQLException e) {
					e.printStackTrace();
					String metodo = "ObjParticipante buscaObjParticipantePorClave(" + idParticipante + "," + idGrupo + "," + plan + ")";
					throw new SQLException("\n Error BD: " + metodo );
				} finally {
					returnConexion(conn,ps,rst,stmt);
				}
				return objParticipante;
			}
                        
			public Hashtable buscaObjParticipantesPorId(int idGrupo, String plan) throws SQLException, NamingException {
				Hashtable resultado = new Hashtable();
                                getConexion();
				stmt = conn.createStatement();

				ObjParticipante objParticipante = null;
				try {
					rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta " +
											" FROM participantes,cuentas WHERE" +
											" participantes.estadoDeRegistro = 1 " +
											" AND participantes.idGrupo =" + idGrupo +
											" AND participantes.idParticipante = cuentas.idParticipante" +
											" AND cuentas.estadoDeRegistro = 1 " +
											" AND cuentas.estatus = 1 " +
											" AND cuentas.plan ='" + plan + "'");
					while (rst.next()) {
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
                                                objParticipante.setIdCuenta(rst.getInt(12));
                                                resultado.put(""+objParticipante.getIdParticipante(), objParticipante);
					}
				} catch (SQLException e) {
					e.printStackTrace();
					String metodo = "ObjParticipante buscaObjParticipantePorClave(" + idGrupo + "," + plan + ")";
					throw new SQLException("\n Error BD: " + metodo );
				} finally {
					returnConexion(conn,ps,rst,stmt);
				}
				return resultado;
			}                        
//
                public String buscaNombreParticipantePorId(String idParticipante,int idGrupo, String plan) throws SQLException, NamingException {
				getConexion();
				stmt = conn.createStatement();

				String nombreParticipante = null;
				try {
					rst = stmt.executeQuery("SELECT participantes.nombreParticipante " +
											" FROM participantes,cuentas WHERE" +
											" participantes.estadoDeRegistro = 1 " +
											" AND participantes.idParticipante = " + idParticipante +
											" AND participantes.idGrupo =" + idGrupo +
											" AND participantes.idParticipante = cuentas.idParticipante" +
											" AND cuentas.estadoDeRegistro = 1 " +
											" AND cuentas.estatus = 1 " +
											" AND cuentas.plan ='" + plan + "'");
					if (rst.next()) {
						nombreParticipante = rst.getString(1);
					}
				} catch (SQLException e) {
					e.printStackTrace();
					String metodo = "String buscaNombreParticipantePorId(" + idParticipante + "," + idGrupo + "," + plan + ")";
					throw new SQLException("\n Error BD: " + metodo );
				} finally {
					returnConexion(conn,ps,rst,stmt);
				}
				return nombreParticipante;
			}

				//Ernesto Para llenar el combo de los posibles participantes
					public Vector buscaParticipantesConCuenta(int idGrupo, String plan) throws SQLException, NamingException {
						getConexion();
						stmt = conn.createStatement();
						Vector vec = new Vector();

						try {
							rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta" +
													" FROM participantes,cuentas WHERE" +
                                                    " participantes.estadoDeRegistro = 1 " +
													" AND participantes.idGrupo =" + idGrupo +
													" AND cuentas.estadoDeRegistro = 1 " +
													" AND cuentas.estatus = 1 " +
													" AND participantes.idParticipante = cuentas.idParticipante" +
													" AND cuentas.plan ='" + plan + "' ORDER BY participantes.nombreParticipante");
							while (rst.next()) {
								ObjParticipanteCuenta objParticipanteCuenta = null;
								objParticipanteCuenta = new ObjParticipanteCuenta();
								objParticipanteCuenta.setIdGrupo(rst.getInt(1));
								objParticipanteCuenta.setIdParticipante(rst.getInt(2));
								objParticipanteCuenta.setClave(rst.getString(3));
								objParticipanteCuenta.setNombre(rst.getString(4));
								objParticipanteCuenta.setRfc(rst.getString(5));
								objParticipanteCuenta.setLogin(rst.getString(6));
								objParticipanteCuenta.setPassword(rst.getString(7));
								objParticipanteCuenta.setFechaIngreso(rst.getLong(8));
								objParticipanteCuenta.setIdStatus(rst.getInt(9));
								objParticipanteCuenta.setSalarioBruto(rst.getDouble(10));
								objParticipanteCuenta.setSalarioNeto(rst.getDouble(11));
								objParticipanteCuenta.setIdCuenta(rst.getInt(12));
								vec.add(objParticipanteCuenta);
							}
						} catch (SQLException e) {
							e.printStackTrace();
							String metodo = "ObjParticipanteCuenta buscaParticipanteConCuenta("+ idGrupo + "," + plan + ")";
							throw new SQLException("\n Error BD: " + metodo );
						} finally {
							returnConexion(conn,ps,rst,stmt);
						}
						return vec;
					}

					/*Ernesto 07/06/07*/
					public Vector buscaParticipantesVirtuales(int idGrupo) throws SQLException, NamingException, RemoteException {
						Vector resultados = new Vector();

						try {
							getConexion();
							stmt = conn.createStatement();

							rst = stmt.executeQuery("SELECT cuentas.idCuenta,cuentas.estatus FROM participantes,cuentas WHERE participantes.idParticipante = cuentas.idParticipante AND " +
													" participantes.estadoDeRegistro = 1 AND cuentas.estadoDeRegistro = 1 AND " +
													" participantes.nombreparticipante='No identificado' AND participantes.idgrupo= " + idGrupo);

							while(rst.next()){
								int idCuenta = rst.getInt(1);
								ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
								osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipante(idCuenta);
								osmfa.idCuenta = idCuenta;
								osmfa.estatus = rst.getInt(2);
								resultados.add(osmfa);
							}

						}catch (SQLException e) {
							e.printStackTrace();
							String metodo = "Vector buscaParticipantesVirtuales(int idGrupo)";
							throw new SQLException("\n Error BD: " + metodo );
						} finally {
							returnConexion(conn,ps,rst,stmt);
						}
						return resultados;
	}

	public DatClasificacionParticipante traeDatClasificacionParticipante(int idParticipante) throws SQLException, NamingException, RemoteException {
						DatClasificacionParticipante datClasificacionParticipante = new DatClasificacionParticipante();

						try {
							getConexion();
							stmt = conn.createStatement();

							rst = stmt.executeQuery("SELECT clasificacionParticipante.tipo,clasificacionParticipante.subTipo,clasificacionParticipante.descripcion FROM clasificacionParticipante WHERE clasificacionParticipante.estadoDeRegistro=1 and clasificacionParticipante.idParticipante=" + idParticipante);

							while(rst.next()){
								String descripcion = rst.getString(3);
								if(rst.getInt(1)==1){ datClasificacionParticipante.setRegion(descripcion);}
								else if(rst.getInt(1)==2){ datClasificacionParticipante.setSucursal(descripcion);}
								else if(rst.getInt(1)==3){
									datClasificacionParticipante.setTipoNomina(rst.getInt(2));
								}
								else if(rst.getInt(1)==4){
									datClasificacionParticipante.setTipoContrato(rst.getInt(2));
								}
								else if(rst.getInt(1)==5){
									datClasificacionParticipante.setTipoParticipante(rst.getInt(2));
								}
								else if(rst.getInt(1)==6){
									datClasificacionParticipante.setTipoPuesto(rst.getInt(2));
								}
							}

						}catch (SQLException e) {
							e.printStackTrace();
							String metodo = "Vector buscaParticipantesVirtuales(int idGrupo)";
							throw new SQLException("\n Error BD: " + metodo );
						} finally {
							returnConexion(conn,ps,rst,stmt);
						}
						return datClasificacionParticipante;
	}
	public Hashtable traeDatClasificacionParticipante(ObjGrupo objGrupo) throws SQLException, NamingException, RemoteException {

		Hashtable hashObjDatClasificacionParticipante=new Hashtable();
		DatClasificacionParticipante datClasificacionParticipante = null;
		int i = 1;
					try {
						getConexion();
						stmt = conn.createStatement();
						rst = stmt.executeQuery("SELECT DISTINCT(p.idParticipante),c.subTipo,c.descripcion,c.tipo" +
												" FROM clasificacionParticipante c,participantes p " +
												" WHERE c.estadoDeRegistro = 1 " +
												" AND c.idparticipante=p.idparticipante " +
												" AND p.idgrupo = " + objGrupo.getIdGrupo() +
												" AND p.estadoderegistro=1 order by idParticipante");

						while(rst.next()){

							if(i==1){
								datClasificacionParticipante = new DatClasificacionParticipante();
							}

							String descripcion = rst.getString(3);
							int TIPO=rst.getInt(4);
							int SubTipo=rst.getInt(2);
							if (TIPO == 1) {
								datClasificacionParticipante.setRegion(descripcion);
							} else if (TIPO == 2) {
								datClasificacionParticipante.setSucursal(descripcion);
							} else if (TIPO == 3) {
								datClasificacionParticipante.setTipoNomina(SubTipo);
							} else if (TIPO == 4) {
								datClasificacionParticipante.setTipoContrato(SubTipo);
							} else if (TIPO== 5) {
								datClasificacionParticipante.setTipoParticipante(SubTipo);
							} else if (TIPO== 6) {
								datClasificacionParticipante.setTipoPuesto(SubTipo);
							}


							if(i==6){
								datClasificacionParticipante.setIdParticipante(rst.getInt(1));
								hashObjDatClasificacionParticipante.put(""+datClasificacionParticipante.getIdParticipante(),datClasificacionParticipante);
								i=1;
							}else{
								i++;
							}
						}//while

						}catch (SQLException e) {
							e.printStackTrace();
							String metodo = "Vector buscaParticipantesVirtuales(int idGrupo)";
							throw new SQLException("\n Error BD: " + metodo );
						} finally {
							returnConexion(conn,ps,rst,stmt);
						}
						return hashObjDatClasificacionParticipante;
	}

    public Hashtable traeInformacionParticipantePorGrupo(int idGrupo) throws SQLException, NamingException, RemoteException {

        Hashtable resultado = new Hashtable();
        try {
            getConexion();
            stmt = conn.createStatement();
            //El parametro 66 es la Tasa/Sobretasa variable que se agrego.
            rst = stmt.executeQuery("SELECT i.idParticipante, i.id_tipo, i.valor " +
                                    " FROM informacionparticipantes i,participantes p " +
                                    " WHERE i.estadoDeRegistro = 1 " +
                                    " AND i.idparticipante=p.idparticipante " +
                                    " AND p.idgrupo = " + idGrupo +
                                    " AND (i.id_tipo = 1 OR i.id_tipo = 47 OR i.id_tipo = 56 "+
                                    " OR i.id_tipo = 57 OR i.id_tipo = 58 OR i.id_tipo = 48"  +
                                    " OR i.id_tipo = 49 OR i.id_tipo = 50 OR i.id_tipo = 51" +
                                    " OR i.id_tipo = 59 OR i.id_tipo = 60 OR i.id_tipo = 61 OR i.id_tipo = 62 OR i.id_tipo = 66)" +
                                    " AND p.estadoderegistro=1 ORDER BY p.idparticipante");
            while(rst.next()){
                resultado.put(rst.getInt("idParticipante")+","+rst.getInt("id_tipo"), rst.getString("valor"));
            }
	}catch (SQLException e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }
    
    public DatInformacionParticipante traeInformacionParticipante(int idParticipante) throws SQLException, NamingException, RemoteException {

        DatInformacionParticipante dip = new DatInformacionParticipante();
        try {
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT i.idParticipante,i.id_tipo, i.valor "
                    + " FROM informacionparticipantes i,participantes p "
                    + " WHERE i.estadoDeRegistro = 1 "
                    + " AND i.idparticipante=p.idparticipante "
                    + " AND p.idParticipante = ?"
                    + " AND p.estadoderegistro=1");
            ps.setInt(1, idParticipante);
            rst = ps.executeQuery();

            while (rst.next()) {
                if (rst.getInt("ID_TIPO") == 1) {
                    dip.setMaximoAPrestar(rst.getDouble("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 2) {
                    dip.setBanco(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 3) {
                    dip.setNumeroSeguridadSocial(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 4) {
                    dip.setEdad(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 5) {
                    dip.setRfc(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 6) {
                    dip.setIdentificacion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 7) {
                    dip.setNumeroIdentificacion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 8) {
                    dip.setFechaValidezIdentificacion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 9) {
                    dip.setSexo(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 10) {
                    dip.setEstadoCivil(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 11) {
                    dip.setDireccion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 12) {
                    dip.setNumeroExterior(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 13) {
                    dip.setNumeroInterior(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 14) {
                    dip.setColoniaOFraccionamiento(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 15) {
                    dip.setMunicipioODelegacion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 16) {
                    dip.setClaveEstado(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 17) {
                    dip.setCodigoPostal(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 18) {
                    dip.setPrefijoTelefono1(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 19) {
                    dip.setNumeroTelefonico1(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 20) {
                    dip.setNumeroCelular(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 21) {
                    dip.setEmail(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 22) {
                    dip.setFechaOtorgamientoCreditoInfonavit(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 23) {
                    dip.setFechaOtorgamientoCreditoMonex(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 24) {
                    dip.setNumeroCreditoInfonavit(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 25) {
                    dip.setPlazoCreditoMeses(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 26) {
                    dip.setMontoTotalCredito(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 27) {
                    dip.setMontoDisponibleEfectivo(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 28) {
                    dip.setPagoMensual(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 29) {
                    dip.setNumeroTarjetaSiVale(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 30) {
                    dip.setTasaDeInteres(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 31) {
                    dip.setCat(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 32) {
                    dip.setSaldoSubcuentaVivienda97(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 33) {
                    dip.setFolioBuro(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 34) {
                    dip.setCodigoOcupacion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 35) {
                    dip.setFechaDePago(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 36) {
                    dip.setFechaDeCorte(rst.getString("VALOR"));
                }
                
                if (rst.getInt("ID_TIPO") == 40) {
                    dip.setContrato(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 41) {
                    dip.setUnidades(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 42) {
                    dip.setMontoContratado(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 43) {
                    dip.setAnioDeMaduracion(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 44) {
                    dip.setBeneficiario(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 45) {
                    dip.setTipoDePlan(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 46) {
                    dip.setFechaDeNacimiento(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 47) {
                    dip.setFechaIngreso(rst.getString("VALOR"));
                }
                if (rst.getInt("ID_TIPO") == 56) {
                    dip.setSalarioMensual(rst.getString("VALOR"));
                }
                 if (rst.getInt("ID_TIPO") == 62) {
                    dip.setAguinaldo(rst.getString("VALOR"));
                }
                
                idParticipante = rst.getInt("IDPARTICIPANTE");
                dip.setIdParticipante(idParticipante);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return dip;
    }

    public Vector traeInformacionParticipante(int idGrupo, int plan) throws SQLException, NamingException, RemoteException {

        Vector resultado = new Vector();
        Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenParticipantes(idGrupo, plan);
        

        try {
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("SELECT i.idParticipante,i.id_tipo, i.valor "
                    + " FROM informacionparticipantes i,participantes p "
                    + " WHERE i.estadoDeRegistro = 1 "
                    + " AND i.idparticipante=p.idparticipante "
                    + " AND p.idParticipante = ? "
                    + " AND p.estadoderegistro=1");

            for(int i=0; i<participantes.size(); i++){
                
                DatInformacionParticipante dip = new DatInformacionParticipante();
                ObjParticipante objParticipante = (ObjParticipante)participantes.elementAt(i);
                ps.setInt(1, objParticipante.getIdParticipante());
                rst = ps.executeQuery();
            
                while (rst.next()){
                    if (rst.getInt("ID_TIPO") == 1) {
                        dip.setMaximoAPrestar(rst.getDouble("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 2) {
                        dip.setBanco(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 3) {
                        dip.setNumeroSeguridadSocial(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 4) {
                        dip.setEdad(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 5) {
                        dip.setRfc(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 6) {
                        dip.setIdentificacion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 7) {
                        dip.setNumeroIdentificacion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 8) {
                        dip.setFechaValidezIdentificacion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 9) {
                        dip.setSexo(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 10) {
                        dip.setEstadoCivil(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 11) {
                        dip.setDireccion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 12) {
                        dip.setNumeroExterior(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 13) {
                        dip.setNumeroInterior(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 14) {
                        dip.setColoniaOFraccionamiento(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 15) {
                        dip.setMunicipioODelegacion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 16) {
                        dip.setClaveEstado(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 17) {
                        dip.setCodigoPostal(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 18) {
                        dip.setPrefijoTelefono1(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 19) {
                        dip.setNumeroTelefonico1(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 20) {
                        dip.setNumeroCelular(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 21) {
                        dip.setEmail(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 22) {
                        dip.setFechaOtorgamientoCreditoInfonavit(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 23) {
                        dip.setFechaOtorgamientoCreditoMonex(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 24) {
                        dip.setNumeroCreditoInfonavit(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 25) {
                        dip.setPlazoCreditoMeses(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 26) {
                        dip.setMontoTotalCredito(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 27) {
                        dip.setMontoDisponibleEfectivo(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 28) {
                        dip.setPagoMensual(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 29) {
                        dip.setNumeroTarjetaSiVale(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 30) {
                        dip.setTasaDeInteres(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 31) {
                        dip.setCat(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 32) {
                        dip.setSaldoSubcuentaVivienda97(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 33) {
                        dip.setFolioBuro(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 34) {
                        dip.setCodigoOcupacion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 35) {
                        dip.setFechaDePago(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 36) {
                        dip.setFechaDeCorte(rst.getString("VALOR"));
                    }
                
                    if (rst.getInt("ID_TIPO") == 40) {
                        dip.setContrato(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 41) {
                        dip.setUnidades(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 42) {
                        dip.setMontoContratado(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 43) {
                        dip.setAnioDeMaduracion(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 44) {
                        dip.setBeneficiario(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 45) {
                        dip.setTipoDePlan(rst.getString("VALOR"));
                    }
                    if (rst.getInt("ID_TIPO") == 46) {
                        dip.setFechaDeNacimiento(rst.getString("VALOR"));
                    }
                
                    dip.setIdParticipante(objParticipante.getIdParticipante());
                }
                
                if(0 == dip.getIdParticipante()){
                    dip.setIdParticipante(objParticipante.getIdParticipante());
                }
                
                resultado.add(dip);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public Vector traerTodosParticipantesGrupoPaginado(int idGrupo, String plan, int pagina, int tamanioDePagina, String orden,String estatus) throws SQLException, NamingException {
			getConexion();

			stmt = conn.createStatement();

			Vector administradores = new Vector();
			ObjListaParticipantes objListaParticipantes = null;
			String query = "SELECT distinct idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus FROM( SELECT distinct idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus, rownum rn"+
					" FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus"+
					" FROM movimientos,participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
					" AND movimientos.idcuenta = cuentas.idcuenta " +
                                        " AND cuentas.estatus IN (" + estatus + ")" +
					" AND movimientos.tipo = 1026" +
					" AND movimientos.estadoderegistro = 1"+
					" AND participantes.idParticipante = cuentas.idParticipante AND cuentas.plan = "+ plan + " AND cuentas.estadoDeRegistro = 1 ORDER BY participantes." + orden + "))" +
					" WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + ((pagina * tamanioDePagina)+tamanioDePagina);

			try {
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

	public Vector traerTodosParticipantesGrupoPaginado(int idGrupo, String plan, int pagina, int tamanioDePagina, String criterioDeBusqueda, String criterio, String orden, String estatus) throws SQLException, NamingException {
			getConexion();

			stmt = conn.createStatement();

			Vector administradores = new Vector();
			ObjListaParticipantes objListaParticipantes = null;
			String query = "";
			if(criterioDeBusqueda.equals("porNombre"))
			{
				query = "SELECT distinct idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus FROM( SELECT distinct idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus, rownum rn" +
							   " FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus" +
							   " FROM movimientos,participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
							   " AND movimientos.idcuenta = cuentas.idcuenta " +
                                                           " AND cuentas.estatus IN(" + estatus + ")" +
							   " AND movimientos.tipo = 1026" +
							   " AND movimientos.estadoderegistro = 1" +
							   " AND UPPER(participantes.nombreparticipante) LIKE '"+criterio+"%'"+
							   " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.plan = " + plan +
							   " AND cuentas.estadoDeRegistro = 1 ORDER BY participantes." +
							   orden + "))" +
							   " WHERE rn >= " + pagina * tamanioDePagina +
							   " AND rn < " +
							   ((pagina * tamanioDePagina) + tamanioDePagina);
			}
			else if(criterioDeBusqueda.equals("porClave"))
			{
				query = "SELECT * FROM( SELECT distinct idParticipante, nombreParticipante, claveParticipante, idStatus, idCuenta, estatus, rownum rn" +
							   " FROM(SELECT participantes.idParticipante, participantes.nombreParticipante, participantes.claveParticipante, participantes.idStatus, cuentas.idCuenta, cuentas.estatus" +
							   " FROM movimientos,participantes,cuentas WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo +
							   " AND movimientos.idcuenta = cuentas.idcuenta " +
                                                           " AND cuentas.estatus IN(" + estatus + ")" +
							   " AND movimientos.tipo = 1026" +
							   " AND movimientos.estadoderegistro = 1" +
							   " AND UPPER(participantes.claveParticipante) LIKE '"+criterio+"%'"+
							   " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.plan = " + plan +
							   " AND cuentas.estadoDeRegistro = 1 ORDER BY participantes." +
							   orden + "))" +
							   " WHERE rn >= " + pagina * tamanioDePagina +
							   " AND rn < " +
							   ((pagina * tamanioDePagina) + tamanioDePagina);
		    }
			try {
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


	public int traerNumeroDePaginasDepositosExtraordinarios(int tamanioDePagina, int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		String query = "SELECT COUNT(*) FROM participantes,cuentas,movimientos WHERE participantes.estadoDeRegistro = 1 AND participantes.idGrupo = " + idGrupo + "AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estadoDeRegistro = 1 AND cuentas.plan = '" + plan + "' AND movimientos.tipo = 1026 AND movimientos.idcuenta = cuentas.idcuenta AND movimientos.estadoderegistro = 1";

		int valor = 0;
		try {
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

	//Metodo Temporal para que solo existan 6 registros de Clasificacion por participante
	public boolean revisionClasificaciones(int tipo) throws SQLException, NamingException, RemoteException {
		boolean resultado = false;
		getConexion();
		stmt = conn.createStatement();

		try {

			if(tipo == 0){
				ps = conn.prepareStatement("DELETE FROM CLASIFICACIONPARTICIPANTE WHERE ROWID IN( " +
								  " SELECT rn FROM ( " +
								  " SELECT * FROM ( " +
								  " SELECT ROWID rn, ROWNUM rnum FROM CLASIFICACIONPARTICIPANTE WHERE CLASIFICACIONPARTICIPANTE.idparticipante = ? " +
								  " ) WHERE rnum > 6 ))");
			}else if(tipo == 1){
				ps = conn.prepareStatement("UPDATE CLASIFICACIONPARTICIPANTE SET estadoDeRegistro = 2 WHERE ROWID IN( " +
							  " SELECT rn FROM ( " +
							  " SELECT * FROM ( " +
							  " SELECT ROWID rn, ROWNUM rnum FROM CLASIFICACIONPARTICIPANTE WHERE CLASIFICACIONPARTICIPANTE.idparticipante  = ? " +
							  " ) WHERE rnum > 6 ))");
			}

			Vector gruposPlan = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGruposDeUnPlan("1");

			for(int i=0; i< gruposPlan.size(); i++){
				ObjGrupo objGrupo = (ObjGrupo)gruposPlan.elementAt(i);
				Vector participantes = traerTodosLosParticipantesDeUnGrupo(objGrupo.getIdGrupo(),"1");
				for(int j=0; j<participantes.size();j++){
					ObjParticipante op = (ObjParticipante)participantes.elementAt(j);
					ps.setInt(1,op.getIdParticipante());
					ps.addBatch();
				}
				ps.executeBatch();
				ps.clearParameters();
				//System.out.println("i: " + i);
			}

			gruposPlan = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGruposDeUnPlan("3");

			sis.ejb.EjbParticipantesRemote ep = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

			for(int i=0; i< gruposPlan.size(); i++){
							ObjGrupo objGrupo = (ObjGrupo)gruposPlan.elementAt(i);
							Vector participantes = ep.traerTodosLosParticipantesDeUnGrupo(objGrupo.getIdGrupo(),"3");
							for(int j=0; j<participantes.size();j++){
								ObjParticipante op = (ObjParticipante)participantes.elementAt(j);
								ps.setInt(1,op.getIdParticipante());
								ps.addBatch();
							}
							ps.executeBatch();
							ps.clearParameters();
			}

			//consultaSQL = "SELECT DISTINCT(idParticipante) FROM CLASIFICACIONPARTICIPANTE";
			//rst = stmt.executeQuery(consultaSQL);
			//while(rst.next()){
			//	ps.setInt(1,rst.getInt(1));
			//	ps.addBatch();
			//}
			//ps.executeBatch();
			resultado = true;
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return resultado;
	}

	//Metodo Temporal para que solo existan 6 registros de Clasificacion por participante
	public boolean revisionClasificaciones(int tipo, int idGrupo, String plan) throws SQLException, NamingException, RemoteException {
		boolean resultado = false;
		getConexion();
		stmt = conn.createStatement();

		try {

			if(tipo == 0){
				ps = conn.prepareStatement("DELETE FROM CLASIFICACIONPARTICIPANTE WHERE ROWID IN( " +
								  " SELECT rn FROM ( " +
								  " SELECT * FROM ( " +
								  " SELECT ROWID rn, ROWNUM rnum FROM CLASIFICACIONPARTICIPANTE WHERE CLASIFICACIONPARTICIPANTE.idparticipante = ? " +
								  " ) WHERE rnum > 6 ))");
			}else if(tipo == 1){
				ps = conn.prepareStatement("UPDATE CLASIFICACIONPARTICIPANTE SET estadoDeRegistro = 2 WHERE ROWID IN( " +
							  " SELECT rn FROM ( " +
							  " SELECT * FROM ( " +
							  " SELECT ROWID rn, ROWNUM rnum FROM CLASIFICACIONPARTICIPANTE WHERE CLASIFICACIONPARTICIPANTE.idparticipante  = ? " +
							  " ) WHERE rnum > 6 ))");
			}

			Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo,plan);
			for(int j=0; j<participantes.size();j++){
				ObjParticipante op = (ObjParticipante)participantes.elementAt(j);
				ps.setInt(1,op.getIdParticipante());
				ps.addBatch();
			}
			ps.executeBatch();

			//consultaSQL = "SELECT DISTINCT(idParticipante) FROM CLASIFICACIONPARTICIPANTE";
			//rst = stmt.executeQuery(consultaSQL);
			//while(rst.next()){
			//	ps.setInt(1,rst.getInt(1));
			//	ps.addBatch();
			//}
			//ps.executeBatch();
			resultado = true;
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return resultado;
	}

    public boolean actualizaInformacionParticipantes(ArrayList participantes, int idGrupo) throws
            SQLException, NamingException {
        boolean resultado = false;

        getConexion();

        try {
            Hashtable parametros = new MbdParametros().obtenerParametrosDeGrupo(idGrupo);
            if (((String) parametros.get("82")).equals("claveParticipante")) {
                consultaSQL = "UPDATE participantes set loginparticipante =?,passwordparticipante=? WHERE claveparticipante=? AND idGrupo = ?";
            } else {
                consultaSQL = "UPDATE participantes set loginparticipante =?,passwordparticipante=? WHERE idParticipante=? AND idGrupo = ?";
            }

            ps = conn.prepareStatement(consultaSQL);

            for (int i = 0; i < participantes.size(); i++) {
                DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante) participantes.get(i);
                ps.setString(1, datInformacionParticipante.getLogin());
                ps.setString(2, datInformacionParticipante.getPassword());
                ps.setString(3, datInformacionParticipante.getClaveParticipante());
                ps.setInt(4, idGrupo);
                ps.addBatch();
            }
            ps.executeBatch();
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "actualizaInformacionParticipantes()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

	/**
	 *
	 * */
	public ArrayList getDescripcionClasificacion(int idGrupo,int tipo){
	ArrayList arrayDescripcion=new ArrayList();
	String query="SELECT  DISTINCT(c.descripcion )"+
				 "FROM clasificacionparticipante c "+
				 "WHERE c.idgrupo=? "+
				 "and c.tipo=? "+
				 "and c.estadoderegistro=1 "+
				 "and c.descripcion<>'0'"+
				 "order by c.descripcion asc";

		try {
			getConexion();
			 ps= conn.prepareStatement(query);
			 ps.setInt(1,idGrupo);
			 ps.setInt(2,tipo);
			 rst=ps.executeQuery();
			 while(rst.next()){
				 arrayDescripcion.add(rst.getString("descripcion"));
			 }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return arrayDescripcion;
	}
        

	/**
	 * By Marco Alvarado
         * - Obtiene el nombre de la clasificación
	 * */
	public ArrayList getDescripcionClasificacionConCatalogo(int idGrupo,int tipo){
	ArrayList arrayDescripcion=new ArrayList();
	String query="SELECT  DISTINCT(c.descripcion )"+ 
				 "FROM clasificacion c "+
				 "WHERE c.idgrupo=? "+
				 "and c.idtipoclasificacion=? "+
				 "and c.estadoderegistro=1 "+
				 "and c.descripcion<>'0'"+
				 "order by c.descripcion asc";

		try {
			getConexion();
			 ps= conn.prepareStatement(query);
			 ps.setInt(1,idGrupo);
			 ps.setInt(2,tipo);
			 rst=ps.executeQuery();
			 while(rst.next()){
				 arrayDescripcion.add(rst.getString("descripcion"));
			 }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return arrayDescripcion;
	}
	/**
	 * By Marco Alvarado
         * - Obtiene el codigo de la clasificación
	 * */
	public ArrayList getDescripcionClasificacionConCodigo(int idGrupo,int tipo){
	ArrayList arrayCodigo=new ArrayList();
	String query="SELECT  c.codigo "+
				 "FROM clasificacion c "+
				 "WHERE c.idgrupo=? "+
				 "and c.idtipoclasificacion=? "+
				 "and c.estadoderegistro=1 "+
				 "and c.descripcion<>'0'"+
				 "order by c.descripcion asc";

		try {
			getConexion();
			 ps= conn.prepareStatement(query);
			 ps.setInt(1,idGrupo);
			 ps.setInt(2,tipo);
			 rst=ps.executeQuery();
			 while(rst.next()){
				 arrayCodigo.add(rst.getString("codigo"));
			 }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return arrayCodigo;
	}


    public ArrayList getDescripcionClasificacionSeg(int idGrupo,int tipo){
        ArrayList arrayDescripcion=new ArrayList();
	String query="SELECT  DISTINCT(c.descripcion)"+
                        "FROM clasificacion c "+
			"WHERE c.idgrupo=? "+
			"and c.idtipoclasificacion=? "+
			"and c.estadoderegistro=1 "+
			"and c.descripcion<>'0'"+
			"order by c.descripcion asc";

        try{
            getConexion();
            ps= conn.prepareStatement(query);
            ps.setInt(1,idGrupo);
            ps.setInt(2,tipo);
            rst=ps.executeQuery();
            while(rst.next()){
                arrayDescripcion.add(rst.getString("descripcion"));
            }
	}catch(SQLException ex){
            System.out.println(ex.getMessage());
	}catch(NamingException ex){
            System.out.println(ex.getMessage());
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return arrayDescripcion;
    }


    public String obtenerDatosSegmento(int idGrupo, int idTipo, String codigo){
        String resultado = "";
        try{
            getConexion();
                stmt = conn.createStatement();
		rst=stmt.executeQuery("SELECT descripcion FROM clasificacion " +
                                        " WHERE idGrupo =  " + idGrupo +
                                        " AND estadoderegistro = 1 " +
                                        " AND idTipoClasificacion = " + idTipo +
                                        " AND codigo = '" + codigo + "'");
                while(rst.next()){
                    resultado = rst.getString("descripcion");
                }
                return resultado;
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return resultado;

    }

	public ArrayList getIdParticipantesConFiltro(String query){
		ArrayList idParticipantes=new ArrayList();
		try {
				getConexion();
				stmt = conn.createStatement();
				 rst=stmt.executeQuery(query);
				 while(rst.next()){
					 idParticipantes.add(rst.getString("idparticipante"));
				 }

			} catch (SQLException ex) {
				System.out.println(ex.getMessage());
			} catch (NamingException ex) {
				System.out.println(ex.getMessage());
			}finally {
				returnConexion(conn, ps, rst, stmt);
			}


		return idParticipantes;
}

    public Hashtable obtenBeneficiosAdquiridosParticipanteAfecha(int idParticipante,long fechaLiq){
        Hashtable ba = new Hashtable();
		try {
			getConexion();
            ResultSet rst2 = null;
			 stmt = conn.createStatement();
			 rst=stmt.executeQuery("select  p.fechadeingreso fecha, p.idgrupo grupo " +
                                    " from participantes p " +
                                    " where p.estadoderegistro = 1 " +
                                    " and p.idparticipante = "+idParticipante);             
             if(rst.next()){
                 //ANTERIOR double antiguedad = HerramientasFecha.calculaNumeroMeses(new Date(rst.getLong("fecha")),new Date(fechaLiq))/12.0;
                 //System.out.println("fecha : " + sis.neg.HerramientasFecha.convierteLongACadenaCorta(rst.getLong("fecha")));
                 //System.out.println("fechaLiq : " + sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaLiq) );
                 double antiguedad = HerramientasFecha.calculaDiferenciaDeFechas(new Date(rst.getLong("fecha")),new Date(fechaLiq))/365.0;
                 int grupo = rst.getInt("grupo");
                 rst2 = stmt.executeQuery("select ba.inicio inicio, ba.fin fin, ba.porcentajemonto monto, ba.porcentajeintereses intereses, ba.tipodemovimiento tipo " +
                                          " from beneficiosadquiridos ba " +
                                          " where ba.inicio <= "+antiguedad+" "+
                                                " and (ba.fin > "+antiguedad+" or ba.fin <0) "+
                                                " and ba.idgrupo = "+grupo+" "+
                                                " and ba.estadoderegistro = 1 " +
                                              " order by ba.tipodemovimiento");
                 while(rst2.next()){
                     ObjBeneficioAdquirido oba = new ObjBeneficioAdquirido();
                     oba.setInicio(rst2.getInt("inicio"));
                     oba.setFin(rst2.getInt("fin"));
                     oba.setPorcentajeMonto(rst2.getInt("monto"));
                     oba.setPorcentajeIntereses(rst2.getInt("intereses"));
                     oba.setIdGrupo(grupo);
                     oba.setTipoMovimiento(rst2.getInt("tipo"));
                     ba.put(new Integer(oba.getTipoMovimiento()), oba);
                 }
             }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
            ex.printStackTrace();
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}
        return ba;
    }

    public Vector traerTodosParticipantesGrupoSegmentado(int idGrupo, String plan, String criterioDeBusqueda, String criterio, String orden, long fechaInicio, long fechaFin, String[] tiposMov, double montoMinimo, double montoMaximo, double saldoMinimo, double saldoMaximo) throws SQLException, NamingException {
        getConexion();

        stmt = conn.createStatement();
        
        String consultaFechaInicio = "";
        String consultaFechaFin = "";
        String consultaMontoMinimo = "";
        String consultaMontoMaximo = "";
        
        if(fechaInicio>0) consultaFechaInicio = " AND movimientos.fecha >= '" + fechaInicio + "'";
        if(fechaFin>0) consultaFechaFin = " AND movimientos.fecha <= '" + fechaFin + "'";
        if(montoMinimo>0) consultaMontoMinimo = " AND movimientos.monto> " + montoMinimo;
        if(montoMaximo>0) consultaMontoMaximo = " AND movimientos.monto< " + montoMaximo;

        String consultaTiposMov = "";
        if(tiposMov!=null){
            consultaTiposMov += " AND (";
        for (int i = 0; i < tiposMov.length; i++) {
            consultaTiposMov += "movimientos.tipo=" + tiposMov[i];
            if (i < (tiposMov.length - 1)) {
                consultaTiposMov += " or ";
            }
        }
            consultaTiposMov += ")";
        }
        
        Vector participantes = new Vector();

        String query = "SELECT participantes.nombreParticipante, participantes.claveParticipante, SUM (movimientos.monto) " +
                "FROM participantes,cuentas,movimientos WHERE " +
                "participantes.idGrupo ='" + idGrupo + "'" +
                " AND participantes.estadoDeRegistro = 1 " +
                " AND participantes.idParticipante = cuentas.idParticipante" +
                " AND cuentas.plan = '" + plan + "'" +
                " AND cuentas.estadoDeRegistro = 1 " +
                " AND cuentas.idCuenta = movimientos.idCuenta" +
                " AND movimientos.estadoDeRegistro = 1 " +
                    consultaMontoMinimo +
                    consultaMontoMaximo +
                    consultaTiposMov +
                    consultaFechaInicio +
                    consultaFechaFin;

        if (criterioDeBusqueda.equals("porNombre")) {
            query += " AND UPPER(participantes.nombreparticipante) LIKE '" + criterio + "%' ";
        } else if (criterioDeBusqueda.equals("porClave")) {
            query += " AND UPPER(participantes.claveParticipante) LIKE '" + criterio + "%' ";
        }
        query += " GROUP BY participantes.nombreParticipante, participantes.claveParticipante ORDER BY " + orden;
        try {
            rst = stmt.executeQuery(query);
            while (rst.next()) {
                if(rst.getDouble(3)>saldoMinimo && rst.getDouble(3) < saldoMaximo){
                    ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
                    objListaParticipantes.setNombre(rst.getString(1));
                    objListaParticipantes.setClaveParticipante(rst.getString(2));

                    participantes.addElement(objListaParticipantes);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error Consulta : " + query);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return participantes;
    }

	public Vector traerTodosLosParticipantesActivosDeUnaLista(int idGrupo, String plan, ArrayList arrayIds, int pagina, int tamanioDePagina) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
                
                StringBuffer query =new StringBuffer();
		query.append("SELECT * FROM(SELECT participantes.idGrupo, participantes.idParticipante, "+
                        "participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, "+
                        "participantes.loginParticipante, participantes.passwordParticipante,"+
                        "participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, "+
                        "participantes.salarioNeto, participantes.spei, rownum rn " +
				"FROM participantes,cuentas WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante=cuentas.idParticipante" +
				" AND cuentas.plan=" + plan);
                if (arrayIds.size() > 0) {
			  query.append("AND cuentas.idParticipante in(");
			  for (int i = 0; i < arrayIds.size(); i++) {
				  query.append(arrayIds.get(i));
				  if (i == arrayIds.size() - 1) {
					  continue;
				  } else {
					  query.append(",");
				  }
			  }
			  query.append(")");
		  }
                
                query.append(" AND cuentas.estatus<> 3 AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante)");
                query.append(" WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + ((pagina * tamanioDePagina)+tamanioDePagina));

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {
			rst = stmt.executeQuery(query.toString());
			while (rst.next()) {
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
                                objParticipante.setSpei(rst.getString(12));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnaLista(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}


	public Vector traerTodosLosParticipantesActivosDeUnaListaN(int idGrupo, String plan, ArrayList arrayIds, int pagina, int tamanioDePagina,String consultaIds) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

                StringBuffer query =new StringBuffer();
		query.append("SELECT * FROM (" +
			" SELECT a.*, rownum rn FROM ("+
                        " SELECT participantes.idGrupo, participantes.idParticipante, "+
                        "participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, "+
                        "participantes.loginParticipante, participantes.passwordParticipante,"+
                        "participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, "+
                        "participantes.salarioNeto, participantes.spei " +
				"FROM participantes,cuentas WHERE " +
				"participantes.estadoDeRegistro = 1 AND " +
				"participantes.idGrupo = " + idGrupo +
				" AND participantes.idParticipante=cuentas.idParticipante" +
				" AND cuentas.plan=" + plan);
                if (arrayIds.size() > 0) {
			  query.append(" AND cuentas.idParticipante in(" + consultaIds + ")" );
		  }

                query.append(" AND cuentas.estatus<> 3 AND cuentas.estadoDeRegistro = 1 ORDER BY participantes.nombreParticipante ASC) a)");
                query.append(" WHERE rn >= " + (1 + ((pagina*tamanioDePagina)-tamanioDePagina)) + " AND rn <= " + (pagina*tamanioDePagina));

		Vector administradores = new Vector();
		ObjParticipante objParticipante = null;
		try {

			rst = stmt.executeQuery(query.toString());
			while (rst.next()) {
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
                                objParticipante.setSpei(rst.getString(12));
				administradores.addElement(objParticipante);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosParticipantesActivosDeUnaLista(" + idGrupo + "," + plan + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}

    public String verificaParticipantes(Vector participantes, int idGrupo){
        String mensaje = "";
		try {
			getConexion();
                        ps = conn.prepareStatement("SELECT idParticipante FROM participantes WHERE idParticipante = ? and idgrupo = ?");
                        for(int i=0; i<participantes.size(); i++){
                            String idParticipante = (String) participantes.elementAt(i);
                            ps.setString(1,idParticipante);
                            ps.setInt(2,idGrupo);
                            rst = ps.executeQuery();

                            if(!rst.next()){
                                mensaje += "\nEl participante "+idParticipante+" no existe o no forma parte de esta empresa";
                            }
                        }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
            ex.printStackTrace();
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}
        return mensaje;
    }

    public boolean actualizarParticipantes(Vector participantes){
        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE participantes set nombreparticipante=?, fechadeingreso=? where idParticipante = ?");

            for(int i=0; i<participantes.size(); i++){
                String[] participante = (String[]) participantes.elementAt(i);
                long fechadeingreso = HerramientasFecha.convierteCadenaALong(participante[2]);
                ps.setString(1,participante[1]);
                ps.setLong(2,fechadeingreso);
                ps.setString(3,participante[0]);
                ps.executeUpdate();
            }
        }catch(SQLException ex){
            System.out.println(ex.getMessage());
            ex.printStackTrace();
            return false;
	}catch(NamingException ex){
            System.out.println(ex.getMessage());
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return true;
    }

    public boolean actualizarContrasenia(int idParticipante, String contraseniaNueva){
        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE participantes set passwordParticipante = ? WHERE idParticipante = ? AND estadoDeRegistro = 1");

                ps.setString(1,contraseniaNueva);
                ps.setInt(2,idParticipante);
                ps.executeUpdate();

        }catch(SQLException ex){
            System.out.println(ex.getMessage());
            ex.printStackTrace();
            return false;
	}catch(NamingException ex){
            System.out.println(ex.getMessage());
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return true;
    }
    
    public boolean reiniciarContrasenia(int idParticipante,int idGrupo) throws SQLException, NamingException, RemoteException{
        try{
            DatInformacionParticipante datInformacionParticipante = traeInformacionParticipante(idParticipante);
            
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE participantes set passwordParticipante = ? WHERE idParticipante = ? AND idGrupo = ? AND estadoDeRegistro = 1");
            ps.setString(1,sis.neg.HerramientasStrings.eliminaCaracteresFecha(datInformacionParticipante.getFechaDeNacimiento()));
            ps.setInt(2,idParticipante);
            ps.setInt(3,idGrupo);
            ps.executeUpdate();

        }catch(SQLException ex){
            System.out.println(ex.getMessage());
            ex.printStackTrace();
            return false;
	}catch(NamingException ex){
            System.out.println(ex.getMessage());
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return true;
    }    
    
    public boolean actualizarIdentificadoresParticipantes(Hashtable participantes, int idGrupo) throws SQLException, NamingException, RemoteException{
        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE participantes SET claveParticipante=? WHERE claveParticipante = ? AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo);

            Enumeration e = participantes.elements();
            Enumeration k = participantes.keys();

            String idAnterior = "";
            String idNuevo = "";

            while(e.hasMoreElements()){

                idAnterior = (String) k.nextElement();
                idNuevo = (String) e.nextElement();

                ps.setString(1,idNuevo);
                ps.setString(2,idAnterior);
                ps.addBatch();
            }

            ps.executeBatch();
            ps.clearBatch();

            //Verificar si se actualizará la Clasificacion del participante
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            if(((String)parametros.get("185")).equals("Si")){

                //Determinar cuantas segmentaciones serán ingresadas
                int numeroSegmentos = 0;
                String segmentos = "";

                if(!parametros.get("93").equals("No")){
                    segmentos = (String)parametros.get("93");
                    for(int j=0; j<segmentos.length(); j++){
                        if(segmentos.charAt(j) == '1'){
                            numeroSegmentos++;
                        }
                    }
                }

                Enumeration e1 = participantes.elements();
                Enumeration k1 = participantes.keys();

                ps = conn.prepareStatement("UPDATE clasificacionparticipante SET descripcion = ? WHERE idParticipante = (SELECT MAX(idParticipante) FROM participantes WHERE claveParticipante = ? AND idGrupo = " + idGrupo + " AND estadoDeRegistro = 1 )  AND tipo = ? AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo);

                String clasific = "";
                int inicio = 0, fin = 3;
                int id = 0;

                while(e1.hasMoreElements()){

                    inicio = 0;
                    fin = 3;
                    id = 0;

                    idAnterior = (String)k1.nextElement();
                    idNuevo = (String)e1.nextElement();

                    for(int g=0; g<numeroSegmentos; g++){
                        id++;
                        clasific = idNuevo.substring(inicio,fin);

                        ps.setString(1,clasific);
                        ps.setString(2,idNuevo);
                        ps.setInt(3,id);
                        ps.addBatch();

                        inicio +=3;
                        fin+=3;
                    }

                    ps.executeBatch();
                    ps.clearBatch();
                }
            }
        }catch(SQLException ex){
            System.out.println(ex.getMessage());
            ex.printStackTrace();
            return false;
        }catch (NamingException ex){
            System.out.println(ex.getMessage());
	}finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return true;
    }
  
    public boolean ingresaActualizaFechasDeIngreso(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws
            SQLException, NamingException {
        boolean resultado = false;

        for (int k = 0; k < tipos.length; k++) {

            PreparedStatement psUpdate = null;
            PreparedStatement psInsert = null;
            PreparedStatement psSelect = null;
            getConexion();
            try {
                psUpdate = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE idparticipante=? AND id_tipo=" + tipos[k]);
                psInsert = conn.prepareStatement("INSERT INTO informacionparticipantes (idParticipante, id_tipo, valor, estadoDeRegistro) VALUES (?," + tipos[k] + ",?,1)");
                psSelect = conn.prepareStatement("SELECT valor FROM informacionparticipantes WHERE idparticipante = ? AND id_tipo=" + tipos[k]);

                boolean inserts = false;
                boolean updates = false;
                for (int i = 0; i < participantes.size(); i++) {
                    DatInformacionParticipante dIP = (DatInformacionParticipante) participantes.get(i);
                    int idParticipante = buscaIdParticipantePorClave(dIP.getClaveParticipante(), idGrupo, plan);

                    String valor = "";
                    if (tipos[k] == 47) { // Fecha de Ingreso
                        valor = dIP.getFechaIngreso();
                    } else if (tipos[k] == 56) { // Salario Mensual
                        valor = dIP.getSalarioMensual();
                    } else if (tipos[k] == 57) { // Salario Neto Sueldo Quincenal
                        valor = dIP.getSalarioNetoQuincenal();
                    } else if (tipos[k] == 58) { // Porcentaje de Descuento Pensionada
                        valor = dIP.getPorcentaje();
                    } else if (tipos[k] == 59) { // Aportacion Ordinaria
                        valor = dIP.getAportacionOrdinaria();
                    } else if (tipos[k] == 60) { // Pago Capital
                        valor = dIP.getPagoCapital();
                    } else if (tipos[k] == 61) { // Pago Interes
                        valor = dIP.getPagoInteres();
                    }

                    boolean existe = false;

                    psSelect.setInt(1, idParticipante);
                    rst = psSelect.executeQuery();
                    existe = rst.next();

                    if (existe) {
                        psUpdate.setString(1, valor);
                        psUpdate.setInt(2, idParticipante);
                        psUpdate.executeUpdate();
                    } else {
                        psInsert.setInt(1, idParticipante);
                        psInsert.setString(2, valor);
                        psInsert.executeUpdate();
                    }

                }

            } catch (SQLException e) {
                e.printStackTrace();
                String metodo = "ingresaActualizaFechasDeIngreso()";
                throw new SQLException("\n Error BD: " + metodo);
            } finally {
                returnConexion(conn, psUpdate, rst, stmt);
                returnConexion(conn, psInsert, rst, stmt);
                returnConexion(conn, psSelect, rst, stmt);
            }
        }
        resultado = true;
        return resultado;
    }
  
    public boolean ingresaActualizaInfoParticipantes(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws
            SQLException, NamingException {
        boolean resultado = false;
        PreparedStatement ps2=null;
        PreparedStatement ps3=null;
        getConexion();
        try {
            ps3 = conn.prepareStatement("INSERT INTO informacionparticipantes (idParticipante, id_tipo, valor, estadoDeRegistro) VALUES (?,?,?,1)");
            ps2 = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE idparticipante=? AND id_tipo=? AND estadoDeRegistro = 1");
            
            for (int i = 0; i < participantes.size(); i++) {
                DatInformacionParticipante dIP = (DatInformacionParticipante) participantes.get(i);
                int idParticipante = buscaIdParticipantePorClave(dIP.getClaveParticipante(), idGrupo, plan);
                
                if(tipos.length == 4){
                
                    try { //Descuento Aportación 1
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[0]);
                        ps3.setString(3, dIP.getDescuentoApo1());
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getDescuentoApo1());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[0]);
                        ps2.executeUpdate();
                    }
                    try { //Descuento Aportación 2
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[1]);
                        ps3.setString(3, dIP.getDescuentoApo2());
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getDescuentoApo2());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[1]);
                        ps2.executeUpdate();
                    }
                    try { //Descuento Aportación 3
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[2]);
                        ps3.setString(3, dIP.getDescuentoApo3());
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getDescuentoApo3());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[2]);
                        ps2.executeUpdate();
                    }
                    try { //Descuento Aportación 4
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[3]);
                        ps3.setString(3, dIP.getDescuentoApo4());
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getDescuentoApo4());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[3]);
                        ps2.executeUpdate();
                    }
                
                }else{
                    try { //Descuento Aportación 2
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[0]);
                        ps3.setString(3, dIP.getDescuentoApo2());
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getDescuentoApo2());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[0]);
                        ps2.executeUpdate();
                    }
                }
            }
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "ingresaActualizaInfoParticipantes()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
        }
        return resultado;
    }
 
    public boolean ingresaActualizaInfoOrdinarios(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws
            SQLException, NamingException {
        boolean resultado = false;
        PreparedStatement ps2=null;
        PreparedStatement ps3=null;
        getConexion();
        try {
            ps3 = conn.prepareStatement("INSERT INTO informacionparticipantes (idParticipante, id_tipo, valor, estadoDeRegistro) VALUES (?,?,?,1)");
            ps2 = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE idparticipante=? AND id_tipo=? AND estadoDeRegistro = 1");
            
            for (int i = 0; i < participantes.size(); i++) {
                DatInformacionParticipante dIP = (DatInformacionParticipante) participantes.get(i);
                int idParticipante = buscaIdParticipantePorClave(dIP.getClaveParticipante(), idGrupo, plan);
                
                    
                    try { //SalarioMensual
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[0]);
                        ps3.setString(3, dIP.getSalarioMensual() );
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getSalarioMensual());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[0]);
                        ps2.executeUpdate();
                    }
                    try { //Fecha de ingreso
                        ps3.setInt(1, idParticipante);
                        ps3.setInt(2, tipos[1]);
                        ps3.setString(3, dIP.getFechaIngreso() );
                        ps3.executeUpdate();
                    } catch(Exception e) {
                        ps2.setString(1, dIP.getFechaIngreso());
                        ps2.setInt(2, idParticipante);
                        ps2.setInt(3, tipos[1]);
                        ps2.executeUpdate();
                    }
                
                
            }
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "ingresaActualizaInfoParticipantes()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
        }
        return resultado;
    }
 
    
    public boolean actualizaInformacionParticipante(int idParticipante, int idTipo, String valor) throws SQLException, NamingException {
        try{
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE idparticipante=? AND id_tipo=? AND estadoDeRegistro = 1");
            ps.setString(1, valor);
            ps.setInt(2,idParticipante);
            ps.setInt(3,idTipo);
            ps.executeUpdate();

        }catch(SQLException ex){
            System.out.println(ex.getMessage());
            ex.printStackTrace();
            return false;
	}catch(NamingException ex){
            System.out.println(ex.getMessage());
            return false;
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
        return true;
    }
    
    public boolean eliminaFechasDeIngreso(ArrayList participantes, int idGrupo, String plan, int[] tipos) throws
            SQLException, NamingException {
        boolean resultado = false;
        PreparedStatement ps2=null;
        getConexion();
        try {
            for(int k = 0; k < tipos.length; k++) {

                ps2 = conn.prepareStatement("UPDATE informacionparticipantes set valor='null' WHERE idparticipante=? AND id_tipo="+tipos[k]+" AND estadoDeRegistro = 1");


                for (int i = 0; i < participantes.size(); i++) {
                    DatInformacionParticipante dIP = (DatInformacionParticipante) participantes.get(i);
                    int idParticipante = buscaIdParticipantePorClave(dIP.getClaveParticipante(), idGrupo, plan);
                    ps2.setInt(1, idParticipante);
                    ps2.addBatch();
                }
                ps2.executeBatch();
                ps2.clearBatch();
            }
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "eliminaFechasDeIngreso()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps2, rst, stmt);
        }
        return resultado;
    }
    
    public String buscaInformacionDeParticipante(String claveParticipante, int idGrupo, String plan, int idTipo) throws
            SQLException, NamingException {
        String valor = "";
        PreparedStatement ps2=null;
        getConexion();
        try {
            ps2 = conn.prepareStatement("SELECT valor FROM informacionparticipantes WHERE " +
                                        "idParticipante = ? AND id_tipo = ? AND estadoderegistro=1");
            int idParticipante = buscaIdParticipantePorClave(claveParticipante, idGrupo, plan);
            ps2.setInt(1, idParticipante);
            ps2.setInt(2, idTipo);
            rst = ps2.executeQuery();
            if (rst.next()) {
                valor = rst.getString(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "buscaInformacionDeParticipante()";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps2, rst, stmt);
        }
        return valor;
    }
    
    public ArrayList buscaDescuentosDeParticipantes(int idGrupo) throws
            SQLException, NamingException {
        ArrayList informacion = new ArrayList();
        getConexion();
        try {
            ps = conn.prepareStatement("SELECT p.idParticipante, p.claveParticipante, i.id_tipo, i.valor, p.nombreParticipante FROM informacionparticipantes i, participantes p WHERE " +
                                        " p.idGrupo = ? AND p.idParticipante = i.idParticipante AND p.estadoDeRegistro=1 AND " +
                                        " (i.id_tipo = 52 OR i.id_tipo = 53 OR i.id_tipo = 54 OR i.id_tipo = 55) AND CAST(i.valor AS decimal) > 0");
            ps.setInt(1, idGrupo);
            rst = ps.executeQuery();
            while (rst.next()) {
                DatInformacionParticipante dIP = new DatInformacionParticipante();
                dIP.setIdParticipante(rst.getInt(1));
                dIP.setClaveParticipante(rst.getString(2));
                dIP.setTipoDescuento(rst.getString(3));
                dIP.setSolicitudDescuentoApo(rst.getString(4));
                dIP.setNombre(rst.getString(5));
                informacion.add(dIP);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "buscaDescuentosDeParticipantes("+idGrupo+")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return informacion;
    }

    public boolean actualizaClabeYBanco(ArrayList participantes, int idGrupo) throws
            SQLException, NamingException {
        boolean resultado = false;
        PreparedStatement ps2=null;
        PreparedStatement ps3=null;
        PreparedStatement ps4=null;
        PreparedStatement ps5=null;
        getConexion();

        try {
            Hashtable parametros = new MbdParametros().obtenerParametrosDeGrupo(idGrupo);
            boolean esClave = ((String) parametros.get("82")).equals("claveParticipante");
            if (esClave) {
                ps = conn.prepareStatement("UPDATE participantes set clabe=? WHERE claveparticipante=? AND idGrupo = ? AND estadoDeRegistro = 1");
            } else {
                ps = conn.prepareStatement("UPDATE participantes set clabe=? WHERE idParticipante=? AND idGrupo = ?");
            }
            //Consulta para obtener el idParticipante
            ps2 = conn.prepareStatement("SELECT cuentas.idParticipante FROM participantes,cuentas WHERE " +
                                        " participantes.claveParticipante = ? and participantes.idgrupo = ? and participantes.estadoderegistro=1 " +
                                        " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
            
            //Consulta para verificar si hay algun registro de banco
            ps3 = conn.prepareStatement("select valor from informacionparticipantes where id_tipo=2 and idParticipante=? and estadoderegistro=1");

            //Consulta para actualizar el registro banco
            ps4 = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE id_tipo=2 and idParticipante=? and estadoderegistro=1");

            //Consulta para insertar un registro banco
            ps5 = conn.prepareStatement("INSERT INTO informacionparticipantes (idParticipante, id_tipo, valor, estadoDeRegistro) VALUES (?,2,?,1)");
            for (int i = 0; i < participantes.size(); i++) {
                // Codigo para actualizar la CLABE
                DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante) participantes.get(i);
                ps.setString(1, datInformacionParticipante.getClabe());
                ps.setString(2, datInformacionParticipante.getClaveParticipante());
                ps.setInt(3, idGrupo);
                ps.addBatch();
                
                String idParticipante = datInformacionParticipante.getClaveParticipante();
                if (esClave) {
                    ps2.setString(1, datInformacionParticipante.getClaveParticipante());
                    ps2.setInt(2, idGrupo);
                    rst = ps2.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getString(1);
                    }
                }
                //Codigo para agregar el banco
                boolean existeBanco = false;
                ps3.setString(1, idParticipante);
                rst = ps3.executeQuery();
                existeBanco = rst.next();
                
                if(existeBanco){
                    ps4.setString(1, datInformacionParticipante.getBanco());
                    ps4.setString(2, idParticipante);
                    ps4.addBatch();
                }else{
                    ps5.setString(1, idParticipante);
                    ps5.setString(2, datInformacionParticipante.getBanco());
                    ps5.addBatch();
                }
            }
            ps.executeBatch();
            ps.clearBatch();
            
            ps4.executeBatch();
            ps.clearBatch();
            
            ps5.executeBatch();
            ps.clearBatch();
            
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "actualizaClabeYBanco(ArrayList participantes, int idGrupo)";
            //throw new SQLException("\n Error BD: " + metodo
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, ps4, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
        }
        return resultado;
    }

	public DatInformacionParticipante buscaClabeYBancoParticipante(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                datInformacionParticipante.setIdParticipante(idParticipante);
		try {
			rst = stmt.executeQuery("SELECT claveParticipante,clabe FROM participantes WHERE estadoDeRegistro = 1 AND idParticipante = " + idParticipante);///*Cesar 171209*/
			if (rst.next()) {
				datInformacionParticipante.setClaveParticipante(rst.getString(1));
                                datInformacionParticipante.setClabe(rst.getString(2));
			}
			rst = stmt.executeQuery("SELECT valor FROM informacionparticipantes WHERE id_tipo=2 AND estadoDeRegistro = 1 AND idParticipante = " + idParticipante);///*Cesar 171209*/
			if (rst.next()) {
				datInformacionParticipante.setBanco(rst.getString(1));
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "ObjParticipante buscaClabeYBancoParticipante(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return datInformacionParticipante;
	}

    public boolean actualizaClabeYBanco(DatInformacionParticipante datInformacionParticipante, boolean insertar) throws
            SQLException, NamingException {
        boolean resultado = false;
        getConexion();     

        try {
            ps = conn.prepareStatement("UPDATE participantes set clabe=? WHERE idParticipante=?");
            ps.setString(1, datInformacionParticipante.getClabe());
            ps.setInt(2, datInformacionParticipante.getIdParticipante());
            ps.executeUpdate();
                
            if (insertar) {
                ps = conn.prepareStatement("INSERT INTO informacionparticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,2,1)");
            } else {
                ps = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE id_tipo=2 and idParticipante=? and estadoderegistro=1");
            }
            ps.setString(1, datInformacionParticipante.getBanco());
            ps.setInt(2, datInformacionParticipante.getIdParticipante());
            ps.executeUpdate();
            
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "actualizaClabeYBanco(DatInformacionParticipante datInformacionParticipante, boolean insertar)";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

	public boolean existeBanco(String banco) throws SQLException, NamingException {
                boolean existe = false;
		getConexion();
		stmt = conn.createStatement();

		try {
			rst = stmt.executeQuery("SELECT ID_INSTITUCION FROM CATALOGO_BANCOS WHERE ID_INSTITUCION = '" + banco + "' AND estado_de_registro = 1");
			existe = rst.next();
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "booelan existeBanco(" + banco + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public Vector traerTodosLosBancos() throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector bancos = new Vector();
		try {

			rst = stmt.executeQuery("SELECT ID_INSTITUCION, NOM_INSTITUCION FROM CATALOGO_BANCOS WHERE estado_de_registro = 1 ORDER BY NOM_INSTITUCION");
			while (rst.next()) {
                            String banco [] = {rst.getString(1),rst.getString(2)};
                            bancos.add(banco);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosBancos()";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return bancos;
	}

	public Hashtable traerBancos() throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable bancos = new Hashtable();
		try {

			rst = stmt.executeQuery("SELECT ID_INSTITUCION, NOM_INSTITUCION FROM CATALOGO_BANCOS WHERE estado_de_registro = 1");
			while (rst.next()) {
                            bancos.put(rst.getString(1), rst.getString(2));
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "Vector traerTodosLosBancos()";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return bancos;
	}

    public boolean actualizaAccesoParticipantes(int idGrupo, String datosID[], String datosLogin[], String datosPassword[], String cambioEstatus[]) throws NamingException, SQLException{
        boolean resultado = false;
        try{
        getConexion();
		stmt = conn.createStatement();
        
        ps = conn.prepareStatement("UPDATE participantes SET loginParticipante = ?, passwordParticipante = ? WHERE idParticipante =?");

        if(null != datosID){
        for(int i=0; i<datosID.length; i++){
            ps.setString(1, datosLogin[i]);
            ps.setString(2, datosPassword[i]);
            ps.setInt(3,Integer.parseInt(datosID[i]));
            ps.addBatch();
        }

        ps.executeBatch();
        ps.clearParameters();
        }

        if(null != cambioEstatus){
        ps = conn.prepareStatement("UPDATE participantes SET idStatus = 2 WHERE idParticipante =?");
        for(int i=0; i<cambioEstatus.length; i++){
            ps.setInt(1,Integer.parseInt(cambioEstatus[i]));
            ps.addBatch();
        }

        ps.executeBatch();
        ps.clearParameters();
        }

        }catch(Exception e){
            e.printStackTrace();
        }
        return resultado;
    }

	public Vector buscaParticipantesDependientesXPrestamo(int idparticipante, int idGrupo) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector ids = new Vector();
		try {

			rst = stmt.executeQuery("SELECT idParticipante, nombreParticipante FROM participantes WHERE loginparticipante IN(SELECT p.loginparticipante FROM participantes p WHERE p.idparticipante = " + idparticipante + " AND idGrupo = " + idGrupo + " AND p.estadoderegistro = 1) AND estadoDeRegistro = 1 AND idGrupo = " + idGrupo);
            while(rst.next()){
                ObjParticipante op = new ObjParticipante();
                op.setIdParticipante(rst.getInt("idParticipante"));
                op.setNombre(rst.getString("nombreParticipante"));
                ids.addElement(op);
            }
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return ids;
	}

	public Hashtable traerClabeEInformacionParticipante(Vector participantes) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

        Hashtable resultado = new Hashtable();

        try {

        for(int i=0; i<participantes.size();i++){
            DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
            ObjListaParticipantes op = (ObjListaParticipantes)participantes.elementAt(i);
            datInformacionParticipante.setIdParticipante(op.getIdParticipante());
		
			rst = stmt.executeQuery("SELECT claveParticipante,clabe FROM participantes WHERE estadoDeRegistro = 1 AND idParticipante = " + op.getIdParticipante());

            if (rst.next()) {
				datInformacionParticipante.setClaveParticipante(rst.getString(1));
                datInformacionParticipante.setClabe(rst.getString(2));
			}

            rst = stmt.executeQuery("SELECT valor, id_tipo FROM informacionparticipantes WHERE id_tipo=2 AND estadoDeRegistro = 1 AND idParticipante = " + op.getIdParticipante());
			if (rst.next()) {
                if(rst.getString("id_tipo").equals("2")){
                    datInformacionParticipante.setBanco(rst.getString(1));
                }
			}
            resultado.put(""+op.getIdParticipante(),datInformacionParticipante);
        }

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

	public Hashtable traerClaverPorIdCuenta(int idGrupo, String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Hashtable resultados = new Hashtable();
		try {

			rst = stmt.executeQuery("SELECT cuentas.idcuenta, participantes.claveparticipante FROM participantes,cuentas WHERE " +
                        " participantes.idgrupo = " + idGrupo + " AND " +
                        " participantes.estadoderegistro = 1 AND " +
                        " participantes.idparticipante = cuentas.idparticipante AND " +
                        " cuentas.estadoderegistro = 1 AND " +
                        " cuentas.plan = '" + plan + "'");
			while (rst.next()) {
                            resultados.put(rst.getString(1), rst.getString(2));
			}
		} catch (Exception e) {
                    e.printStackTrace();
                } finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultados;
	}

    public Vector obtenerRegionesYSucursales(int idGrupo) throws NamingException, SQLException{
        Vector resultado = new Vector();
        getConexion();
	stmt = conn.createStatement();

	try{
            String consulta = "SELECT REGION,SUCURSAL FROM " +
                                    " ( " +
                                    " SELECT  cuentas.idParticipante, " +
                                    "                max(Decode(c.tipo, 1, c.descripcion, '-')) AS region, " +
                                    "                max(Decode(c.tipo, 2, c.descripcion, '-')) AS sucursal " +
                                    "            FROM cuentas,participantes,clasificacionparticipante c " +
                                    "            WHERE " +
                                    "            participantes.idGrupo = " + idGrupo +
                                    "            AND participantes.estadoDeRegistro = 1 " +
                                    "            AND participantes.idParticipante = cuentas.idParticipante " +
                                    "            AND participantes.idParticipante = c.idparticipante(+) " +
                                    "            AND c.estadoderegistro(+) = 1 " +
                                    "            AND cuentas.estadoDeRegistro = 1 group by cuentas.idparticipante " +
                                    ") GROUP BY REGION,SUCURSAL";

            rst = stmt.executeQuery(consulta);
            while(rst.next()){
                ObjClasificacion oc = new ObjClasificacion();
                oc.setRegion(rst.getString("REGION"));
                oc.setSucursal(rst.getString("SUCURSAL"));
                resultado.addElement(oc);
            }

        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultado;
    }


    public String verificaEliminarParticipantes(Vector participantes, int idGrupo){
        PreparedStatement ps2 =  null;
        String mensaje = "";
		try {
			getConexion();
                        ps = conn.prepareStatement("SELECT p.* FROM participantes p, cuentas c" +
                                " WHERE p.estadoDeRegistro=1 and c.estadoDeRegistro=1" +
                                " and p.claveParticipante = ?" +
                                " and p.nombreParticipante = ? " +
                                " and p.idgrupo = ?" +
                                " and p.idParticipante = c.idParticipante" +
                                " and c.estatus=1");
                        ps2 = conn.prepareStatement("SELECT p.idParticipante, c.idCuenta, m.fecha FROM" +
                                " participantes p, cuentas c, movimientos m WHERE" +
                                " p.estadoDeRegistro = 1 AND c.estadoDeRegistro = 1 AND m.estadoDeRegistro = 1 AND" +
                                " p.claveParticipante = ? AND" +
                                " p.nombreparticipante = ? AND" +
                                " p.idGrupo = ? AND" +
                                " p.idParticipante = c.idParticipante AND" +
                                " c.idCuenta = m.idCuenta AND" +
                                " c.estatus=3 AND" +
                                " m.tipo = 1014" +
                                " and m.fecha between ? and ?");
                                //" m.tipo = 1014 AND m.monto >0");

                        for(int i=0; i<participantes.size(); i++){
                            ObjParticipante objParticipante = new ObjParticipante();
                            objParticipante = (ObjParticipante)participantes.elementAt(i);

                            if (objParticipante.getFechaLiquidacion()==0){
                                ps.setString(1,objParticipante.getClave());
                                ps.setString(2,objParticipante.getNombre());
                                ps.setInt(3,idGrupo);
                                rst = ps.executeQuery();
                            }else{
                                long inicioFechaDia = HerramientasFecha.obtenInicioDia(objParticipante.getFechaLiquidacion());
                                long finFechaDia = HerramientasFecha.obtenFinDia(objParticipante.getFechaLiquidacion());
                                ps2.setString(1,objParticipante.getClave());
                                ps2.setString(2,objParticipante.getNombre());
                                ps2.setInt(3,idGrupo);
                                ps2.setLong(4,inicioFechaDia);
                                ps2.setLong(5,finFechaDia);
                                rst = ps2.executeQuery();
                            }
                            if(!rst.next()){
                                mensaje += "\nEl participante "+objParticipante.getNombre()+" no existe o no forma parte de esta empresa";
                            }
                        }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
            ex.printStackTrace();
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
		}finally {
			returnConexion(conn, ps, rst, stmt);
                        returnConexion(conn, ps2, rst, stmt);
		}
        return mensaje;
    }

    public Vector obtieneEliminarParticipantes(Vector participantes, int idGrupo){
        PreparedStatement ps2 =  null;
        String mensaje = "";
        Vector participantesEliminar = new Vector();

		try {
			getConexion();
                        ps = conn.prepareStatement("SELECT p.idParticipante, p.idGrupo FROM participantes p, cuentas c" +
                                " WHERE p.estadoDeRegistro=1 and c.estadoDeRegistro=1" +
                                " and p.claveParticipante = ?" +
                                " and p.nombreParticipante = ? " +
                                " and p.idgrupo = ?" +
                                " and p.idParticipante = c.idParticipante" +
                                " and c.estatus=1");
                        ps2 = conn.prepareStatement("SELECT p.idParticipante, p.idGrupo FROM" +
                                " participantes p, cuentas c, movimientos m WHERE" +
                                " p.estadoDeRegistro = 1 AND c.estadoDeRegistro = 1 AND m.estadoDeRegistro = 1 AND" +
                                " p.claveParticipante = ? AND" +
                                " p.nombreparticipante = ? AND" +
                                " p.idGrupo = ? AND" +
                                " p.idParticipante = c.idParticipante AND" +
                                " c.idCuenta = m.idCuenta AND" +
                                " c.estatus=3 AND" +
                                " m.tipo = 1014" +
                                " and m.fecha between ? and ?");
                                //" m.tipo = 1014 AND m.monto >0");

                        for(int i=0; i<participantes.size(); i++){
                            ObjParticipante objParticipante = new ObjParticipante();
                            objParticipante = (ObjParticipante)participantes.elementAt(i);

                            if (objParticipante.getFechaLiquidacion()==0){
                                ps.setString(1,objParticipante.getClave());
                                ps.setString(2,objParticipante.getNombre());
                                ps.setInt(3,idGrupo);
                                rst = ps.executeQuery();
                            }else{
                                long inicioFechaDia = HerramientasFecha.obtenInicioDia(objParticipante.getFechaLiquidacion());
                                long finFechaDia = HerramientasFecha.obtenFinDia(objParticipante.getFechaLiquidacion());
                                ps2.setString(1,objParticipante.getClave());
                                ps2.setString(2,objParticipante.getNombre());
                                ps2.setInt(3,idGrupo);
                                ps2.setLong(4,inicioFechaDia);
                                ps2.setLong(5,finFechaDia);
                                rst = ps2.executeQuery();
                            }
                            while (rst.next()) {
                                    ObjParticipante objParticipanteEliminar = new ObjParticipante();
                                    objParticipanteEliminar.setIdParticipante(rst.getInt(1));
                                    objParticipanteEliminar.setIdGrupo(rst.getInt(2));
                                    participantesEliminar.addElement(objParticipanteEliminar);
                            }
                        }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
            ex.printStackTrace();
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
		}finally {
			returnConexion(conn, ps, rst, stmt);
                        returnConexion(conn, ps2, rst, stmt);
		}
        return participantesEliminar;
    }

    public boolean actualizaEliminarParticipantes(Vector participantes, int idGrupo){
        PreparedStatement ps2 =  null;
        PreparedStatement ps3 =  null;
        PreparedStatement ps4 =  null;
        PreparedStatement ps5 =  null;
        try {
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE participantes set estadoDeRegistro=5 WHERE idParticipante = ? and idgrupo = ? AND estadoDeRegistro = 1");
            ps2 = conn.prepareStatement("UPDATE informacionparticipantes set estadoDeRegistro=5 WHERE idParticipante = (" +
                    " select p.idParticipante from participantes p, informacionparticipantes i" +
                    " where p.idparticipante = ?" +
                    " and p.idparticipante = i.idparticipante" +
                    " and p.idgrupo = ? AND p.estadoDeRegistro = 1 AND i.estadoDeRegistro = 1) AND estadoDeRegistro = 1");
            ps3 = conn.prepareStatement("UPDATE cuentas set estadoDeRegistro=5 WHERE idParticipante = (" +
                    " select p.idParticipante from participantes p " +
                    " where p.idParticipante = ?" +
                    " and p.idgrupo = ? AND p.estadoDeRegistro = 1) AND estadoDeRegistro = 1");
            ps4 = conn.prepareStatement("UPDATE movimientos set estadoDeRegistro=5 WHERE idCuenta in (" +
                    " select m.idCuenta from participantes p, cuentas c, movimientos m" +
                    " where p.idParticipante = ?" +
                    " and p.idparticipante = c.idparticipante" +
                    " and c.idcuenta = m.idcuenta" +
                    " and p.idgrupo = ? AND p.estadoDeRegistro = 1 AND c.estadoDeRegistro = 1 AND m.estadoDeRegistro = 1) AND estadoDeRegistro = 1");
            ps5 = conn.prepareStatement("UPDATE prestamos set estadoDeRegistro=5 WHERE idCuenta in (" +
                    " select pr.idCuenta from participantes p, cuentas c, prestamos pr" +
                    " where p.idParticipante = ?" +
                    " and p.idparticipante = c.idparticipante" +
                    " and c.idcuenta = pr.idcuenta" +
                    " and p.idgrupo = ? AND p.estadoDeRegistro = 1 AND c.estadoDeRegistro = 1 AND pr.estadoDeRegistro = 1) AND estadoDeRegistro = 1");

            for(int i=0; i<participantes.size(); i++){
                ObjParticipante objParticipante = new ObjParticipante();
                objParticipante = (ObjParticipante)participantes.elementAt(i);
                ps.setInt(1,objParticipante.getIdParticipante());
                ps.setInt(2, idGrupo);
                ps.executeUpdate();
                ps2.setInt(1,objParticipante.getIdParticipante());
                ps2.setInt(2, idGrupo);
                ps2.executeUpdate();
                ps3.setInt(1,objParticipante.getIdParticipante());
                ps3.setInt(2, idGrupo);
                ps3.executeUpdate();
                ps4.setInt(1,objParticipante.getIdParticipante());
                ps4.setInt(2, idGrupo);
                ps4.executeUpdate();
                ps5.setInt(1,objParticipante.getIdParticipante());
                ps5.setInt(2, idGrupo);
                ps5.executeUpdate();
            }

        } catch (SQLException ex) {
                System.out.println(ex.getMessage());
                ex.printStackTrace();
                return false;
        } catch (NamingException ex) {
                System.out.println(ex.getMessage());

        }finally {
                returnConexion(conn, ps, rst, stmt);
                returnConexion(conn, ps2, rst, stmt);
                returnConexion(conn, ps3, rst, stmt);
                returnConexion(conn, ps4, rst, stmt);
                returnConexion(conn, ps5, rst, stmt);
        }
        return true;
    }

    public boolean recuperarParticipantesEliminados(Vector participantes, int idGrupo){
        PreparedStatement ps2 =  null;
        PreparedStatement ps3 =  null;
        PreparedStatement ps4 =  null;
        PreparedStatement ps5 =  null;
        try {
            getConexion();
            stmt = conn.createStatement();
            ps = conn.prepareStatement("UPDATE participantes set estadoDeRegistro=1 WHERE estadoDeRegistro=5 and idParticipante = ? and idgrupo = ?");
            ps2 = conn.prepareStatement("UPDATE informacionparticipantes set estadoDeRegistro=1 WHERE estadoDeRegistro=5 and idParticipante in (" +
                    " select p.idParticipante from participantes p, informacionparticipantes i" +
                    " where p.idParticipante = ?" +
                    " and p.idparticipante = i.idparticipante" +
                    " and p.idgrupo = ?)");
            ps3 = conn.prepareStatement("UPDATE cuentas set estadoDeRegistro=1 WHERE estadoDeRegistro=5 and idParticipante in (" +
                    " select p.idParticipante from participantes p, cuentas c" +
                    " where p.idParticipante = ?" +
                    " and p.idparticipante = c.idparticipante" +
                    " and p.idgrupo = ?)");
            ps4 = conn.prepareStatement("UPDATE movimientos set estadoDeRegistro=1 WHERE estadoDeRegistro=5 and idCuenta in (" +
                    " select m.idCuenta from participantes p, cuentas c, movimientos m" +
                    " where p.idParticipante = ?" +
                    " and p.idparticipante = c.idparticipante" +
                    " and c.idcuenta = m.idcuenta" +
                    " and p.idgrupo = ?)");
            ps5 = conn.prepareStatement("UPDATE prestamos set estadoDeRegistro=1 WHERE estadoDeRegistro=5 and idCuenta in (" +
                    " select pr.idCuenta from participantes p, cuentas c, prestamos pr" +
                    " where p.idParticipante = ?" +
                    " and p.idparticipante = c.idparticipante" +
                    " and c.idcuenta = pr.idcuenta" +
                    " and p.idgrupo = ?)");
            for(int i=0; i < participantes.size(); i++){
                ObjParticipante objParticipante = (ObjParticipante)participantes.elementAt(i);
                ps.setInt(1,objParticipante.getIdParticipante());
                ps.setInt(2, idGrupo);
                ps.executeUpdate();
                ps2.setInt(1,objParticipante.getIdParticipante());
                ps2.setInt(2, idGrupo);
                ps2.executeUpdate();
                ps3.setInt(1,objParticipante.getIdParticipante());
                ps3.setInt(2, idGrupo);
                ps3.executeUpdate();
                ps4.setInt(1,objParticipante.getIdParticipante());
                ps4.setInt(2, idGrupo);
                ps4.executeUpdate();
                ps5.setInt(1,objParticipante.getIdParticipante());
                ps5.setInt(2, idGrupo);
                ps5.executeUpdate();
            }

        } catch (SQLException ex) {
                System.out.println(ex.getMessage());
                ex.printStackTrace();
                return false;
        } catch (NamingException ex) {
                System.out.println(ex.getMessage());

        }finally {
                returnConexion(conn, ps, rst, stmt);
                returnConexion(conn, ps2, rst, stmt);
                returnConexion(conn, ps3, rst, stmt);
                returnConexion(conn, ps4, rst, stmt);
                returnConexion(conn, ps5, rst, stmt);
        }
        return true;
    }


    public boolean actualizaInfoPrestamosUniversal(DatValCalculadoraUniversal datValCalculadoraUniversal, int idGrupo,String plan) throws SQLException, NamingException{
        boolean resultado = false;
        getConexion();

        try{
            Hashtable participantes = (Hashtable)traerTodosLosParticipantesDeUnGrupo(idGrupo, plan, "1");
            ObjParticipante objParticipante = (ObjParticipante)participantes.get(datValCalculadoraUniversal.getClave());


            //////////////////////PERIODICIDAD//////////////////////////////////
            try{
                ps = conn.prepareStatement("INSERT INTO informacionparticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,37,1)");
                ps.setString(1, datValCalculadoraUniversal.getPeriodicidad());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }catch(Exception e){
                ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=37 AND estadoderegistro=1");
                ps.setString(1, datValCalculadoraUniversal.getPeriodicidad());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }
            //////////////////////AGUINALDO/////////////////////////////////////
            try{
                ps = conn.prepareStatement("INSERT INTO informacionparticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,38,1)");
                ps.setString(1, ""+datValCalculadoraUniversal.getAguinaldo());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }catch(Exception e){
                ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=38 AND estadoderegistro=1");
                ps.setString(1, ""+datValCalculadoraUniversal.getAguinaldo());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }
            //////////////////////FONDO DE AHORRO///////////////////////////////
            try{
                ps = conn.prepareStatement("INSERT INTO informacionparticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,39,1)");
                ps.setString(1, ""+datValCalculadoraUniversal.getFondoDeAhorro());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }catch(Exception e){
                ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=39 AND estadoderegistro=1");
                ps.setString(1, ""+datValCalculadoraUniversal.getFondoDeAhorro());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }
            //////////////////////MAXIMO A PRESTAR//////////////////////////////
            try{
                ps = conn.prepareStatement("INSERT INTO informacionparticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,1,1)");
                ps.setString(1, ""+datValCalculadoraUniversal.getTopeMaximoPrestar() );
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }catch(Exception e){
                ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=1 AND estadoderegistro=1");
                ps.setString(1, ""+datValCalculadoraUniversal.getTopeMaximoPrestar());
                ps.setInt(2, objParticipante.getIdParticipante());
                ps.executeUpdate();
            }

            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public boolean actualizaInfoAdicional(Vector participantes) throws SQLException, NamingException{
        boolean resultado = false;
        getConexion();

        try{

            for(int i=0; i<participantes.size(); i++){

                DatInformacionParticipante datInformacionParticipantes = (DatInformacionParticipante)participantes.elementAt(i);
                
                //--------------------Contrato--------------------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,40,1)");
                    ps.setString(1, datInformacionParticipantes.getContrato());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=40 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getContrato());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
                
                //--------------------Unidades--------------------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,41,1)");
                    ps.setString(1, datInformacionParticipantes.getUnidades());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=41 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getUnidades());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
                
                //--------------------Monto Contratado------------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,42,1)");
                    ps.setString(1, datInformacionParticipantes.getMontoContratado());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=42 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getMontoContratado());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
                
                //--------------------Anio de Maduracion----------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,43,1)");
                    ps.setString(1, datInformacionParticipantes.getAnioDeMaduracion());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=43 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getAnioDeMaduracion());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
                
                //--------------------Beneficiarios---------------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,44,1)");
                    ps.setString(1, datInformacionParticipantes.getBeneficiario());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=44 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getBeneficiario());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
                
                //--------------------Tipo de plan----------------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,45,1)");
                    ps.setString(1, datInformacionParticipantes.getTipoDePlan());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=45 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getTipoDePlan());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
                
                //--------------------Fecha de nacimiento---------------------//
                try{
                    ps = conn.prepareStatement("INSERT INTO informacionParticipantes (valor, idParticipante, id_tipo, estadoDeRegistro) VALUES (?,?,46,1)");
                    ps.setString(1, datInformacionParticipantes.getFechaDeNacimiento());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }catch(Exception e){
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=46 AND estadoderegistro=1");
                    ps.setString(1, datInformacionParticipantes.getFechaDeNacimiento());
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                }
            }
        }catch (SQLException e){
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }

    public boolean actualizaInfoAdicionalEdpecifica(int idParticipante, int id_tipo, String valor) throws SQLException, NamingException{
        boolean resultado = false;
        getConexion();

        try{
            ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=? AND estadoderegistro=1");
            ps.setString(1, valor);
            ps.setInt(2, idParticipante);
            ps.setInt(3, id_tipo);
            ps.executeUpdate();
        }catch (SQLException e){
            e.printStackTrace();
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    
    public boolean eliminaInfoAdicional(Vector participantes) throws SQLException, NamingException{
        boolean resultado = false;
        getConexion();

        try{

            for(int i=0; i<participantes.size(); i++){

                DatInformacionParticipante datInformacionParticipantes = (DatInformacionParticipante)participantes.elementAt(i);
                
                //--------------------Contrato--------------------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=40 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                
                //--------------------Unidades--------------------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=41 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                
                //--------------------Monto Contratado------------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=42 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                
                //--------------------Anio de Maduracion----------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=43 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                
                //--------------------Beneficiarios---------------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=44 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                
                //--------------------Tipo de plan----------------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=45 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
                
                //--------------------Fecha de nacimiento---------------------//
                    ps = conn.prepareStatement("UPDATE informacionparticipantes SET valor=? WHERE idParticipante=? AND id_tipo=46 AND estadoderegistro=1");
                    ps.setString(1, " ");
                    ps.setInt(2, datInformacionParticipantes.getIdParticipante());
                    ps.executeUpdate();
            }
        }catch (SQLException e){

        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    
    
    public DatValCalculadoraUniversal obtenerValoresCalculadoraUniversal(int idParticipante) throws SQLException, NamingException {
        getConexion();
	stmt = conn.createStatement();
        int tipo = 0;

	DatValCalculadoraUniversal datValCalculadoraUniversal = null;

	try{
            int i=0;
            rst = stmt.executeQuery("SELECT id_tipo, valor FROM informacionParticipantes WHERE estadoDeRegistro = 1 AND idParticipante = " + idParticipante);
            while(rst.next()){
                i++;
                if(i==1){
                    datValCalculadoraUniversal = new DatValCalculadoraUniversal();
                }
                tipo = rst.getInt("id_tipo");
                if(tipo == 1){
                    datValCalculadoraUniversal.setTopeMaximoPrestar(rst.getDouble("valor"));
                }else if(tipo == 37){
                    datValCalculadoraUniversal.setPeriodicidad(rst.getString("valor"));
                }else if(tipo == 38){
                    datValCalculadoraUniversal.setAguinaldo(rst.getDouble("valor"));
                }else if(tipo == 39){
                    datValCalculadoraUniversal.setFondoDeAhorro(rst.getDouble("valor"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return datValCalculadoraUniversal;
    }

    public ObjParticipante buscaParticipanteAgregaCuenta(int idParticipante) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

        ObjParticipante objParticipante = null;
        try{
            rst = stmt.executeQuery("SELECT p.idGrupo,p.idParticipante,p.claveParticipante,p.nombreParticipante,p.rfc,p.loginParticipante,p.passwordParticipante,p.fechaDeIngreso,p.idStatus,p.salarioBruto,p.salarioNeto,p.passwordOriginal,p.clabe,p.spei, c.idCuenta " +
                                    "FROM participantes p, cuentas c WHERE p.idParticipante=c.idParticipante AND p.estadoDeRegistro = 1 AND p.idParticipante = " + idParticipante);///Cesar 270607/
            if(rst.next()){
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
        }catch(Exception e){
            e.printStackTrace();
            String metodo = "ObjParticipante buscaParticipanteAgregaCuenta(" + idParticipante + ")";
            throw new SQLException("\n Error BD: " + metodo );
        }finally{
            returnConexion(conn,ps,rst,stmt);
        }
        return objParticipante;
    }

    public Vector[] traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS(int idGrupo, String plan, int pagInicio, int pagFinal, String consultaIdsParticipante) throws SQLException, NamingException {

        getConexion();

        StringBuffer query = new StringBuffer();
        query.append("SELECT * FROM ("
                + " SELECT a.*, rownum rn FROM ("
                + "SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "
                + "FROM participantes,cuentas,((select idcuenta, null as fecha "
                + "from ((select idcuenta "
                + "from participantes, cuentas "
                + "WHERE participantes.estadoDeRegistro = 1 "
                + "AND participantes.idGrupo = ? "
                + "AND participantes.idParticipante = cuentas.idParticipante "
                + "AND cuentas.estatus = 1 "
                + "AND cuentas.estadoDeRegistro = 1 "
                + "AND cuentas.plan = ?) "
                + "minus "
                + "(select m.idcuenta "
                + "from movimientos m, cuentas c, participantes p "
                + "where p.idgrupo = ? "
                + "AND p.idParticipante = c.idParticipante "
                + "AND p.estadoDeRegistro = 1 "
                + "AND c.estatus = 1 "
                + "AND c.estadoDeRegistro = 1 "
                + "AND m.estadoderegistro = 1 "
                + "AND m.idcuenta = c.idcuenta "
                + "AND c.plan = ?) "
                + ") "
                + ") "
                + "union "
                + "SELECT m.idcuenta,max(m.fecha) as fecha "
                + "FROM movimientos m, cuentas c, participantes p "
                + "WHERE p.idgrupo = ? "
                + "AND p.idparticipante = c.idparticipante "
                + "AND c.idcuenta = m.idcuenta "
                + "AND c.estatus = 1 "
                + "AND m.estadoderegistro = 1 "
                + "AND p.estadoderegistro = 1 "
                + "AND c.estadoderegistro = 1 "
                + "AND c.plan = ? "
                + "GROUP BY m.idcuenta "
                + ") s "
                + "WHERE participantes.estadoDeRegistro = 1 "
                + "AND participantes.idGrupo = ? "
                + "AND participantes.idParticipante = cuentas.idParticipante "
                + "AND cuentas.estatus = 1 "
                + "AND cuentas.estadoDeRegistro = 1 "
                + "AND participantes.estadoderegistro = 1 "
                + "AND cuentas.plan = ?  "
                + "and cuentas.idcuenta = s.idcuenta ");



        String[] ids = consultaIdsParticipante.split(",");

        for (int i = 0; i < ids.length; i++) {

            if (i == 0) {
                query.append("AND (cuentas.idParticipante=" + ids[i] + " ");
            }

            if (i < (ids.length - 1)) {
                query.append(" OR cuentas.idParticipante=" + ids[i] + " ");
            }

            if (i == (ids.length - 1)) {
                query.append(" OR cuentas.idParticipante=" + ids[i] + ") ");
            }

        }

        query.append(" ORDER BY participantes.nombreparticipante ASC) a) where rn >= ? AND rn <= ? ");

        ps = conn.prepareStatement(query.toString());
        ps.setInt(1, idGrupo);
        ps.setString(2, plan);
        ps.setInt(3, idGrupo);
        ps.setString(4, plan);
        ps.setInt(5, idGrupo);
        ps.setString(6, plan);
        ps.setInt(7, idGrupo);
        ps.setString(8, plan);
        ps.setInt(9, pagInicio);
        ps.setInt(10, pagFinal);


        Vector administradores[] = new Vector[3];
        administradores[0] = new Vector();
        administradores[1] = new Vector();
        administradores[2] = new Vector();

        ObjParticipante objParticipante = null;
        ObjCuenta objCuenta;

        try {
            rst = ps.executeQuery();
            while (rst.next()) {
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
                administradores[0].addElement(objParticipante);

                objCuenta = new ObjCuenta();

                objCuenta.setIdCuenta(rst.getInt(12));
                objCuenta.setIdParticipante(rst.getInt(2));
                objCuenta.setFechaIngreso(rst.getLong(13));
                objCuenta.setEstatus(rst.getInt(14));
                objCuenta.setPlan(rst.getInt(15));
                administradores[1].addElement(objCuenta);
                administradores[2].addElement(new Long(rst.getLong(16)));

            }
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS(" + idGrupo + "," + plan + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return administradores;

    }
    
    public Vector[] traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(int idGrupo, String plan, int pagInicio, int pagFinal, String consultaIdsParticipante,String orden) throws SQLException, NamingException {

        getConexion();

        StringBuffer query = new StringBuffer();
        query.append("SELECT * FROM ("
                + " SELECT a.*, rownum rn FROM ("
                + "SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto, cuentas.idCuenta, cuentas.fechaIngreso,cuentas.estatus, cuentas.plan, s.fecha "
                + "FROM participantes,cuentas,((select idcuenta, null as fecha "
                + "from ((select idcuenta "
                + "from participantes, cuentas "
                + "WHERE participantes.estadoDeRegistro = 1 "
                + "AND participantes.idGrupo = ? "
                + "AND participantes.idParticipante = cuentas.idParticipante "
                + "AND cuentas.estatus = 1 "
                + "AND cuentas.estadoDeRegistro = 1 "
                + "AND cuentas.plan = ?) "
                + "minus "
                + "(select m.idcuenta "
                + "from movimientos m, cuentas c, participantes p "
                + "where p.idgrupo = ? "
                + "AND p.idParticipante = c.idParticipante "
                + "AND p.estadoDeRegistro = 1 "
                + "AND c.estatus = 1 "
                + "AND c.estadoDeRegistro = 1 "
                + "AND m.estadoderegistro = 1 "
                + "AND m.idcuenta = c.idcuenta "
                + "AND c.plan = ?) "
                + ") "
                + ") "
                + "union "
                + "SELECT m.idcuenta,max(m.fecha) as fecha "
                + "FROM movimientos m, cuentas c, participantes p "
                + "WHERE p.idgrupo = ? "
                + "AND p.idparticipante = c.idparticipante "
                + "AND c.idcuenta = m.idcuenta "
                + "AND c.estatus = 1 "
                + "AND m.estadoderegistro = 1 "
                + "AND p.estadoderegistro = 1 "
                + "AND c.estadoderegistro = 1 "
                + "AND c.plan = ? "
                + "GROUP BY m.idcuenta "
                + ") s "
                + "WHERE participantes.estadoDeRegistro = 1 "
                + "AND participantes.idGrupo = ? "
                + "AND participantes.idParticipante = cuentas.idParticipante "
                + "AND cuentas.estatus = 1 "
                + "AND cuentas.estadoDeRegistro = 1 "
                + "AND participantes.estadoderegistro = 1 "
                + "AND cuentas.plan = ?  "
                + "and cuentas.idcuenta = s.idcuenta ");



        String[] ids = consultaIdsParticipante.split(",");

        for (int i = 0; i < ids.length; i++) {

            if (i == 0) {
                query.append("AND (cuentas.idParticipante=" + ids[i] + " ");
            }

            if (i < (ids.length - 1)) {
                query.append(" OR cuentas.idParticipante=" + ids[i] + " ");
            }

            if (i == (ids.length - 1)) {
                query.append(" OR cuentas.idParticipante=" + ids[i] + ") ");
            }

        }

        query.append(" ORDER BY participantes." + orden + ") a) where rn >= ? AND rn <= ? ");

//        System.out.println("Consulta: " + query.toString());
//        System.out.println("idGrupo: " + idGrupo);
//        System.out.println("plan: " + plan);
//        System.out.println("orden: " + orden);
//        System.out.println("pagInicio: " + pagInicio);
//        System.out.println("pagFinal: "  + pagFinal);
        
        ps = conn.prepareStatement(query.toString());
        ps.setInt(1, idGrupo);
        ps.setString(2, plan);
        ps.setInt(3, idGrupo);
        ps.setString(4, plan);
        ps.setInt(5, idGrupo);
        ps.setString(6, plan);
        ps.setInt(7, idGrupo);
        ps.setString(8, plan);
        ps.setInt(9, pagInicio);
        ps.setInt(10, pagFinal);


        Vector administradores[] = new Vector[3];
        administradores[0] = new Vector();
        administradores[1] = new Vector();
        administradores[2] = new Vector();

        ObjParticipante objParticipante = null;
        ObjCuenta objCuenta;

        try {
            rst = ps.executeQuery();
            while (rst.next()) {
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
                administradores[0].addElement(objParticipante);

                objCuenta = new ObjCuenta();

                objCuenta.setIdCuenta(rst.getInt(12));
                objCuenta.setIdParticipante(rst.getInt(2));
                objCuenta.setFechaIngreso(rst.getLong(13));
                objCuenta.setEstatus(rst.getInt(14));
                objCuenta.setPlan(rst.getInt(15));
                administradores[1].addElement(objCuenta);
                administradores[2].addElement(new Long(rst.getLong(16)));

            }
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "Vector [] traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS(" + idGrupo + "," + plan + ")";
            throw new SQLException("\n Error BD: " + metodo);
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return administradores;

    }

    public boolean asignaMenorFechaUnificacion(int idParticipanteAnterior,int idParticipanteNuevo) throws NamingException, SQLException {
	boolean actualizado=false;
        long fechaDeIngreso = 0;
        getConexion();
        stmt = conn.createStatement();

        try{
            ps= conn.prepareStatement("UPDATE participantes SET fechaDeIngreso = ? WHERE idParticipante = ?");

            rst = stmt.executeQuery("SELECT min(fechaDeIngreso) AS fechaDeIngreso FROM participantes WHERE idParticipante IN("+idParticipanteAnterior+","+idParticipanteNuevo+") AND estadoDeRegistro = 1");
            if(rst.next()){
                fechaDeIngreso = rst.getLong("fechaDeIngreso");
            }

            ps.setLong(1, fechaDeIngreso);
            ps.setInt(2, idParticipanteNuevo);
            ps.executeUpdate();

            actualizado=true;
	}
	catch (SQLException e) {
            e.printStackTrace();
	}finally {
		returnConexion(conn, ps, rst, stmt);
	}

	return actualizado;
    }

    public boolean insertaDeposito(ObjDeposito objDeposito) throws SQLException, NamingException {
        getConexion();
	stmt = conn.createStatement();

	boolean existe = false;
	try{
            ps = conn.prepareStatement("INSERT INTO depositos (idCuenta, fecha, horaDeposito, horario, tipoAportacion, monto, forma, procedencia, procedencia_otra, telefono_lada, telefono_numero, telefono_extension, email, nota, estadoDeRegistro) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,1)");
            ps.setInt(1,        objDeposito.getIdCuenta());
            ps.setLong(2,       objDeposito.getFecha());
            ps.setString(3,     objDeposito.getHoraDeposito());
            ps.setString(4,     objDeposito.getHorario());
            ps.setInt(5,        objDeposito.getTipoAportacion());
            ps.setDouble(6,     objDeposito.getMonto());
            ps.setInt(7,        objDeposito.getForma());
            ps.setInt(8,        objDeposito.getProcedencia());
            ps.setString(9,     objDeposito.getOtraProcedencia());
            ps.setString(10,    objDeposito.getTelefonoLada());
            ps.setString(11,    objDeposito.getTelefonoNumero());
            ps.setString(12,    objDeposito.getTelefonoExtension());
            ps.setString(13,    objDeposito.getEmail());
            ps.setString(14,    objDeposito.getNota());
            
            ps.executeUpdate();

            existe = true;

        }catch(Exception e) {
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return existe;
    }    
    
    public Vector getDepositos(int idGrupo, String plan, long fechaInicial, long fechaFinal) throws SQLException, NamingException {
        getConexion();
	stmt = conn.createStatement();

	Vector resultado = new Vector();
	try{
            ps = conn.prepareStatement("SELECT d.id, d.idCuenta, d.fecha, d.horaDeposito, d.horario, d.tipoAportacion, d.monto, d.forma, d.procedencia, d.procedencia_otra, d.telefono_lada, d.telefono_numero, d.telefono_extension, d.email, d.nota, d.estadoDeRegistro, p.nombreParticipante " +
                                       " FROM participantes p, cuentas c, depositos d WHERE " +
                                       " p.idGrupo = ? AND p.estadoDeRegistro = 1 AND p.idParticipante = c.idParticipante AND " +
                                       " c.estadoDeRegistro = 1 AND c.plan = ? AND c.idCuenta = d.idCuenta AND d.estadoDeRegistro = 1 AND " +
                                       " d.fecha >= ? AND d.fecha <= ? ORDER BY d.fecha ASC");
            ps.setInt(1,idGrupo);
            ps.setString(2,plan);
            ps.setLong(3,sis.neg.HerramientasFecha.obtenInicioDia(fechaInicial));
            ps.setLong(4,sis.neg.HerramientasFecha.obtenFinDia(fechaFinal));
            
            rst = ps.executeQuery();
            while(rst.next()){
                ObjDeposito objDeposito = new ObjDeposito();
                objDeposito.setId(rst.getInt("id"));
                objDeposito.setIdCuenta(rst.getInt("idCuenta"));
                objDeposito.setFecha(rst.getLong("fecha"));
                objDeposito.setHoraDeposito(rst.getString("horaDeposito"));
                objDeposito.setHorario(rst.getString("horario"));
                objDeposito.setTipoAportacion(rst.getInt("tipoAportacion"));
                objDeposito.setMonto(rst.getDouble("monto"));
                objDeposito.setForma(rst.getInt("forma"));
                objDeposito.setProcedencia(rst.getInt("procedencia"));
                objDeposito.setOtraProcedencia(rst.getString("procedencia_otra"));
                objDeposito.setTelefonoLada(rst.getString("telefono_lada"));
                objDeposito.setTelefonoNumero(rst.getString("telefono_numero"));
                objDeposito.setTelefonoExtension(rst.getString("telefono_extension"));
                objDeposito.setEmail(rst.getString("email"));
                objDeposito.setNota(rst.getString("nota"));
                objDeposito.setNombre(rst.getString("nombreParticipante"));
                resultado.add(objDeposito);
            }

        }catch(Exception e) {
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }        
    
    public String obtenerValorBanco(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		String valor = "0";
		try {
			rst = stmt.executeQuery("SELECT VALOR FROM INFORMACIONPARTICIPANTES WHERE IDPARTICIPANTE = "+ idParticipante +" AND ID_TIPO = 2");
			if (rst.next()) {
				valor = rst.getString(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "String valor(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return valor;
	}
    
    public String obtenerClabeParticipante(int idParticipante) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		String clabe = "0";
		try {
			rst = stmt.executeQuery("select CLABE from PARTICIPANTES where ESTADODEREGISTRO=1 and IDPARTICIPANTE="+ idParticipante +" ");
			if (rst.next()) {
				clabe = rst.getString(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			String metodo = "String clabe(" + idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return clabe;
	}
    
    //METODO NUEVO ACTUALIZA AGUNALDO POR ARCHIVO 12022018
    
     public boolean actualizaAguinaldo(ArrayList participantes, int idGrupo) throws
            SQLException, NamingException {
        boolean resultado = false;
        PreparedStatement ps2=null;
        PreparedStatement ps3=null;
        PreparedStatement ps4=null;
        PreparedStatement ps5=null;
        getConexion();

        try {
            Hashtable parametros = new MbdParametros().obtenerParametrosDeGrupo(idGrupo);
            boolean esClave = ((String) parametros.get("82")).equals("claveParticipante");
         
            //Consulta para obtener el idParticipante
            ps2 = conn.prepareStatement("SELECT cuentas.idParticipante FROM participantes,cuentas WHERE " +
                                        " participantes.claveParticipante = ? and participantes.idgrupo = ? and participantes.estadoderegistro=1 " +
                                        " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
            
            //Consulta para verificar si hay algun registro de banco
            ps3 = conn.prepareStatement("select valor from informacionparticipantes where id_tipo=62 and idParticipante=? and estadoderegistro=1");

            //Consulta para actualizar el registro banco
            ps4 = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE id_tipo=62 and idParticipante=? and estadoderegistro=1");

            //Consulta para insertar un registro banco
            ps5 = conn.prepareStatement("INSERT INTO informacionparticipantes (idParticipante, id_tipo, valor, estadoDeRegistro) VALUES (?,62,?,1)");
            for (int i = 0; i < participantes.size(); i++) {
                // Codigo para actualizar la CLABE
                DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante) participantes.get(i);
//            ps.setString(1, datInformacionParticipante.getClabe());
//            ps.setString(2, datInformacionParticipante.getClaveParticipante());
//            ps.setInt(3, idGrupo);
//            ps.addBatch();
                
              int idParticipante = 0;
                System.out.println("esClave="+esClave);
                System.out.println("datInformacionParticipante.getClaveParticipante()="+datInformacionParticipante.getClaveParticipante());
                System.out.println("idGrupo="+idGrupo);
               if (esClave) {
                   ps2.setString(1, datInformacionParticipante.getClaveParticipante());
                   ps2.setInt(2, idGrupo);
                   rst = ps2.executeQuery();
                   if (rst.next()) {
                       idParticipante = rst.getInt(1);
                   }
               }else{
                   idParticipante= Integer.parseInt(datInformacionParticipante.getClaveParticipante());
               }
                System.out.println("idParticipante="+idParticipante);
               //Codigo para agregar el aguinaldo
               boolean existeAguinaldo = false;
               ps3.setInt(1, idParticipante);
               rst = ps3.executeQuery();
               existeAguinaldo = rst.next();
                System.out.println("existeAguinaldo="+existeAguinaldo);
                System.out.println("datInformacionParticipante.getAguinaldo()="+datInformacionParticipante.getAguinaldo());
               
               if(existeAguinaldo){
                   ps4.setString(1, datInformacionParticipante.getAguinaldo());
                   ps4.setInt(2, idParticipante);
                   ps4.addBatch();
               }else{
                   ps5.setInt(1, idParticipante);
                   ps5.setString(2, datInformacionParticipante.getAguinaldo());
                   ps5.addBatch();
               }
            }
          
            ps4.executeBatch();
            ps5.executeBatch();
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "actualizaInformacionParticipantes()";
            throw new SQLException("\n Error BD: " + e);
        } finally {
         
            returnConexion(conn, ps2, rst, stmt);
            returnConexion(conn, ps3, rst, stmt);
            returnConexion(conn, ps5, rst, stmt);
            returnConexion(conn, ps4, rst, stmt);
            
        }
        return resultado;
    }
        
	/**
	 * By Marco Alvarado
         * - Obtiene el nombre de la clasificación
	 * */
	public ArrayList getDescripcionSucursalConCatalogo(int idGrupo,String region){
	ArrayList arrayDescripcion=new ArrayList();
	String query="SELECT  DISTINCT(c.descripcion ) FROM clasificacion c WHERE c.idgrupo=? "
                + "and c.idDependencia in (select id from clasificacion where codigo=? "
                + "and idTipoClasificacion=1 and idGrupo=?) and c.estadoderegistro=1 "
                +"and c.descripcion<>'0' order by c.descripcion asc";

		try {
			getConexion();
			 ps= conn.prepareStatement(query);
			 ps.setInt(1,idGrupo);
			 ps.setString(2,region);
			 ps.setInt(3,idGrupo);
			 rst=ps.executeQuery();
			 while(rst.next()){
				 arrayDescripcion.add(rst.getString("descripcion"));
			 }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return arrayDescripcion;
	}
        
	public ArrayList getDescripcionSucursalConCodigo(int idGrupo,String region){
	ArrayList arrayCodigo=new ArrayList();
	String query="SELECT c.codigo FROM clasificacion c WHERE c.idgrupo=? "
                + "and c.idDependencia in (select id from clasificacion where codigo=? and idTipoClasificacion=1 and idGrupo=?) "
                + "and c.estadoderegistro=1 and c.descripcion<>'0' order by c.descripcion asc";

		try {
			getConexion();
			 ps= conn.prepareStatement(query);
			 ps.setInt(1,idGrupo);
			 ps.setString(2,region);
			 ps.setInt(3,idGrupo);
			 rst=ps.executeQuery();
			 while(rst.next()){
				 arrayCodigo.add(rst.getString("codigo"));
			 }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return arrayCodigo;
	}
        
        public void nuevosTiposInformacionParticipante() throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();
        try {


                //Se verifica si el parametro ya existe en la Base de Datos
                rst = stmt.executeQuery("SELECT descripcion FROM tipoInformacionParticipantes WHERE id_tipo = 62");

                if (rst.next()) {

                } else {
                    try {
                        stmt.executeUpdate("INSERT INTO tipoInformacionParticipantes VALUES(62,'Aguinaldo',1)");
                    } catch (Exception e) {
                        System.out.println(e.getMessage());
                    }
                }
            
        } catch (Exception e) {
            System.out.println(e.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
    }

    public boolean actualizaClabeYBancoSeparado(ArrayList participantes, int idGrupo, boolean esClave) throws
            SQLException, NamingException {
        boolean resultado = false;
        getConexion();

        try {
            if (esClave) {
                ps = conn.prepareStatement("UPDATE participantes set clabe=? WHERE claveparticipante=? AND idGrupo = ? AND estadoDeRegistro = 1");
            } else {
                ps = conn.prepareStatement("UPDATE participantes set clabe=? WHERE idParticipante=? AND idGrupo = ?");
            }
            for (int i = 0; i < participantes.size(); i++) {
                // Codigo para actualizar la CLABE
                DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante) participantes.get(i);
                ps.setString(1, datInformacionParticipante.getClabe());
                ps.setString(2, datInformacionParticipante.getClaveParticipante());
                ps.setInt(3, idGrupo);
                ps.addBatch();
            }
            ps.executeBatch();
            ps.clearBatch();
            
            ArrayList participantesConId = new ArrayList();
            //Consulta para obtener el idParticipante
            ps = conn.prepareStatement("SELECT cuentas.idParticipante FROM participantes,cuentas WHERE " +
                                        " participantes.claveParticipante = ? and participantes.idgrupo = ? and participantes.estadoderegistro=1 " +
                                        " AND participantes.idParticipante = cuentas.idParticipante AND cuentas.estatus = 1 AND cuentas.estadoDeRegistro = 1");
            for (int i = 0; i < participantes.size(); i++) {
                // Codigo para actualizar la CLABE
                DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante) participantes.get(i);
                String idParticipante = datInformacionParticipante.getClaveParticipante();
                if (esClave) {
                    ps.setString(1, datInformacionParticipante.getClaveParticipante());
                    ps.setInt(2, idGrupo);
                    rst = ps.executeQuery();
                    if (rst.next()) {
                        idParticipante = rst.getString(1);
                    }
                }
                datInformacionParticipante.setClaveParticipante(idParticipante);
                participantesConId.add(datInformacionParticipante);
            }
            
            ArrayList participantesActualizarBanco = new ArrayList();
            ArrayList participantesInsertarBanco = new ArrayList();
            //Consulta para verificar si hay algun registro de banco
            ps = conn.prepareStatement("select valor from informacionparticipantes where id_tipo=2 and idParticipante=? and estadoderegistro=1");
            for (int i = 0; i < participantesConId.size(); i++) {
                DatInformacionParticipante datInformacionParticipanteConId = (DatInformacionParticipante) participantesConId.get(i);
                //Codigo para agregar el banco
                boolean existeBanco = false;
                ps.setString(1, datInformacionParticipanteConId.getClaveParticipante());
                rst = ps.executeQuery();
                existeBanco = rst.next();
                
                if(existeBanco){
                    participantesActualizarBanco.add(datInformacionParticipanteConId);
                }else{
                    participantesInsertarBanco.add(datInformacionParticipanteConId);
                }
            }

            //Consulta para actualizar el registro banco
            ps = conn.prepareStatement("UPDATE informacionparticipantes set valor=? WHERE id_tipo=2 and idParticipante=? and estadoderegistro=1");
            for (int i = 0; i < participantesActualizarBanco.size(); i++) {
                DatInformacionParticipante datInformacionParticipanteActualizarBanco = (DatInformacionParticipante) participantesActualizarBanco.get(i);
                ps.setString(1, datInformacionParticipanteActualizarBanco.getBanco());
                ps.setString(2, datInformacionParticipanteActualizarBanco.getClaveParticipante());
                ps.addBatch();
            }
            ps.executeBatch();
            ps.clearBatch();

            //Consulta para insertar un registro banco
            ps = conn.prepareStatement("INSERT INTO informacionparticipantes (idParticipante, id_tipo, valor, estadoDeRegistro) VALUES (?,2,?,1)");
            for (int i = 0; i < participantesInsertarBanco.size(); i++) {
                DatInformacionParticipante datInformacionParticipanteInsertarBanco = (DatInformacionParticipante) participantesInsertarBanco.get(i);
                ps.setString(1, datInformacionParticipanteInsertarBanco.getClaveParticipante());
                ps.setString(2, datInformacionParticipanteInsertarBanco.getBanco());
                ps.addBatch();
            }
            ps.executeBatch();
            ps.clearBatch();
            
            resultado = true;
        } catch (SQLException e) {
            e.printStackTrace();
            String metodo = "actualizaInformacionParticipantes()";
            //throw new SQLException("\n Error BD: " + metodo);
            throw e;
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }
        return resultado;
    }
    /**
     * Verificando que los participantes puedan ser recuperados, validando que no exista otro participante activo con la misma clave en el grupo
     */
    public String verificaRecuperarParticipantes(Vector participantes, int idGrupo){
        String mensaje = "";
		try {
			getConexion();
                        ps = conn.prepareStatement("SELECT p.* FROM participantes p, cuentas c" +
                                " WHERE p.estadoDeRegistro=1 and c.estadoDeRegistro=1" +
                                " and p.claveParticipante = ?" +
                                " and p.idgrupo = ?" +
                                " and p.idParticipante = c.idParticipante" +
                                " and c.estatus=1");

                        for(int i=0; i<participantes.size(); i++){
                            ObjParticipante objParticipante = (ObjParticipante)participantes.elementAt(i);

                                ps.setString(1,objParticipante.getClave());
                                ps.setInt(2,idGrupo);
                                rst = ps.executeQuery();
                            if(rst.next()){
                                mensaje += "El participante "+objParticipante.getNombre()+" con clave "+objParticipante.getClave()+
                                        " no puede ser recuperado porque ya existe un participante activo con esta clave y se duplicaría.</br>";
                            }
                        }

		} catch (SQLException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
            ex.printStackTrace();
		} catch (NamingException ex) {
			System.out.println(ex.getMessage());
                        mensaje += "\nError de consulta";
		}finally {
			returnConexion(conn, ps, rst, stmt);
		}
        return mensaje;
    }

    public Hashtable mapaClasificacionesPorDescripcion(int idGrupo, int tipo) {
        Hashtable hashClasificaciones = new Hashtable();
        String query = "SELECT codigo,descripcion FROM clasificacion¿ WHERE idgrupo=? and idtipoclasificacion=? "
                + "and estadoderegistro=1";

        try {
            getConexion();
            ps = conn.prepareStatement(query);
            ps.setInt(1, idGrupo);
            ps.setInt(2, tipo);
            rst = ps.executeQuery();
            while (rst.next()) {
                hashClasificaciones.put(rst.getString("codigo"), rst.getString("descripcion"));
            }

        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        } catch (NamingException ex) {
            System.out.println(ex.getMessage());
        } finally {
            returnConexion(conn, ps, rst, stmt);
        }

        return hashClasificaciones;
    }
}
