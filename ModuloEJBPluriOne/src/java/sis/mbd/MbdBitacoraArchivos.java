package sis.mbd;

import java.sql.*;
import javax.naming.*;

import sis.obj.*;
import java.io.File;
import java.io.FileInputStream;
import java.io.*;
import java.util.Vector;
import java.util.ArrayList;

public class MbdBitacoraArchivos extends Mbd {

	public MbdBitacoraArchivos() throws NamingException {
		super();
	}

	public boolean insertaBitacoraArchivos(ObjBitacoraArchivos objBitacoraArchivos) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean exito = false;
		try {

			ps = conn.prepareStatement("insert into bitacoraArchivos values (?,?,?,1)");
			ps.setInt(1, objBitacoraArchivos.getIdBitacora());
			ps.setString(2, objBitacoraArchivos.getNombreArchivo());
			ps.setBytes(3, objBitacoraArchivos.getArchivo());
			ps.executeUpdate();
			ps.close();
			exito = true;
		} catch (SQLException e) {
			e.printStackTrace();
			System.out.println("Error en sql: " );
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return exito;
	}

	public String traerNombreArchivo(int idBitacora) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		String nombreArchivo = "";
		try {
			rst = stmt.executeQuery(
				"SELECT nombreArchivo FROM bitacoraArchivos where idBitacora=" +idBitacora + " AND bitacoraArchivos.estadoDeRegistro = 1");
			if (rst.next()) {
				nombreArchivo = rst.getString(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "String traerNombreArchivo(" + idBitacora + ")";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}

		return nombreArchivo;
	}

	public ArrayList leerBitacora(int idBitacora) throws SQLException, NamingException, IOException {
		java.sql.Blob miBlob = null;
		InputStreamReader isr = null;
		BufferedReader reader = null;
		ArrayList arrayList =  new ArrayList();

		try {
			getConexion();
			stmt = conn.createStatement();

			consultaSQL = "SELECT archivo FROM bitacoraArchivos WHERE idBitacora = " + idBitacora + " AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(consultaSQL);

			while (rst.next()) {
				try{
					miBlob = rst.getBlob(1);
				}catch(Exception e){System.out.println("El error es en el blob"+e.getMessage());}

				java.io.InputStream in = miBlob.getBinaryStream();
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
			String metodo = "InputStream leerBitacora()";
			System.out.println("\n Error en BD: " + metodo +" Descripcion: "+sqe.getMessage() );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return arrayList;
	}

	public byte[] leerArchivoBitacora(int idBitacora) throws SQLException, NamingException, IOException {
        byte [] resultado = null;
		try {
			getConexion();
			stmt = conn.createStatement();

			consultaSQL = "SELECT archivo FROM bitacoraArchivos WHERE idBitacora = " + idBitacora + " AND estadoDeRegistro = 1";
			rst = stmt.executeQuery(consultaSQL);

			while (rst.next()) {
				try{
                    resultado = rst.getBytes("ARCHIVO");
				}catch(Exception e){System.out.println("El error es en el blob"+e.getMessage());}
			}

		} catch (SQLException sqe) {
			String metodo = "InputStream leerBitacora()";
			System.out.println("\n Error en BD: " + metodo +" Descripcion: "+sqe.getMessage() );
		}finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return resultado;
	}

		public Vector traerNombresArchivos(int idUsuario, int idGrupo) throws SQLException, NamingException
        {
			getConexion();
			stmt = conn.createStatement();

			Vector nombresArchivos = new Vector();
			
			try
            {
				rst = stmt.executeQuery("SELECT bitacoraArchivos.nombreArchivo FROM bitacoraArchivos,bitacora " +
										" WHERE  bitacora.idUsuario = " + idUsuario +
										" AND bitacora.idGrupo = " + idGrupo +
										" AND bitacora.estadoDeRegistro = 1 " +
										" AND bitacora.idBitacora = bitacoraArchivos.idBitacora " +
										" AND bitacoraArchivos.estadoDeRegistro = 1");
				while (rst.next())
                {
					nombresArchivos.addElement(rst.getString(1));
				}
			} 
            catch (Exception e)
            {
				e.printStackTrace();
				String metodo = "String traerNombresArchivos(" + nombresArchivos + ")";
				throw new SQLException("\n Error BD: " + metodo);
			} 
            finally
            {
				returnConexion(conn, ps, rst, stmt);
			}

			return nombresArchivos;
		}

		public ArrayList traerNombresArchivosArrayList(int idUsuario, int idGrupo) throws SQLException, NamingException
        {
			getConexion();
			stmt = conn.createStatement();

			ArrayList nombresArchivos = new ArrayList();
			
			try
            {
				rst = stmt.executeQuery("SELECT bitacoraArchivos.nombreArchivo FROM bitacoraArchivos,bitacora " +
										" WHERE  bitacora.idUsuario = " + idUsuario +
										" AND bitacora.idGrupo = " + idGrupo +
										" AND bitacora.estadoDeRegistro = 1 " +
										" AND bitacora.idBitacora = bitacoraArchivos.idBitacora " +
										" AND bitacoraArchivos.estadoDeRegistro = 1");
				while (rst.next())
                {
					nombresArchivos.add(rst.getString(1));
				}
			} 
            catch (Exception e)
            {
				e.printStackTrace();
				String metodo = "String traerNombresArchivosArrayList(" + nombresArchivos + ")";
				throw new SQLException("\n Error BD: " + metodo);
			} 
            finally
            {
				returnConexion(conn, ps, rst, stmt);
			}

			return nombresArchivos;
		}

    public Vector traerArchivos(int idGrupo, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException
        {
			getConexion();
			stmt = conn.createStatement();

			Vector archivos = new Vector();

			try{
				rst = stmt.executeQuery("SELECT bA.nombrearchivo, bA.idBitacora, bD.monto, bD.descripcion, bd.horainicioreal " +
                                        " FROM bitacoraArchivos bA, bitacoraDescripcion bD, bitacora b " +
                                        " WHERE b.hora >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicio) + " AND b.hora <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaFin) +
                                        " AND b.idbitacora = bd.idbitacora AND " +
                                        " b.idbitacora = bA.idbitacora AND " +
                                        " b.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " b.idgrupo = " + idGrupo + " AND " +
                                        " b.tipomovimiento = " + tipo + " ORDER BY bA.idBitacora ASC");
				while (rst.next()){
                    ObjInformacionBitacora objInformacionBitacora = new ObjInformacionBitacora();
                    ObjBitacoraArchivos oba = new ObjBitacoraArchivos();
                    ObjBitacoraDescripcion obd = new ObjBitacoraDescripcion();
                    oba.setNombreArchivo(rst.getString("NOMBREARCHIVO"));
                    oba.setIdBitacora(rst.getInt("IDBITACORA"));
                    obd.setMonto(rst.getDouble("MONTO"));
                    obd.setDescripcion(rst.getString("DESCRIPCION"));
                    obd.setHoraInicioReal(rst.getLong("HORAINICIOREAL"));

                    objInformacionBitacora.setBitacoraArchivos(oba);
                    objInformacionBitacora.setBitacoraDescripcion(obd);

					archivos.addElement(objInformacionBitacora);
				}
			}
            catch (Exception e)
            {
				e.printStackTrace();
            }
            finally
            {
				returnConexion(conn, ps, rst, stmt);
			}

			return archivos;
		}

    public Vector traerArchivosOrdenados(int idGrupo, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException
        {
			getConexion();
			stmt = conn.createStatement();

			Vector archivos = new Vector();

			try{
				rst = stmt.executeQuery("SELECT bA.nombrearchivo, bA.idBitacora, bD.monto, bD.descripcion, bd.horainicioreal " +
                                        " FROM bitacoraArchivos bA, bitacoraDescripcion bD, bitacora b " +
                                        " WHERE b.hora >= " + sis.neg.HerramientasFecha.obtenInicioDia(fechaInicio) + " AND b.hora <= " + sis.neg.HerramientasFecha.obtenFinDia(fechaFin) +
                                        " AND b.idbitacora = bd.idbitacora AND " +
                                        " b.idbitacora = bA.idbitacora AND " +
                                        " b.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " bd.estadoderegistro = 1 AND " +
                                        " b.idgrupo = " + idGrupo + " AND " +
                                        " b.tipomovimiento = " + tipo + " ORDER BY dbms_lob.SUBSTR(bD.descripcion, 50, 1) ASC");
				while (rst.next()){
                    ObjInformacionBitacora objInformacionBitacora = new ObjInformacionBitacora();
                    ObjBitacoraArchivos oba = new ObjBitacoraArchivos();
                    ObjBitacoraDescripcion obd = new ObjBitacoraDescripcion();
                    oba.setNombreArchivo(rst.getString("NOMBREARCHIVO"));
                    oba.setIdBitacora(rst.getInt("IDBITACORA"));
                    obd.setMonto(rst.getDouble("MONTO"));
                    obd.setDescripcion(rst.getString("DESCRIPCION"));
                    obd.setHoraInicioReal(rst.getLong("HORAINICIOREAL"));

                    objInformacionBitacora.setBitacoraArchivos(oba);
                    objInformacionBitacora.setBitacoraDescripcion(obd);

					archivos.addElement(objInformacionBitacora);
				}
			}
            catch (Exception e)
            {
				e.printStackTrace();
            }
            finally
            {
				returnConexion(conn, ps, rst, stmt);
			}

			return archivos;
		}
    
    
    public Vector traerDatoArchPrestamo(int idGrupo, int tipo, int idParticipante) throws SQLException, NamingException{
        getConexion();
	stmt = conn.createStatement();

	Vector archivos = new Vector();

	try{
            rst = stmt.executeQuery("SELECT bA.nombrearchivo, bA.idBitacora, bD.monto, bD.descripcion, bd.horainicioreal " +
                                    " FROM bitacoraArchivos bA, bitacoraDescripcion bD, bitacora b " +
                                    " WHERE b.idbitacora = bd.idbitacora AND " +
                                    " b.idbitacora = bA.idbitacora AND " +
                                    " ba.nombreArchivo LIKE '"+idParticipante+"_%' AND " +
                                    " b.estadoderegistro = 1 AND " +
                                    " bd.estadoderegistro = 1 AND " +
                                    " bd.estadoderegistro = 1 AND " +
                                    " b.idgrupo = " + idGrupo + " AND " +
                                    " b.tipomovimiento = " + tipo + " ORDER BY bA.idBitacora ASC");
            while(rst.next()){
                ObjInformacionBitacora objInformacionBitacora = new ObjInformacionBitacora();
                ObjBitacoraArchivos oba = new ObjBitacoraArchivos();
                ObjBitacoraDescripcion obd = new ObjBitacoraDescripcion();
                oba.setNombreArchivo(rst.getString("NOMBREARCHIVO"));
                oba.setIdBitacora(rst.getInt("IDBITACORA"));
                obd.setMonto(rst.getDouble("MONTO"));
                obd.setDescripcion(rst.getString("DESCRIPCION"));
                obd.setHoraInicioReal(rst.getLong("HORAINICIOREAL"));

                objInformacionBitacora.setBitacoraArchivos(oba);
                objInformacionBitacora.setBitacoraDescripcion(obd);
		archivos.addElement(objInformacionBitacora);
            }
	}catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
	return archivos;
    }

    public void eliminarArchivo(int id) throws SQLException, NamingException{
        getConexion();
	stmt = conn.createStatement();

	try{
            stmt.executeUpdate("UPDATE bitacoraArchivos SET estadoDeRegistro = 2 WHERE idbitacora = " + id);
            stmt.executeUpdate("UPDATE bitacoraDescripcion SET estadoDeRegistro = 2 WHERE idbitacora = " + id);
            stmt.executeUpdate("UPDATE bitacora SET estadoDeRegistro = 2 WHERE idbitacora = " + id);
	}catch (Exception e){
            e.printStackTrace();
        }finally{
            returnConexion(conn, ps, rst, stmt);
	}
    }
    
}
