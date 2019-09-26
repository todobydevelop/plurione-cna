package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Hashtable;
import sis.obj.ObjCuenta;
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

public interface EjbCuentasRemote extends EJBObject {


	public int obtieneIdCuenta(int idParticipante, String plan) throws
		SQLException, NamingException, RemoteException;

	public void cambiarEstatusDeCuenta(int idCuenta, int estatus) throws
		SQLException, NamingException, RemoteException;

	public Hashtable traerDatosDeCuentas(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public ObjCuenta traerDatosDeCuenta(int idParticipante, String plan) throws
		SQLException, NamingException, RemoteException;

	public ObjCuenta traerDatosDeCuenta(String claveParticipante, int idGrupo,
										String plan) throws SQLException,
		NamingException, RemoteException;

	public Vector obtieneIdentificadoresCuentaValidos(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public int buscaIdCuentaPorClave(String claveParticipante, int idGrupo,
									 String plan) throws SQLException,
		NamingException, RemoteException;

	public int buscaIdCuentaPorId(int idParticipante, int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Hashtable traerPlanesDeParticipante(int idParticipante) throws
		SQLException, NamingException, RemoteException;

        public Hashtable traerPlanesDeParticipante(String rfc, int idGrupo, String nombre) throws SQLException, NamingException, RemoteException;

	public Vector obtenIdCuentas(Vector participantes, String plan) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenFechasIdCuentasLiquidadas(int idGrupo, int estatus,
												 int tipo, String plan) throws
		SQLException, NamingException, RemoteException;

	public int[] obtenCuentasParticipantesActivos(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenIdCuentasEstado(Vector participantes, String plan) throws
		SQLException, NamingException, RemoteException;

	public Hashtable obtenIdCuentasEstadoJubilado(int estatus, int idGrupo,
												  int plan) throws SQLException,
		NamingException, RemoteException;

	public double consultarCuentaEmpresa(int idGrupo, int tipo) throws
		SQLException, NamingException, RemoteException;

	public boolean insertarMovimientoCuentaEmpresa(int idGrupo, int tipo,
		double monto, String descripcion) throws SQLException, NamingException,
		RemoteException;

	public boolean insertarMovimientoCuentaEmpresa(int idGrupo, int tipo,
		double monto, String descripcion, long fecha) throws SQLException,
		NamingException, RemoteException;

	public void eliminaCuenta(int idCuenta) throws SQLException,
		NamingException, RemoteException;

    public Hashtable obtenerSaldosCuentasEmpresa(int idGrupo) throws SQLException, NamingException, RemoteException;

  	public int[] buscaCuentasParticipantesActivos(int idParticipante, int idGrupo) throws SQLException, NamingException, RemoteException;

    public double obtenerMontoCuentaEmpresaPorPeriodo(int idGrupo,int tipoCuenta, String tipoMovimiento, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;
    public Hashtable traerIdCuentasActivas(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;
    
    public Vector getMovsCuentaEmpresa(int idGrupo, int tipo) throws SQLException, NamingException, RemoteException;
    
    public Hashtable obtenerSaldosCuentasEmpresaPlan(int tipo,int plan) throws SQLException, NamingException, RemoteException;
    
    public int obtieneIdCuenta(String claveParticipante, String plan, int idGrupo) throws SQLException, NamingException, RemoteException;

}
