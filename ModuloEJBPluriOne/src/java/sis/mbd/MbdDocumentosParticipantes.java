package sis.mbd;

import sis.obj.*;
import java.sql.*;
import javax.naming.*;
import java.util.Vector;

public class MbdDocumentosParticipantes extends Mbd
{

	public MbdDocumentosParticipantes()
	{
		super();
	}

	public ObjDocumentoParticipante traerDocumentoParticipante(int
		idDocumentoParticipante) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		ObjDocumentoParticipante objDocumento = new ObjDocumentoParticipante();

		try
		{
			rst = stmt.executeQuery("SELECT idCuenta, descripcion, entregado FROM documentosParticipantes WHERE idDocumento='" +
									idDocumentoParticipante + "' AND estadoDeRegistro = 1");

			while (rst.next())
			{
				objDocumento.setIdCuenta(rst.getInt(1));
				objDocumento.setDescripcion(rst.getString(2));
				objDocumento.setEntregado(rst.getInt(3));
				objDocumento.setIdDocumento(idDocumentoParticipante);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo =
				"ObjDocumentoParticipante traerDocumentoParticipante(" +
				idDocumentoParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return objDocumento;
	}


	public String actualizaDocumentoParticipante(ObjDocumentoParticipante
												 objDocumento) throws
		SQLException, NamingException
	{
		String mensaje = "";
		getConexion();
		stmt = conn.createStatement();

		try
		{
			String actualizacion = "UPDATE DocumentosParticipantes SET " +
								   "descripcion='" +
								   objDocumento.getDescripcion() + "', " +
								   "entregado='" +
								   ((objDocumento.getEntregado() == true) ? 1 :
									0) + "' " +
								   "WHERE idDocumento=" +
								   objDocumento.getIdDocumento();

			stmt.executeUpdate(actualizacion);
		}
		catch (SQLException e)
		{
			mensaje = "Ha odurrido un error al actualizar al beneficiario " +
					  objDocumento.getDescripcion() + " <BR>";
			e.printStackTrace();
			String metodo = "String actualizaDocumentoParticipante(" +
							objDocumento + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return mensaje;
	}

	public String actualizaDocumentosParticipante(Vector listaDocumentos) throws
		SQLException, NamingException
	{
		String mensaje = "";

		try
		{
			for (int i = 0; i < listaDocumentos.size(); i++)
			{
				ObjDocumentoParticipante objDocumento = (
					ObjDocumentoParticipante) listaDocumentos.get(i);
				mensaje += actualizaDocumentoParticipante(objDocumento);
			}
		}
		catch (SQLException e)
		{
			mensaje =
				"Ha odurrido un error al actualizar uno de los documentos <BR>";
			e.printStackTrace();
			String metodo = "String actualizaDocumentosParticipante(" +
							listaDocumentos + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}finally
		{
			returnConexion(conn, ps, rst, stmt);
		}


		return mensaje;
	}

	public int insertaDocumentoParticipante(ObjDocumentoParticipante
											objDocumento) throws
		SQLException, NamingException
	{
		getConexion();

		stmt = conn.createStatement();

		int idDocumento = 1;

		try
		{
			rst = stmt.executeQuery(
				"SELECT max(idDocumento) FROM documentosParticipantes");

			if (rst.next())
			{
				idDocumento = rst.getInt(1) + 1;
			}



			stmt.executeUpdate("insert into documentosParticipantes " +
							   "(idDocumento, idCuenta, descripcion, entregado, idParticipante, estadoDeRegistro) " +
							   "values (" + idDocumento + "," +
							   "'" + objDocumento.getIdCuenta() + "'," +
							   "'" + objDocumento.getDescripcion() + "'," +
							   "'" +
							   (objDocumento.getEntregado() == true ? 1 : 0) +
							   "'," + objDocumento.getIdParticipante()+",1)");

		}
		catch (SQLException sqle)
		{
			String metodo = "int insertaDocumentoParticipante (" + objDocumento +
							")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		}finally
		{
			returnConexion(conn, ps, rst, stmt);
		}


		return idDocumento;
	}

	public boolean eliminarDocumentoParticipante(int idDocumento) throws
		SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		boolean exito = false;

		try
		{
			String query =
				"UPDATE documentosParticipantes SET estadoDeRegistro = 2 WHERE idDocumento='" +
				idDocumento + "'";
			stmt.executeUpdate(query);

			int idTipoDocumento = new MbdTipoParametroCuenta().
									 obtenerIdTipoParametroCuenta(
										 "Documento");

			query = "UPDATE parametrosCuentas SET estadoDeRegistro = 2 WHERE valor='" +
					idDocumento + "' AND idTipoParametroCuenta='" +
					idTipoDocumento + "'";
			stmt.executeUpdate(query);

			exito = true;
		}
		catch (SQLException sqle)
		{
			String metodo = "eliminarDocumentoParticipante(" + idDocumento +
							")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		}finally
		{
			returnConexion(conn, ps, rst, stmt);
		}


		return exito;
	}
}
