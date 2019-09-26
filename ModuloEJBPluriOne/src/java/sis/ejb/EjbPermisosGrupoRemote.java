package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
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

public interface EjbPermisosGrupoRemote extends EJBObject {


	public boolean insertaPermiso(ObjPermisoGrupo objPermisoGrupo) throws
		SQLException, NamingException, RemoteException;

	public int buscaPermisoParaUsuarioDeGrupo(int idGrupo, int plan, int tipoUsuario) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenPlanesQuePuedeManejar(int idUsuario) throws
		SQLException, NamingException, RemoteException;

	public int actualizaEjecutivoEnCero(int idGrupo, int tipoUsuario) throws SQLException,
		NamingException, RemoteException;

	public int borraPermisosDeECParaUnGupo(int idGrupo) throws SQLException,
		NamingException, RemoteException;
}
