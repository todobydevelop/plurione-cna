package sis.mbd;

import sis.obj.*;
import java.sql.*;
import javax.naming.*;
import java.util.*;

public class MbdParametrosCuentas extends Mbd
{
	public MbdParametrosCuentas()
	{
		super();
	}

	public Vector traerParametrosDeCuenta(int idParticipante, String plan, String descripcionParametrosCuentas) throws SQLException, NamingException
	{
		Vector listaParametrosCuenta = new Vector();
		getConexion();
		stmt = conn.createStatement();

		try
		{
			int idCuenta = new MbdCuentas().obtieneIdCuenta(idParticipante, plan);

			rst = stmt.executeQuery("SELECT idTipoParametroCuenta  FROM tipoparametroscuentas WHERE descripcion='" + descripcionParametrosCuentas + "' AND estadoDeRegistro = 1");

			rst.next();
			int idTipo = rst.getInt(1);

			String query = "SELECT * " +
						   "FROM parametroscuentas WHERE parametroscuentas.estadoDeRegistro = 1 AND parametroscuentas.idCuenta = " +
						   idCuenta + " " +
						   "AND parametroscuentas.idTipoParametroCuenta=" +
						   idTipo;

			rst = stmt.executeQuery(query);
			//SELECT parametroscuentas.idCuenta, parametroscuentas.idTipoParametroCuenta, parametroscuentas.valor FROM parametroscuentas WHERE parametroscuentas.idCuenta='4'	AND parametroscuentas.idTipoParametroCuenta=(SELECT idTipoParametroCuenta FROM tipoparametroscuentas WHERE descripcion='Banco');
			while (rst.next())
			{
				ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
				objParametroCuenta.setIdCuenta(idCuenta);
				objParametroCuenta.setIdTipoParametroCuenta(rst.getInt(2));
				objParametroCuenta.setValor(rst.getString(3));
				listaParametrosCuenta.add(objParametroCuenta);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "ObjParametroCuenta traerParametrosDeCuenta(" +
							idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return listaParametrosCuenta;
	}

	public ArrayList traerParametrosDeCuentaArrayList(int idParticipante, String plan, String descripcionParametrosCuentas) throws SQLException, NamingException
	{
		ArrayList listaParametrosCuenta = new ArrayList();
		getConexion();
		stmt = conn.createStatement();

		try
		{
			int idCuenta = new MbdCuentas().obtieneIdCuenta(idParticipante, plan);

			rst = stmt.executeQuery("SELECT idTipoParametroCuenta  FROM tipoparametroscuentas WHERE descripcion='" + descripcionParametrosCuentas + "' AND estadoDeRegistro = 1");

			rst.next();
			int idTipo = rst.getInt(1);

			String query = "SELECT * " +
						   "FROM parametroscuentas WHERE parametroscuentas.estadoDeRegistro = 1 AND parametroscuentas.idCuenta = " +
						   idCuenta + " " +
						   "AND parametroscuentas.idTipoParametroCuenta=" +
						   idTipo;

			rst = stmt.executeQuery(query);
			//SELECT parametroscuentas.idCuenta, parametroscuentas.idTipoParametroCuenta, parametroscuentas.valor FROM parametroscuentas WHERE parametroscuentas.idCuenta='4'	AND parametroscuentas.idTipoParametroCuenta=(SELECT idTipoParametroCuenta FROM tipoparametroscuentas WHERE descripcion='Banco');
			while (rst.next())
			{
				ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
				objParametroCuenta.setIdCuenta(idCuenta);
				objParametroCuenta.setIdTipoParametroCuenta(rst.getInt(2));
				objParametroCuenta.setValor(rst.getString(3));
				listaParametrosCuenta.add(objParametroCuenta);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "ObjParametroCuenta traerParametrosDeCuenta(" +
							idParticipante + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return listaParametrosCuenta;
	}

	public Vector traerParametrosDeCuenta(int idCuenta, String descripcionParametrosCuentas) throws
		SQLException, NamingException
	{
		Vector listaParametrosCuenta = new Vector();
		getConexion();
		stmt = conn.createStatement();

		try
		{
			rst = stmt.executeQuery("SELECT idTipoParametroCuenta FROM tipoparametroscuentas WHERE descripcion='" +
				descripcionParametrosCuentas + "' AND estadoDeRegistro = 1");

			rst.next();
			int idTipo = rst.getInt(1);

			String query = "SELECT * " +
						   "FROM parametroscuentas WHERE parametroscuentas.estadoDeRegistro = 1 AND parametroscuentas.idCuenta=" +
						   idCuenta + " " +
						   "AND parametroscuentas.idTipoParametroCuenta=" +
						   idTipo;

			rst = stmt.executeQuery(query);
//SELECT parametroscuentas.idCuenta, parametroscuentas.idTipoParametroCuenta, parametroscuentas.valor FROM parametroscuentas WHERE parametroscuentas.idCuenta='4'	AND parametroscuentas.idTipoParametroCuenta=(SELECT idTipoParametroCuenta FROM tipoparametroscuentas WHERE descripcion='Banco');
			while (rst.next())
			{
				ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
				objParametroCuenta.setIdCuenta(idCuenta);
				objParametroCuenta.setIdTipoParametroCuenta(rst.getInt(2));
				objParametroCuenta.setValor(rst.getString(3));
				listaParametrosCuenta.add(objParametroCuenta);
			}
		}
		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "ObjParametroCuenta traerParametrosDeCuenta(" +
							idCuenta + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return listaParametrosCuenta;
	}

	public boolean insertarParametroCuenta(ObjParametroCuenta
										   objParametroCuenta) throws
		SQLException, NamingException
	{
		getConexion();

		stmt = conn.createStatement();

		boolean exito = false;

		try
		{
			String query = "INSERT into parametrosCuentas "+
							  "(idCuenta, idTipoParametroCuenta, valor, estadoDeRegistro) "+
							  "VALUES ('"+ objParametroCuenta.getIdCuenta() +"', "+
							  "'"+ objParametroCuenta.getIdTipoParametroCuenta() +"',"+
							  "'"+ objParametroCuenta.getValor() +"',1)";

			stmt.executeUpdate(query);
			stmt.close();

			exito = true;
		}
		catch (SQLException sqle)
		{
			String metodo = "insertarParametroCuenta(" + objParametroCuenta +")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;

		}finally
		{
			returnConexion(conn, ps, rst, stmt);
		}


		return exito;
	}

    public Vector participantesConBeneficiarios(int idGrupo, int idTipoParametroCuenta, int estatusParticipantes) throws SQLException, NamingException{
		
        Vector resultado = new Vector();
	getConexion();
	stmt = conn.createStatement();

            try{
		rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
                " FROM participantes WHERE idParticipante IN(SELECT DISTINCT(participantes.idParticipante) FROM participantes, cuentas, parametrosCuentas WHERE " +
                " participantes.idGrupo = " + idGrupo + " AND participantes.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND " +
                " cuentas.estatus = " + estatusParticipantes + " AND cuentas.ESTADODEREGISTRO = 1 AND cuentas.IDCUENTA = parametrosCuentas.idCuenta AND " +
                " parametrosCuentas.ESTADODEREGISTRO = 1 AND parametrosCuentas.IDTIPOPARAMETROCUENTA = " + idTipoParametroCuenta + ")");

                while(rst.next()){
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
                    objParticipante.setSalarioBruto(rst.getDouble(10));
                    objParticipante.setSalarioNeto(rst.getDouble(11));
                    resultado.addElement(objParticipante);
                }
            }catch (Exception e){
		e.printStackTrace();
            }finally{
                returnConexion(conn, ps, rst, stmt);
            }
	return resultado;
    }
        
    public Hashtable getParticipantesConBeneficiarios(int idGrupo, int idTipoParametroCuenta, int estatusParticipantes) throws SQLException, NamingException{
		
        Hashtable resultado = new Hashtable();
	getConexion();
	stmt = conn.createStatement();

            try{
		rst = stmt.executeQuery("SELECT participantes.idGrupo, participantes.idParticipante, participantes.claveParticipante, participantes.nombreParticipante, participantes.rfc, participantes.loginParticipante, participantes.passwordParticipante, participantes.fechaDeIngreso, participantes.idStatus, participantes.salarioBruto, participantes.salarioNeto " +
                " FROM participantes WHERE idParticipante IN(SELECT DISTINCT(participantes.idParticipante) FROM participantes, cuentas, parametrosCuentas WHERE " +
                " participantes.idGrupo = " + idGrupo + " AND participantes.estadoDeRegistro = 1 AND participantes.idParticipante = cuentas.idParticipante AND " +
                " cuentas.estatus = " + estatusParticipantes + " AND cuentas.ESTADODEREGISTRO = 1 AND cuentas.IDCUENTA = parametrosCuentas.idCuenta AND " +
                " parametrosCuentas.ESTADODEREGISTRO = 1 AND parametrosCuentas.IDTIPOPARAMETROCUENTA = " + idTipoParametroCuenta + ")");

                while(rst.next()){
                    resultado.put(""+rst.getInt("idParticipante"),""+rst.getInt("idParticipante"));
                }
            }catch (Exception e){
		e.printStackTrace();
            }finally{
                returnConexion(conn, ps, rst, stmt);
            }
	return resultado;
    }
    
}
