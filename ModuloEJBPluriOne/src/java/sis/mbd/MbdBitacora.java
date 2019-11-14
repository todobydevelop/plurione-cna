package sis.mbd;

import java.rmi.RemoteException;
import java.sql.*;
import java.util.*;
import javax.naming.*;

import sis.obj.*;

public class MbdBitacora extends Mbd {

	public MbdBitacora() throws NamingException {
		super();
	}

	public int insertaBitacora(ObjBitacora objBitacora) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();
		int idBitacora = 0;

		if(objBitacora.getIdGrupo()<0)objBitacora.setIdGrupo(0);
		try {
			stmt.executeUpdate("INSERT INTO bitacora VALUES(''," +
							   "" + objBitacora.getIdGrupo() + "," +
							   "" + objBitacora.getIdUsuario() + "," +
							   "'" + objBitacora.getHora() + "'," +
							   objBitacora.getTipoMovimiento() + "," +
							   objBitacora.getTipoUsuario() + ",1," +
							   "'"+objBitacora.getPlan() + "',1)");

			rst = stmt.executeQuery("SELECT idBitacora FROM bitacora WHERE idGrupo = " + objBitacora.getIdGrupo() +
									" AND idUsuario = " + objBitacora.getIdUsuario() +
									" AND hora = '" + objBitacora.getHora() + "'" +
									" AND tipoMovimiento = " + objBitacora.getTipoMovimiento() +
									" AND estadoDeRegistro =1");
			if(rst.next()) idBitacora = rst.getInt(1);

		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int insertaBitacora(ObjBitacora objBitacora)";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return idBitacora;
	}

