package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjBitacora;
import java.util.Vector;
import java.sql.ResultSet;
import javax.naming.NamingException;
import java.io.InputStream;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbBitacoraRemote extends EJBObject {


	public int insertaBitacora(ObjBitacora objBitacora) throws SQLException,
		NamingException, RemoteException;

	public Vector traerBitacora(int pagina, int tamanioDePagina, int idGrupo,
								long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public Vector traerBitacora(int pagina, int tamanioDePagina,
								long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public long fechaDeUltimoMovimientoBitacora(int idGrupo) throws SQLException,
		NamingException, RemoteException;

	public boolean siEncontroPagina(int pagina, int tamanioDePagina,
									int idGrupo, long fechaInicio,
									long fechaFin) throws SQLException,
		NamingException, RemoteException;

	public boolean siEncontroPagina(int pagina, int tamanioDePagina,
									long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public int traerNumeroDePaginas(int tamanioDePagina, int idGrupo,
									long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public int traerNumeroDePaginas(int tamanioDePagina, long fechaInicio,
									long fechaFin) throws SQLException,
		NamingException, RemoteException;

	public void eliminaBitacora(int idGrupo, int idBitacora) throws
		SQLException, NamingException, RemoteException;

	public int cuentaMovimientoGrupo(long fechaInicio, long fechaFinal,
									 int idGrupo, int tipoMovimiento) throws
		SQLException, NamingException, RemoteException;

	public Vector movimientoUsuario(long fechaInicio, long fechaFinal,
									int tipoUsuario, int tipoMovimiento,
									int idUsuario) throws SQLException,
		NamingException, RemoteException;

	public int[] UsuariosRepetidos(long fechaInicio, long fechaFinal,
								   int tipousuario, int tipoMovimiento) throws
		SQLException, NamingException, RemoteException;

        public String obtenerVersion() throws RemoteException;
        
        public String obtenerVersionBD() throws NamingException, SQLException, RemoteException;
        
        public String obtenerVersionIntereses() throws NamingException, SQLException, RemoteException;
        
        public String verificacionCreacionTabla() throws NamingException, SQLException, RemoteException, RemoteException;
        
        public String verificacionComponentes() throws NamingException, SQLException, RemoteException;
}
