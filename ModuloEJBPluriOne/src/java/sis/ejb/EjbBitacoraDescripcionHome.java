package sis.ejb;

import java.rmi.*;
import javax.ejb.*;

public interface EjbBitacoraDescripcionHome extends EJBHome {


	public EjbBitacoraDescripcionRemote create() throws CreateException,
		RemoteException;
}