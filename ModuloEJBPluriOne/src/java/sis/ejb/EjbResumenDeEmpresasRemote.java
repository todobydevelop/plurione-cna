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

public interface EjbResumenDeEmpresasRemote extends EJBObject {


	public Vector obtieneInformacionGruposPP(int plan) throws SQLException,
		NamingException, SQLException, RemoteException;

	public void obtieneInformacionGruposFA(int plan) throws SQLException, NamingException, SQLException, RemoteException;
}
