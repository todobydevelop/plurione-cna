package sis.mbd;

import java.sql.*;
import javax.naming.*;

import sis.obj.*;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.io.IOException;
import java.io.StringReader;
import java.util.Vector;

public class MbdBitacoraDescripcion extends Mbd {

	public MbdBitacoraDescripcion() throws NamingException
	{
		super();
	}

	public boolean insertaBitacoraDescripcion(ObjBitacoraDescripcion objBitacoraDescripcion) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
                PreparedStatement ps = conn.prepareStatement("INSERT INTO bitacoraDescripcion VALUES(?,?,?,?,?,1)");

		boolean exito = false;
		try {
                    /*
			stmt.executeUpdate("INSERT INTO bitacoraDescripcion VALUES(" +
						  "" + objBitacoraDescripcion.getIdBitacora() + "," +
						  "" + objBitacoraDescripcion.getMonto() + "," +
						  "'" + objBitacoraDescripcion.getDescripcion() + "','" +
						  objBitacoraDescripcion.getHoraInicioCliente() + "','" +
						  objBitacoraDescripcion.getHoraInicioReal() + "',1)");
                    */
                        ps.setInt(1,objBitacoraDescripcion.getIdBitacora());
                        ps.setDouble(2, objBitacoraDescripcion.getMonto());
                        ps.setCharacterStream(3,new StringReader(objBitacoraDescripcion.getDescripcion()),objBitacoraDescripcion.getDescripcion().length() );
                        ps.setString(4, "" +objBitacoraDescripcion.getHoraInicioCliente());
                        ps.setString(5, "" +objBitacoraDescripcion.getHoraInicioReal());
                        ps.execute();
                    
			exito = true;
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean insertaBitacoraDescripcion(ObjBitacoraDescripcion objBitacoraDescripcion)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}

		return exito;
	}

	public boolean existeDescripcion(int idBitacora) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();

		try {
			consultaSQL = "SELECT descripcion FROM bitacoraDescripcion where idBitacora=" + idBitacora + " AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(consultaSQL);
			if (rst.next()) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "String existeDescripcion(" + idBitacora + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return false;
	}

	public ArrayList traerDescripcion(int idBitacora) throws SQLException, NamingException, IOException {
		java.sql.Clob miClob = null;
		InputStreamReader isr = null;
		BufferedReader reader = null;
		ArrayList arrayList =  new ArrayList();

		try {
			getConexion();
			stmt = conn.createStatement();
			consultaSQL = "SELECT descripcion FROM bitacoraDescripcion where idBitacora=" + idBitacora + " AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(consultaSQL);

			while (rst.next()) {
				try{
					miClob = rst.getClob(1);
				}catch(Exception e){System.out.println("El error es en el clob"+e.getMessage());}

				java.io.InputStream in = miClob.getAsciiStream();
				isr = new InputStreamReader(in);
				reader = new BufferedReader(isr);
			}

			if(reader != null)
			{
				String linea = reader.readLine();
				while(linea!= null)
				{
					arrayList.add(linea);
					linea= reader.readLine();
				}
			}


		} catch (SQLException sqe) {
			String metodo = "InputStream traerDescripcion()";
			System.out.println("\n Error en BD: " + metodo +" Descripcion: "+sqe.getMessage() );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return arrayList;
    }

    public Vector traerInformacion(int idGrupo, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException{
        getConexion();
		stmt = conn.createStatement();

		Vector archivos = new Vector();

		try{
			rst = stmt.executeQuery("SELECT b.idBitacora, bD.monto, bD.descripcion, bd.horainicioreal " +
                                       " FROM bitacoraDescripcion bD, bitacora b " +
                                        " WHERE b.hora >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicio) + " AND b.hora <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaFin) +
                                        " AND b.idbitacora = bd.idbitacora AND " +
                                        " b.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " b.idgrupo = " + idGrupo + " AND " +
                                        " b.tipomovimiento = " + tipo + " ORDER BY b.idBitacora ASC");
			while (rst.next()){
                   ObjInformacionBitacora objInformacionBitacora = new ObjInformacionBitacora();
                   ObjBitacoraDescripcion obd = new ObjBitacoraDescripcion();
                   obd.setIdBitacora(rst.getInt("IDBITACORA"));
                   obd.setMonto(rst.getDouble("MONTO"));
                   obd.setDescripcion(rst.getString("DESCRIPCION"));
                   obd.setHoraInicioReal(rst.getLong("HORAINICIOREAL"));

                   objInformacionBitacora.setBitacoraDescripcion(obd);

            		archivos.addElement(objInformacionBitacora);
			}
		}
        catch (Exception e){
				e.printStackTrace();
        }finally{
				returnConexion(conn, ps, rst, stmt);
		}

		return archivos;
	}

    public ObjBitacoraDescripcion traerInformacion(int idBitacora,int idGrupo,int tipo) throws SQLException, NamingException{
        getConexion();
		stmt = conn.createStatement();

	    ObjBitacoraDescripcion obd = null;

		try{
			rst = stmt.executeQuery("SELECT b.idBitacora, bD.monto, bD.descripcion, bd.horainicioreal " +
                                       " FROM bitacoraDescripcion bD, bitacora b " +
                                        " WHERE b.idBitacora = " + idBitacora + " AND b.idbitacora = bd.idbitacora AND " +
                                        " b.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " b.idgrupo = " + idGrupo + " AND " +
                                        " b.tipomovimiento = " + tipo);
			if (rst.next()){
                   obd = new ObjBitacoraDescripcion();
                   obd.setIdBitacora(rst.getInt("IDBITACORA"));
                   obd.setMonto(rst.getDouble("MONTO"));
                   obd.setDescripcion(rst.getString("DESCRIPCION"));
                   obd.setHoraInicioReal(rst.getLong("HORAINICIOREAL"));

			}
		}
        catch (Exception e){
				e.printStackTrace();
        }finally{
				returnConexion(conn, ps, rst, stmt);
		}

		return obd;
	}

}


