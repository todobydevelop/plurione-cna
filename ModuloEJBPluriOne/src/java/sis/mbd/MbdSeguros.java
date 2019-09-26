package sis.mbd;

import java.sql.*;
import javax.naming.*;
import sis.obj.*;
import java.util.*;
import sis.dat.DatAportacionFA;

public class MbdSeguros extends Mbd
{
	public MbdSeguros()
	{
		super();
	}

	public ObjSeguro traerSeguro(String numeroPoliza, String mecanica) throws SQLException,
		NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		ObjSeguro objSeguro = new ObjSeguro();

		try
		{
			String query =
				"SELECT mecanica, formaDePago, monto, numerodepoliza, aseguradora, idCuenta, idParticipante,inicioVigencia,finVigencia " +
				"FROM seguros WHERE numeroDePoliza= '" + numeroPoliza + "' AND mecanica = '" + mecanica + "' AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(query);

			while (rst.next())
			{
				objSeguro.setMecanica(rst.getString(1));
				objSeguro.setFormaPago(rst.getString(2));
				objSeguro.setMonto(rst.getDouble(3));
				objSeguro.setNumeroPoliza(rst.getString(4));
				objSeguro.setAseguradora(rst.getString(5));
				objSeguro.setIdCuenta(rst.getInt(6));
				objSeguro.setIdParticipante(rst.getInt(7));
				objSeguro.setInicioVigencia(rst.getLong(8));
				objSeguro.setFinVigemcia(rst.getLong(9));
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "ObjSeguro traerSeguro(" + numeroPoliza + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return objSeguro;
	}

	public Vector traerSegurosPorFormaDePago(int formaDePago) throws SQLException, NamingException	{
			getConexion();
			stmt = conn.createStatement();
			Vector listaSeguros = new Vector();
			try	{
				String query =
					"SELECT mecanica, formaDePago, monto, numerodepoliza, aseguradora, idcuenta, idParticipante,inicioVigencia,finVigencia " +
					"FROM seguros WHERE formaDePago=" + formaDePago + " AND estadoDeRegistro = 1";
				rst = stmt.executeQuery(query);
				while (rst.next())	{
					ObjSeguro objSeguro = new ObjSeguro();
					objSeguro.setMecanica(rst.getString(1));
					objSeguro.setFormaPago(rst.getString(2));
					objSeguro.setMonto(rst.getDouble(3));
					objSeguro.setNumeroPoliza(rst.getString(4));
					objSeguro.setAseguradora(rst.getString(5));
					objSeguro.setIdCuenta(rst.getInt(6));
					objSeguro.setIdParticipante(rst.getInt(7));
					objSeguro.setInicioVigencia(rst.getLong(8));
					objSeguro.setFinVigemcia(rst.getLong(9));
					listaSeguros.add(objSeguro);
				}
			}
			catch (Exception e)	{
				e.printStackTrace();
				String metodo = " Vector traerSegurosPorFormaDePago("+formaDePago+")";
				throw new SQLException("\n Error BD: " + metodo);
			}
			finally	{
				returnConexion(conn, ps, rst, stmt);
			}
			return listaSeguros;
	}

	public Vector traerSeguros(int idCuenta) throws SQLException,
			NamingException
		{
			getConexion();
			stmt = conn.createStatement();
			Vector listaSeguros = new Vector();


			try
			{
				String query =
					"SELECT mecanica, formaDePago, monto, numerodepoliza, aseguradora, idcuenta, idParticipante, inicioVigencia, finVigencia " +
					"FROM seguros WHERE idCuenta=" + idCuenta + " AND estadoDeRegistro = 1";
				rst = stmt.executeQuery(query);

				while (rst.next())
				{
					ObjSeguro objSeguro = new ObjSeguro();
					objSeguro.setMecanica(rst.getString(1));
					objSeguro.setFormaPago(rst.getString(2));
					objSeguro.setMonto(rst.getDouble(3));
					objSeguro.setNumeroPoliza(rst.getString(4));
					objSeguro.setAseguradora(rst.getString(5));
					objSeguro.setIdCuenta(rst.getInt(6));
					objSeguro.setIdParticipante(rst.getInt(7));
					objSeguro.setInicioVigencia(rst.getLong(8));
					objSeguro.setFinVigemcia(rst.getLong(9));
					listaSeguros.add(objSeguro);
				}
			}
			catch (Exception e)
			{
				e.printStackTrace();
				String metodo = " Vector traerSeguros("+idCuenta+")";
				throw new SQLException("\n Error BD: " + metodo);
			}
			finally
			{
				returnConexion(conn, ps, rst, stmt);
			}

			return listaSeguros;
	}

    public boolean verificaExistenciaSeguroXFormaDePago(int idCuenta,String formaDePago) throws SQLException,
			NamingException
		{
			getConexion();
			stmt = conn.createStatement();
			boolean existe = false;

			try
			{
				String query =
					"SELECT formaDePago " +
					"FROM seguros WHERE idCuenta=" + idCuenta + " AND estadoDeRegistro = 1";
				rst = stmt.executeQuery(query);

				while (rst.next()){
					if(rst.getString("formaDePago").equals(formaDePago)){
                        existe = true;
                        break;
                    }
                }
                return existe;
			}
			catch (Exception e)
			{
				e.printStackTrace();
				String metodo = " boolean verificaExistenciaSeguroXFormaDePago("+idCuenta+","+formaDePago+")";
				throw new SQLException("\n Error BD: " + metodo);
			}
			finally
			{
				returnConexion(conn, ps, rst, stmt);
			}
	}

	public String actualizaSeguroParticipante(ObjSeguro objSeguro) throws
		SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		String mensaje = "";
		boolean existe = false;

		try
		{

			rst = stmt.executeQuery("SELECT numeroDePoliza FROM seguros WHERE idCuenta = '" + objSeguro.getIdCuenta() + "'");
			while(rst.next()){
				if((objSeguro.getNumeroPoliza()).equals(rst.getString(1))){
					existe = true;
					break;
				}
			}

			//if(!existe){
			String query = "UPDATE Seguros SET mecanica='" +
						   objSeguro.getMecanica() + "', " +
						   "formaDePago='" + objSeguro.getFormaPago() + "', " +
						   "monto='" + objSeguro.getMonto() + "', " +
						   "numeroDePoliza='" + objSeguro.getNumeroPoliza() + "', " +
						   "aseguradora='" + objSeguro.getAseguradora() + "', " +
						   "inicioVigencia='" + objSeguro.getInicioVigencia() + "'," +
						   "finVigencia='" + objSeguro.getFinVigemcia() + "' " +
						   "WHERE numeroDePoliza='" + objSeguro.getNumeroPolizaAnt() +
						   "' AND idCuenta='" + objSeguro.getIdCuenta() + "'";
			stmt.executeUpdate(query);
		//}else{
				//mensaje = "Ya existe el siguiente numero de Poliza: " + objSeguro.getNumeroPoliza();
			//}
		}
		catch (SQLException e)
		{
			mensaje = "Ha ocurrido un error al actualizar el seguro " +
					  objSeguro.getNumeroPoliza() + " <BR>";
			e.printStackTrace();
			String metodo = "String actualizaSeguroParticipante(" + objSeguro +
							")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return mensaje;
	}
        
	public String insertaSeguro(ObjSeguro objSeguro) throws SQLException,
		NamingException
	{
		getConexion();
		stmt = conn.createStatement();

		String mensaje = "";
		boolean existe = false;

		try
		{

			rst = stmt.executeQuery("SELECT numeroDePoliza, aseguradora FROM seguros WHERE idCuenta = '" + objSeguro.getIdCuenta() + "' AND estadoDeRegistro = 1");
			while(rst.next()){
				if((objSeguro.getNumeroPoliza()).equals(rst.getString(1)) && (objSeguro.getAseguradora()).equals(rst.getString(2))){
					existe = true;
					break;
				}
			}

			if(!existe){
				String query = "INSERT INTO seguros (mecanica, formaDePago, monto, numeroDePoliza, aseguradora, idCuenta, idParticipante, inicioVigencia, finVigencia,estadoDeRegistro) " +
							   "VALUES('" + objSeguro.getMecanica() + "','" +
							   objSeguro.getFormaPago() + "','" +
							   objSeguro.getMonto() + "','" +
							   objSeguro.getNumeroPoliza() + "','" +
							   objSeguro.getAseguradora() + "','" +
							   objSeguro.getIdCuenta() + "','" +
							   objSeguro.getIdParticipante() + "'," +
							   objSeguro.getInicioVigencia() + "," +
							   objSeguro.getFinVigemcia() + ",1)";
				stmt.executeUpdate(query);
			}else{
				mensaje = "Ya existe el siguiente numero de Poliza: " + objSeguro.getNumeroPoliza();
			}
			stmt.close();
		}
		catch (SQLException e)
		{
			mensaje = "Ha ocurrido un error al insertar el seguro " +
					  objSeguro.getNumeroPoliza() + " <BR>";
			e.printStackTrace();
			String metodo = "String insertaSeguro(" + objSeguro + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return mensaje;
	}

	public boolean eliminarSeguro(String numeroPoliza, String idParticipante, String aseguradora) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		boolean eliminado = false;

		try
		{
			String query = "UPDATE seguros SET estadoDeRegistro = 2 WHERE numeroDePoliza='"+ numeroPoliza +"' AND idParticipante = '" + idParticipante + "' AND aseguradora = '" + aseguradora + "' AND estadoDeRegistro = 1";
			stmt.executeUpdate(query);
		}
		catch (SQLException e)
		{
			String metodo = "String eliminarSeguro(" +numeroPoliza+")";
			e.printStackTrace();
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return eliminado;
	}

	public Vector verificarSeguros(int idGrupo, String plan, Vector elementoAportacion) throws SQLException, NamingException {
	getConexion();
	stmt = conn.createStatement();
	ps = conn.prepareStatement("SELECT numeroDePoliza FROM seguros WHERE" +
							   " mecanica = ?" +
							   " AND formaDePago = ?" +
							   " AND monto = ?" +
							   " AND aseguradora = ?" +
							  " AND idCuenta = ? AND estadoDeRegistro = 1");

	Vector actualizar = new Vector();
	Vector nuevos = new Vector();
	Vector resultado = new Vector();

	try{
			for (int i = 0; i < elementoAportacion.size(); i++) {
				DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.elementAt(i);
				Vector vecSeguroBeneficiario = datAportacionFA.getVecSeguroBeneficiario();

				int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave(datAportacionFA.getClave(), idGrupo, plan);


				if(idCuenta != 0){

				for (int j = 0; j < vecSeguroBeneficiario.size(); j++) {
					ObjSeguroBeneficiario objSeguroBeneficiario = (
						ObjSeguroBeneficiario) vecSeguroBeneficiario.elementAt(
						j);
					if((objSeguroBeneficiario.getTipoDeRegistro()==2) & (objSeguroBeneficiario.getTipo()==1)){

						ObjSeguro objSeguro = new ObjSeguro();
						objSeguro.setAseguradora(objSeguroBeneficiario.getAseguradora());
						objSeguro.setFormaPago("");
						objSeguro.setIdCuenta(idCuenta);
						objSeguro.setMecanica(""+objSeguroBeneficiario.getTipo());
						objSeguro.setMonto(objSeguroBeneficiario.getMonto());
						objSeguro.setNumeroPoliza(objSeguroBeneficiario.getPoliza());
						objSeguro.setIdParticipante(((ObjParticipante)new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(idCuenta)).getIdParticipante());


						ps.setString(1, ""+objSeguroBeneficiario.getTipo());
						ps.setString(2, "");
						ps.setDouble(3, objSeguroBeneficiario.getMonto());
						ps.setString(4, objSeguroBeneficiario.getAseguradora());
						ps.setInt(5,idCuenta);
						rst = ps.executeQuery();
						if (rst.next()) {
							actualizar.addElement(objSeguro);
						}
					}
				}
				}else{
					for (int j = 0; j < vecSeguroBeneficiario.size(); j++) {
						ObjSeguroBeneficiario objSeguroBeneficiario = (ObjSeguroBeneficiario) vecSeguroBeneficiario.elementAt(j);
						if((objSeguroBeneficiario.getTipoDeRegistro()==2) & (objSeguroBeneficiario.getTipo()==1)){

							ObjSeguro objSeguro = new ObjSeguro();
							objSeguro.setAseguradora(objSeguroBeneficiario.getAseguradora());
							objSeguro.setFormaPago("");
							objSeguro.setIdCuenta(0);
							objSeguro.setMecanica(""+objSeguroBeneficiario.getTipo());
							objSeguro.setMonto(objSeguroBeneficiario.getMonto());
							objSeguro.setNumeroPoliza(objSeguroBeneficiario.getPoliza());
							objSeguro.setIdParticipante(0);

							nuevos.addElement(objSeguro);
						}
					}
				}
			}

			resultado.addElement(nuevos);
			resultado.addElement(actualizar);
	}catch(Exception e){
		e.printStackTrace();
		System.out.println("Error Consulta : "+ consultaSQL );
	}finally{
		returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
}

}
