package sis.ejb;

import java.rmi.*;
import javax.ejb.*;

/**
 * <p>Title: </p> 
 * <p>Description: </p> 
 * <p>Copyright: Copyright (c) 2006</p> 
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbEstadoDeCuentaClienteHome extends EJBHome {


	public EjbEstadoDeCuentaClienteRemote create() throws CreateException,
		RemoteException;
}