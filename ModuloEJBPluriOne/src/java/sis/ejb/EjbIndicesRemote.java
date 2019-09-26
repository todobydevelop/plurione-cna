package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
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

public interface EjbIndicesRemote extends EJBObject {


	public double obtenIndice(long fecha, int idIndice) throws SQLException,
		NamingException, RemoteException;

	public double obtenUltimoIndice(int idIndice) throws SQLException,
		NamingException, RemoteException;

	public double[] obtenIndices(long fecha) throws SQLException,
		NamingException, RemoteException;

	public long obtenMaximaFechaIndices() throws SQLException, NamingException,
		RemoteException;

	public double[] obtenUltimosIndices() throws SQLException, NamingException,
		RemoteException;

	public boolean actualizarIndices(long fecha, double[] indices) throws
		SQLException, NamingException, RemoteException;

        public boolean actualizarIndice(long fecha,int tipo,double valor) throws SQLException, NamingException, RemoteException;

}
