package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import sis.obj.ObjCorporativo;
import java.sql.ResultSet;
import javax.naming.NamingException;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbCorporativosRemote extends EJBObject {


	public Vector obtenCorporativos() throws SQLException, NamingException,
		RemoteException;

        public Vector obtenCorporativosPorAnio() throws SQLException, NamingException, RemoteException;

	public ObjCorporativo buscaCorporativo(String nombre) throws SQLException,
		NamingException, RemoteException;

	public void insertaCorporativo(String nombre) throws SQLException,
		NamingException, RemoteException;

	public void modificarCorporativo(String idCorporativo, String nombre) throws
		SQLException, NamingException, RemoteException;

	public void eliminaCorporativo(String idCorporativo) throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosLosGruposDelMismoCorporativoExceptoEste(int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public String obtenerNombreCorporativo(int idCorporativo) throws
		SQLException, NamingException, RemoteException;

        public Vector obtenerEmpDeCorporativo(int idCorporativo) throws SQLException, NamingException, RemoteException;
}
