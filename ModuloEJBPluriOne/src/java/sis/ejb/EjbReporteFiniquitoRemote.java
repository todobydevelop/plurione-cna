package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Hashtable;
import javax.naming.NamingException;
import java.util.Vector;
import sis.obj.*;
import java.util.ArrayList;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbReporteFiniquitoRemote extends EJBObject {


	public Hashtable obtenSaldosParticipanteAFecha(long fecha, int idGrupo,	String plan, int tipoUsuario, Hashtable parametros, String cadFechaInicio, String cadFechaFin,String patronClasificacion) throws NamingException, NumberFormatException,
		SQLException, RemoteException;

        public Hashtable obtenSaldosParticipanteInfo(long fecha,long fechaIni, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, String cadFechaInicio, String cadFechaFin) throws NamingException, NumberFormatException, SQLException, RemoteException;


    public Hashtable obtenSaldosParticipanteAFechaPP(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, Vector tipoDeMovimientos) throws NamingException, NumberFormatException, SQLException, RemoteException;

	public String obtenTotalesPorPeriodoPLSQL(String cadFechaInicio,
											  String cadFechaFin,
											  String cadPeriodo, int idGrupo,
											  String plan,String patronClasificacion) throws
		NamingException, NumberFormatException, SQLException, RemoteException;

    public String obtenTotalesPorPeriodoPP_PLSQL(String cadFechaInicio,
											  String cadFechaFin,
											  String cadPeriodo, int idGrupo,
											  String plan,
											  Vector tipoDeMovimientos) throws
		NamingException, NumberFormatException, SQLException, RemoteException;

	public ObjSaldosMovimientosFA obtenTotalesParticipantesArchivoReporteFA(
		String nombre) throws RemoteException;

    public ObjSaldosMovimientosPP obtenTotalesArchivoReportePP(String nombre) throws RemoteException, NamingException, SQLException;

	public Vector obtenSaldosParticipantesArchivoReporteFA(String nombre) throws
		RemoteException;

        public Hashtable obtenElementosArchivoReporteFA(String nombre, Vector periodos) throws RemoteException;

	public Vector obtenElementosArchivoReporteFA(String nombre) throws
		RemoteException;

    public Vector obtenElementosArchivoReportePP(String nombre) throws
		RemoteException;

	public ObjSaldosMovimientosFA obtenTotalesArchivoReporteFA(String nombre) throws
		RemoteException, NamingException, SQLException;

	public Vector[]
		traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro(int
		idGrupo, String plan, ArrayList arrayIds) throws SQLException,
		NamingException, RemoteException;

	public Vector[] traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion(int
		idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

	public Vector[] traerSeccionParticipantesYCuentasDeUnGrupo(int idGrupo,
		String plan, int pagInicio, int pagFinal, String patronDeClasificacion) throws SQLException,
		NamingException, RemoteException;

	public Vector[] traerSeccionParticipantesYCuentasDeUnGrupoFiltro(int
		idGrupo, String plan, int pagInicio, int pagFinal, ArrayList arrayIds) throws
		SQLException, NamingException, RemoteException;
    /* Metodo agregado por Carlos Olaguibert el dia 18 de Mayo del 2009
	 */
	/**
		 *
	 * */
    public Hashtable obtenDatosReporteAcumulados(int idGrupo, String patronClasificacion) throws NamingException,SQLException, RemoteException;

    public Hashtable obtenSaldosParticipanteActivosAFecha(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, Vector tipoDeMovimientos, String filtroNombre, String filtroClabe,String orden, String idsParticipantes) throws NamingException, NumberFormatException, SQLException, RemoteException;

    public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltroN(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consulta) throws SQLException, NamingException , RemoteException;

    public String obtenerRendimientoParticipante(int idGrupo, int idCuenta, String cadFechaInicio, String cadFechaFin) throws NamingException, NumberFormatException, SQLException, RemoteException;

    public Hashtable obtenSaldosParticipanteActivosDisp(long fecha, int idGrupo, String plan, int tipoUsuario, Hashtable parametros, Vector tipoDeMovimientos, String filtroNombre, String filtroClabe, String orden, String idsParticipantes) throws NamingException, NumberFormatException, SQLException, RemoteException;

    public Vector [] traerSeccionParticipantesYCuentasDeUnGrupo_Orden(int idGrupo, String plan, int pagInicio, int pagFinal, String patronDeClasificacion, String orden) throws SQLException, NamingException, RemoteException;

    public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String consulta,String orden) throws SQLException, NamingException, RemoteException;

    public Vector [] traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden(int idGrupo, String plan, int pagInicio, int pagFinal,ArrayList arrayIds,String orden) throws SQLException, NamingException, RemoteException;
    
    public Vector [] traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden(int idGrupo, String plan,String orden) throws SQLException, NamingException, RemoteException;

}


