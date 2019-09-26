package sis.mbd;

import java.sql.*;
import javax.naming.NamingException;

public class MbdIndices extends Mbd {
	public MbdIndices() {}

	public double obtenIndice(long fecha, int idIndice) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			rst = stmt.executeQuery("SELECT valor FROM indices WHERE fecha = " + fecha + " AND idIndice = "+ idIndice +" AND estadoDeRegistro = 1");
			if (rst.next()) {
				return rst.getDouble(1);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return 0;
	}

	public double obtenUltimoIndice(int idIndice) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			long fecha=0;
			rst = stmt.executeQuery("SELECT max(fecha) FROM indices WHERE idIndice = " + idIndice +" AND estadoDeRegistro = 1");
			if (rst.next()) {
				fecha = rst.getLong(1);
			}
			rst = stmt.executeQuery("SELECT valor FROM indices WHERE fecha = " + fecha + " AND idIndice = " + idIndice +" AND estadoDeRegistro = 1");
			if (rst.next()) {
				return rst.getDouble(1);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return 0;
	}

	public double[] obtenIndices(long fecha) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			int numeroIndices=0;
			rst = stmt.executeQuery("SELECT count(*) FROM indices WHERE fecha = " + fecha +" AND estadoDeRegistro = 1");
			if (rst.next()) {
				numeroIndices = rst.getInt(1);
			}
			rst = stmt.executeQuery("SELECT valor FROM indices WHERE fecha = " + fecha + " AND estadoDeRegistro = 1 order by idIndice");
			double[] arr= new double[numeroIndices];
			int i=0;
			while (rst.next()) {
				arr[i++]= rst.getDouble(1);
			}
			return arr;
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public long obtenMaximaFechaIndices() throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			rst = stmt.executeQuery("SELECT max(fecha) FROM indices WHERE estadoDeRegistro = 1");
			if (rst.next()) {
				return rst.getLong(1);
			}
			return 0;
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public double[] obtenUltimosIndices() throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			long fecha=0;
			rst = stmt.executeQuery("SELECT max(fecha) FROM indices WHERE estadoDeRegistro = 1");
			if (rst.next()) {
				fecha = rst.getLong(1);
			}
			int numeroIndices=0;
			rst = stmt.executeQuery("SELECT count(*) FROM indices WHERE fecha = " + fecha +" AND estadoDeRegistro = 1");
			if (rst.next()) {
				numeroIndices = rst.getInt(1);
			}
			rst = stmt.executeQuery("SELECT valor FROM indices WHERE fecha = " + fecha + " AND estadoDeRegistro = 1 ORDER BY idIndice ASC");
			double[] arr= new double[numeroIndices];
			int i=0;
			while (rst.next()) {
				arr[i++]= rst.getDouble(1);
			}
			return arr;
		} catch (SQLException e) {
			System.out.println("ErrorConsulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public boolean actualizarIndices(long fecha, double[] indices) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE indices SET estadoDeRegistro = 2 WHERE fecha = " + fecha);
			for (int i = 0; i < indices.length; i++) {
				stmt.executeUpdate("INSERT INTO indices VALUES("+
					fecha + ","+
					i + ","+
					indices[i] + ",1)");
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return true;
	}

    public boolean actualizarIndice(long fecha,int tipo,double valor) throws SQLException, NamingException {
        getConexion();
        stmt = conn.createStatement();

	try{
            stmt.executeUpdate("UPDATE indices SET valor = " + valor + " WHERE fecha = " + fecha + " AND idindice = " + tipo + " AND estadoDeRegistro = 1");
	}catch(Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return true;
    }
}
