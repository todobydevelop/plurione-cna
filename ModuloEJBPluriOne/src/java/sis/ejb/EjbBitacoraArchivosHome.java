package sis.ejb;

import java.rmi.*;
import javax.ejb.*;

public interface EjbBitacoraArchivosHome extends EJBHome {


	public EjbBitacoraArchivosRemote create() throws CreateException,
		RemoteException;
}