	public Vector traerBitacora(int pagina, int tamanioDePagina, int idGrupo , long fechaInicio, long fechaFin) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector bitacora = new Vector();
		ObjBitacora objBitacora = null;
		try {
			rst= stmt.executeQuery("SELECT * FROM " +
								   "(SELECT bitacora.idBitacora, bitacora.idGrupo, bitacora.idUsuario, usuarios.nombre, bitacora.hora, bitacora.tipoMovimiento, bitacora.status, rownum rn FROM usuarios,bitacora WHERE usuarios.idUsuario=bitacora.idUsuario AND usuarios.estadoDeRegistro = 1 and bitacora.idGrupo=" +
								   idGrupo + " AND hora >= '" + fechaInicio + "' AND hora <= '" + fechaFin + "' AND bitacora.estadoDeRegistro = 1 ORDER BY bitacora.hora DESC)" +
								   " WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + (pagina * tamanioDePagina + tamanioDePagina));
			while (rst.next()) {
				objBitacora = new ObjBitacora();
				objBitacora.setIdBitacora(rst.getInt(1));
				objBitacora.setIdGrupo(rst.getInt(2));
				objBitacora.setIdUsuario(rst.getInt(3));
				objBitacora.setNombre(rst.getString(4));
				objBitacora.setHora(Long.parseLong(rst.getString(5)));
				objBitacora.setTipoMovimiento(rst.getInt(6));
				objBitacora.setStatus(rst.getInt(7));
				bitacora.addElement(objBitacora);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector traerBitacora(" + pagina + "," + tamanioDePagina + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return bitacora;
	}

	public Vector traerBitacora(int pagina, int tamanioDePagina, long fechaInicio, long fechaFin) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		Vector bitacora = new Vector();
		ObjBitacora objBitacora = null;
		try {
			/*rst = stmt.executeQuery("SELECT * FROM " +
									"(SELECT bitacora.idBitacora, bitacora.idGrupo, bitacora.idUsuario, usuarios.nombre, bitacora.hora, bitacora.tipoMovimiento, bitacora.status, rownum rn FROM usuarios,bitacora WHERE usuarios.idUsuario=bitacora.idUsuario ORDER BY bitacora.hora DESC)" +
									" WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + (pagina * tamanioDePagina + tamanioDePagina));
			*/
			String sql = "SELECT * FROM ("+
						 "SELECT idBitacora, idGrupo, idUsuario, nombre, hora, tipoMovimiento, tipo, status, rownum rn "+
						 "FROM(SELECT bitacora.idBitacora, bitacora.idGrupo, bitacora.idUsuario, usuarios.nombre, "+
						 "bitacora.hora, bitacora.tipoMovimiento, usuarios.tipo, bitacora.status FROM usuarios, bitacora WHERE "+
						 "bitacora.estadoDeRegistro = 1 AND usuarios.estadoDeRegistro = 1 AND " +
						 "usuarios.idUsuario = bitacora.idUsuario AND hora >= '" + fechaInicio + "' AND hora <= '" + fechaFin + "' ORDER BY bitacora.hora DESC)) "+
						 "WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + (pagina * tamanioDePagina + tamanioDePagina);

			rst = stmt.executeQuery(sql);

			while (rst.next()) {
				objBitacora = new ObjBitacora();
				objBitacora.setIdBitacora(rst.getInt(1));
				objBitacora.setIdGrupo(rst.getInt(2));
				objBitacora.setIdUsuario(rst.getInt(3));
				objBitacora.setNombre(rst.getString(4));
				objBitacora.setHora(Long.parseLong(rst.getString(5)));
				objBitacora.setTipoMovimiento(rst.getInt(6));
				objBitacora.setTipoUsuario(rst.getInt(7));
				objBitacora.setStatus(rst.getInt(8));
				bitacora.addElement(objBitacora);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "Vector traerBitacora(" + pagina + "," + tamanioDePagina + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return bitacora;
	}

	/*Obtiene la ultima fecha de movimientos para una empresa*/
	public long fechaDeUltimoMovimientoBitacora(int idGrupo) throws SQLException, NamingException {
		getConexion();

		long fecha = 0;
		try {
			stmt = conn.createStatement();
			rst = stmt.executeQuery("SELECT MAX(hora) FROM bitacora WHERE estadoDeRegistro = 1 AND idGrupo=" + idGrupo);
			if (rst.next()) {
				fecha = rst.getLong(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "long fechaDeUltimoMovimientoBitacora(int idGrupo)";
			throw new SQLException("\n Error BD: " + metodo);
		} finally {
			returnConexion(conn, ps, rst, stmt);
		}
		return fecha;
	}

	public boolean siEncontroPagina(int pagina, int tamanioDePagina, int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean encontro = false;
		try {
			if (pagina < 0) {
				pagina = 0;
			}
			rst = stmt.executeQuery("SELECT * FROM " +
									"(SELECT rownum rn, bitacora.idBitacora, bitacora.idGrupo, bitacora.idUsuario, usuarios.nombre, bitacora.hora, bitacora.tipoMovimiento, bitacora.status FROM usuarios,bitacora WHERE usuarios.estadoDeRegistro = 1 AND bitacora.estadoDeRegistro = 1 AND usuarios.idUsuario=bitacora.idUsuario and bitacora.idGrupo=" +
									idGrupo + " AND hora >= '" + fechaInicio + "' AND hora <= '" + fechaFin + "' ORDER BY bitacora.hora DESC)" +
									" WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + (pagina * tamanioDePagina + 1));
			if (rst.next()) {
				encontro = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean siEncontroPagina(" + pagina + "," + tamanioDePagina + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return encontro;
	}

	public boolean siEncontroPagina(int pagina, int tamanioDePagina, long fechaInicio, long fechaFin) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		boolean encontro = false;
		try {
			if (pagina < 0) {
				pagina = 0;
			}
			rst = stmt.executeQuery("SELECT * FROM " +
									"(SELECT rownum rn, bitacora.idBitacora, bitacora.idGrupo, bitacora.idUsuario, usuarios.nombre, bitacora.hora, bitacora.tipoMovimiento, bitacora.status FROM usuarios,bitacora, grupos WHERE usuarios.estadoDeRegistro = 1 AND bitacora.estadoDeRegistro = 1 AND usuarios.idUsuario=bitacora.idUsuario and grupos.idGrupo=bitacora.idGrupo AND hora >= '" + fechaInicio + "' AND hora <= '" + fechaFin + "' ORDER BY bitacora.hora DESC)" +
									" WHERE rn >= " + pagina * tamanioDePagina + " AND rn < " + (pagina * tamanioDePagina + 1));
			if (rst.next()) {
				encontro = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "boolean siEncontroPagina(" + pagina + "," + tamanioDePagina + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return encontro;
	}

	public int traerNumeroDePaginas(int tamanioDePagina, int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int valor = 0;
		try {
			rst = stmt.executeQuery("SELECT COUNT(*) FROM usuarios,bitacora WHERE usuarios.estadoDeRegistro = 1 AND bitacora.estadoDeRegistro = 1 AND usuarios.idUsuario=bitacora.idUsuario and bitacora.idGrupo=" + idGrupo + " AND bitacora.hora >= '" + fechaInicio + "' AND bitacora.hora <= '" + fechaFin + "'");
			if (rst.next()) {
				valor = rst.getInt(1);
			}
			if (valor % tamanioDePagina != 0) {
				valor = (int) (valor / tamanioDePagina) + 1;
			} else {
				valor = (int) (valor / tamanioDePagina);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int traerNumeroDePaginas(" + tamanioDePagina + "," + idGrupo + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return valor;
	}

	public int traerNumeroDePaginas(int tamanioDePagina, long fechaInicio, long fechaFin) throws SQLException, NamingException {
		getConexion();
		stmt = conn.createStatement();

		int valor = 0;
		try {
			rst = stmt.executeQuery("SELECT COUNT(*) FROM usuarios,bitacora WHERE usuarios.estadoDeRegistro = 1 AND bitacora.estadoDeRegistro = 1 AND usuarios.idUsuario=bitacora.idUsuario AND bitacora.hora >= '" + fechaInicio + "' AND bitacora.hora <= '" + fechaFin + "'");
			if (rst.next()) {
				valor = rst.getInt(1);
			}
			if (valor % tamanioDePagina != 0) {
				valor = (int) (valor / tamanioDePagina) + 1;
			} else {
				valor = (int) (valor / tamanioDePagina);
			}
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "int traerNumeroDePaginas(" + tamanioDePagina + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return valor;
	}

	public void eliminaBitacora(int idGrupo, int idBitacora) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE bitacora SET estadoDeRegistro = 2 WHERE idBitacora=" + idBitacora);
		} catch (Exception e) {
			e.printStackTrace();
			String metodo = "void eliminaBitacora(" + idGrupo + "," + idBitacora + ")";
			throw new SQLException("\n Error BD: " + metodo );
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	//*Cuenta los movimientos  entre dos fechas de un grupo particular
	 public int cuentaMovimientoGrupo (long fechaInicio, long fechaFinal,  int idGrupo, int tipoMovimiento) throws SQLException, NamingException {
		 int totalAccesos = 0;
		 getConexion();
		 stmt = conn.createStatement();
		 try
		 {
			 rst = stmt.executeQuery(
				 "select * from bitacora where  BITACORA.hora >=" + fechaInicio +
				 " and BITACORA.hora <= " + fechaFinal +
				 " and BITACORA.idgrupo = " + idGrupo +
				 " and  BITACORA.tipomovimiento =" + tipoMovimiento +
				 " AND bitacora.estadoDeRegistro = 1");
			 while (rst.next())
			 {
				 totalAccesos = totalAccesos + 1;
			 }
		 }
		 catch (Exception e)
		 {
			 System.out.println("error en metodo cuentaMovimientoGrupo() de MbdBitacora");
		 }
		 finally
		 {
			 returnConexion(conn, ps, rst, stmt);
		 }

		 return totalAccesos;
	 }

	 //*Cuenta los movimientos entre dos fechas de usuarios, y un tipo de movimiento
			 public Vector  movimientoUsuario (long fechaInicio, long fechaFinal,  int tipoUsuario, int tipoMovimiento, int idUsuario) throws SQLException, NamingException {
				 int totalMov=0;
				 getConexion();
				 Vector movimientosUsuarios = new Vector();
				 ObjBitacora objBitacora = null;
				 stmt = conn.createStatement();
				 try {
					 rst = stmt.executeQuery("select bitacora.idgrupo, bitacora.idusuario , bitacora.hora ,   usuarios.nombre   from bitacora,  usuarios where bitacora.estadoDeRegistro = 1 AND bitacora.hora >= " + fechaInicio + " and bitacora.hora <= " + fechaFinal + " and bitacora.tipomovimiento =" + tipoMovimiento +" and bitacora.idusuario =" + idUsuario + " and usuarios.idusuario = " + idUsuario + " AND usuarios.estadoDeRegistro = 1");
					 while (rst.next()) {
						 objBitacora = new ObjBitacora();
						 objBitacora.setIdGrupo(rst.getInt(1));
						 objBitacora.setIdUsuario(rst.getInt(2));
						 objBitacora.setHora(Long.parseLong(rst.getString(3)));
						 objBitacora.setNombre(rst.getString(4));
					 movimientosUsuarios.addElement(objBitacora);
					 }
				 } catch(Exception e){
					 System.out.println("Error en el metodo movimientoUsuario ");
				 }finally {
						 returnConexion(conn,ps,rst,stmt);
					 }
				 return movimientosUsuarios;
		 }

		  public int[]  UsuariosRepetidos(long fechaInicio, long fechaFinal,  int tipousuario, int tipoMovimiento) throws
			  SQLException, NamingException {
			  int totalMovimientos = 0;
			  getConexion();
			  stmt = conn.createStatement();
			  HashSet elementosRepetidos = new HashSet();
			  int usuariosRep[]=null;
			  try {
				  rst = stmt.executeQuery(
					  "select * from bitacora where  BITACORA.hora >=" + fechaInicio +
					  " and BITACORA.hora <= " + fechaFinal +
					  " and BITACORA.tipousuario = " + tipousuario +
					  " and  BITACORA.tipomovimiento =" + tipoMovimiento +
					  " and BITACORA.estadoDeRegistro = 1");
				  while (rst.next()) {
					  elementosRepetidos.add(new Integer(rst.getInt(3)));
				  }
				  usuariosRep = new int [elementosRepetidos.size()];

				  Integer [] xx = (Integer[]) elementosRepetidos.toArray(new Integer[0]);
				  for (int i = 0; i < elementosRepetidos.size(); i++){
					  usuariosRep[i]=  xx[i].intValue();
				  }

			  } catch (Exception e) {
				  System.out.println("Error en el metodo UsuariosRepetidos ");
			  } finally {
				  returnConexion(conn, ps, rst, stmt);
			  }
			  return usuariosRep;
	 }

    public String obtenerVersion(){
        return "Revision 20191114";
    }
    
    public String obtenerVersionBD() throws NamingException, SQLException, RemoteException {
        getConexion();
	String resultado = "";
	stmt = conn.createStatement();
	
        try{
            ocs = conn.prepareCall("{ ? = call P_REPORTES.getVersion(?) }");
            ocs.registerOutParameter(1, Types.VARCHAR);
            ocs.setString(2, "version");
            ocs.execute();
	    resultado = ocs.getString(1);

        }catch (Exception e){
            resultado = "No definida";
        }finally{
            returnConexion(conn,ps,rst,stmt,ocs);
        }
        return resultado;
    }
    
    public String obtenerVersionIntereses() throws NamingException, SQLException, RemoteException {
        getConexion();
	String resultado = "";
	stmt = conn.createStatement();
	
        try{
            ocs = conn.prepareCall("{ ? = call PO_INTERESES_PP.getVersion(?) }");
            ocs.registerOutParameter(1, Types.VARCHAR);
            ocs.setString(2, "version");
            ocs.execute();
	    resultado = ocs.getString(1);

        }catch (Exception e){
            resultado = "No definida";
        }finally{
            returnConexion(conn,ps,rst,stmt,ocs);
        }
        return resultado;
    }
    
    public String verificacionCreacionTabla() throws NamingException, SQLException, RemoteException {
        getConexion();
	String resultado = "";
	stmt = conn.createStatement();
	
        try{
            rst = stmt.executeQuery("SELECT * FROM PERMISOS WHERE ROWNUM <=1");
            
            resultado = "SELECT correcto a la Tabla PERMISOS<br />";
            org.apache.log4j.Logger.getLogger(MbdBitacora.class).info("SELECT correcto a la Tabla PERMISOS");
                    
                    
        }catch (Exception e){
            resultado = "No se realiza SELECT a la Tabla PERMISOS - verificar que exista.<br />";
            org.apache.log4j.Logger.getLogger(MbdBitacora.class).info("No se realiza SELECT a la Tabla PERMISOS - verificar que exista.");
        }
        
        try{
            rst = stmt.executeQuery("SELECT * FROM PERMISOSGRUPOS WHERE ROWNUM <=1");
            
            resultado += "SELECT correcto a la Tabla PERMISOSGRUPOS";
            org.apache.log4j.Logger.getLogger(MbdBitacora.class).info("SELECT correcto a la Tabla PERMISOSGRUPOS");
                    
                    
        }catch (Exception e){
            resultado += "No se realiza SELECT a la Tabla PERMISOSGRUPOS - verificar que exista.";
            org.apache.log4j.Logger.getLogger(MbdBitacora.class).info("No se realiza SELECT a la Tabla PERMISOSGRUPOS - verificar que exista.");
        }
        
        
        
        finally{
            returnConexion(conn,ps,rst,stmt,ocs);
        }
        return resultado;
    }    

    
    public String verificacionComponentes() throws NamingException, SQLException, RemoteException {
        getConexion();
	String resultado = "Componentes Trigger y Secuence correctos - Tabla Retiros.";
	stmt = conn.createStatement();
	
        try{
            ps = conn.prepareStatement("INSERT INTO retiros (idCuenta, fecha_solicitud, monto, estatus, tipo, fecha_aplicacion, estadoDeRegistro) VALUES (?,?,?,?,?,?,1)");
            ps.setInt(1,        0);     //idCuenta
            ps.setLong(2,       0);     //fecha_solicitud
            ps.setDouble(3,     1.1);   //monto
            ps.setInt(4,        1);     //estatus
            ps.setInt(5,        1);     //tipo
            ps.setInt(6,        0);     //fecha_aplicacion
            
            ps.execute();
                    
        }catch (Exception e){
            e.printStackTrace();
            resultado = "Componentes Trigger y Secuence incorrectos - Tabla Retiros.";
        }finally{
            returnConexion(conn,ps,rst,stmt,ocs);
        }
        return resultado;
    }        
    
}
