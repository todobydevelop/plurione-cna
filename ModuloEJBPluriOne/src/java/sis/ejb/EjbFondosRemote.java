package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.util.Hashtable;
import javax.naming.NamingException;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbFondosRemote extends EJBObject {


	public String buscaIdFondo(int idGrupo, String detalleFondo, String plan) throws
		SQLException, NamingException, RemoteException;

	public void insertaFondos(int idGrupo, String relacionFondos, String plan) throws
		SQLException, NamingException, RemoteException;

	public boolean buscaFondo(int idGrupo, String descipcionFondo, String plan) throws
		SQLException, NamingException, RemoteException;

	public void borrarFondo(int idfondo) throws SQLException, NamingException,
		RemoteException;

	public boolean modificarFondo(int idGrupo, int idFondo, String detalleFondo) throws
		SQLException, NamingException, RemoteException;

	public void actualizaFondos(int idGrupo, String plan, Vector fondos, String accion) throws
		SQLException, NamingException, RemoteException;

	public Vector movimientosActivos(String plan) throws SQLException,
		NamingException, RemoteException;

	public Vector obtenFondos(int idGrupo, String plan) throws SQLException,
		NamingException, RemoteException;

	public Hashtable obtenRelacionFondos(int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public String obtenDetalleFondo(int idFondo) throws SQLException,
		NamingException, RemoteException;
}
