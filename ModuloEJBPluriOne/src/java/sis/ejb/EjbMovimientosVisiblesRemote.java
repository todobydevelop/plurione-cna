package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Hashtable;
import java.util.Vector;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbMovimientosVisiblesRemote extends EJBObject {


	public Hashtable obtenerMovimientosVisiblesDeGrupo(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public boolean actualizarMovimientosVisibles(int idGrupo, String plan,
												 Vector movimientosQueSeVen) throws
		SQLException, NamingException, RemoteException;
}
