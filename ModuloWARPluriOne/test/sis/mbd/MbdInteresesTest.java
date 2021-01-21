/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Hashtable;
import java.util.List;
import java.util.Vector;
import junit.framework.TestCase;
import sis.ejb.EjbCuentasRemote;
import sis.obj.ObjDetalleFondo;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjSaldosMovimientosPP;

/**
 *
 * @author LENOVO
 */
public class MbdInteresesTest extends TestCase {
    
    public MbdInteresesTest(String testName) {
        super(testName);
    }
    
    @Override
    protected void setUp() throws Exception {
        super.setUp();
    }
    
    @Override
    protected void tearDown() throws Exception {
        super.tearDown();
    }

    /**
     * Test of calcularInteresesFAPLSQL method, of class MbdIntereses.
     */
    public void testCalcularInteresesFAPLSQL() throws Exception {
        System.out.println("calcularInteresesFAPLSQL");
        int idGrupo = 0;
        long fecha = 0L;
        Vector datosIntereses = null;
        int diferencia = 0;
        String plan = "";
        String tempFondo = "";
        String divisor = "";
        String divisorAnterior = "";
        MbdIntereses instance = new MbdIntereses();
        String expResult = "";
        String result = instance.calcularInteresesFAPLSQL(idGrupo, fecha, datosIntereses, diferencia, plan, tempFondo, divisor, divisorAnterior);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoConEspecificaciones method, of class MbdIntereses.
     */
    public void testObtenerSaldoConEspecificaciones() {
        System.out.println("obtenerSaldoConEspecificaciones");
        String parametroSeleccionado = "";
        ObjSaldosMovimientosFA osmfa = null;
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.obtenerSaldoConEspecificaciones(parametroSeleccionado, osmfa);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerTasaDiaria method, of class MbdIntereses.
     */
    public void testObtenerTasaDiaria() {
        System.out.println("obtenerTasaDiaria");
        String periodicidad = "";
        double tasaParametro = 0.0;
        double diasPorAnio = 0.0;
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.obtenerTasaDiaria(periodicidad, tasaParametro, diasPorAnio);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calcularInteresesFA method, of class MbdIntereses.
     */
    public void testCalcularInteresesFA() throws Exception {
        System.out.println("calcularInteresesFA");
        int idGrupo = 0;
        long fecha = 0L;
        Vector datosIntereses = null;
        int diferencia = 0;
        String plan = "";
        String segmentarPrestamos = "";
        MbdIntereses instance = new MbdIntereses();
        instance.calcularInteresesFA(idGrupo, fecha, datosIntereses, diferencia, plan, segmentarPrestamos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cobraSeguros method, of class MbdIntereses.
     */
    public void testCobraSeguros() throws Exception {
        System.out.println("cobraSeguros");
        long fecha = 0L;
        int idGrupo = 0;
        EjbCuentasRemote ejbCuentasRemote = null;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.cobraSeguros(fecha, idGrupo, ejbCuentasRemote, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of repartirInteresesDePrestamoFA method, of class MbdIntereses.
     */
    public void testRepartirInteresesDePrestamoFA() throws Exception {
        System.out.println("repartirInteresesDePrestamoFA");
        Hashtable parametros = null;
        int idGrupo = 0;
        Vector cuentasPositivas = null;
        long fecha = 0L;
        long fecha2 = 0L;
        String plan = "";
        double saldoTotalCuentasPositivas = 0.0;
        double saldoTotalCuentasPositivasTempN = 0.0;
        double saldoTotalCuentasSinPrestamo = 0.0;
        double saldoAcumuladoSoloAportaciones = 0.0;
        Vector datosIntereses = null;
        int diferencia = 0;
        String[] mecanicaIntereses = null;
        PreparedStatement ps = null;
        String segmentarPrestamos = "";
        MbdIntereses instance = new MbdIntereses();
        instance.repartirInteresesDePrestamoFA(parametros, idGrupo, cuentasPositivas, fecha, fecha2, plan, saldoTotalCuentasPositivas, saldoTotalCuentasPositivasTempN, saldoTotalCuentasSinPrestamo, saldoAcumuladoSoloAportaciones, datosIntereses, diferencia, mecanicaIntereses, ps, segmentarPrestamos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calcularInteresesFADeLiquidacion method, of class MbdIntereses.
     */
    public void testCalcularInteresesFADeLiquidacion() throws Exception {
        System.out.println("calcularInteresesFADeLiquidacion");
        int idGrupo = 0;
        long fecha = 0L;
        double interesARepartir = 0.0;
        String plan = "";
        int tipo = 0;
        MbdIntereses instance = new MbdIntereses();
        instance.calcularInteresesFADeLiquidacion(idGrupo, fecha, interesARepartir, plan, tipo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of repartirInteresesDeUnParticipanteATodos method, of class MbdIntereses.
     */
    public void testRepartirInteresesDeUnParticipanteATodos() throws Exception {
        System.out.println("repartirInteresesDeUnParticipanteATodos");
        int idGrupo = 0;
        int idCuenta = 0;
        long fecha = 0L;
        double interesARepartir = 0.0;
        String plan = "";
        int tipoOrigen = 0;
        int tipoDestino = 0;
        MbdIntereses instance = new MbdIntereses();
        instance.repartirInteresesDeUnParticipanteATodos(idGrupo, idCuenta, fecha, interesARepartir, plan, tipoOrigen, tipoDestino);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calcularInteresesPP method, of class MbdIntereses.
     */
    public void testCalcularInteresesPP() throws Exception {
        System.out.println("calcularInteresesPP");
        int idGrupo = 0;
        long fecha = 0L;
        Vector datosIntereses = null;
        MbdIntereses instance = new MbdIntereses();
        boolean expResult = false;
        boolean result = instance.calcularInteresesPP(idGrupo, fecha, datosIntereses);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calculaInteresPorTipoMovimientoParaEsteFondoFA method, of class MbdIntereses.
     */
    public void testCalculaInteresPorTipoMovimientoParaEsteFondoFA() throws Exception {
        System.out.println("calculaInteresPorTipoMovimientoParaEsteFondoFA");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        ObjDetalleFondo detalleFondo = null;
        ObjSaldosMovimientosFA saldosParticipante = null;
        double divisor = 0.0;
        Hashtable parametros = null;
        MbdIntereses instance = new MbdIntereses();
        instance.calculaInteresPorTipoMovimientoParaEsteFondoFA(ps, fecha, idCuenta, detalleFondo, saldosParticipante, divisor, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calculaInteresFALiquidacion method, of class MbdIntereses.
     */
    public void testCalculaInteresFALiquidacion() throws Exception {
        System.out.println("calculaInteresFALiquidacion");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        double interes = 0.0;
        ObjSaldosMovimientosFA saldosParticipante = null;
        double divisor = 0.0;
        Hashtable parametros = null;
        int tipo = 0;
        MbdIntereses instance = new MbdIntereses();
        instance.calculaInteresFALiquidacion(ps, fecha, idCuenta, interes, saldosParticipante, divisor, parametros, tipo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of reparteInteresPorTipo method, of class MbdIntereses.
     */
    public void testReparteInteresPorTipo() throws Exception {
        System.out.println("reparteInteresPorTipo");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        double interes = 0.0;
        ObjSaldosMovimientosFA saldosParticipante = null;
        double divisor = 0.0;
        Hashtable parametros = null;
        int tipo = 0;
        MbdIntereses instance = new MbdIntereses();
        instance.reparteInteresPorTipo(ps, fecha, idCuenta, interes, saldosParticipante, divisor, parametros, tipo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFA method, of class MbdIntereses.
     */
    public void testCalculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFA() throws Exception {
        System.out.println("calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFA");
        long fecha = 0L;
        int idGrupo = 0;
        Hashtable parametros = null;
        int diferencia = 0;
        String[] mecanicaIntereses = null;
        Vector participantesConPrestamo = null;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFA(fecha, idGrupo, parametros, diferencia, mecanicaIntereses, participantesConPrestamo, plan);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF method, of class MbdIntereses.
     */
    public void testCalculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF() throws Exception {
        System.out.println("calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF");
        long fecha = 0L;
        int idGrupo = 0;
        Hashtable parametros = null;
        int diferencia = 0;
        String[] mecanicaIntereses = null;
        Vector participantesConPrestamo = null;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.calculaInteresDePrestamosPorTipoMovimientoParaEsteFondoFAYF(fecha, idGrupo, parametros, diferencia, mecanicaIntereses, participantesConPrestamo, plan);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of numeroDias method, of class MbdIntereses.
     */
    public void testNumeroDias() {
        System.out.println("numeroDias");
        String periodicidad = "";
        double diasPorAnio = 0.0;
        MbdIntereses instance = new MbdIntereses();
        int expResult = 0;
        int result = instance.numeroDias(periodicidad, diasPorAnio);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calculaInteresPorTipoMovimientoParaEsteFondoPP method, of class MbdIntereses.
     */
    public void testCalculaInteresPorTipoMovimientoParaEsteFondoPP() throws Exception {
        System.out.println("calculaInteresPorTipoMovimientoParaEsteFondoPP");
        PreparedStatement ps2 = null;
        long fecha = 0L;
        String idCuenta = "";
        ObjDetalleFondo detalleFondo = null;
        ObjSaldosMovimientosPP saldosParticipante = null;
        MbdIntereses instance = new MbdIntereses();
        instance.calculaInteresPorTipoMovimientoParaEsteFondoPP(ps2, fecha, idCuenta, detalleFondo, saldosParticipante);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenUltimaFechaDeCalculoDeIntereses method, of class MbdIntereses.
     */
    public void testObtenUltimaFechaDeCalculoDeIntereses() throws Exception {
        System.out.println("obtenUltimaFechaDeCalculoDeIntereses");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        long expResult = 0L;
        long result = instance.obtenUltimaFechaDeCalculoDeIntereses(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenFechaAnteriorDeCalculoDeIntereses method, of class MbdIntereses.
     */
    public void testObtenFechaAnteriorDeCalculoDeIntereses() throws Exception {
        System.out.println("obtenFechaAnteriorDeCalculoDeIntereses");
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        MbdIntereses instance = new MbdIntereses();
        long expResult = 0L;
        long result = instance.obtenFechaAnteriorDeCalculoDeIntereses(idGrupo, plan, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenUltimaFechaDeMovimientos method, of class MbdIntereses.
     */
    public void testObtenUltimaFechaDeMovimientos() throws Exception {
        System.out.println("obtenUltimaFechaDeMovimientos");
        int idGrupo = 0;
        MbdIntereses instance = new MbdIntereses();
        long expResult = 0L;
        long result = instance.obtenUltimaFechaDeMovimientos(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of interesesPorCSV method, of class MbdIntereses.
     */
    public void testInteresesPorCSV() throws Exception {
        System.out.println("interesesPorCSV");
        int idGrupo = 0;
        Vector elementoInteresesTemp = null;
        long fecha = 0L;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.interesesPorCSV(idGrupo, elementoInteresesTemp, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of interesesPorCSVPP method, of class MbdIntereses.
     */
    public void testInteresesPorCSVPP() throws Exception {
        System.out.println("interesesPorCSVPP");
        int idGrupo = 0;
        Vector elementoInteresesTemp = null;
        long fecha = 0L;
        MbdIntereses instance = new MbdIntereses();
        instance.interesesPorCSVPP(idGrupo, elementoInteresesTemp, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesFondoFA method, of class MbdIntereses.
     */
    public void testObtenTotalesFondoFA() throws Exception {
        System.out.println("obtenTotalesFondoFA");
        int idGrupo = 0;
        String plan = "";
        int ajuste = 0;
        MbdIntereses instance = new MbdIntereses();
        Vector expResult = null;
        Vector result = instance.obtenTotalesFondoFA(idGrupo, plan, ajuste);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesFondoPP method, of class MbdIntereses.
     */
    public void testObtenTotalesFondoPP() throws Exception {
        System.out.println("obtenTotalesFondoPP");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        Vector expResult = null;
        Vector result = instance.obtenTotalesFondoPP(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalTotal method, of class MbdIntereses.
     */
    public void testObtenTotalTotal() throws Exception {
        System.out.println("obtenTotalTotal");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.obtenTotalTotal(idGrupo, plan);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcial method, of class MbdIntereses.
     */
    public void testObtenSaldoParcial() throws Exception {
        System.out.println("obtenSaldoParcial");
        ResultSet rst = null;
        PreparedStatement ps = null;
        String idCuenta = "";
        int tipo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcial(rst, ps, idCuenta, tipo, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimiento method, of class MbdIntereses.
     */
    public void testInsertaMovimiento() throws Exception {
        System.out.println("insertaMovimiento");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        int idTipoMovimiento = 0;
        double monto = 0.0;
        double saldo = 0.0;
        MbdIntereses instance = new MbdIntereses();
        instance.insertaMovimiento(ps, fecha, idCuenta, idTipoMovimiento, monto, saldo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientoConId method, of class MbdIntereses.
     */
    public void testInsertaMovimientoConId() throws Exception {
        System.out.println("insertaMovimientoConId");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        int idTipoMovimiento = 0;
        double monto = 0.0;
        double idReferencia = 0.0;
        MbdIntereses instance = new MbdIntereses();
        instance.insertaMovimientoConId(ps, fecha, idCuenta, idTipoMovimiento, monto, idReferencia);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientoConIdH method, of class MbdIntereses.
     */
    public void testInsertaMovimientoConIdH() throws Exception {
        System.out.println("insertaMovimientoConIdH");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        int idTipoMovimiento = 0;
        double monto = 0.0;
        double idReferencia = 0.0;
        MbdIntereses instance = new MbdIntereses();
        instance.insertaMovimientoConIdH(ps, fecha, idCuenta, idTipoMovimiento, monto, idReferencia);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenUltimoSaldoPorMovimiento method, of class MbdIntereses.
     */
    public void testObtenUltimoSaldoPorMovimiento() throws Exception {
        System.out.println("obtenUltimoSaldoPorMovimiento");
        ResultSet rst = null;
        Statement stmt = null;
        int idCuenta = 0;
        int tipo = 0;
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.obtenUltimoSaldoPorMovimiento(rst, stmt, idCuenta, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMontoIntereses method, of class MbdIntereses.
     */
    public void testInsertaMontoIntereses_5args() throws Exception {
        System.out.println("insertaMontoIntereses");
        Statement stmt = null;
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        double monto = 0.0;
        MbdIntereses instance = new MbdIntereses();
        instance.insertaMontoIntereses(stmt, idGrupo, plan, fecha, monto);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMontoIntereses method, of class MbdIntereses.
     */
    public void testInsertaMontoIntereses_4args() throws Exception {
        System.out.println("insertaMontoIntereses");
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        double monto = 0.0;
        MbdIntereses instance = new MbdIntereses();
        instance.insertaMontoIntereses(idGrupo, plan, fecha, monto);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerUltimoMontoIntereses method, of class MbdIntereses.
     */
    public void testTraerUltimoMontoIntereses() throws Exception {
        System.out.println("traerUltimoMontoIntereses");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.traerUltimoMontoIntereses(idGrupo, plan);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calcularInteresesPPPLSQL method, of class MbdIntereses.
     */
    public void testCalcularInteresesPPPLSQL() throws Exception {
        System.out.println("calcularInteresesPPPLSQL");
        int idGrupo = 0;
        long fecha = 0L;
        List totalesFondo = null;
        String plan = "";
        double comisionAdministracion = 0.0;
        MbdIntereses instance = new MbdIntereses();
        String expResult = "";
        String result = instance.calcularInteresesPPPLSQL(idGrupo, fecha, totalesFondo, plan, comisionAdministracion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoFechaVW_FAHO_SALDO method, of class MbdIntereses.
     */
    public void testObtenerSaldoFechaVW_FAHO_SALDO() throws Exception {
        System.out.println("obtenerSaldoFechaVW_FAHO_SALDO");
        long fecha = 0L;
        String contrato = "";
        MbdIntereses instance = new MbdIntereses();
        double expResult = 0.0;
        double result = instance.obtenerSaldoFechaVW_FAHO_SALDO(fecha, contrato);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of quitarInteresesDePrestamoYSusRecibidos method, of class MbdIntereses.
     */
    public void testQuitarInteresesDePrestamoYSusRecibidos() throws Exception {
        System.out.println("quitarInteresesDePrestamoYSusRecibidos");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.quitarInteresesDePrestamoYSusRecibidos(idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of quitarPrepagos method, of class MbdIntereses.
     */
    public void testQuitarPrepagos() throws Exception {
        System.out.println("quitarPrepagos");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.quitarPrepagos(idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of reconstruirIntDePrestyRexXPres method, of class MbdIntereses.
     */
    public void testReconstruirIntDePrestyRexXPres() throws Exception {
        System.out.println("reconstruirIntDePrestyRexXPres");
        int idGrupo = 0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.reconstruirIntDePrestyRexXPres(idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recalcularInteresesDePrestamo method, of class MbdIntereses.
     */
    public void testRecalcularInteresesDePrestamo() throws Exception {
        System.out.println("recalcularInteresesDePrestamo");
        int idGrupo = 0;
        String plan = "";
        String periodicidad = "";
        int intento = 0;
        long fechaLimite = 0L;
        long fechaInicial = 0L;
        MbdIntereses instance = new MbdIntereses();
        instance.recalcularInteresesDePrestamo(idGrupo, plan, periodicidad, intento, fechaLimite, fechaInicial);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of corregirInteresesTasaFijaSobreSaldosInsolutos method, of class MbdIntereses.
     */
    public void testCorregirInteresesTasaFijaSobreSaldosInsolutos() throws Exception {
        System.out.println("corregirInteresesTasaFijaSobreSaldosInsolutos");
        int idGrupo = 0;
        String plan = "";
        long fechaInicial = 0L;
        long fechaFinal = 0L;
        MbdIntereses instance = new MbdIntereses();
        Vector expResult = null;
        Vector result = instance.corregirInteresesTasaFijaSobreSaldosInsolutos(idGrupo, plan, fechaInicial, fechaFinal);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recalcularInteresesParticipante method, of class MbdIntereses.
     */
    public void testRecalcularInteresesParticipante() throws Exception {
        System.out.println("recalcularInteresesParticipante");
        int idParticipante = 0;
        int idGrupo = 0;
        Vector fechasACalcular = null;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.recalcularInteresesParticipante(idParticipante, idGrupo, fechasACalcular, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recalcularInteresesParticipanteCSV method, of class MbdIntereses.
     */
    public void testRecalcularInteresesParticipanteCSV() throws Exception {
        System.out.println("recalcularInteresesParticipanteCSV");
        Vector participantes = null;
        int idGrupo = 0;
        String plan = "";
        Vector fechasACalcular = null;
        MbdIntereses instance = new MbdIntereses();
        instance.recalcularInteresesParticipanteCSV(participantes, idGrupo, plan, fechasACalcular);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recalcularInteresesEmpresa method, of class MbdIntereses.
     */
    public void testRecalcularInteresesEmpresa() throws Exception {
        System.out.println("recalcularInteresesEmpresa");
        int idGrupo = 0;
        long fechaRecalculo = 0L;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.recalcularInteresesEmpresa(idGrupo, fechaRecalculo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recalcularInteresesEmpresaPorDia method, of class MbdIntereses.
     */
    public void testRecalcularInteresesEmpresaPorDia() throws Exception {
        System.out.println("recalcularInteresesEmpresaPorDia");
        int idGrupo = 0;
        long fechaRecalculo = 0L;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.recalcularInteresesEmpresaPorDia(idGrupo, fechaRecalculo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recalcularInteresesEmpresaDiarios method, of class MbdIntereses.
     */
    public void testRecalcularInteresesEmpresaDiarios() throws Exception {
        System.out.println("recalcularInteresesEmpresaDiarios");
        int idGrupo = 0;
        long fechaRecalculo = 0L;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        boolean expResult = false;
        boolean result = instance.recalcularInteresesEmpresaDiarios(idGrupo, fechaRecalculo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calcularInteresesFADev method, of class MbdIntereses.
     */
    public void testCalcularInteresesFADev() throws Exception {
        System.out.println("calcularInteresesFADev");
        int idGrupo = 0;
        long fecha = 0L;
        double interes = 0.0;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        instance.calcularInteresesFADev(idGrupo, fecha, interes, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of calculaInteresPorTipoMovimientoParaEsteFondoFADev method, of class MbdIntereses.
     */
    public void testCalculaInteresPorTipoMovimientoParaEsteFondoFADev() throws Exception {
        System.out.println("calculaInteresPorTipoMovimientoParaEsteFondoFADev");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        double interes = 0.0;
        ObjSaldosMovimientosFA saldosParticipante = null;
        double divisor = 0.0;
        Hashtable parametros = null;
        MbdIntereses instance = new MbdIntereses();
        instance.calculaInteresPorTipoMovimientoParaEsteFondoFADev(ps, fecha, idCuenta, interes, saldosParticipante, divisor, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificacionDispersionIntereses method, of class MbdIntereses.
     */
    public void testVerificacionDispersionIntereses() throws Exception {
        System.out.println("verificacionDispersionIntereses");
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        MbdIntereses instance = new MbdIntereses();
        boolean expResult = false;
        boolean result = instance.verificacionDispersionIntereses(idGrupo, plan, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of interesesPorCSV_PlSQL method, of class MbdIntereses.
     */
    public void testInteresesPorCSV_PlSQL() throws Exception {
        System.out.println("interesesPorCSV_PlSQL");
        int idGrupo = 0;
        String nombreArchivo = "";
        long fecha = 0L;
        String plan = "";
        MbdIntereses instance = new MbdIntereses();
        String expResult = "";
        String result = instance.interesesPorCSV_PlSQL(idGrupo, nombreArchivo, fecha, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
