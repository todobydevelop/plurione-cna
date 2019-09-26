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

public interface EjbReporteMovimientosClienteRemote extends EJBObject {


	public Hashtable obtenTotalesPorFechasEnPeriodoEspecifico(long fechaInicio,
		long fechaFin, Vector idCuentas) throws SQLException, NamingException,
		RemoteException;

	public Vector obtenMovimientosParticipante(Vector idCuentas, long fecha) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenMovimientosParticipante(int idGrupo, long fechaIncio,
											   long fechaFin, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenMovimientosParticipante(int idGrupo, long fecha,
											   String plan) throws SQLException,
		NamingException, RemoteException;

    public Vector obtenMovimientosParticipanteSeg(int idGrupo, long fechaIncio,long fechaFin, String plan,String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public Vector obtieneMovimientosEstadisticos(int anioVigencia) throws SQLException, NamingException, RemoteException;
    
    public Vector obtieneMovimientosEstadisticos2(int anioVigencia,String plan) throws SQLException, NamingException, RemoteException;

}
