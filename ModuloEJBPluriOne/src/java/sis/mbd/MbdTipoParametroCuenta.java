package sis.mbd;

import java.sql.*;
import javax.naming.*;

public class MbdTipoParametroCuenta extends Mbd
{
	public MbdTipoParametroCuenta()
	{
		super();
	}

	public int obtenerIdTipoParametroCuenta(String descripcion) throws
		SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();

		int idTipoParametroCuenta;

		try
		{
			String query =
				"SELECT idTipoParametroCuenta FROM tipoParametrosCuentas WHERE estadoDeRegistro = 1 AND descripcion ='" +
				descripcion + "'";
			rst = stmt.executeQuery(query);

			rst.next();
			idTipoParametroCuenta = rst.getInt(1);
		}
		catch (SQLException sqle)
		{
			String metodo = "obtenerIdTipoParametroCuenta(" + descripcion + ")";
			System.out.println("Error en SQL: " + metodo);
			throw sqle;
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return idTipoParametroCuenta;
	}

	public String obtenerDescripcionTipoParametroCuenta(int idTipoParametroCuenta) throws
		SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();

		String descripcion = "";

		try
		{
			String query =
				"SELECT descripcion FROM tipoParametrosCuentas WHERE estadoDeRegistro = 1 AND idTipoParametroCuenta ='" +
				idTipoParametroCuenta + "'";
			rst = stmt.executeQuery(query);

			rst.next();
			idTipoParametroCuenta = rst.getInt(1);
		}
		catch (SQLException sqle)
		{
			String metodo = "obtenerDescripcionTipoParametroCuenta(" + idTipoParametroCuenta + ")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}


		return descripcion;
	}


}
