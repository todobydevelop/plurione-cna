package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import java.util.Vector;
import java.sql.ResultSet;
import javax.naming.NamingException;
import java.sql.Statement;
import java.sql.PreparedStatement;
import sis.obj.ObjSaldosMovimientosFA;
import java.util.Hashtable;
import java.util.List;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */
public interface EjbInteresesRemote extends EJBObject {

    public String calcularInteresesFAPLSQL(int idGrupo, long fecha, Vector datosIntereses, int diferencia, String plan, String tempFondo, String divisor, String divisorAnterior) throws SQLException, RemoteException, NamingException;

    public void calcularInteresesFA(int idGrupo, long fecha,Vector datosIntereses, int diferencia,String plan,String segmentarPrestamos) throws SQLException,NamingException, RemoteException;

    public void calcularInteresesFADeLiquidacion(int idGrupo, long fecha, double interesARepartir, String plan, int tipo) throws SQLException, NamingException, RemoteException;

    public void repartirInteresesDeUnParticipanteATodos(int idGrupo, int idCuenta, long fecha, double interesARepartir, String plan, int tipoOrigen, int tipoDestino) throws SQLException, NamingException, RemoteException;

    public boolean calcularInteresesPP(int idGrupo, long fecha, Vector datosIntereses) throws SQLException, NamingException, RemoteException;

    public void calculaInteresFALiquidacion(PreparedStatement ps, long fecha, String idCuenta, double interes, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros, int tipo) throws SQLException, NamingException, RemoteException;

    public void reparteInteresPorTipo(PreparedStatement ps, long fecha, String idCuenta, double interes, ObjSaldosMovimientosFA saldosParticipante, double divisor, Hashtable parametros, int tipo) throws SQLException, NamingException, RemoteException;

    public long obtenUltimaFechaDeCalculoDeIntereses(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public long obtenFechaAnteriorDeCalculoDeIntereses(int idGrupo, String plan, long fecha) throws SQLException, NamingException, RemoteException;

    public long obtenUltimaFechaDeMovimientos(int idGrupo) throws SQLException, NamingException, RemoteException;

    public void interesesPorCSV(int idGrupo, Vector elementoInteresesTemp, long fecha, String plan) throws SQLException, NamingException, RemoteException;

    public Vector obtenTotalesFondoFA(int idGrupo, String plan, int ajuste) throws SQLException, RemoteException, NamingException;

    public Vector obtenTotalesFondoPP(int idGrupo, String plan) throws SQLException, RemoteException, NamingException;

    public double obtenTotalTotal(int idGrupo, String plan) throws SQLException, RemoteException, NamingException;

    public double obtenSaldoParcial(ResultSet rst, PreparedStatement ps, String idCuenta, int tipo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

    public void insertaMontoIntereses(Statement stmt, int idGrupo, String plan, long fecha, double monto) throws SQLException, RemoteException;

    public void insertaMontoIntereses(int idGrupo, String plan, long fecha, double monto) throws SQLException, NamingException, RemoteException;

    public double traerUltimoMontoIntereses(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public String calcularInteresesPPPLSQL(int idGrupo, long fecha, List totalesFondo, String plan,double comisionAdministracion) throws SQLException, RemoteException, NamingException;

    public double obtenerSaldoFechaVW_FAHO_SALDO(long fecha, String contrato) throws SQLException, RemoteException, NamingException;

    public void quitarInteresesDePrestamoYSusRecibidos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public void quitarPrepagos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public void recalcularInteresesDePrestamo(int idGrupo, String plan, String periodicidad, int intento, long fechaMes,long fechaInicial) throws SQLException, NamingException, RemoteException;

    public Vector corregirInteresesTasaFijaSobreSaldosInsolutos(int idGrupo, String plan, long fechaInicial,long fechaFinal) throws SQLException, NamingException, RemoteException;

    public void recalcularInteresesParticipante(int idParticipante,int idGrupo, Vector fechasACalcular,String plan) throws SQLException, NamingException, RemoteException;

    public void recalcularInteresesEmpresa(int idGrupo, long fechaRecalculo, String plan) throws SQLException, NamingException, RemoteException;

    public double calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF(long fecha,int idGrupo, Hashtable parametros, int diferencia,String []mecanicaIntereses, Vector participantesConPrestamo,String plan) throws SQLException, NamingException, RemoteException;

    public void recalcularInteresesEmpresaPorDia(int idGrupo, long fechaRecalculo, String plan) throws SQLException, NamingException, RemoteException;

    public boolean recalcularInteresesEmpresaDiarios(int idGrupo, long fechaRecalculo, String plan) throws SQLException, NamingException, RemoteException;

    public double obtenerSaldoConEspecificaciones(String parametroSeleccionado, ObjSaldosMovimientosFA osmfa) throws RemoteException;

    public void cobraSeguros(long fecha, int idGrupo,sis.ejb.EjbCuentasRemote ejbCuentasRemote, String plan) throws SQLException, NamingException, RemoteException;

    public double obtenerTasaDiaria(String periodicidad, double tasaParametro, double diasPorAnio) throws RemoteException;

    public void recalcularInteresesParticipanteCSV(Vector participantes,int idGrupo, String plan,Vector fechasACalcular) throws SQLException, NamingException,RemoteException;

    public int numeroDias(String periodicidad, double diasPorAnio)throws RemoteException;

    public void calcularInteresesFADev(int idGrupo, long fecha,double interes,String plan) throws SQLException, NamingException, RemoteException;

    public void interesesPorCSVPP(int idGrupo, Vector elementoInteresesTemp, long fecha) throws SQLException, NamingException, RemoteException;

    public String interesesPorCSV_PlSQL(int idGrupo, String nombreArchivo, long fecha, String plan) throws SQLException, NamingException, RemoteException ;
}
