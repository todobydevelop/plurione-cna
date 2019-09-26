package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import javax.naming.NamingException;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbConsultasRemote extends EJBObject {


	public String realizaConsulta(String consultaSeleccionada) throws SQLException, RemoteException;

    public boolean cargaInformacionBancos() throws SQLException, NamingException, RemoteException;
}