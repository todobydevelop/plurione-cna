package sis.ejb;

import java.rmi.*;
import javax.ejb.*;
import java.sql.SQLException;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjSaldosMovimientosPP;
import java.util.Hashtable;
import java.util.Vector;
import javax.naming.NamingException;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import sis.obj.ObjParticipante;

/**
 * <p>Title: </p>
 * <p>Description: </p>
 * <p>Copyright: Copyright (c) 2006</p>
 * <p>Company: </p>
 * @author not attributable
 * @version 1.0
 */

public interface EjbMovimientosRemote extends EJBObject {

	public ObjSaldosMovimientosFA obtenSaldosGrupoFA(int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosPP obtenSaldosGrupoPP(int idGrupo) throws
		SQLException, NamingException, RemoteException;

        public Vector obtenSaldosMovimientosParticipantesGrupoFA(Vector cuentas) throws
                SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivos(int
		idGrupo, long fechaInicio, long fechaFin) throws SQLException,
		NamingException, RemoteException;

	public ObjSaldosMovimientosPP obtenSaldosGrupoPorPeriodoPPActivos(int
		idGrupo, long fechaInicio, long fechaFin, String estatus) throws SQLException,
		NamingException, RemoteException;

    ObjSaldosMovimientosPP obtenSaldosParticipantePorPeriodoPP(int idCuenta, int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodos(int idGrupo,
		long fechaInicio, long fechaFin, Vector tipoDeMovimientos) throws
		SQLException, NamingException, RemoteException;

	public double obtenSaldoTipoMovimiento(int idGrupo, long fechaInicio,
										   long fechaFin, int tipo) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldoAhorroGrupoPorPeriodoFALiquidados(int
		idGrupo, long fechaInicio, long fechaFin) throws SQLException,
		NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldoAhorroGrupoPorPeriodoFALiquidados(
		Vector cuentas, long fechaInicio, long fechaFin,
		Vector tipoDeMovimientos) throws SQLException, NamingException,
		RemoteException;

	public boolean existenMovimientos(int idCuenta, int idTipoMovimiento) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipanteFA(int idParticipante,
		int idGrupo) throws SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(int
		idParticipante, int idGrupo, long fechaInicio, long fechaFin,
		int idCuenta, int estatusCuenta) throws SQLException, NamingException,
		RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA(int
		idParticipante, int idGrupo, long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFAConEstatus(int
		idParticipante, int estatus, int idCuenta, int idGrupo,
		long fechaInicio, long fechaFin, Vector tipoDeMovimientos) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2(int
		idParticipante, int idGrupo, int tipoUsuario, long fechaInicio,
		long fechaFin, Hashtable parametros) throws SQLException,
		NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2(int
		idParticipante, int idGrupo, int tipoUsuario, long fechaInicio,
		long fechaFin, Hashtable parametros, String plan) throws SQLException,
		NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA3(int
		idCuenta, int tipoUsuario, long fechaInicio, long fechaFin,
		Hashtable parametros) throws SQLException, NamingException,
		RemoteException;

	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha2(int
		idCuenta, long fechaInicio, long fechaFin, Hashtable parametros,
		int idGrupo, String plan, int idParticipante) throws SQLException,
		NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3(int
		idCuenta, long fechaInicio, long fechaFin, Hashtable parametros) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA
		obtenDatosAdicionalesTotalesParticipanteConFecha(int idGrupo,
		String plan, int idParticipante) throws SQLException, NamingException,
		RemoteException;

	public double obtenSaldoParcialGrupoPorPeriodoTodos(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public double obtenSaldoParcialGrupoPorPeriodoLiquidados(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public double obtenSaldoCuentaPorTipo(int idCuenta, int idTipoMovimiento) throws
		SQLException, NamingException, RemoteException;
        
        public double obtenSaldoCuentaPorTipo(int idCuenta, int idTipoMovimiento, int idReferencia) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenTotalesParticipante(int idCuenta) throws
		SQLException, NamingException, RemoteException;

	public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha(
		PreparedStatement ps, String idCuenta, long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

	public boolean verificaMovimientosDia(int idGrupo, String plan, long fecha) throws
		SQLException, NamingException, RemoteException;


	public long obtieneMaximaFechaMovimientos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

        public long obtieneMinimaFechaMovimientos(int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

	public double obtenTotalGrupoFA(int idGrupo) throws SQLException,
		NamingException, RemoteException;

    public double obtenTotalGrupoPP(int idGrupo) throws SQLException,
		NamingException, RemoteException;
    public double obtenTotalGrupoPP(int idGrupo, long fechaLimite) throws SQLException,
		NamingException, RemoteException;
    public double obtenTotalGrupoPP(int idGrupo, long fechaLimite, int idCuenta) throws SQLException,
		NamingException, RemoteException;

	public Hashtable obtieneSaldosCuentasFA(long fecha, int idGrupo, String plan, String tiposMovimientosAExcluir) throws Exception, RemoteException;

        public Hashtable obtieneSaldosCuentasFA_2(long fecha, int idGrupo, String plan, String tiposMovimientosAExcluir) throws Exception, RemoteException;

	public void repartePremioAlAhorro(long fecha, int idGrupo, String plan,
									  double monto) throws Exception,
		RemoteException;

	public Hashtable obtieneSaldosCuentasFA2(long fecha, int idGrupo,
											 String plan, int idCuenta) throws
		Exception, RemoteException;

	public long fechaDeUltimoMovimientoPorEmpresaPorPlan(int idGrupo,
		String plan) throws SQLException, NamingException, RemoteException;

	public long fechaDeUltimoMovimientoGeneral() throws SQLException,
		NamingException, RemoteException;

	public long fechaDeUltimoMovimientoParticipante(int idCuenta) throws
		SQLException, NamingException, RemoteException;
        
	public double ultimoMontoEspecificado(int idCuenta, int tipo) throws
		SQLException, NamingException, RemoteException;

	public double obtenSaldoParcial(PreparedStatement ps, String idCuenta,
									int tipo, long fechaInicio, long fechaFin) throws
		SQLException, RemoteException;

	public Vector obtenDepositosFA() throws SQLException, NamingException,
		RemoteException;

	public Vector obtenDepositosNoAplicadosFA() throws SQLException,
		NamingException, RemoteException;

	public boolean obtenExistenciaMovimientoGrupoPorTipo(int idGrupo,
		String plan, int tipoMovimiento) throws SQLException, NamingException,
		RemoteException;

	public Vector obtenMovimientosPorTipos(int tipoMovimiento,
										   int tipoMovimiento2) throws
		SQLException, NamingException, RemoteException;

	public Vector obtenParticipantesConMovimientosExtraordinarios(int idGrupo) throws
		SQLException, NamingException, RemoteException;

	public boolean insertaMovimientosACuentas(Vector cuentas, int tipoMovimiento, long fecha, double monto)
                throws SQLException, NamingException, RemoteException;

        public boolean insertaMovimientosACuentasFA(long fecha, Vector vectorObjSaldosMovimientosFA, double cantidad, int tipoSaldo, double saldos, int tipoComision)
                throws SQLException, NamingException, RemoteException;

	public int obtenCantidadDeVecesOcurridoMovimiento(int idCuenta,
		int tipoMovimiento) throws SQLException, NamingException,
		RemoteException;

	public double obtenerSaldoBeneficiario(int idCuenta, int tipoMovimiento,
										   int idBeneficiario) throws
		SQLException, NamingException, RemoteException;

	public boolean transfiereTipoMovimientoOrigenDestino(int idCuenta,
		int tipoMovimientoOrigen, int tipoMovimientoDestino) throws
		SQLException, NamingException, RemoteException;

	public boolean transfiereTipoMovimientoOrigenDestino(int idCuenta,
		int tipoMovimientoOrigen, int tipoMovimientoDestino, long fecha) throws
		SQLException, NamingException, RemoteException;

	public void insertaMovimiento(long fecha, int idCuenta,
								  int idTipoMovimiento, double monto,
								  double saldo) throws SQLException,
		RemoteException;

	public String transfiereDeParticipanteAParticipante(String plan,
		int idParticipanteOrigen, int idParticipanteDestino,
		int tipoMovimientoOrigen, int tipoMovimientoDestino, double monto,
		long fecha) throws SQLException, NamingException, RemoteException;

	public String transfiereDeParticipanteATodosLosParticipantesActivos(int
		idGrupo, String plan, int idParticipanteOrigen,
		int tipoMovimientoOrigen, int tipoMovimientoDestino, double monto,
						long fecha, boolean incluirOrigen) throws SQLException,
		NamingException, RemoteException;

	public String transfiereDeParticipanteACuentaEmpresa(int idGrupo,
		String plan, int idParticipante, int tipoMovimientoOrigen,
		int tipoCuentaEmpresa, double monto, long fecha, String descripcion) throws
		SQLException, NamingException, RemoteException;

	public String transfiereDeTodosLosParticipantesAUnParticipante(int idGrupo,
		String plan, int idParticipanteDestino, int tipoMovimientoOrigen,
		int tipoMovimientoDestino, double monto, long fecha,
		boolean incluirDestino) throws SQLException, NamingException,
		RemoteException;

	public String transfiereDeTodosLosParticipantesATodosLosParticipantes(int
		idGrupo, String plan, int tipoMovimientoOrigen,
		int tipoMovimientoDestino, double monto, long fecha) throws
		SQLException, NamingException, RemoteException;

	public String transfiereDeTodosLosParticipantesACuentaEmpresa(int idGrupo,
		String plan, int tipoMovimientoOrigen, int tipoCuentaEmpresa,
		double monto, long fecha, String descripcion) throws SQLException,
		NamingException, RemoteException;

	public String transfiereDeCuentaEmpresaATodosLosParticipantes(int idGrupo,
		String plan, int tipoCuentaEmpresa, int tipoMovimientoDestino,
		double monto, long fecha, String descripcion) throws SQLException,
		NamingException, RemoteException;

	public String transfiereDeCuentaEmpresaAParticipante(int idGrupo,
		String plan, int idParticipante, int tipoCuentaEmpresa,
		int tipoMovimientoDestino, double monto, String descripcion, long fecha) throws
		SQLException, NamingException, RemoteException;

	public String transfiereDeCuentaEmpresaACuentaEmpresa(int idGrupo,
		String plan, int tipoCuentaEmpresaOrigen, int tipoCuentaEmpresaDestino,
		double monto, String descripcion, long fecha) throws SQLException,
		NamingException, RemoteException;

	public void traspasaCuentaVirtualCuentaParticipante(int idCuentaVirtual,
		int idCuentaParticipante, double monto, double intereses, long fecha) throws
		SQLException, NamingException, RemoteException;

	public Vector obtieneTipoDeMovimientos(int idGrupo, String plan) throws
		SQLException, NamingException, RemoteException;

	public int obtenCantidadDeVecesOcurridoMovimiento(int idCuenta,
		int tipoMovimiento, long fechaInicio, long fechaFinal) throws
		SQLException, NamingException, RemoteException;

	public boolean asignaMovimientosACuenta(int idCuentaAnterior,
											int idCuentaNueva) throws
		NamingException, RemoteException;

	public int traerNumeroDePaginasDepositosExtraordinarios(int tamanioDePagina,
		int idGrupo, String plan) throws SQLException, NamingException,
		RemoteException;

	public Vector traerTodosParticipantesGrupoPaginado(int idGrupo, String plan,
		String orden) throws SQLException, NamingException, RemoteException;

	public boolean ajustaIntPrestamoParticipantes(Vector participantes,
												  long fecha, int idGrupo,
												  String plan) throws
		SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosPP obtenTotalesParticipantePP(int idCuenta) throws
		SQLException, NamingException, RemoteException;

    public Hashtable obtenerSumaSaldoDeParticipantesMovsEspecificos(int idGrupo,String movimientos) throws SQLException, NamingException, RemoteException;

    public double obtenerSumaSaldoDeParticipanteMovsEspecificos(int idParticipante,String movimientos) throws SQLException, NamingException,RemoteException;
    
    public Vector obtenMovimientosPorParticipanteYTipo(long fechaInicio, long fechaFin, String[] tiposMovimiento, double montoMinimo, double montoMaximo, double saldoMinimo, double saldoMaximo, int idGrupo, String plan) throws SQLException, RemoteException, NumberFormatException, NamingException;
    
    public Vector obtenMovimientosPorParticipanteYTipo(long fechaInicio, long fechaFin, String[] tiposMovimiento, double montoMinimo, double montoMaximo, int idGrupo, String plan, String claveParticipante) throws SQLException, RemoteException, NumberFormatException, NamingException;

    public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2(int[] idParticipantes,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3(int[] idCuentas, long fechaInicio, long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA_detalleMovs(int
		idParticipante, int idGrupo, long fechaInicio, long fechaFin, int idUsuario) throws
		SQLException, NamingException, RemoteException;

    public Hashtable obtenSaldosParticipantesFA(Vector participantes, int idGrupo) throws SQLException, NamingException, RemoteException;

    public void insertarMovimientosInformativos(Vector movimientosInformativos, long fecha) throws RemoteException, NamingException, RemoteException;
    public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3Info(int[] idCuentas, long fechaInicio, long fechaFin, Hashtable parametros) throws SQLException, NamingException , RemoteException;
    public ObjSaldosMovimientosFA obtenTotalesParticipanteConFecha3Info(int idCuenta, long fechaInicio, long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException;
    public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2Info(int[] idParticipantes,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException;
    public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2Info(int idParticipante,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros) throws SQLException, NamingException, RemoteException;
    public ObjSaldosMovimientosFA obtenSaldosParticipantePorPeriodoFA2Info(int idParticipante,int idGrupo, int tipoUsuario, long fechaInicio,long fechaFin, Hashtable parametros,String plan) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenTotalesParticipanteConRefPrestamo(int idCuenta, int idReferencia,long fechaInicio,long fechaFin) throws SQLException, NamingException, RemoteException;
    public ObjSaldosMovimientosFA obtenTotalesParticipanteConRefPrestamo(int idCuenta, int idReferencia) throws SQLException, NamingException, RemoteException;

    public void actualizarSaldoACero() throws SQLException, RemoteException, NumberFormatException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosReporte(int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

    public double obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte(int idGrupo,
		int idTipoMovimiento, long fechaInicio, long fechaFin) throws
		SQLException, NamingException, RemoteException;

    public double obtenerSaldoPorMovimiento(int idGrupo, long fechaInicio, long fechaFin, int tipo) throws SQLException, NamingException, RemoteException;

    public void comisionesPorCSV(int idGrupo, Vector elementoComisionesTemp, long fecha, String plan) throws SQLException, NamingException, RemoteException;

    public ArrayList detalleMovomientosParticipante(int idParticipante, int idGrupo, String tipoMovimientos) throws SQLException, NamingException, RemoteException;

    public Vector guardarHistoricoAjusteRetroactivos(int idParticipante, int tipo, double monto, long fechaAnterior,long fechaNueva, int idGrupo) throws SQLException, NamingException, RemoteException;

    public Vector guardarHistoricoRetroactivos(int tipo, long fechaAnterior,long fechaNueva, int idGrupo) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenTotalesParticipanteCFecha(int idCuenta,long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenTotalesParticipanteConRefPrestamoYF(int idCuenta, int idReferencia,long fecha) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenTotalesParticipanteYF(int idCuenta,long fecha) throws SQLException, NamingException, RemoteException;

    public Vector guardarHistoricoAjusteRetroactivosCSV(Vector participantes, int idGrupo, String plan) throws SQLException, NamingException, RemoteException;

    public double obtenerSaldoHistoricosPeriodo(long fechaIni, long fechafin,int idParticipante, int idGrupo) throws SQLException, NamingException, RemoteException;

    public double obtenerSaldoHistoricosYActivosPeriodo(long fechaIni, long fechafin,int idParticipante, int idGrupo) throws SQLException, NamingException, RemoteException;

    public double obtenerSaldoHistoricosaFecha(long fecha, int idCuenta, int idGrupo) throws SQLException, NamingException, RemoteException;

    public double obtenerSaldoHistoricosaGrupo(long fecha,int idGrupo,int estatus) throws SQLException, NamingException, RemoteException;

    public long obtenerFechaMovEnPeriodo(long fechaIni,long fechaFin,int idParticipante,int idGrupo,int tipo) throws SQLException, NamingException, RemoteException;
    public long obtenerFechaPrimerMovimiento(int idParticipante, int idGrupo, int tipo) throws SQLException, NamingException, RemoteException;
    public long obtenerFechaUltimoMovimiento(int idParticipante, int idGrupo, int tipo) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosSegReporte(int idGrupo, long fechaInicio, long fechaFin, String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public double obtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg(int idGrupo,int idTipoMovimiento, long fechaInicio, long fechaFin, String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public double obtenSaldoParcialGrupoPorPeriodoTodosSeg(int idGrupo,int idTipoMovimiento, long fechaInicio, long fechaFin, String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFATodosSeg(int idGrupo, long fechaInicio, long fechaFin, Vector tipoDeMovimientos,String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosSeg(int idGrupo, long fechaInicio, long fechaFin,String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosYL(int idGrupo, long fechaInicio, long fechaFin) throws SQLException, NamingException, RemoteException;

    public ObjSaldosMovimientosFA obtenSaldosGrupoPorPeriodoFAActivosYLSeg(int idGrupo, long fechaInicio, long fechaFin,String patronClasificacion) throws SQLException, NamingException, RemoteException;

    public double obtenTotalGrupoFASeg(int idGrupo, String segmentacion) throws SQLException,NamingException, RemoteException;

    public double obtenTotalGrupoFAFechaDefinida(int idGrupo, long fecha) throws SQLException, NamingException, RemoteException;

    public double obtenTotalGrupoFAFechaDefinidaMod(int idGrupo, long fecha, String plan) throws SQLException, NamingException, RemoteException;

    public Hashtable obtieneSaldosCuentasFADev(long fecha, int idGrupo, String plan, String tiposMovimientosAExcluir) throws Exception, RemoteException;

    public long getFechaPrestamo(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException;
    public double getMontoPrestamoSolicitado(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException;
    public double getMontoInteresGeneradoPrestamo(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException;
    public ObjParticipante buscaParticipanteConIdCuenta(int idParticipante) throws SQLException, NamingException, RemoteException;
    public Vector getPagosAPrestamo(int idCuenta, int idPrestamo) throws SQLException, NamingException, RemoteException;
    public boolean tienePrestamoEnElMismoDiaDispersion(int idParticipante) throws SQLException, NamingException, RemoteException;
    public boolean tieneLiquidacionDispersion(int idParticipante) throws SQLException, NamingException, RemoteException;
    public ObjSaldosMovimientosFA obtenCantidadDeVecesOcurridoMovimientoFA(int idCuenta, long fecha1, long fecha2)throws SQLException, NamingException, RemoteException;
    public double obtenTotalGrupoFAFechaDefinidaModClasificacion(int idGrupo, long fecha, String plan, String patronClasificacion) throws SQLException, NamingException, RemoteException;
    public Hashtable countPagosPrestamos (int idGrupo, String plan) throws RemoteException;
    
    public Vector obtenSaldosMovimientosParticipantesGrupoPP(Vector cuentas) throws SQLException, NamingException, RemoteException;
    
    public boolean insertaMovimientosACuentasPP(long fecha, Vector vectorObjSaldosMovimientosPP, double cantidad, int tipoSaldo, double saldos, int tipoComision) throws SQLException, NamingException, RemoteException;

    public double getTotalMovimientoPrestamos(int idParticipante, int idGrupo, int idPrestamo, int tipoBusqueda) throws SQLException, NamingException, RemoteException;
    
    public Hashtable obtenTotalesGrupoFA(int plan) throws SQLException, NamingException, RemoteException;

}