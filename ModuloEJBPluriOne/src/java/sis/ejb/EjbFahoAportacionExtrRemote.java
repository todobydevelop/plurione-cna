package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import javax.naming.NamingException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Vector;
import java.util.Hashtable;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbFahoAportacionExtrRemote extends EJBObject {


	public Vector obtenerFahoAportacionExtrs() throws SQLException,
		NamingException, RemoteException;

	public void actualizaEstadoAportacionesExtraordinarias(long[] transacciones,
		long fecha, Hashtable parametros) throws SQLException, NamingException,
		RemoteException;

	public void actualizaEstadoAportacionesExtraordinarias(int idTransaccion,
		long fecha, Hashtable parametros) throws SQLException, NamingException,
		RemoteException;

	public Hashtable obtenerFahoAportacionExtrs(String contrato, int idGrupo,
												Hashtable parametros,
												String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenerActivas(String contrato) throws SQLException,
		NamingException, RemoteException;

        public Hashtable obtenerEstatusDispersiones(int folio, String contrato) throws SQLException, NamingException, RemoteException;
        
        public Hashtable obtenerFahoAportacionExtrsReporte(String contrato, int idGrupo, Hashtable parametros, String plan,String fechaIni, String fechaFin) throws SQLException, NamingException, RemoteException;
}
