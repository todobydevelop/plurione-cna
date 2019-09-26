package sis.mbd;

import java.sql.*;
import java.util.*;
import sis.obj.*;
import javax.naming.NamingException;

public class MbdReporteFiniquitoEmpresa extends Mbd {
	public MbdReporteFiniquitoEmpresa() {
	}

	public Vector obtenParticipantes(int idGrupo, String plan) throws
		SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector participantes = new Vector();
		try {
			rst = stmt.executeQuery("SELECT participantes.* FROM participantes,cuentas WHERE participantes.idGrupo= " + idGrupo + 
								" AND cuentas.plan='" + plan + "'" +
								" AND cuentas.estadoDeRegistro = 1" +
								" AND participantes.estadoDeRegistro = 1" +
								" AND participantes.idParticipante=cuentas.idParticipante order by idParticipante");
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
				participantes.addElement(objParticipante);
			}

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return participantes;
	}

	public Vector obtenParticipantes(int idGrupo, String plan, int idStatus) throws
		SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector participantes = new Vector();
		try {
			rst = stmt.executeQuery("SELECT participantes.* FROM participantes,cuentas WHERE participantes.idGrupo= " + idGrupo + 
								" AND cuentas.plan='" + plan + "'" +
								" AND participantes.estadoDeRegistro = 1" +
								" AND participantes.idParticipante=cuentas.idParticipante" +
								" AND cuentas.estadoDeRegistro = 1" +
								" AND idStatus = " + idStatus + " order by idParticipante");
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
				participantes.addElement(objParticipante);
			}

		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return participantes;
	}

	public Hashtable obtenIdCuentas(Vector participantes, String plan) throws
		SQLException, NamingException {

		getConexion();

		 stmt = conn.createStatement();

		Hashtable cuentas = new Hashtable();
		Vector idCuentas = new Vector();
		Vector idCuentasActivos = new Vector();
		Vector idCuentasLiquidados = new Vector();

		try {
			for (int i = 0; i < participantes.size(); i++) {
				ObjParticipante objParticipante = (ObjParticipante)
												  participantes.elementAt(i);
				rst = stmt.executeQuery(
					"SELECT idCuenta FROM cuentas WHERE idParticipante=" +
					objParticipante.getIdParticipante() + " AND plan='" + plan +
					"' AND estadoDeRegistro = 1");
				if (rst.next()) {
					idCuentas.addElement(rst.getString(1));
					if (objParticipante.getIdStatus() == 1) {
						idCuentasActivos.addElement(rst.getString(1));
					} else {
						idCuentasLiquidados.addElement(rst.getString(1));
					}
				}
			}
			cuentas.put("cuentas", idCuentas);
			cuentas.put("cuentasActivas", idCuentasActivos);
			cuentas.put("cuentasLiquidadas", idCuentasLiquidados);
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return cuentas;
	}
}
