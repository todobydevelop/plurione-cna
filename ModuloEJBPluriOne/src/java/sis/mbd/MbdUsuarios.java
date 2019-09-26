package sis.mbd;

import java.rmi.RemoteException;
import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import sis.dat.DatInformacionUsuario;

public class MbdUsuarios extends Mbd implements java.io.Serializable {

	public MbdUsuarios(){
		super();
	}

	public boolean insertaUsuario(ObjUsuario objUsuario) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("INSERT INTO usuarios VALUES(''," +
				"'" + objUsuario.getLogin() + "'," +
				"'" + objUsuario.getPassword() + "'," +
				"'" + objUsuario.getNombre() + "'," +
				"'" + objUsuario.getDireccionCorreo() + "'," +
				"'" + objUsuario.getTelefono() + "'," +
				objUsuario.getTipo() + ",1,'"+objUsuario.getPasswordEliminarEmpresa()+"','')");
			exito = true;
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

        /**
         * Método usado para insertar un usuario y relacionarlo con un grupo
         * regresa un entero: idUsuario
         */
	public int insertaUsuarioConPermisoAGrupo(ObjUsuario objUsuario,int idGrupo,int idPlan) throws SQLException, NamingException {//Modificado para regresar el idUsuario
		getConexion();

		 stmt = conn.createStatement();

		int maxId = 0;
		try {

			stmt.executeUpdate("INSERT INTO usuarios VALUES(''," +
				"'" + objUsuario.getLogin() + "'," +
				"'" + objUsuario.getPassword() + "'," +
				"'" + objUsuario.getNombre() + "'," +
				"'" + objUsuario.getDireccionCorreo() + "'," +
				"'" + objUsuario.getTelefono() + "'," +
				objUsuario.getTipo() + ",1,"+idGrupo+",'')");

			rst = stmt.executeQuery("SELECT idUsuario FROM usuarios WHERE " +
									" login = '" + objUsuario.getLogin() + "'" +
									" AND password = '" + objUsuario.getPassword() + "'" +
									" AND nombre = '" + objUsuario.getNombre() + "'" +
									" AND direccionCorreo = '" + objUsuario.getDireccionCorreo() + "'" +
									" AND telefono = '" + objUsuario.getTelefono() +
									"' AND estadoDeRegistro = 1");

			if(rst.next())maxId = rst.getInt(1);

			stmt.executeUpdate("INSERT INTO permisosGrupos VALUES(" +
				maxId + "," +
				idGrupo + "," +
				idPlan + ",1)");
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
                        maxId = 0;
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return maxId;
	}

        public int insertaUsuarioConPermisoAGrupoConNivelAut(ObjUsuario objUsuario,int idGrupo,int idPlan) throws SQLException, NamingException {//Modificado para regresar el idUsuario
		getConexion();

		 stmt = conn.createStatement();
		int maxId = 0;
		try {
                        stmt.executeUpdate("INSERT INTO usuarios VALUES('', '" + objUsuario.getLogin() + "', '" 
                                                                               + objUsuario.getPassword() + "', '" 
                                                                               + objUsuario.getNombre() + "', '" 
                                                                               + objUsuario.getDireccionCorreo() + "', '" 
                                                                               + objUsuario.getTelefono() + "', '" 
                                                                               + objUsuario.getTipo() + "', '1', '" + idGrupo + "', '"+ objUsuario.getNivel_autorizacion() +"')");

			rst = stmt.executeQuery("SELECT idUsuario FROM usuarios WHERE " +
									" login = '" + objUsuario.getLogin() + "'" +
									" AND password = '" + objUsuario.getPassword() + "'" +
									" AND nombre = '" + objUsuario.getNombre() + "'" +
									" AND direccionCorreo = '" + objUsuario.getDireccionCorreo() + "'" +
									" AND telefono = '" + objUsuario.getTelefono() + "'" +
									" AND estadoDeRegistro = 1"+
                                                                        " AND nivel_aut = '" + objUsuario.getNivel_autorizacion() + "'");
			if(rst.next())maxId = rst.getInt(1);

			stmt.executeUpdate("INSERT INTO permisosGrupos VALUES(" +
				maxId + "," +
				idGrupo + "," +
				idPlan + ",1)");
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
                        maxId = 0;
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return maxId;
	}
        
	public ObjUsuario buscaUsuario(int idUsuario) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		ObjUsuario objUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE idUsuario=" + idUsuario + " AND estadoDeRegistro = 1");
			if (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3));
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objUsuario;
	}

