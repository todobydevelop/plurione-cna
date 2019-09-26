package sis.mbd;

import java.sql.*;
import java.util.*;
import javax.naming.*;
import sis.obj.*;

public class MbdPermisos extends Mbd {

	public MbdPermisos() throws NamingException {
		super();
	}

	public boolean borraPermisosAdministrador(int idUsuario) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("UPDATE permisos SET estadoDeRegistro = 2 WHERE idAdministrador = " + idUsuario + " AND tipo = 1");
			exito = true;
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public void eliminaPermisos(int idUsuario) throws SQLException,
		NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE permisos SET estadoDeRegistro = 2 WHERE idAdministrador = " + idUsuario);
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public boolean insertaPermiso(ObjPermiso objPermiso) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {
			stmt.executeUpdate("INSERT INTO permisos VALUES(" +
				+objPermiso.getIdAdministrador() + "," +
				+objPermiso.getIdHerramienta() + "," +
				+objPermiso.getTipo() + ",1)");
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public boolean insertaPermisos(int idUsuario, Vector permisos) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("UPDATE permisos SET estadoDeRegistro = 2 WHERE idAdministrador=" + idUsuario);
			for (int i = 0; i < permisos.size(); i++) {
				ObjPermiso objPermiso = (ObjPermiso) permisos.elementAt(i);
				stmt.executeUpdate("INSERT INTO permisos VALUES(" +
					+objPermiso.getIdAdministrador() + "," +
					+objPermiso.getIdHerramienta() + "," +
					+objPermiso.getTipo() + ",1)");
			}
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public Vector buscaPermisosAdministrador(int idUsuario) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector permisos = new Vector();
		try {

			rst = stmt.executeQuery("SELECT * FROM permisos WHERE estadoDeRegistro = 1 AND idAdministrador = " + idUsuario + " AND tipo = 1 ORDER BY idHerramienta");
			while (rst.next()) {
				ObjPermiso objPermiso = new ObjPermiso();
				objPermiso.setIdAdministrador(rst.getInt(1));
				objPermiso.setIdHerramienta(rst.getInt(2));
				objPermiso.setTipo(rst.getInt(3));

				permisos.addElement(objPermiso);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return permisos;
	}

	public boolean eliminaPermisosGrupo(int idUsuario) throws SQLException,
		NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("UPDATE gruposPermisos SET estadoDeRegistro = 2 WHERE idAdministrador = " + idUsuario);
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public boolean insertaPermisoGrupo(ObjPermisoGrupo objPermisoGrupo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("INSERT INTO gruposPermisos VALUES(" +
				+objPermisoGrupo.getIdUsuario() + "," +
				+objPermisoGrupo.getIdGrupo() + ",1)");
			exito = true;
		} catch (Exception e) {
			System.out.println("Error en sql: " );

		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public Hashtable buscaPermisos(int idUsuario) throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable permisos = new Hashtable();
		try {

			rst = stmt.executeQuery("SELECT * FROM permisos WHERE estadoDeRegistro = 1 AND idAdministrador = " + idUsuario);
			while (rst.next()) {
				int i = rst.getInt(2);
				permisos.put("" + i, "true");
			}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return permisos;
	}

	public boolean existePermisoGrupo(int idUsuario, int idGrupo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			rst = stmt.executeQuery("SELECT * FROM gruposPermisos WHERE estadoDeRegistro = 1 AND idAdministrador = " + idUsuario + " AND idGrupo = " + idGrupo);
			if (rst.next()) {
				exito = true;
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}


	/**
	 * Este metodo nos trae los permisos de publicacion de los usuarios.
	 *
	 * @param idUsuario int
	 * @return Hashtable
	 * @throws SQLException
	 * @throws NamingException
	 */
	public Hashtable buscaPermisosReporte() throws SQLException,
		NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Hashtable permisos = new Hashtable();
		try {

			rst = stmt.executeQuery("SELECT * FROM permisosReporte WHERE estadoDeRegistro = 1");
			while (rst.next()) {
				int tipoUsuario = rst.getInt(1);
				int tipoMovimiento = rst.getInt(2);
				permisos.put(tipoUsuario + "" + tipoMovimiento, tipoUsuario + "" + tipoMovimiento);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return permisos;
	}

	public boolean existePermisoReporte(int idUsuario, int idGrupo) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			rst = stmt.executeQuery("SELECT * FROM permisosReporte WHERE estadoDeRegistro = 1 AND idAdministrador = " + idUsuario + " AND idGrupo = " + idGrupo);
			if (rst.next()) {
				exito = true;
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public boolean insertaPermisosGrupo(Vector permisos) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		boolean exito = false;
		try {

			stmt.executeUpdate("UPDATE permisosReporte SET estadoDeRegistro = 2 ");
			for (int i = 0; i < permisos.size(); i++) {
				String [] datos = (String []) permisos.elementAt(i);
				stmt.executeUpdate("INSERT INTO permisosReporte VALUES(" +
					datos[0] + "," +
					datos[1] + ",1)");
			}
		} catch (Exception e) {
			System.out.println("Error en sql: " );
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}
}
