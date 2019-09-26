package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Hashtable;
import java.util.Vector;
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

public interface EjbTipoMovimientosRemote extends EJBObject {


	public Hashtable obtenTiposMovimiento(String plan) throws SQLException,
		NamingException, RemoteException;

	public Hashtable obtenTiposMovimiento(String plan, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenTiposMovimientos(String plan) throws SQLException,
		NamingException, RemoteException;

	public void insertaTipoMovimiento() throws SQLException, NamingException,
		RemoteException;

	public Vector obtenTiposMovimientoPorClasificacion(String plan, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenTiposMovimientoPPConTextoPorParametro(String[] encabezadoReporte) throws SQLException,
		NamingException, RemoteException;
}