	public boolean buscaUsuario(String login) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean existe = false;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE login='" + login + "' AND estadoDeRegistro = 1");

			if (rst.next()) {
				existe = true;
			}

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return existe;
	}

	public String traeLogin(int idUsuario) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		String login = null;
		try {

			rst = stmt.executeQuery("SELECT login FROM usuarios WHERE idUsuario=" + idUsuario + " AND estadoDeRegistro = 1");
			if (rst.next()) {
				login = rst.getString(1);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return login;
	}

	public ObjUsuario buscaUsuario(String login, String password) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		ObjUsuario objUsuario = null;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			password = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(password);
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE login='" + login + "' AND password='" + password + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3).toUpperCase());
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objUsuario;
	}

	public ObjUsuario buscaUsuarioCorporativo(String login, String password) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		ObjUsuario objUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE login='" + login + "' AND password='" + password + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3).toUpperCase());
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objUsuario;
	}

	public ObjUsuario buscaUsuarioDeCorporativo(String idCorporativo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		ObjUsuario objUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE nombre='" + idCorporativo + "' AND estadoDeRegistro = 1 AND tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO);
			if (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3).toUpperCase());
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objUsuario;
	}

        public Hashtable traerNombresUsuarios(int tipo) throws SQLException, NamingException, 
                RemoteException{
            Hashtable tableUsers = new Hashtable();
            try {
                getConexion();
                ps = conn.prepareStatement("SELECT IDUSUARIO,NOMBRE FROM USUARIOS WHERE TIPO = ?  AND"
                        + " ESTADODEREGISTRO = 1");
                ps.setInt(1, tipo);
                rst = ps.executeQuery();
                while(rst.next()){
                    tableUsers.put(String.valueOf(rst.getInt(1)), rst.getString(2));
                }
            } catch (Exception ex) {
            } finally{
                returnConexion(conn, ps, rst, stmt);
            }
            return tableUsers;
        }
        
	public Vector traerTodosLosUsuarios(int tipo) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector usuarios = new Vector();
		ObjUsuario objUsuario = null;

		try {

			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE tipo=" + tipo + " AND estadoDeRegistro = 1 ORDER BY nombre");
			while (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3));
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				usuarios.addElement(objUsuario);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return usuarios;
	}
        
	public Vector traerTodosLosUsuarios(String tipo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector usuarios = new Vector();
		ObjUsuario objUsuario = null;

		try {

			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE tipo IN(" + tipo + ") AND estadoDeRegistro = 1 ORDER BY nombre");
			while (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3));
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				usuarios.addElement(objUsuario);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return usuarios;
	}        

	public Vector traerTodosLosUsuariosParaGrupo(int tipo,int idGrupo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector usuarios = new Vector();
		ObjUsuario objUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT usuarios.* FROM usuarios,permisosGrupos" +
									" WHERE usuarios.idUsuario=permisosGrupos.idUsuario" +
									" AND permisosGrupos.idGrupo=" + idGrupo +
									" AND permisosGrupos.estadoDeRegistro = 1" +
									" AND usuarios.tipo=" + tipo +
									" AND usuarios.estadoDeRegistro = 1" +
									" ORDER BY usuarios.nombre");
			while (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3));
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				usuarios.addElement(objUsuario);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return usuarios;
	}

	public Vector traerTodosLosUsuariosParaGrupo(String tipo,int idGrupo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector usuarios = new Vector();
		ObjUsuario objUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT usuarios.* FROM usuarios,permisosGrupos" +
									" WHERE usuarios.idUsuario=permisosGrupos.idUsuario" +
									" AND permisosGrupos.idGrupo=" + idGrupo +
									" AND permisosGrupos.estadoDeRegistro = 1" +
									" AND usuarios.tipo IN(" + tipo +
									") AND usuarios.estadoDeRegistro = 1" +
									" ORDER BY usuarios.nombre");
			while (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3));
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				usuarios.addElement(objUsuario);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return usuarios;
	}        
        
	public Vector obtenerUsuarios() throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector administradores = new Vector();
		ObjUsuario objUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE estadoDeRegistro = 1");
			while (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3));
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));//Nivel_autorización de Préstamos
				administradores.addElement(objUsuario);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return administradores;
	}
	public Vector getContrasValidacionAP() throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector psw = new Vector();
		try {
			rst = stmt.executeQuery("SELECT passwordeliminacion FROM usuarios WHERE tipo=" + sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP + " AND estadoDeRegistro = 1");
			while (rst.next()) {
				psw.addElement(rst.getString(1));
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return psw;
	}

	public String actualizaUsuario(ObjUsuario objUsuario) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		String mensaje = null;
		try {
			stmt.executeUpdate("UPDATE usuarios SET " +
				"login='" + objUsuario.getLogin() + "'," +
				"password='" + objUsuario.getPassword() + "'," +
				"nombre='" + objUsuario.getNombre() + "'," +
				"direccionCorreo='" + objUsuario.getDireccionCorreo() + "'," +
				"telefono='" + objUsuario.getTelefono() + "'," +
				"tipo =" + objUsuario.getTipo() + "," +
				"passwordEliminacion='" + objUsuario.getPasswordEliminarEmpresa() + "', " +
                                "nivel_aut = "+ objUsuario.getNivel_autorizacion()+" "+
				"WHERE idUsuario=" + objUsuario.getIdUsuario());
		} catch (Exception e) {
            e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return mensaje;
	}

        public boolean actualizaUsuario(int idUsuario, ObjUsuario objUsuario) throws SQLException,
		NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {
			stmt.executeUpdate("UPDATE usuarios SET " +
				"login='" + objUsuario.getLogin() + "'," +
				"password='" + objUsuario.getPassword() + "'," +
				"nombre='" + objUsuario.getNombre() + "'," +
				"direccionCorreo='" + objUsuario.getDireccionCorreo() + "'," +
				"telefono='" + objUsuario.getTelefono() + "'," +
				"tipo=" + objUsuario.getTipo() + "," +
				"passwordEliminacion='" + objUsuario.getPasswordEliminarEmpresa() + "' " +
				"WHERE idUsuario=" + idUsuario);
                        exito=true;
		} catch (Exception e) {
            e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public int obtenerIdUsuario(String nombre) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		UsuariosInternos usr = null;

		try {
			rst = stmt.executeQuery("SELECT idUsuario FROM usuarios WHERE nombre='" + nombre + "' AND estadoDeRegistro = 1");

			if (rst.next()) {
				return rst.getInt(1);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return -1;
	}

	/*Para el acceso en Monex, que ya es autentificado*/
	public ObjUsuario validaUsuario(String login) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		ObjUsuario objUsuario = null;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			rst = stmt.executeQuery("SELECT * FROM usuarios WHERE login='" + login + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setIdUsuario(rst.getInt(1));
				objUsuario.setLogin(rst.getString(2));
				objUsuario.setPassword(rst.getString(3).toUpperCase());
				objUsuario.setNombre(rst.getString(4));
				objUsuario.setDireccionCorreo(rst.getString(5));
				objUsuario.setTelefono(rst.getString(6));
				objUsuario.setTipo(rst.getInt(7));
				objUsuario.setPasswordEliminarEmpresa(rst.getString(9));
                                objUsuario.setNivel_autorizacion(rst.getInt(10));
				}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objUsuario;
	}

	public ObjUsuario buscaUsuarioMonex(String login) throws SQLException, NamingException {
		getConexionMonex();
		stmt = conn.createStatement();

		ObjUsuario objUsuario = null;
		try {
			login = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(login);
			rst = stmt.executeQuery("SELECT usuario.CVE_USUARIO,usuario.ID_PERSONA,FUNREGRESAEMAILEMPLEADO(usuario.ID_PERSONA,usuario.CVE_ENTIDAD) AS EMAIL, " +
									"(SELECT b.ref_ubicacion " +
									" FROM  corpo.corp_loc_persona a, corp_localizacion b " +
									" WHERE a.id_persona = usuario.id_persona  AND " +
									" a.cve_entidad = usuario.cve_entidad  AND " +
									" 'AC'  = a.sit_localizacion  AND " +
									" b.cve_entidad = a.cve_entidad   AND " +
									" b.id_localizacion = a.id_localizacion  AND " +
									" 'DM'  = b.cve_tip_ubica )  as telefono " +
									" FROM CORP_USUARIO usuario " +
									" WHERE usuario.CVE_USUARIO = '" + login + "' AND " +
									" usuario.CVE_ENTIDAD = 'MONEX' AND " +
									" usuario.SIT_USUARIO = 'AC' ");
			if (rst.next()) {
				objUsuario = new ObjUsuario();
				objUsuario.setLogin(login);
				objUsuario.setDireccionCorreo(rst.getString(3));
				objUsuario.setTelefono(rst.getString(4));
				//objUsuario.setPasswordEliminarEmpresa("Eliminar");
				}
		} catch (SQLException e) {
			e.printStackTrace();
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objUsuario;
	}

	public void eliminaUsuario(int idUsuario) throws SQLException,
		NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE usuarios SET estadoDeRegistro = 2 WHERE idUsuario=" + idUsuario);
			stmt.executeUpdate("UPDATE permisos SET estadoDeRegistro = 2 WHERE idAdministrador=" + idUsuario);
			stmt.executeUpdate("UPDATE permisosgrupos SET estadoDeRegistro = 2 WHERE idUsuario=" + idUsuario);

		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

        /**
         * Método usado para insertar informacion de Usuario: clave de operación
         * regresa un boolean confirmando el exito de la operacion
         */
	public boolean insertaInformacionUsuario(DatInformacionUsuario datInformacionUsuario) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("INSERT INTO INFORMACIONUSUARIOS VALUES(" +
				"'" + datInformacionUsuario.getIdUsuario() + "','1'," +
				"'" + datInformacionUsuario.getClaveOperacion() + "','1')");
                        exito=true;

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

        /**
         * Método usado para traer informacion de Usuario
         * regresa un NamingException que contiene la Información del Usuario dado por idUsuario
         */
	public DatInformacionUsuario traerInformacionUsuario(int idUsuario) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

                DatInformacionUsuario datInformacionUsuario = null;
		try {
			rst = stmt.executeQuery("SELECT valor FROM INFORMACIONUSUARIOS WHERE idUsuario=" + idUsuario + " AND id_tipo = 1 AND estadoDeRegistro = 1");
			if (rst.next()) {
                            datInformacionUsuario = new DatInformacionUsuario();
                            datInformacionUsuario.setIdUsuario(idUsuario);
                            datInformacionUsuario.setClaveOperacion(rst.getString(1));
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return datInformacionUsuario;
	}

        /**
         * Método usado para actualizar la informacion de Usuario: clave de operación
         * regresa un boolean confirmando el exito de la operacion
         */
	public boolean actualizaInformacionUsuario(DatInformacionUsuario datInformacionUsuario) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {
			stmt.executeUpdate("UPDATE INFORMACIONUSUARIOS SET " +
				"valor='" + datInformacionUsuario.getClaveOperacion() + "' " +
				"WHERE id_tipo=1 AND idUsuario=" + datInformacionUsuario.getIdUsuario());
                        exito=true;

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

        /**
         * Método usado para eliminar informacion de Usuario: clave de operación
         * regresa un boolean confirmando el exito de la operacion
         */
	public boolean eliminaInformacionUsuario(int idUsuario) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("DELETE FROM INFORMACIONUSUARIOS WHERE idUsuario="+idUsuario);
                        exito=true;

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

    public int obtenerMaxId() throws SQLException, NamingException{
        getConexion();
        stmt = conn.createStatement();
        int resultado = 0;

	try{
            rst = stmt.executeQuery("SELECT max(idUsuario) AS idUsuario FROM usuarios WHERE estadoDeRegistro = 1");
            if(rst.next()){
                resultado = rst.getInt("idUsuario");
            }

	}catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }

    public Hashtable obtenerUsuariosPorRegion(int idGrupo) throws SQLException, NamingException, RemoteException{
        getConexion();
        stmt = conn.createStatement();
        Hashtable resultados = new Hashtable();
        String nombre = "";

        try{
            rst = stmt.executeQuery("SELECT u.nombre,u.login,u.password FROM usuarios u,permisosGrupos pg WHERE " +
                                    " u.estadoderegistro = 1 AND " +
                                    " u.tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION + " AND " +
                                    " u.idusuario = pg.idusuario AND " +
                                    " pg.estadoderegistro = 1 AND " +
                                    " pg.idgrupo = " + idGrupo);
            while(rst.next()){
                ObjClasificacion objClasificacion = new ObjClasificacion();
                objClasificacion.setLogin(rst.getString("login"));
                objClasificacion.setPassword(rst.getString("password"));
                nombre = rst.getString("nombre");
                resultados.put(nombre, objClasificacion);
            }

	}catch(Exception e){
            e.printStackTrace();
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
        return resultados;
    }

}
