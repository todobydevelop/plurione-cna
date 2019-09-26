package sis.mbd;

import java.util.Vector;
import sis.obj.*;
import java.sql.*;
import javax.naming.NamingException;

public class MbdMensajes extends Mbd {
	public MbdMensajes() {
	}

	public void agregarMensaje(ObjMensaje objMensaje) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		try {
			stmt.executeUpdate("INSERT INTO mensajes VALUES(" +
				objMensaje.getIdMensaje() + "," +
				objMensaje.getIdGrupo() + "," +
				objMensaje.getPlan() + "," +
				"'" + objMensaje.getMensaje() + "'," +
				"'" + objMensaje.getDescripcion() + "'," +
				objMensaje.getFechaInicio() + "," +
				objMensaje.getFechaFin() + ",1)");
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public Vector obtieneMensajesCliente(int idGrupo, int plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector resultados = new Vector();

		try {
			rst = stmt.executeQuery("SELECT idMensaje,idGrupo,plan,mensaje,descripcion,fechaInicio,fechaFin FROM mensajes " +
							  "WHERE idGrupo = " + idGrupo +
							  " AND plan = " + plan +
							  " AND estadoDeRegistro = 1 ORDER BY idMensaje ASC");
			while (rst.next()) {
				ObjMensaje objMensaje = new ObjMensaje();
				objMensaje.setIdMensaje(rst.getInt(1));
				objMensaje.setIdGrupo(idGrupo);
				objMensaje.setPlan(plan);
				objMensaje.setMensaje(rst.getString(4));
				objMensaje.setDescripcion(rst.getString(5));
				objMensaje.setFechaInicio(rst.getLong(6));
				objMensaje.setFechaFin(rst.getLong(7));
				resultados.addElement(objMensaje);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultados;
	}

	public int obtieneUltimoMensaje() throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		int ultimoDocumento = 0;

		try {
			rst = stmt.executeQuery("SELECT max(idMensaje) FROM mensajes");
			if (rst.next()) {
				ultimoDocumento = rst.getInt(1);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return ultimoDocumento;
	}

	public void eliminarMensaje(String idMensaje, String mensaje) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE mensajes SET estadoDeRegistro = 2 WHERE idMensaje = '" + idMensaje + "' AND mensaje ='" + mensaje + "'");
		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public boolean modificarMensaje(int idGrupo, int idMensaje, String mensaje,String descripcion,long fechaInicio,long fechaFin) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE mensajes SET mensaje = '" + mensaje + "' , descripcion = '" + descripcion + "' , fechaInicio = " + fechaInicio + " , fechaFin = " + fechaFin + " WHERE idGrupo = " + idGrupo + " AND idMensaje = " + idMensaje);
		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return true;
	}
}
