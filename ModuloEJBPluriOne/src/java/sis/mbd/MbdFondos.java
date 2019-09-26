package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.NamingException;

public class MbdFondos extends Mbd {
	public MbdFondos() {}

	public String buscaIdFondo(int idGrupo, String detalleFondo, String plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		String idFondo = new String();

		try {
			rst = stmt.executeQuery("SELECT idFondo FROM fondos WHERE idGrupo = " + idGrupo + " AND plan = '" + plan + "' AND detalleFondo = '" + detalleFondo + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				idFondo = rst.getString(1);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idFondo;
	}

	public void insertaFondos(int idGrupo, String relacionFondos,String plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("INSERT INTO fondos (idFondo, idGrupo, detalleFondo,plan,estadoDeRegistro) VALUES" +
					   " ('','" + idGrupo + "','" + relacionFondos + "','"+plan+"',1)");
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public boolean buscaFondo(int idGrupo, String descipcionFondo, String plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		boolean encontrado = false;
		try {
			rst = stmt.executeQuery("SELECT detalleFondo FROM fondos WHERE idGrupo= " + idGrupo +
							  " AND detalleFondo='" + descipcionFondo + "'" +
							  " AND plan = '" + plan + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				encontrado = true;
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return encontrado;
	}

	public void borrarFondo(int idfondo) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE fondos SET estadoDeRegistro = 2 WHERE idFondo=" + idfondo);
			stmt.executeUpdate("UPDATE relacionFondos SET estadoDeRegistro = 2 WHERE idFondo=" + idfondo);

		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public boolean modificarFondo(int idGrupo, int idFondo, String detalleFondo) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE fondos SET detalleFondo = '" + detalleFondo + "' WHERE idGrupo=" + idGrupo + " AND idFondo =" + idFondo);
		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return true;
	}
/*
	public void actualizaFondos(int idGrupo, String plan,Vector fondos) throws SQLException, NamingException {
		getConexion();

		stmt = conn.createStatement();

		try {

			 for (int i = 0; i < fondos.size(); i++) {
				 ObjRelacionFondo objRelacionFondo = new ObjRelacionFondo();
				 objRelacionFondo = (ObjRelacionFondo)fondos.elementAt(i);
				 rst = stmt.executeQuery("SELECT idMovimiento from relacionFondos WHERE idFondo = " + objRelacionFondo.getIdFondo() + " AND idMovimiento = " + objRelacionFondo.getIdMovimiento());
				 if(rst.next()){
                 String consulta = "UPDATE relacionFondos SET idMovimiento = " + objRelacionFondo.getIdMovimiento() + "," +
										" estadoDeRegistro  = 1 WHERE idFondo = " + objRelacionFondo.getIdFondo() + " AND idMovimiento = " + rst.getInt(1);
                 System.out.println("consulta: " + consulta);
					 stmt.executeUpdate(consulta);
				 }else{
					 stmt.executeUpdate("INSERT INTO relacionFondos (idFondo,idMovimiento,estadoDeRegistro) VALUES ("+
										objRelacionFondo.getIdFondo() + "," +
										objRelacionFondo.getIdMovimiento() + ", 1)");
				 }
			 }
		} catch (SQLException e) {
			e.printStackTrace();
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

    */
    public void actualizaFondos(int idGrupo, String plan,Vector fondos,String accion) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		String query="";
        ObjRelacionFondo objRelacionFondo = null;

		try {
			if (fondos != null) {

				for (int i = 0; i < fondos.size(); i++) {
					objRelacionFondo = (ObjRelacionFondo) fondos.elementAt(i);
					if (accion.equals("A")) {
						query="SELECT * from RELACIONFONDOS WHERE IDFONDO =" +  objRelacionFondo.getIdFondo() + " AND idMovimiento =" + objRelacionFondo.getIdMovimiento();
						rst=stmt.executeQuery(query);
						if (rst.next()){
						query = "UPDATE RELACIONFONDOS SET ESTADODEREGISTRO = 1 " +
				        " WHERE idMovimiento = " +	 objRelacionFondo.getIdMovimiento() + " and IDFONDO=" + objRelacionFondo.getIdFondo();
					    stmt.executeUpdate(query);
						}else{
							query ="INSERT INTO RELACIONFONDOS (IDFONDO,idMovimiento,ESTADODEREGISTRO) VALUES (" +
						   objRelacionFondo.getIdFondo() + "," +
						   objRelacionFondo.getIdMovimiento() + ", 1)";
					     stmt.executeUpdate(query);
						}
					}
		            if (accion.equals("D")) {
						query = "UPDATE RELACIONFONDOS SET ESTADODEREGISTRO = 2 where idMovimiento=" +	objRelacionFondo.getIdMovimiento() + " and IDFONDO="+  objRelacionFondo.getIdFondo();
						stmt.executeUpdate(query);
					}
			}
            }
    		} catch (SQLException e) {
                    e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

    
	public Vector movimientosActivos(String plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector tipoMovimiento = new Vector();
		ObjTipoMovimiento objTipoMovimiento;

		try {
			rst = stmt.executeQuery("SELECT idTipoMovimiento,tipoMovimiento,tipoFondo FROM tipoMovimiento WHERE tipoFondo = 1 AND idPlan = " + plan + " AND estadoDeRegistro = 1");
			while (rst.next()) {
				objTipoMovimiento = new ObjTipoMovimiento();
				objTipoMovimiento.setIdTipoMovimiento(rst.getInt(1));
				objTipoMovimiento.setTipoMovimiento(rst.getString(2));
				objTipoMovimiento.setTipoFondo(rst.getInt(3));
				tipoMovimiento.addElement(objTipoMovimiento);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return tipoMovimiento;
	}

	public Vector obtenFondos(int idGrupo,String plan) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		Vector fondos = new Vector();
		ObjFondo objFondo;

		try {
			rst = stmt.executeQuery("SELECT * FROM fondos WHERE idGrupo = '" + idGrupo + "' AND plan = '" + plan + "' AND estadoDeRegistro = 1");
			while (rst.next()) {
				objFondo = new ObjFondo();
				objFondo.setIdFondo(rst.getInt(1));
				objFondo.setIdGrupo(rst.getInt(2));
				objFondo.setDetalleFondo(rst.getString(3));
				objFondo.setPlan(rst.getInt(4));
				fondos.addElement(objFondo);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return fondos;
	}

	public Hashtable obtenRelacionFondos(int idGrupo) throws SQLException, NamingException {
		getConexion();

		stmt = conn.createStatement();

		Hashtable resultado = new Hashtable();
		Vector fondos = new Vector();

		try {
			rst = stmt.executeQuery("SELECT idFondo FROM fondos WHERE idGrupo=" + idGrupo + " AND estadoDeRegistro = 1");
			while (rst.next()) {
				fondos.addElement(rst.getString(1));
			}
			for (int j = 0; j < fondos.size(); j++) {
				rst = stmt.executeQuery("SELECT idFondo, idMovimiento FROM relacionFondos WHERE idFondo=" + (String) fondos.elementAt(j) + " AND estadoDeRegistro = 1");
				while (rst.next()) {
					ObjRelacionFondo objRelacionFondo = new ObjRelacionFondo();
					objRelacionFondo.setIdFondo(rst.getInt(1));
					objRelacionFondo.setIdMovimiento(rst.getInt(2));
					resultado.put("" + objRelacionFondo.getIdMovimiento(), objRelacionFondo);
				}
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

	public String obtenDetalleFondo(int idFondo) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		String detalleFondo = "";
		try {
			rst = stmt.executeQuery("SELECT detallefondo FROM fondos WHERE idfondo =" + idFondo + " AND estadoDeRegistro = 1");
			if (rst.next())
			{
				detalleFondo = rst.getString(1);
			}
		} catch (SQLException e) {
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return detalleFondo;
	}
}
