package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;
import java.io.*;

public class MbdMovimientosVisibles extends Mbd {
	public MbdMovimientosVisibles() {}

	public Hashtable obtenerMovimientosVisiblesDeGrupo(int idGrupo,String plan) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		Hashtable movimientosQueSeVen = new Hashtable();
		try {
			rst = stmt.executeQuery("SELECT idGrupo,plan,idTipoMovimiento FROM movimientosVisibles WHERE idGrupo = " +idGrupo + " AND plan=" + plan +
									" AND estadoDeRegistro = 1");
			while (rst.next()) {
				ObjMovimientosVisibles objMovimientosVisibles = new ObjMovimientosVisibles();
				objMovimientosVisibles.setIdGrupo(idGrupo);
				objMovimientosVisibles.setPlan(Long.parseLong(plan));
				objMovimientosVisibles.setIdTipoMovimiento(rst.getLong(3));
				movimientosQueSeVen.put(rst.getString(3), objMovimientosVisibles);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Hashtable obtenerParametrosDeGrupo(" + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return movimientosQueSeVen;
	}

	public boolean actualizarMovimientosVisibles(int idGrupo,String plan,Vector movimientosQueSeVen) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		stmt.executeUpdate("UPDATE movimientosVisibles SET estadoDeRegistro = 2 WHERE idGrupo=" + idGrupo + " AND plan=" + plan);
		try {
			for (int i = 0; i < movimientosQueSeVen.size(); i++) {
				ObjMovimientosVisibles objMovimientosVisibles = (ObjMovimientosVisibles)movimientosQueSeVen.elementAt(i);
				stmt.executeUpdate("INSERT INTO movimientosVisibles VALUES (" + idGrupo + "," + plan + ","+objMovimientosVisibles.getIdTipoMovimiento() + ",1)");
			}
		} catch (Exception e) {
			String metodo = "boolean actualizarParametros(Vector parametros) "+e.getMessage()+" causa: "+e.getCause();
			e.printStackTrace();
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return true;
	}
}
