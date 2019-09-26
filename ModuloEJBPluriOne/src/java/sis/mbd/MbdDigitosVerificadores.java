package sis.mbd;

import sis.obj.*;
import java.sql.*;
import javax.naming.NamingException;

public class MbdDigitosVerificadores extends Mbd
{
	public MbdDigitosVerificadores()
	{
		super();
	}

	public ObjDigitoVerificador traerDigitoVerificador(String idParticipante) throws SQLException, NamingException
	{
		getConexion();
		ObjDigitoVerificador objDigito = new ObjDigitoVerificador();
		stmt = conn.createStatement();

		try
		{
			String query = "SELECT digito, idCuenta FROM digitosVerificadores WHERE idParticipante='" + idParticipante +"' AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(query);

			if(rst.next())
			{
				objDigito.setDigito(rst.getString(1));
				objDigito.setIdCuenta(rst.getInt(2));
				objDigito.setIdParticipante(Integer.parseInt(idParticipante));
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "ObjDigitoVerificador traerDigitoVerificador(" +idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}
		return objDigito;
	}

	public boolean insertaDigitoVerificador(ObjDigitoVerificador objDigito) throws SQLException, NamingException
	{
		boolean insertado = false;
		getConexion();
		stmt = conn.createStatement();

		try
		{
			String query = "INSERT INTO digitosVerificadores (idCuenta, idParticipante, digito, estadoDeRegistro) VALUES("+ objDigito.getidCuenta() +", "+ objDigito.getIdParticipante()+", " + objDigito.getDigito() + ",1)";
			stmt.executeUpdate(query);
			insertado = true;
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "boolean insertaDigitoVerificador("+objDigito+")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return insertado;
	}

	public boolean actualizaDigitoVerificador(ObjDigitoVerificador objDigito) throws SQLException, NamingException
	{
		boolean actualizado = false;
		getConexion();
		stmt = conn.createStatement();

		try
		{
			String query = "UPDATE digitosVerificadores SET digito='"+ objDigito.getDigito() +"', idParticipante='"+objDigito.getIdParticipante()+"' WHERE idCuenta='"+ objDigito.getidCuenta() +"'";
			stmt.executeUpdate(query);
			actualizado = true;
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "boolean insertaDigitoVerificador("+objDigito+")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return actualizado;
	}

	public boolean eliminaDigitoVerificador(ObjDigitoVerificador objDigito) throws SQLException, NamingException
	{
		boolean actualizado = false;
		getConexion();
		stmt = conn.createStatement();

		try
		{
			String query = "UPDATE digitosVerificadores SET estadoDeRegistro = 2 WHERE idCuenta='"+ objDigito.getidCuenta() +"' AND idParticipante='"+objDigito.getIdParticipante()+"' AND digito='"+ objDigito.getDigito() +"'";
			stmt.executeUpdate(query);
			actualizado = true;
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "boolean insertaDigitoVerificador("+objDigito+")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return actualizado;
	}

	public void eliminaDigitoVerificador(int idCuenta) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();

		try
		{
			String query = "UPDATE digitosVerificadores SET estadoDeRegistro = 2 WHERE idCuenta= "+ idCuenta;
			stmt.executeUpdate(query);
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "void eliminaDigitoVerificador(" + idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}
	}

}
