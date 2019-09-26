package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Date;
import java.util.Vector;
import java.sql.ResultSet;
import javax.naming.NamingException;
import sis.obj.ObjResultadoLiquidacion;
import java.util.Hashtable;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbLiquidacionesRemote extends EJBObject {


	public ObjResultadoLiquidacion liquidarParticipante(int idCuenta,
		Date fecha, int idPlan, double monto, double comision,
		boolean conIntereses, int tipoLiquidacion, int idGrupo,
		Hashtable parametros) throws SQLException, NamingException,
		RemoteException;

	public long obtenFechaLiquidacion(int idCuenta) throws SQLException,
		NamingException, RemoteException;

	public double verSaldoTransito(int idEmpresa, int idPlan) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenerParticipantesTransito(int idEmpresa, int idPlan) throws
		SQLException, NamingException, RemoteException;

	public boolean retiraTransitoParticipantes(int cuenta, int idPlan) throws
		SQLException, NamingException, RemoteException;

	public void insertaMovimientoLquidacionInteres(long fecha, int idCuenta,
		int idTipoMovimiento, String monto, String saldo) throws SQLException,
		RemoteException;

    public ObjResultadoLiquidacion liquidarParticipantePensiones(int idCuenta,
                                                     java.util.Date fecha,
                                                     double liquidacionAEB,
                                                     double liquidacionAEAL,
                                                     double liquidacionIAEBL,
                                                     double liquidacionIAEAL,
                                                     double aportacionesEmleado,
                                                     double interesesEmpleado,
                                                     double comision, double comisionAdministracion,
                                                     boolean conIntereses,
                                                     int tipoLiquidacion,
                                                     int idGrupo,
                                                     Hashtable parametros)
                          throws SQLException, NamingException, RemoteException;

    public Hashtable aplicarDispersiones2(String lista[],String monto[], String conComision, int idGrupo, int idUsuario, String tipoLiq, String tipo) throws Exception, RemoteException;
}
