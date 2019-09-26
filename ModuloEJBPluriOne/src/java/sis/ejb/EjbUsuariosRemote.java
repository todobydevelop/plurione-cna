package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjUsuario;
import java.util.Vector;
import java.sql.ResultSet;
import java.util.Hashtable;
import javax.naming.NamingException;
import sis.dat.DatInformacionUsuario;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbUsuariosRemote extends EJBObject {


	public boolean insertaUsuario(ObjUsuario objUsuario) throws SQLException,
		NamingException, RemoteException;

	public int insertaUsuarioConPermisoAGrupo(ObjUsuario objUsuario,int idGrupo, int idPlan) throws
		SQLException, NamingException, RemoteException; //Modificado para regresar el idUsuario
    
        public int insertaUsuarioConPermisoAGrupoConNivelAut(ObjUsuario objUsuario,int idGrupo, int idPlan) throws
		SQLException, NamingException, RemoteException; //Inserta un usuarioCliente "A" con un campo más "Tipo de Autorización"
        
	public ObjUsuario buscaUsuario(int idUsuario) throws SQLException,
		NamingException, RemoteException;

	public boolean buscaUsuario(String login) throws SQLException,
		NamingException, RemoteException;

	public String traeLogin(int idUsuario) throws SQLException, NamingException,
		RemoteException;

	public ObjUsuario buscaUsuario(String login, String password) throws
		SQLException, NamingException, RemoteException;

	public Hashtable traerNombresUsuarios(int tipo) throws SQLException,
		NamingException, RemoteException;
        
	public Vector traerTodosLosUsuarios(int tipo) throws SQLException,
		NamingException, RemoteException;

	public Vector traerTodosLosUsuariosParaGrupo(int tipo, int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenerUsuarios() throws SQLException, NamingException,
		RemoteException;
	public Vector getContrasValidacionAP() throws SQLException, NamingException,
		RemoteException;

	public String actualizaUsuario(ObjUsuario objUsuario) throws SQLException,
		NamingException, RemoteException;

        public boolean actualizaUsuario(int idUsuario, ObjUsuario objUsuario) throws SQLException,
		NamingException, RemoteException;

	public int obtenerIdUsuario(String nombre) throws SQLException,
		NamingException, RemoteException;

	public ObjUsuario validaUsuario(String login) throws SQLException,
		NamingException, RemoteException;

	public ObjUsuario buscaUsuarioMonex(String login) throws SQLException,
		NamingException, RemoteException;

	public void eliminaUsuario(int idUsuario) throws SQLException,
		NamingException, RemoteException;

        public boolean insertaInformacionUsuario(DatInformacionUsuario datInformacionUsuario) throws SQLException, NamingException, RemoteException;

        public DatInformacionUsuario traerInformacionUsuario(int idUsuario) throws SQLException,NamingException, RemoteException;

        public boolean actualizaInformacionUsuario(DatInformacionUsuario datInformacionUsuario) throws SQLException, NamingException, RemoteException;

        public boolean eliminaInformacionUsuario(int idUsuario) throws SQLException, NamingException, RemoteException;

        public ObjUsuario buscaUsuarioDeCorporativo(String idCorporativo) throws SQLException, NamingException, RemoteException;

        public ObjUsuario buscaUsuarioCorporativo(String login, String password) throws SQLException, NamingException, RemoteException;

        public int obtenerMaxId() throws SQLException, NamingException, RemoteException;

        public Hashtable obtenerUsuariosPorRegion(int idGrupo) throws SQLException, NamingException, RemoteException;

        public Vector traerTodosLosUsuarios(String tipo) throws SQLException, NamingException, RemoteException;
        
        public Vector traerTodosLosUsuariosParaGrupo(String tipo,int idGrupo) throws SQLException, NamingException, RemoteException;
}
