package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import javax.naming.NamingException;
import java.sql.ResultSet;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbResumenDeControlEmpresasRemote extends EJBObject {


	public Vector obtieneInformacionGruposConMovimientos(int plan) throws
		SQLException, NamingException, SQLException, RemoteException;

	public Vector obtieneInformacionGruposSinMovimientos(int plan) throws
		SQLException, NamingException, SQLException, RemoteException;
}
