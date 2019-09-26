package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbTipoParametrosCuentasRemote extends EJBObject {


	public int obtenerIdTipoParametroCuenta(String descripcion) throws
		SQLException, NamingException, RemoteException;

	public String obtenerDescripcionTipoParametroCuenta(int
		idTipoParametroCuenta) throws SQLException, NamingException,
		RemoteException;
}