package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjMensaje;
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

public interface EjbMensajesRemote extends EJBObject {


	public void agregarMensaje(ObjMensaje objMensaje) throws SQLException,
		NamingException, RemoteException;

	public Vector obtieneMensajesCliente(int idGrupo, int plan) throws
		SQLException, NamingException, RemoteException;

	public int obtieneUltimoMensaje() throws SQLException, NamingException,
		RemoteException;

	public void eliminarMensaje(String idMensaje, String mensaje) throws
		SQLException, NamingException, RemoteException;

	public boolean modificarMensaje(int idGrupo, int idMensaje, String mensaje,
									String descripcion, long fechaInicio,
									long fechaFin) throws SQLException,
		NamingException, RemoteException;
}
