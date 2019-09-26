package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;

public class MbdPermisosGrupo extends Mbd {
	public MbdPermisosGrupo() {
	}

	public boolean insertaPermiso(ObjPermisoGrupo objPermisoGrupo) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {
			if (objPermisoGrupo.getIdGrupo() > -1) {
				stmt.executeUpdate("INSERT INTO permisosGrupos VALUES(" +
								  objPermisoGrupo.getIdUsuario() + "," +
								  objPermisoGrupo.getIdGrupo() + "," +
								  objPermisoGrupo.getPlan()+ ",1)");
			}
		} catch (Exception e) {
			System.out.println("Error en sql: " );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public int buscaPermisoParaUsuarioDeGrupo(int idGrupo,int plan, int tipoUsuario) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		int idUsuario = -1;
		try {

			rst = stmt.executeQuery("SELECT pg.* FROM permisosGrupos pg, usuarios u " +
                                    " WHERE u.idusuario = pg.idusuario AND " +
                                    " u.tipo = " + tipoUsuario + " AND " +
                                    " u.estadoderegistro = 1 AND " +
                                    " pg.idGrupo= " + idGrupo + " AND " +
                                    " pg.plan = " + plan + " AND pg.estadoDeRegistro = 1");
			if (rst.next()) {
				idUsuario = rst.getInt("idUsuario");
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idUsuario;
	}

	public Hashtable obtenPlanesQuePuedeManejar(int idUsuario) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable permisosGrupo = new Hashtable();
		try {

			rst = stmt.executeQuery("SELECT DISTINCT(plan) FROM permisosGrupos WHERE idUsuario=" + idUsuario + " AND estadoDeRegistro = 1");
			while (rst.next()) {
				String plan = rst.getString(1);
				permisosGrupo.put(plan,plan);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return permisosGrupo;
	}

	public int actualizaEjecutivoEnCero(int idGrupo, int tipoUsuario) throws SQLException,
		NamingException {
		getConexion();
		 stmt = conn.createStatement();

		int idUsuario = -1;
		try {

			stmt.executeUpdate("UPDATE permisosGrupos SET permisosGrupos.estadoDeRegistro = 2 WHERE permisosGrupos.idGrupo = " + idGrupo +
                               " AND permisosGrupos.estadoDeRegistro = 1 AND permisosGrupos.idusuario in " +
                               " (SELECT usuarios.idUsuario FROM usuarios, permisosGrupos WHERE " +
                               " usuarios.estadoderegistro = 1 AND " +
                               " permisosGrupos.estadoderegistro = 1 AND " +
                               " permisosGrupos.idusuario = usuarios.idusuario AND " +
                               " usuarios.tipo = " + tipoUsuario + ")");
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idUsuario;
	}

	public int borraPermisosDeECParaUnGupo(int idGrupo) throws SQLException,
		NamingException {
		getConexion();
		 stmt = conn.createStatement();

		int idUsuario = -1;
		try {

			stmt.executeUpdate("UPDATE permisosGrupos SET estadoDeRegistro = 2 WHERE idGrupo = " + idGrupo);
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idUsuario;
	}
}
