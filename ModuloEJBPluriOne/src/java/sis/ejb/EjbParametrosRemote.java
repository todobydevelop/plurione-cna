package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Hashtable;
import java.util.Vector;
import java.sql.ResultSet;
import javax.naming.NamingException;
import java.io.FileNotFoundException;
import sis.obj.ObjConstanteSistema;
import sis.obj.ObjParametro;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbParametrosRemote extends EJBObject {


	public void fijarParametrosDefault(int idGrupo, String imagen, String banco,
									   String cuenta, String plan) throws
		SQLException, NamingException, FileNotFoundException, RemoteException;

	public String obtenParametroComercial(int idGrupo,
										  int idTipoParametroComercial) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenerParametrosDeGrupo(int idGrupo) throws SQLException,
		NamingException, RemoteException;

    public Hashtable obtenerParametrosEtiquetas(int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public Hashtable obtenerNombresImagenes() throws SQLException,
		NamingException, RemoteException;

	public boolean actualizarParametros(Vector parametros) throws SQLException,
		NamingException, RemoteException;

    public void estableceEtiquetasTipoDeMovimientosMonexMultiplan(int idGrupo, String patrimonial, String ordinaria, String universitaria, String extraordinaria) throws SQLException, NamingException,RemoteException;

	public boolean actualizarParametro(ObjParametro objParametro) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenerCjtoParamComerciales(int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public Hashtable obtenParametrosFinancieros() throws SQLException,
		NamingException, RemoteException;

	public boolean guardaParametroFinanciero(String id, String valor) throws
		SQLException, NamingException, RemoteException;

	public boolean actualizarParametros(int idGrupo, Vector vec) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenTiposParametrosComerciales() throws SQLException,
		NamingException, RemoteException;

	public boolean agregarTipoParametroComercial(int idParametroComercial,
												 String descripcion,
												 String valorDefault) throws
		SQLException, NamingException, RemoteException;

	public boolean agregarTipoParametroComercial2(int idParametroComercial,
												  String descripcion,
												  String valorDefault) throws
		SQLException, NamingException, RemoteException;

        public Vector obtenerConstantesDePrestamos() throws SQLException, NamingException, RemoteException;

        public Hashtable obtenerConstantesDePrestamosHash() throws SQLException, NamingException, RemoteException;
        
        public void agregarTipoPrestamo(String descripcion) throws SQLException, NamingException, RemoteException;

        public void modificarTipoPrestamo(int id, String descripcion) throws SQLException, NamingException, RemoteException;
        
        public void eliminarTipoPrestamo(int id) throws SQLException, NamingException, RemoteException;

        public Hashtable obtenerConstantesDePrestamosActivos() throws SQLException, NamingException, RemoteException;

        public void registrarParametrosEtiquetas(Vector etiquetas) throws SQLException, NamingException, RemoteException;
        
        public void nuevosParametrosB() throws RemoteException, SQLException, NamingException, Exception;
        
        public void nuevosParametros2B() throws RemoteException, SQLException, NamingException, Exception;        
        
        public void nuevosParametros3B() throws RemoteException, SQLException, NamingException, Exception;
         public void nuevosParametrosValidaDispersion() throws RemoteException, SQLException, NamingException, Exception;
        
        public void complementarInformacionPlanes() throws RemoteException, SQLException, NamingException;    

        public Vector obtenerConstantesSistema() throws SQLException, NamingException, RemoteException;
        
        public void agregarConstante(String descripcion, String valor) throws SQLException, NamingException, RemoteException;

        public void modificarConstante(int id, String descripcion, String valor) throws SQLException, NamingException, RemoteException;

        public ObjConstanteSistema obtenerConstanteSistema(int id) throws SQLException, NamingException, RemoteException;
        
        public Hashtable obtenParametroComercialGrupos(int idTipoParametroComercial,int plan) throws SQLException, NamingException, RemoteException;
        
        public Hashtable obtenEmpresasActivasPorParametro() throws SQLException, NamingException, RemoteException;

}
