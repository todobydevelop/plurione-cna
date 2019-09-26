package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjDocumento;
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

public interface EjbDocumentosRemote extends EJBObject {


	public void agregarDocumento(ObjDocumento objDocumento) throws SQLException,
		NamingException, RemoteException;

	public Vector obtieneDocumentosCliente(int idGrupo, int plan) throws
		SQLException, NamingException, RemoteException;

	public int obtieneUltimoDocumento() throws SQLException, NamingException,
		RemoteException;

	public void eliminarDocumento(String idDocumento, String nombre) throws
		SQLException, NamingException, RemoteException;
}
