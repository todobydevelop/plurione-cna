package sis.mbd;

import sis.obj.*;
import java.sql.*;
import java.util.*;
import javax.naming.*;
import sis.dat.DatAportacionFA;
import java.rmi.RemoteException;

public class MbdBeneficiarios extends Mbd
{
	public MbdBeneficiarios()
	{

	}

	public ObjBeneficiario traerBeneficiario(int idBeneficiario) throws
		SQLException, NamingException
	{
		getConexion();
		ObjBeneficiario objBeneficiario = new ObjBeneficiario();
		stmt = conn.createStatement();

		try
		{
			rst = stmt.executeQuery("SELECT idCuenta, idParticipante, descripcion, fechanacimiento, fechaalta, porcentaje, nombre,objetivo,edad FROM beneficiarios WHERE idBeneficiario='" +
									idBeneficiario + "' AND estadoDeRegistro = 1");

			while (rst.next())
			{
				objBeneficiario.setIdBeneficiario(idBeneficiario);
				objBeneficiario.setIdCuenta(rst.getInt(1));
				objBeneficiario.setIdParticipante(rst.getInt(2));
				objBeneficiario.setDescripcion(rst.getString(3));
				objBeneficiario.setFechaNacimiento(rst.getLong(4));
				objBeneficiario.setFechaAlta(rst.getLong(5));
				objBeneficiario.setPorcentaje(rst.getDouble(6));
				objBeneficiario.setNombre(rst.getString(7));
				objBeneficiario.setObjetivo(rst.getString(8));
				objBeneficiario.setEdad(rst.getInt(9));
			}
		}

		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "ObjBeneficiario traerBeneficiario(" +
							idBeneficiario + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}
		return objBeneficiario;
	}
        
	public double[] getMontosUniversitarios(int idCuenta, long fecha) throws SQLException, NamingException
	{
		getConexion();
                //1.- Aportación Universitaria 2.- Intereses Universitarios 3.- Retiros Universitarios
		double[] valores = new double[3];
		stmt = conn.createStatement();

		try
		{
                        //APORTACIÓN
			rst = stmt.executeQuery("SELECT SUM(m.monto) FROM movimientos m WHERE m.idcuenta=" + idCuenta + " AND m.tipo=1003 AND m.fecha<=" + fecha + " AND m.estadoderegistro=1");
                        if (rst.next())
			{
				valores[0] = rst.getDouble(1);
			}
                        //INTERESES
			rst = stmt.executeQuery("SELECT SUM(m.monto) FROM movimientos m WHERE m.idcuenta=" + idCuenta + " AND m.tipo=1006 AND m.fecha<=" + fecha + " AND m.estadoderegistro=1");
                        if (rst.next())
			{
				valores[1] = rst.getDouble(1);
			}
                        //RETIROS
                        rst = stmt.executeQuery("SELECT SUM(m.monto) FROM movimientos m WHERE m.idcuenta=" + idCuenta + " AND m.tipo=1023 AND m.fecha<=" + fecha + " AND m.estadoderegistro=1");
                        if (rst.next())
			{
				valores[2] = rst.getDouble(1);
			}
		}

		catch (Exception e)
		{
			e.printStackTrace();
			String metodo = "double[] getMontosUniversitarios";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}
		return valores;
	}
        
	public String actualizaBeneficiario(ObjBeneficiario objBeneficiario) throws
		SQLException, NamingException
	{
		String mensaje = "";
		getConexion();
		stmt = conn.createStatement();

		try
		{
			String actualizacion = "UPDATE Beneficiarios SET " +
								   "nombre='" + objBeneficiario.getNombre() +
								   "', " +
								   "descripcion='" +
								   objBeneficiario.getDescripcion() + "', " +
								   "fechanacimiento=" +
								   objBeneficiario.getFechaNacimiento() + ", " +
								   "fechaalta=" +
								   objBeneficiario.getFechaAlta() + ", " +
								   "porcentaje='" +
								   objBeneficiario.getPorcentaje() + "', " +
                                                                    "objetivo='" +
								   objBeneficiario.getObjetivo() + "' " +
								   "WHERE idBeneficiario=" +
								   objBeneficiario.getIdBeneficiario();

			stmt.executeUpdate(actualizacion);
		}
		catch (SQLException e)
		{
			mensaje = "Ha odurrido un error al actualizar al beneficiario " +
					  objBeneficiario.getNombre() + " <BR>";
			e.printStackTrace();
			String metodo = "String actualizaBeneficiario(" + objBeneficiario +
							")";
			throw new SQLException("\n Error BD: " + metodo);
		}
		finally
		{
			returnConexion(conn, ps, rst, stmt);
		}

		return mensaje;
	}

	public boolean actualizaBeneficiarioAportaciones(int idCuenta,int idParticipante,ObjAportacionesBeneficiario oab, String nombreAnterior) throws SQLException, NamingException
	{
		boolean prueba = false;
		getConexion();
		PreparedStatement ps2 = null;

		Vector identificadores = new Vector();

		int idBeneficiarioPatrimonial = 0;
		int idBeneficiarioOrdinaria = 0;
		int idBeneficiarioUniversitaria = 0;
		int idBeneficiarioExtraordinaria = 0;

		int idBeneficiario = 0;
		int tipoAportacion = 0;

		boolean patrimonial = false;
		boolean ordinaria = false;
		boolean universitaria = false;
		boolean extraordinaria = false;

		String nombreBeneficiario = "";

		try
			{
				stmt = conn.createStatement();
				ps = conn.prepareStatement("UPDATE beneficiarios SET " +
										   "nombre = ?," +
										   "descripcion = ?," +
										   "porcentaje = ? " +
										   "WHERE idBeneficiario = ?");

				ps2 = conn.prepareStatement("UPDATE beneficiarios SET " +
										   "nombre = ? " +
										   "WHERE idBeneficiario = ? AND nombre = ?");

				ps.setString(1,oab.nombre);
				ps.setString(2,oab.descripcion);

				ps2.setString(1,oab.nombre);
				ps2.setString(3,nombreAnterior);

				rst = stmt.executeQuery("SELECT valor FROM parametrosCuentas WHERE idCuenta = " + idCuenta + " AND idTipoParametroCuenta = 4 AND estadoDeRegistro = 1");
				while(rst.next()){
					identificadores.addElement(rst.getString(1));
				}

				//Se actualiza el nombre del beneficiario
				for(int i=0; i<identificadores.size(); i++){
					ps2.setString(2,(String)identificadores.elementAt(i));
					ps2.execute();
				}

				//Se actualiza la informacion del beneficiario
				for(int i=0; i<identificadores.size(); i++){
					rst = stmt.executeQuery("SELECT edad, descripcion,porcentaje FROM beneficiarios WHERE idBeneficiario = '" + (String)identificadores.elementAt(i) + "' AND nombre = '" + oab.nombre + "' AND estadoDeRegistro = 1");
					tipoAportacion = 0;
					if(rst.next()){
						tipoAportacion = rst.getInt(1);
						nombreBeneficiario = rst.getString(2);
						idBeneficiario = Integer.parseInt((String)identificadores.elementAt(i));

						if(tipoAportacion==1){
							patrimonial = true;
							idBeneficiarioPatrimonial = idBeneficiario;
						}else if(tipoAportacion==2){
							ordinaria = true;
							idBeneficiarioOrdinaria = idBeneficiario;
						}else if(tipoAportacion==3){
							universitaria = true;
							idBeneficiarioUniversitaria = idBeneficiario;
						}else if(tipoAportacion==4){
							extraordinaria = true;
							idBeneficiarioExtraordinaria = idBeneficiario;
						}

					}
				}

				if(patrimonial | !(nombreBeneficiario.equals(oab.nombre))){
					if(patrimonial){
						ps.setDouble(3, oab.patrimonial);
						ps.setInt(4, idBeneficiarioPatrimonial);
						ps.execute();
					}else{
						insertaBeneficiarioYParametroCuenta(oab.patrimonial, idCuenta, idParticipante,oab.descripcion, oab.nombre, "Beneficiario Aportacion", 1);
					}
				}
				if(ordinaria | !(nombreBeneficiario.equals(oab.nombre))){
					if(ordinaria){
						ps.setDouble(3, oab.ordinaria);
						ps.setInt(4, idBeneficiarioOrdinaria);
						ps.execute();
					}else{
						insertaBeneficiarioYParametroCuenta(oab.ordinaria, idCuenta, idParticipante,oab.descripcion, oab.nombre, "Beneficiario Aportacion", 2);
					}
				}
				if(universitaria | !(nombreBeneficiario.equals(oab.nombre))){
					if(universitaria){
						ps.setDouble(3, oab.universitaria);
						ps.setInt(4, idBeneficiarioUniversitaria);
						ps.execute();
					}else{
						insertaBeneficiarioYParametroCuenta(oab.universitaria, idCuenta, idParticipante,oab.descripcion, oab.nombre, "Beneficiario Aportacion", 3);
					}
				}

				if(extraordinaria | !(nombreBeneficiario.equals(oab.nombre))){
					if(extraordinaria){
						ps.setDouble(3, oab.extraordinaria);
						ps.setInt(4, idBeneficiarioExtraordinaria);
						ps.execute();
					}else{
						insertaBeneficiarioYParametroCuenta(oab.extraordinaria, idCuenta, idParticipante,oab.descripcion, oab.nombre, "Beneficiario Aportacion", 4);
					}
				}
			}
			catch (Exception e)
			{
				e.printStackTrace();
				//	mensaje = "Ha odurrido un error al actualizar al beneficiario " + objBeneficiario.getNombre() + " <BR>";
				//		e.printStackTrace();
				//	String metodo = "String actualizaBeneficiario(" + objBeneficiario + ")";
				//	throw new SQLException("\n Error BD: " + metodo);
			}
			finally
			{
				returnConexion(conn, ps, rst, stmt);
				returnConexion(conn, ps2, rst, stmt);
			}
			return prueba;
		}

		public void insertaBeneficiarioYParametroCuenta(double monto, int idCuenta, int idParticipante, String descripcion, String nombre, String objetivo, int edad) throws NamingException, SQLException, RemoteException {

			ObjBeneficiario objBeneficiario = new ObjBeneficiario();
			objBeneficiario.setIdCuenta(idCuenta);
			objBeneficiario.setIdParticipante(idParticipante);
			objBeneficiario.setDescripcion(descripcion);
			objBeneficiario.setPorcentaje(monto);
			objBeneficiario.setNombre(nombre);
			objBeneficiario.setObjetivo(objetivo);
			objBeneficiario.setEdad(edad);
			int idBeneficiario = insertaBeneficiario(objBeneficiario);

			ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
			objParametroCuenta.setIdCuenta(idCuenta);
			objParametroCuenta.setIdTipoParametroCuenta(4);
			objParametroCuenta.setValor(""+idBeneficiario);
			boolean parametro = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().insertarParametroCuenta(objParametroCuenta);
		}

	public String actualizaBeneficiarios(Vector listaBeneficiarios) throws
		SQLException, NamingException
	{
		String mensaje = "";

		try
		{
			for (int i = 0; i < listaBeneficiarios.size(); i++)
			{
				ObjBeneficiario objBeneficiario = (ObjBeneficiario)
												  listaBeneficiarios.get(i);
				mensaje += actualizaBeneficiario(objBeneficiario);
			}
		}
		catch (SQLException e)
		{
			mensaje =
				"Ha odurrido un error al actualizar a un beneficiario <BR>";
			e.printStackTrace();
			String metodo = "String actualizaBeneficiarios(" +
							listaBeneficiarios + ")";
			throw new SQLException("\n Error BD: " + metodo);
		}finally{
		returnConexion(conn,ps,rst,stmt);
	}


		return mensaje;
	}

        
        public boolean existePersonaDesignada(int idGrupo, String claveParticipante, String parentesco, long fechaNacimiento, String nombre) throws SQLException, NamingException, RemoteException
        {
            boolean resultado = false;
            getConexion();
            stmt = conn.createStatement();
            try
            {
                ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(claveParticipante, idGrupo);
                rst = stmt.executeQuery("SELECT idbeneficiario FROM beneficiarios"
                        + " WHERE idcuenta=" + participante.getIdCuenta() 
                        + " AND idparticipante=" + participante.getIdParticipante()
                        + " AND descripcion='" + parentesco + "'"
                        + " AND fechanacimiento=" + fechaNacimiento
                        + " AND estadoderegistro=1" 
                        + " AND nombre='" + nombre + "' ");
                if (rst.next())
                {
                    resultado = true;
                }
            }
            catch (SQLException sqle)
            {
                String metodo = "boolean existePersonaDesignada";
                System.out.println("Error en SQL: Método '" + metodo);
                sqle.printStackTrace();
                throw sqle;
            }
            finally
            {
                returnConexion(conn, null, rst, stmt);
            }
            return resultado;
        }
        
        public boolean existeBeneficiarioSeguro(int idGrupo, String claveParticipante, String parentesco, String nombre) throws SQLException, NamingException, RemoteException
        {
            boolean resultado = false;
            getConexion();
            stmt = conn.createStatement();
            try
            {
                int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Seguro");
                ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(claveParticipante, idGrupo);
                rst = stmt.executeQuery("SELECT idbeneficiario FROM beneficiarios, parametroscuentas "
                        + " WHERE beneficiarios.idbeneficiario = parametroscuentas.valor " 
                        + " AND parametroscuentas.idcuenta=" + participante.getIdCuenta() 
                        + " AND parametroscuentas.idtipoparametrocuenta=" + idTipoBeneficiario 
                        + " AND beneficiarios.idcuenta=" + participante.getIdCuenta() 
                        + " AND beneficiarios.idparticipante=" + participante.getIdParticipante()
                        + " AND beneficiarios.descripcion='" + parentesco + "'"
                        + " AND beneficiarios.estadoderegistro=1" 
                        + " AND beneficiarios.nombre='" + nombre + "' ");
                if (rst.next())
                {
                    resultado = true;
                }
            }
            catch (SQLException sqle)
            {
                String metodo = "boolean existeBeneficiarioSeguro";
                System.out.println("Error en SQL: Método '" + metodo);
                sqle.printStackTrace();
                throw sqle;
            }
            finally
            {
                returnConexion(conn, null, rst, stmt);
            }
            return resultado;
        }
        
        public boolean existeBeneficiarioPorTipoDeAportacion(int idGrupo, String claveParticipante, String parentesco, String nombre) throws SQLException, NamingException, RemoteException
        {
            boolean resultado = false;
            getConexion();
            stmt = conn.createStatement();
            try
            {
                int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Aportacion");
                ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(claveParticipante, idGrupo);
                rst = stmt.executeQuery("SELECT idbeneficiario FROM beneficiarios, parametroscuentas "
                        + " WHERE beneficiarios.idbeneficiario = parametroscuentas.valor " 
                        + " AND parametroscuentas.idcuenta=" + participante.getIdCuenta() 
                        + " AND parametroscuentas.idtipoparametrocuenta=" + idTipoBeneficiario 
                        + " AND beneficiarios.idcuenta=" + participante.getIdCuenta() 
                        + " AND beneficiarios.idparticipante=" + participante.getIdParticipante()
                        + " AND beneficiarios.descripcion='" + parentesco + "'"
                        + " AND beneficiarios.estadoderegistro=1" 
                        + " AND beneficiarios.nombre='" + nombre + "' ");
                if (rst.next())
                {
                    resultado = true;
                }
            }
            catch (SQLException sqle)
            {
                String metodo = "boolean existeBeneficiarioPorTipoDeAportacion";
                System.out.println("Error en SQL: Método '" + metodo);
                sqle.printStackTrace();
                throw sqle;
            }
            finally
            {
                returnConexion(conn, null, rst, stmt);
            }
            return resultado;
        }
        
        public boolean existeSeguro(int idGrupo, String claveParticipante, String numPoliza, String aseguradora) throws SQLException, NamingException, RemoteException
        {
            boolean resultado = false;
            getConexion();
            stmt = conn.createStatement();
            try
            {
                ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteYCuentaPorClave(claveParticipante, idGrupo);
                rst = stmt.executeQuery("SELECT estadoderegistro FROM seguros"
                        + " WHERE idcuenta=" + participante.getIdCuenta() 
                        + " AND idparticipante=" + participante.getIdParticipante()
                        + " AND numerodepoliza='" + numPoliza + "'"
                        + " AND estadoderegistro=1" 
                        + " AND aseguradora='" + aseguradora + "' ");
                if (rst.next())
                {
                    resultado = true;
                }
            }
            catch (SQLException sqle)
            {
                String metodo = "boolean existeSeguro";
                System.out.println("Error en SQL: Método '" + metodo);
                sqle.printStackTrace();
                throw sqle;
            }
            finally
            {
                returnConexion(conn, null, rst, stmt);
            }
            return resultado;
        }
        
    public void insertaBeneficiarios(Vector beneficiarios, String opcion) throws SQLException, NamingException, RemoteException
    {
        getConexion();
        stmt = conn.createStatement();
        int idBeneficiario = 0;
        String error = "";
        try
        {
            if (opcion.equals("1-1")) //Personas Designadas
            {
                int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Beneficiario");
                rst = stmt.executeQuery(
                        "SELECT max(idbeneficiario) FROM beneficiarios");
                if (!rst.next())
                {
                    throw new SQLException();
                }
                idBeneficiario = rst.getInt(1) + 1;
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjBeneficiario beneficiario = (ObjBeneficiario) beneficiarios.elementAt(i);
                    stmt.executeUpdate("insert into beneficiarios "
                            + "(idbeneficiario, idcuenta, idParticipante, descripcion, porcentaje, nombre,objetivo,estadoDeRegistro,fechanacimiento,fechaalta) "
                            + "values (" + idBeneficiario + ","
                            + "'" + beneficiario.getIdCuenta() + "',"
                            + "'" + beneficiario.getIdParticipante() + "',"
                            + "'" + beneficiario.getDescripcion() + "',"
                            + "'" + beneficiario.getPorcentaje() + "',"
                            + "'" + beneficiario.getNombre() + "',"
                            + "'" + beneficiario.getObjetivo() + "',"
                            + "1,"
                            + "" + beneficiario.getFechaNacimiento() + ","
                            + "" + beneficiario.getFechaAlta() + ")");
                    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
                    objParametroCuenta.setIdCuenta(beneficiario.getIdCuenta());
                    objParametroCuenta.setIdTipoParametroCuenta(idTipoBeneficiario);
                    objParametroCuenta.setValor(String.valueOf(idBeneficiario));
                    objParametroCuenta.setIdParticipante(beneficiario.getIdParticipante());
                    if (!new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().insertarParametroCuenta(objParametroCuenta))
                    {
                        error = "Ha ocurrido un error al agregar al beneficiario en Parametro Cuenta";
                    }
                    idBeneficiario++;
                }
            }
            else if (opcion.equals("2-1")) //Beneficiarios Seguros
            {
                int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Seguro");
                rst = stmt.executeQuery(
                        "SELECT max(idbeneficiario) FROM beneficiarios");
                if (!rst.next())
                {
                    throw new SQLException();
                }
                idBeneficiario = rst.getInt(1) + 1;
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjBeneficiario beneficiario = (ObjBeneficiario) beneficiarios.elementAt(i);
                    stmt.executeUpdate("insert into beneficiarios "
                            + "(idbeneficiario, idcuenta, idParticipante, descripcion, porcentaje, nombre, estadoDeRegistro) "
                            + "values (" + idBeneficiario + ","
                            + "'" + beneficiario.getIdCuenta() + "',"
                            + "'" + beneficiario.getIdParticipante() + "',"
                            + "'" + beneficiario.getDescripcion() + "',"
                            + "'" + beneficiario.getPorcentaje() + "',"
                            + "'" + beneficiario.getNombre() + "',"
                            + "1)");
                    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
                    objParametroCuenta.setIdCuenta(beneficiario.getIdCuenta());
                    objParametroCuenta.setIdTipoParametroCuenta(idTipoBeneficiario);
                    objParametroCuenta.setValor(String.valueOf(idBeneficiario));
                    objParametroCuenta.setIdParticipante(beneficiario.getIdParticipante());
                    if (!new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().insertarParametroCuenta(objParametroCuenta))
                    {
                        error = "Ha ocurrido un error al agregar al beneficiario en Parametro Cuenta";
                    }
                    idBeneficiario++;
                }
            }
            else if (opcion.equals("3-1")) //Beneficiarios Por Tipo de Aportación
            {
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario) beneficiarios.elementAt(i);
                    actualizaBeneficiarioAportaciones(oab.getIdCuenta(),oab.getIdParticipante(),oab,"");
                }
            }
            else if (opcion.equals("4-1")) //Seguros
            {
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjSeguro objSeguro = (ObjSeguro) beneficiarios.elementAt(i);
                    error = new sis.ejb.AccesoEJB().inicializaEjbSeguros().insertaSeguro(objSeguro);
                }
            }
        }
        catch (SQLException sqle)
        {
            String metodo = "insertaBeneficiarios";
            System.out.println("Error en SQL: Método '" + metodo + "' - " + error);
            sqle.printStackTrace();
            throw sqle;
        }
        finally
        {
            returnConexion(conn, null, rst, stmt);
        }
    }
    public void modificaBeneficiarios(Vector beneficiarios, String opcion) throws SQLException, NamingException, RemoteException
    {
        getConexion();
        stmt = conn.createStatement();
        Vector elementosAnteriores = (Vector)beneficiarios.elementAt(0);
        Vector elementosNuevos = (Vector)beneficiarios.elementAt(1);
        try
        {
            if (opcion.equals("1-2")) //Personas Designadas
            {
                for (int i = 0; i < elementosNuevos.size(); i++)
                {
                    ObjBeneficiario beneficiarioAnterior = (ObjBeneficiario) elementosAnteriores.elementAt(i);
                    ObjBeneficiario beneficiarioNuevo = (ObjBeneficiario) elementosNuevos.elementAt(i);
                    stmt.executeUpdate("UPDATE beneficiarios SET " +
                                        "descripcion='" + beneficiarioNuevo.getDescripcion() + "', " +
                                        "fechanacimiento=" + beneficiarioNuevo.getFechaNacimiento() + ", " +
                                        "fechaalta=" + beneficiarioNuevo.getFechaAlta() + ", " +
                                        "objetivo='" + beneficiarioNuevo.getObjetivo() + "', " + 
                                        "nombre='" + beneficiarioNuevo.getNombre() + "', " + 
                                        "porcentaje=" + beneficiarioNuevo.getPorcentaje() + " " +
                                        "WHERE idcuenta=" + beneficiarioAnterior.getIdCuenta() +
                                        " AND idparticipante=" + beneficiarioAnterior.getIdParticipante() + 
                                        " AND descripcion='" + beneficiarioAnterior.getDescripcion() + "'" + 
                                        " AND fechanacimiento=" + beneficiarioAnterior.getFechaNacimiento() +
                                        " AND nombre='" + beneficiarioAnterior.getNombre() + "'");
                }
            }
            else if (opcion.equals("2-2")) //Beneficiarios Seguros
            {
                int idTipoBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Seguro");
                for (int i = 0; i < elementosNuevos.size(); i++)
                {
                    ObjBeneficiario beneficiarioAnterior = (ObjBeneficiario) elementosAnteriores.elementAt(i);
                    ObjBeneficiario beneficiarioNuevo = (ObjBeneficiario) elementosNuevos.elementAt(i);
                    stmt.executeUpdate("UPDATE beneficiarios SET " +
                                        "descripcion='" + beneficiarioNuevo.getDescripcion() + "', " +
                                        "nombre='" + beneficiarioNuevo.getNombre() + "', " + 
                                        "porcentaje=" + beneficiarioNuevo.getPorcentaje() + " " +
                                        "WHERE idbeneficiario IN (SELECT beneficiarios.idbeneficiario FROM beneficiarios, parametroscuentas WHERE beneficiarios.idbeneficiario = parametroscuentas.valor " +
                                        " AND beneficiarios.idcuenta=" + beneficiarioAnterior.getIdCuenta() +
                                        " AND parametroscuentas.idcuenta=" + beneficiarioAnterior.getIdCuenta() +
                                        " AND parametroscuentas.idtipoparametrocuenta=" + idTipoBeneficiario +
                                        " AND beneficiarios.idparticipante=" + beneficiarioAnterior.getIdParticipante() + 
                                        " AND beneficiarios.descripcion='" + beneficiarioAnterior.getDescripcion() + "'" + 
                                        " AND beneficiarios.nombre='" + beneficiarioAnterior.getNombre() + "')");
                }
            }
            else if (opcion.equals("3-2")) //Beneficiarios Por Tipo de Aportación
            {
                for (int i = 0; i < elementosNuevos.size(); i++)
                {
                    ObjAportacionesBeneficiario beneficiarioAnterior = (ObjAportacionesBeneficiario) elementosAnteriores.elementAt(i);
                    ObjAportacionesBeneficiario beneficiarioNuevo = (ObjAportacionesBeneficiario) elementosNuevos.elementAt(i);
                    actualizaBeneficiarioAportaciones(beneficiarioNuevo.getIdCuenta(),beneficiarioNuevo.getIdParticipante(),beneficiarioNuevo,beneficiarioAnterior.getNombre());
                }
            }
            else if (opcion.equals("4-2")) //Seguros
            {
                for (int i = 0; i < elementosNuevos.size(); i++)
                {
                    ObjSeguro seguroAnterior = (ObjSeguro) elementosAnteriores.elementAt(i);
                    ObjSeguro seguroNuevo = (ObjSeguro) elementosNuevos.elementAt(i);
                    stmt.executeUpdate("UPDATE seguros SET " +
                                        "mecanica='" + seguroNuevo.getMecanica() + "', " +
                                        "formadepago='" + seguroNuevo.getFormaPago() + "', " +
                                        "monto=" + seguroNuevo.getMonto() + ", " +
                                        "iniciovigencia=" + seguroNuevo.getInicioVigencia() + ", " + 
                                        "finvigencia=" + seguroNuevo.getFinVigemcia() + ", " + 
                                        "numerodepoliza='" + seguroNuevo.getNumeroPoliza() + "', " + 
                                        "aseguradora='" + seguroNuevo.getAseguradora() + "' " +
                                        "WHERE idcuenta=" + seguroAnterior.getIdCuenta() +
                                        " AND idparticipante=" + seguroAnterior.getIdParticipante() + 
                                        " AND numerodepoliza='" + seguroAnterior.getNumeroPoliza() + "'" + 
                                        " AND aseguradora='" + seguroAnterior.getAseguradora() + "'");
                }
            }
        }
        catch (SQLException sqle)
        {
            String metodo = "modificaBeneficiarios";
            System.out.println("Error en SQL: Método '" + metodo);
            sqle.printStackTrace();
            throw sqle;
        }
        finally
        {
            returnConexion(conn, null, rst, stmt);
        }
    }
    public void eliminaBeneficiarios(Vector beneficiarios, String opcion) throws SQLException, NamingException, RemoteException
    {
        getConexion();
        stmt = conn.createStatement();
        try
        {
            if (opcion.equals("1-3")) //Personas Designadas
            {
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjBeneficiario beneficiario = (ObjBeneficiario) beneficiarios.elementAt(i);
                    new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().eliminarBeneficiario(beneficiario.getIdBeneficiario(),1);
                }
            }
            else if (opcion.equals("2-3")) //Beneficiarios Seguros
            {
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjBeneficiario beneficiario = (ObjBeneficiario) beneficiarios.elementAt(i);
                    new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().eliminarBeneficiario(beneficiario.getIdBeneficiario(),3);
                }
            }
            else if (opcion.equals("3-3")) //Beneficiarios Por Tipo de Aportación
            {
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjAportacionesBeneficiario beneficiario = (ObjAportacionesBeneficiario) beneficiarios.elementAt(i);
                    eliminarBeneficiario(beneficiario.getNombre(), beneficiario.getIdParticipante(), beneficiario.getIdCuenta(), 4);
                }
            }
            else if (opcion.equals("4-3")) //Seguros
            {
                for (int i = 0; i < beneficiarios.size(); i++)
                {
                    ObjSeguro seguro = (ObjSeguro) beneficiarios.elementAt(i);
                    stmt.executeUpdate("UPDATE seguros SET estadoderegistro=2 " +
                                        "WHERE idcuenta=" + seguro.getIdCuenta() +
                                        " AND idparticipante=" + seguro.getIdParticipante() + 
                                        " AND numerodepoliza='" + seguro.getNumeroPoliza() + "'" + 
                                        " AND aseguradora='" + seguro.getAseguradora() + "'");
                }
            }
        }
        catch (SQLException sqle)
        {
            String metodo = "eliminaBeneficiarios";
            System.out.println("Error en SQL: Método '" + metodo);
            sqle.printStackTrace();
            throw sqle;
        }
        finally
        {
            returnConexion(conn, null, rst, stmt);
        }
    }

	public int insertaBeneficiario(ObjBeneficiario objBeneficiario) throws
		SQLException, NamingException
	{
		getConexion();

		stmt = conn.createStatement();

		int idUsuario = 0;

		try
		{
			rst = stmt.executeQuery(
				"SELECT max(idbeneficiario) FROM beneficiarios");

			if (!rst.next())
			{
				throw new SQLException();
			}

			idUsuario = rst.getInt(1) + 1;

			stmt.executeUpdate("insert into beneficiarios " +
							   "(idbeneficiario, idcuenta, idParticipante, descripcion, porcentaje, nombre,objetivo,edad,estadoDeRegistro,fechanacimiento,fechaalta) " +
							   "values (" + idUsuario + "," +
							   "'" + objBeneficiario.getIdCuenta() + "'," +
							   "'" + objBeneficiario.getIdParticipante() + "'," +
							   "'" + objBeneficiario.getDescripcion() + "'," +
							   "'" + objBeneficiario.getPorcentaje() + "'," +
							   "'" + objBeneficiario.getNombre() + "'," +
							   "'" + objBeneficiario.getObjetivo() + "'," +
							   "'" + objBeneficiario.getEdad() + "',1," +
                                                           ""  + objBeneficiario.getFechaNacimiento() + "," +
                                                           ""  + objBeneficiario.getFechaAlta() + ")");
		}
		catch (SQLException sqle)
		{
			String metodo = "insertaBeneficiario(" + objBeneficiario + ")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		}finally{
		returnConexion(conn,null,rst,stmt);
	}


		return idUsuario;
	}

	public int insertaBeneficiario(ObjSeguroBeneficiario objSeguroBeneficiario) throws
		SQLException, NamingException
	{
		getConexion();

		stmt = conn.createStatement();

		int idUsuario = 0;

		try
		{
			rst = stmt.executeQuery(
				"SELECT max(idbeneficiario) FROM beneficiarios");

			if (!rst.next())
			{
				throw new SQLException();
			}

			idUsuario = rst.getInt(1) + 1;

			stmt.executeUpdate("insert into beneficiarios " +
							   "(idbeneficiario, idcuenta, idParticipante, descripcion, porcentaje, nombre,objetivo,edad,estadoDeRegistro) " +
							   "values (" + idUsuario + "," +
							   "'" + objSeguroBeneficiario.getIdCuenta() + "'," +
							   "'" + objSeguroBeneficiario.getIdParticipante() + "'," +
							   "'" + objSeguroBeneficiario.getDescripcion() + "'," +
							   "'" + objSeguroBeneficiario.getMonto() + "'," +
							   "'" + objSeguroBeneficiario.getAseguradora() + "'," +
							   "'" + objSeguroBeneficiario.getPoliza() + "'," +
							   "'" + objSeguroBeneficiario.getEdad() + "',1)");
		}
		catch (SQLException sqle)
		{
			String metodo = "insertaBeneficiario(" + objSeguroBeneficiario + ")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		}finally{
		returnConexion(conn,ps,rst,stmt);
	}


		return idUsuario;
	}
	public boolean eliminarBeneficiario(int idBeneficiario, int idTipoBeneficiario) throws
		SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		boolean exito = false;

		try
		{
			String query = "UPDATE beneficiarios SET estadoDeRegistro = 2 WHERE idBeneficiario = " + idBeneficiario + " AND estadoDeRegistro = 1";
			stmt.executeUpdate(query);

			query = "UPDATE parametrosCuentas SET estadoDeRegistro = 2 WHERE valor=" +
					idBeneficiario + " AND idTipoParametroCuenta = " + idTipoBeneficiario + " AND estadoDeRegistro = 1";
			stmt.executeUpdate(query);

			exito = true;
		}
		catch (SQLException sqle)
		{
			String metodo = "eliminarBeneficiario(" + idBeneficiario + ")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		}finally{
		returnConexion(conn,ps,null,stmt);
	}


		return exito;
	}


	public void eliminarBeneficiario(String nombreBeneficiario, int idParticipante, int idCuenta, int tipo) throws
		SQLException, NamingException
	{
		boolean fueNueva=false;
		try
			{
				if(conn == null || conn.isClosed()){
				getConexion();
				fueNueva =true;
			}
			stmt = conn.createStatement();


				String query = "SELECT idBeneficiario FROM beneficiarios WHERE nombre ='" + nombreBeneficiario + "' AND idParticipante = " + idParticipante + " AND idCuenta = " + idCuenta + " AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(query);
			while(rst.next()){
				eliminarBeneficiario( Integer.parseInt(rst.getString(1)) ,tipo);
			}
		}
		catch (SQLException sqle)
		{
			sqle.printStackTrace();
			throw sqle;
		}finally{
			if(fueNueva){
					returnConexion(conn, ps, rst, stmt);
				}

	}

	}

	public Hashtable obtenerClavesParticipantesConBeneficiariosSeguros(int idGrupo, String plan) throws SQLException, NamingException, RemoteException {
		getConexion();
		stmt = conn.createStatement();
		Hashtable clavesParticipantes = new Hashtable();
		boolean exito = false;

		try
		{
			sis.ejb.EjbParametrosCuentasRemote epcr = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas();
			Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo,plan);
			for(int i=0; i<participantes.size(); i++){
				ObjParticipante op = (ObjParticipante)participantes.elementAt(i);
				Vector listaObjPC = epcr.traerParametrosDeCuenta(op.getIdParticipante(), plan, "Beneficiario");
				if(!listaObjPC.isEmpty()){
					clavesParticipantes.put(op.getClave(),op.getClave());
				}
			}
		}catch (SQLException sqle)
		{
			String metodo = "Vector obtenerClavesParticipantesConBeneficiariosSeguros(" + idGrupo + "," + plan + ")";
			System.out.println("Error en SQL: " + metodo);
			sqle.printStackTrace();
			throw sqle;
		}finally{
		returnConexion(conn,ps,rst,stmt);
	}

		return clavesParticipantes;
	}

	public Vector verificarBeneficiarios(int idGrupo, String plan, Vector elementoAportacion) throws SQLException, NamingException {
	getConexion();
	stmt = conn.createStatement();
	ps = conn.prepareStatement("SELECT idbeneficiario FROM beneficiarios WHERE" +
							   " nombre = ?" +
							   " AND porcentaje = ?" +
							   " AND descripcion = ?" +
							   " AND idCuenta = ?" +
							   " AND estadoDeRegistro = 1");

//	PreparedStatement ps2 = null;
//	ps2 =

	Vector actualizar = new Vector();
	Vector nuevos = new Vector();
	Vector resultado = new Vector();

	try{
			for (int i = 0; i < elementoAportacion.size(); i++) {
				DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.elementAt(i);
				Vector vecSeguroBeneficiario = datAportacionFA.getVecSeguroBeneficiario();

				int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave(datAportacionFA.getClave(), idGrupo, plan);

				if(idCuenta !=0 ){

				ps.setInt(4,idCuenta);

				for (int j = 0; j < vecSeguroBeneficiario.size(); j++) {
					ObjSeguroBeneficiario objSeguroBeneficiario = (ObjSeguroBeneficiario) vecSeguroBeneficiario.elementAt(j);
					if((objSeguroBeneficiario.getTipoDeRegistro()==1) & (objSeguroBeneficiario.getTipo()==1)){

						ObjBeneficiario objBeneficiario = new ObjBeneficiario();
						objBeneficiario.setNombre(objSeguroBeneficiario.getAseguradora()); //Contiene el nombre
						objBeneficiario.setDescripcion(objSeguroBeneficiario.getDescripcion());
						objBeneficiario.setEdad(objSeguroBeneficiario.getEdad());
						objBeneficiario.setObjetivo(objSeguroBeneficiario.getPoliza());
						objBeneficiario.setIdCuenta(idCuenta);
						objBeneficiario.setPorcentaje(objSeguroBeneficiario.getMonto());

						objBeneficiario.setIdParticipante(((ObjParticipante)new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(idCuenta)).getIdParticipante());

						ps.setString(1, ""+objSeguroBeneficiario.getAseguradora());
						ps.setDouble(2, (double)objSeguroBeneficiario.getMonto());
						ps.setString(3, ""+objSeguroBeneficiario.getPoliza());
						rst = ps.executeQuery();
						if (rst.next()) {
							actualizar.addElement(objSeguroBeneficiario);
						}
					}
				}
			} else {

				for (int j = 0; j < vecSeguroBeneficiario.size(); j++) {
					ObjSeguroBeneficiario objSeguroBeneficiario = (ObjSeguroBeneficiario) vecSeguroBeneficiario.elementAt(j);
					if((objSeguroBeneficiario.getTipoDeRegistro()==1) & (objSeguroBeneficiario.getTipo()==2)){

						ObjBeneficiario objBeneficiario = new ObjBeneficiario();
						objBeneficiario.setNombre(objSeguroBeneficiario.getAseguradora()); //Contiene el nombre
						objBeneficiario.setDescripcion(objSeguroBeneficiario.getDescripcion());
						objBeneficiario.setPorcentaje(objSeguroBeneficiario.getMonto());
						nuevos.addElement(objSeguroBeneficiario);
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
