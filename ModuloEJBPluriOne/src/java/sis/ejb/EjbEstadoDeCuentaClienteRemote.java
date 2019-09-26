package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.util.Hashtable;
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

public interface EjbEstadoDeCuentaClienteRemote extends EJBObject {


	public Vector obtenTotalesPorFechasEnPeriodoEspecifico(long fechaInicio,
		long fechaSeleccionada, int idGrupo, String plan) throws SQLException,
		RemoteException, NumberFormatException, NamingException;

	public Vector obtenMontosPorPeriodoEspecificoPP(long fechaInicio,
		long fechaFin, Vector idCuentas) throws SQLException, NamingException,
		RemoteException;

	public Vector obtenMontosPP(long fechaFin, Vector idCuentas) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenTotalesDeMovimientosDetallePensiones(Vector idCuentas) throws
		SQLException, NamingException, RemoteException;
}
