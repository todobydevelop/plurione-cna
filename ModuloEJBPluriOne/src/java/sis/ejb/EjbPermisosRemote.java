package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjPermiso;
import java.util.Vector;
import sis.obj.ObjPermisoGrupo;
import java.util.Hashtable;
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

public interface EjbPermisosRemote extends EJBObject {


	public boolean borraPermisosAdministrador(int idUsuario) throws
		SQLException, NamingException, RemoteException;

	public void eliminaPermisos(int idUsuario) throws SQLException,
		NamingException, RemoteException;

	public boolean insertaPermiso(ObjPermiso objPermiso) throws SQLException,
		NamingException, RemoteException;

	public boolean insertaPermisos(int idUsuario, Vector permisos) throws
		SQLException, NamingException, RemoteException;

	public Vector buscaPermisosAdministrador(int idUsuario) throws SQLException,
		NamingException, RemoteException;

	public boolean eliminaPermisosGrupo(int idUsuario) throws SQLException,
		NamingException, RemoteException;

	public boolean insertaPermisoGrupo(ObjPermisoGrupo objPermisoGrupo) throws
		SQLException, NamingException, RemoteException;

	public Hashtable buscaPermisos(int idUsuario) throws SQLException,
		NamingException, RemoteException;

	public boolean existePermisoGrupo(int idUsuario, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public Hashtable buscaPermisosReporte() throws SQLException,
		NamingException, RemoteException;

	public boolean existePermisoReporte(int idUsuario, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public boolean insertaPermisosGrupo(Vector permisos) throws SQLException,
		NamingException, RemoteException;
}
