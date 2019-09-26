package sis.mbd;

import java.rmi.RemoteException;
import java.util.Vector;
import sis.obj.ObjCorporativo;
import java.sql.SQLException;
import sis.obj.*;
import java.sql.*;
import javax.naming.NamingException;

public class MbdCorporativos extends Mbd {
	public MbdCorporativos() {}

	public Vector obtenCorporativos() throws SQLException, NamingException, RemoteException {
		getConexion();

		 stmt = conn.createStatement();

		Vector fondos = new Vector();
                sis.ejb.EjbUsuariosRemote ejbUsuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();

		try {
			rst = stmt.executeQuery("SELECT idCorporativo, nombre FROM corporativos WHERE estadoDeRegistro = 1");
			while (rst.next()) {
				ObjCorporativo objCorporativo = new ObjCorporativo();
                                ObjUsuario objUsuario = new ObjUsuario();

				objCorporativo.setIdCorporativo(rst.getInt(1));
				objCorporativo.setNombre(rst.getString(2));
                                
                                objUsuario = ejbUsuarios.buscaUsuarioDeCorporativo(""+objCorporativo.getIdCorporativo());
                                objCorporativo.setObjUsuario(objUsuario);

				fondos.addElement(objCorporativo);
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return fondos;
	}

    public Vector obtenCorporativosPorAnio() throws SQLException, NamingException, RemoteException {
        getConexion();

        stmt = conn.createStatement();

	Vector fondos = new Vector();
        sis.ejb.EjbUsuariosRemote ejbUsuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();

	try{
            rst = stmt.executeQuery("SELECT idCorporativo, nombre FROM corporativos WHERE estadoDeRegistro = 1");
            while(rst.next()){
                ObjCorporativo objCorporativo = new ObjCorporativo();
                ObjUsuario objUsuario = new ObjUsuario();
		objCorporativo.setIdCorporativo(rst.getInt(1));
		objCorporativo.setNombre(rst.getString(2));

                objUsuario = ejbUsuarios.buscaUsuarioDeCorporativo(""+objCorporativo.getIdCorporativo());
                objCorporativo.setObjUsuario(objUsuario);

		fondos.addElement(objCorporativo);
            }
	}catch(SQLException e){
            System.out.println("Error Consulta : " + consultaSQL);
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return fondos;
    }

	public ObjCorporativo buscaCorporativo(String nombre) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();

		ObjCorporativo objCorporativo = null;
		try {
			rst = stmt.executeQuery("SELECT idCorporativo,nombre FROM corporativos WHERE nombre LIKE '" + nombre + "' AND estadoDeRegistro = 1");
			if (rst.next()) {
				objCorporativo = new ObjCorporativo();
				objCorporativo.setIdCorporativo(rst.getInt(1));
				objCorporativo.setNombre(rst.getString(2));
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta: " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return objCorporativo;
	}

	public void insertaCorporativo(String nombre) throws SQLException, NamingException {
		getConexion();

		 stmt = conn.createStatement();
		try {
			stmt.executeUpdate("INSERT INTO corporativos VALUES ('','" + nombre + "',1)");
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public void modificarCorporativo(String idCorporativo, String nombre) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE corporativos SET nombre = '"+ nombre +"' WHERE idCorporativo = " + idCorporativo);

		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public void eliminaCorporativo(String idCorporativo) throws SQLException, NamingException {
		getConexion();
		 stmt = conn.createStatement();

		try {
			stmt.executeUpdate("UPDATE relacionCorporativosGrupos SET estadoDeRegistro = 2 WHERE idCorporativo = " + idCorporativo);
			stmt.executeUpdate("UPDATE corporativos SET estadoDeRegistro = 2 WHERE idCorporativo = " + idCorporativo);
                        stmt.executeUpdate("UPDATE usuarios SET estadoDeRegistro = 2 WHERE usuarios.tipo = " + sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO + " AND usuarios.nombre = '" + idCorporativo + "' AND estadoDeRegistro = 1");
		} catch (Exception e) {
			System.out.println("Error Consulta : " + consultaSQL);
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
	}

	public Vector traerTodosLosGruposDelMismoCorporativoExceptoEste(int idGrupo) throws SQLException, NamingException {
		getConexion();

		stmt = conn.createStatement();

		Vector gruposEnCorporativo = new Vector();
		Vector idCorporativos = new Vector();
		Vector idGrupos = new Vector();
		try {
			rst = stmt.executeQuery("SELECT DISTINCT(idCorporativo) FROM relacionCorporativosGrupos WHERE idGrupo = " + idGrupo + " AND estadoDeRegistro = 1");
			while (rst.next()) {
				idCorporativos.add(rst.getString(1));
			}

			for(int i=0;i<idCorporativos.size();i++){
				String idCorporativo = (String)idCorporativos.elementAt(i);
				rst = stmt.executeQuery("SELECT idGrupo FROM relacionCorporativosGrupos WHERE idGrupo <> "+idGrupo+" AND idCorporativo = " + idCorporativo + " AND estadoDeRegistro = 1");
				while (rst.next()) {
					idGrupos.add(rst.getString(1));
				}
			}

			for(int i=0;i<idGrupos.size();i++){
				String idGrupoAux = (String)idGrupos.elementAt(i);
				rst = stmt.executeQuery("SELECT idGrupo,nombre,login,password,estatus FROM grupos WHERE idGrupo=" + idGrupoAux + " AND estadoDeRegistro = 1");
				if (rst.next()) {
					ObjGrupo objGrupo = new ObjGrupo();
					objGrupo.setIdGrupo(rst.getInt(1));
					objGrupo.setNombre(rst.getString(2));
					objGrupo.setLogin(rst.getString(3));
					objGrupo.setPassword(rst.getString(4));
					objGrupo.setEstatus(rst.getInt(5));
					gruposEnCorporativo.addElement(objGrupo);
				}
			}
		} catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return gruposEnCorporativo;
	}

	public String obtenerNombreCorporativo(int idCorporativo) throws SQLException, NamingException
	{
		getConexion();
		stmt = conn.createStatement();
		String nombre = "";
		try {
			rst = stmt.executeQuery("SELECT nombre FROM corporativos WHERE idcorporativo = " + idCorporativo + " AND estadoDeRegistro = 1");
			if (rst.next())
				nombre = rst.getString(1);
		}catch (SQLException e) {
			System.out.println("Error Consulta : " + consultaSQL);
			throw e;
		} finally {
			returnConexion(conn,ps,rst,stmt);
		}
		return nombre;
	}

        
    public Vector obtenerEmpDeCorporativo(int idCorporativo) throws SQLException, NamingException{
        getConexion();
	stmt = conn.createStatement();
	Vector resultado = new Vector();

        try{
            rst = stmt.executeQuery("SELECT grupos.* FROM grupos,relacionCorporativosGrupos WHERE " +
                                    " grupos.estadoderegistro = 1 AND " +
                                    " relacionCorporativosGrupos.idgrupo = grupos.idgrupo AND " +
                                    " relacionCorporativosGrupos.idcorporativo = " + idCorporativo + " AND " +
                                    " relacionCorporativosGrupos.estadoderegistro = 1");
            while(rst.next()){
                ObjGrupo og = new ObjGrupo();
                og.setIdGrupo(rst.getInt("idGrupo"));
                og.setNombre(rst.getString("nombre"));
                og.setAnioVigencia(Integer.parseInt(rst.getString("anioVigente")));
                resultado.add(og);
            }
        }catch(SQLException e){
            System.out.println("Error Consulta : " + consultaSQL);
            throw e;
	}finally{
            returnConexion(conn,ps,rst,stmt);
	}
	return resultado;
    }

}
