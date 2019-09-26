package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import javax.naming.NamingException;

public class MbdDocumentos extends Mbd {
	public MbdDocumentos() {
	}

	public void agregarDocumento(ObjDocumento objDocumento) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("INSERT INTO documentos VALUES(" +
				objDocumento.getIdDocumento() + "," +
				objDocumento.getIdGrupo() + "," +
				objDocumento.getPlan() + "," +
				"'" + objDocumento.getNombreArchivo() + "'," +
				"'" + objDocumento.getDescripcion() + "',1)");
		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public Vector obtieneDocumentosCliente(int idGrupo, int plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector resultados = new Vector();

		try {
			rst = stmt.executeQuery("SELECT idDocumento,idGrupo,plan,nombreArchivo,descripcion FROM documentos WHERE " +
							  "idGrupo = " + idGrupo + " AND plan = " + plan + " AND estadoDeRegistro = 1 ORDER BY idDocumento");
			while (rst.next()) {
				ObjDocumento objDocumento = new ObjDocumento();
				objDocumento.setIdDocumento(rst.getInt(1));
				objDocumento.setIdGrupo(idGrupo);
				objDocumento.setPlan(plan);
				objDocumento.setNombreArchivo(rst.getString(4));
				objDocumento.setDescripcion(rst.getString(5));
				resultados.addElement(objDocumento);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultados;
	}

	public int obtieneUltimoDocumento() throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		int ultimoDocumento = 0;
		try {
			rst = stmt.executeQuery("SELECT max(idDocumento) FROM documentos");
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

	public void eliminarDocumento(String idDocumento, String nombre) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE documentos SET estadoDeRegistro = 2 WHERE idDocumento = '" + idDocumento + "' AND nombreArchivo ='" + nombre + "'");
		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}
}
