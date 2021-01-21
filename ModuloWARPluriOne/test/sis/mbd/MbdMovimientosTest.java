/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjParticipante;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjSaldosMovimientosPP;

/**
 *
 * @author LENOVO
 */
public class MbdMovimientosTest extends TestCase {
    
    public MbdMovimientosTest(String testName) {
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
     * Test of obtenSaldosGrupoFA method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoFA() throws Exception {
        System.out.println("obtenSaldosGrupoFA");
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoFA(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPP method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPP() throws Exception {
        System.out.println("obtenSaldosGrupoPP");
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosPP expResult = null;
        ObjSaldosMovimientosPP result = instance.obtenSaldosGrupoPP(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosMovimientosParticipantesGrupoFA method, of class MbdMovimientos.
     */
    public void testObtenSaldosMovimientosParticipantesGrupoFA() throws Exception {
        System.out.println("obtenSaldosMovimientosParticipantesGrupoFA");
        Vector cuentas = null;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenSaldosMovimientosParticipantesGrupoFA(cuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosMovimientosParticipantesGrupoPP method, of class MbdMovimientos.
     */
    public void testObtenSaldosMovimientosParticipantesGrupoPP() throws Exception {
        System.out.println("obtenSaldosMovimientosParticipantesGrupoPP");
        Vector cuentas = null;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenSaldosMovimientosParticipantesGrupoPP(cuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivos method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivos() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivos");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivos(idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivosReconstruido method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivosReconstruido() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivosReconstruido");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivosReconstruido(idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivosYL method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivosYL() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivosYL");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivosYL(idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivosSeg method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivosSeg() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivosSeg");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivosSeg(idGrupo, fechaInicio, fechaFin, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivosYLSeg method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivosYLSeg() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivosYLSeg");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivosYLSeg(idGrupo, fechaInicio, fechaFin, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivosReporte method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivosReporte() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivosReporte");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivosReporte(idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFAActivosSegReporte method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFAActivosSegReporte() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFAActivosSegReporte");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFAActivosSegReporte(idGrupo, fechaInicio, fechaFin, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoPorMovimiento method, of class MbdMovimientos.
     */
    public void testObtenerSaldoPorMovimiento() throws Exception {
        System.out.println("obtenerSaldoPorMovimiento");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSaldoPorMovimiento(idGrupo, fechaInicio, fechaFin, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoPPActivos method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoPPActivos() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoPPActivos");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String estatus = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosPP expResult = null;
        ObjSaldosMovimientosPP result = instance.obtenSaldosGrupoPorPeriodoPPActivos(idGrupo, fechaInicio, fechaFin, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoPP method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoPP() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoPP");
        int idCuenta = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosPP expResult = null;
        ObjSaldosMovimientosPP result = instance.obtenSaldosParticipantePorPeriodoPP(idCuenta, idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFATodos method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFATodos() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFATodos");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Vector tipoDeMovimientos = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFATodos(idGrupo, fechaInicio, fechaFin, tipoDeMovimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosGrupoPorPeriodoFATodosSeg method, of class MbdMovimientos.
     */
    public void testObtenSaldosGrupoPorPeriodoFATodosSeg() throws Exception {
        System.out.println("obtenSaldosGrupoPorPeriodoFATodosSeg");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Vector tipoDeMovimientos = null;
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosGrupoPorPeriodoFATodosSeg(idGrupo, fechaInicio, fechaFin, tipoDeMovimientos, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoTipoMovimiento method, of class MbdMovimientos.
     */
    public void testObtenSaldoTipoMovimiento() throws Exception {
        System.out.println("obtenSaldoTipoMovimiento");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoTipoMovimiento(idGrupo, fechaInicio, fechaFin, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoAhorroGrupoPorPeriodoFALiquidados method, of class MbdMovimientos.
     */
    public void testObtenSaldoAhorroGrupoPorPeriodoFALiquidados_3args() throws Exception {
        System.out.println("obtenSaldoAhorroGrupoPorPeriodoFALiquidados");
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldoAhorroGrupoPorPeriodoFALiquidados(idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoAhorroGrupoPorPeriodoFALiquidados method, of class MbdMovimientos.
     */
    public void testObtenSaldoAhorroGrupoPorPeriodoFALiquidados_4args() throws Exception {
        System.out.println("obtenSaldoAhorroGrupoPorPeriodoFALiquidados");
        Vector cuentas = null;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Vector tipoDeMovimientos = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldoAhorroGrupoPorPeriodoFALiquidados(cuentas, fechaInicio, fechaFin, tipoDeMovimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existenMovimientos method, of class MbdMovimientos.
     */
    public void testExistenMovimientos() throws Exception {
        System.out.println("existenMovimientos");
        int idCuenta = 0;
        int idTipoMovimiento = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.existenMovimientos(idCuenta, idTipoMovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipanteFA method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipanteFA() throws Exception {
        System.out.println("obtenSaldosParticipanteFA");
        int idParticipante = 0;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipanteFA(idParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantesFA method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantesFA() throws Exception {
        System.out.println("obtenSaldosParticipantesFA");
        Vector participantes = null;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenSaldosParticipantesFA(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA_6args() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA");
        int idParticipante = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        int idCuenta = 0;
        int estatusCuenta = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA(idParticipante, idGrupo, fechaInicio, fechaFin, idCuenta, estatusCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA_detalleMovs method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA_detalleMovs() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA_detalleMovs");
        int idParticipante = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        int idUsuario = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA_detalleMovs(idParticipante, idGrupo, fechaInicio, fechaFin, idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA_4args() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA");
        int idParticipante = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA(idParticipante, idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFAConEstatus method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFAConEstatus() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFAConEstatus");
        int idParticipante = 0;
        int estatus = 0;
        int idCuenta = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Vector tipoDeMovimientos = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFAConEstatus(idParticipante, estatus, idCuenta, idGrupo, fechaInicio, fechaFin, tipoDeMovimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA2 method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA2_6args_1() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA2");
        int idParticipante = 0;
        int idGrupo = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA2(idParticipante, idGrupo, tipoUsuario, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA2Info method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA2Info_6args_1() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA2Info");
        int idParticipante = 0;
        int idGrupo = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA2Info(idParticipante, idGrupo, tipoUsuario, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA2 method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA2_6args_2() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA2");
        int[] idParticipantes = null;
        int idGrupo = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA2(idParticipantes, idGrupo, tipoUsuario, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA2Info method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA2Info_6args_2() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA2Info");
        int[] idParticipantes = null;
        int idGrupo = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA2Info(idParticipantes, idGrupo, tipoUsuario, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA2 method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA2_7args() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA2");
        int idParticipante = 0;
        int idGrupo = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA2(idParticipante, idGrupo, tipoUsuario, fechaInicio, fechaFin, parametros, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA2Info method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA2Info_7args() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA2Info");
        int idParticipante = 0;
        int idGrupo = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA2Info(idParticipante, idGrupo, tipoUsuario, fechaInicio, fechaFin, parametros, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantePorPeriodoFA3 method, of class MbdMovimientos.
     */
    public void testObtenSaldosParticipantePorPeriodoFA3() throws Exception {
        System.out.println("obtenSaldosParticipantePorPeriodoFA3");
        int idCuenta = 0;
        int tipoUsuario = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenSaldosParticipantePorPeriodoFA3(idCuenta, tipoUsuario, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConFecha2 method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConFecha2() throws Exception {
        System.out.println("obtenTotalesParticipanteConFecha2");
        int idCuenta = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        int idGrupo = 0;
        String plan = "";
        int idParticipante = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConFecha2(idCuenta, fechaInicio, fechaFin, parametros, idGrupo, plan, idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConFecha3 method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConFecha3_4args_1() throws Exception {
        System.out.println("obtenTotalesParticipanteConFecha3");
        int idCuenta = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConFecha3(idCuenta, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConFecha3Info method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConFecha3Info_4args_1() throws Exception {
        System.out.println("obtenTotalesParticipanteConFecha3Info");
        int idCuenta = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConFecha3Info(idCuenta, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConFecha3 method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConFecha3_4args_2() throws Exception {
        System.out.println("obtenTotalesParticipanteConFecha3");
        int[] idCuentas = null;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConFecha3(idCuentas, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConFecha3Info method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConFecha3Info_4args_2() throws Exception {
        System.out.println("obtenTotalesParticipanteConFecha3Info");
        int[] idCuentas = null;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Hashtable parametros = null;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConFecha3Info(idCuentas, fechaInicio, fechaFin, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenDatosAdicionalesTotalesParticipanteConFecha method, of class MbdMovimientos.
     */
    public void testObtenDatosAdicionalesTotalesParticipanteConFecha() throws Exception {
        System.out.println("obtenDatosAdicionalesTotalesParticipanteConFecha");
        int idGrupo = 0;
        String plan = "";
        int idParticipante = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenDatosAdicionalesTotalesParticipanteConFecha(idGrupo, plan, idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupoPorPeriodoTodos method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupoPorPeriodoTodos() throws Exception {
        System.out.println("obtenSaldoParcialGrupoPorPeriodoTodos");
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupoPorPeriodoTodos(idGrupo, idTipoMovimiento, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupoPorPeriodoTodosSeg method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupoPorPeriodoTodosSeg() throws Exception {
        System.out.println("obtenSaldoParcialGrupoPorPeriodoTodosSeg");
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupoPorPeriodoTodosSeg(idGrupo, idTipoMovimiento, fechaInicio, fechaFin, patronClasificacion);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupoPorPeriodoLiquidados method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupoPorPeriodoLiquidados() throws Exception {
        System.out.println("obtenSaldoParcialGrupoPorPeriodoLiquidados");
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupoPorPeriodoLiquidados(idGrupo, idTipoMovimiento, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupoPorPeriodoLiquidadosReporte() throws Exception {
        System.out.println("obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte");
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte(idGrupo, idTipoMovimiento, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg() throws Exception {
        System.out.println("obtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg");
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg(idGrupo, idTipoMovimiento, fechaInicio, fechaFin, patronClasificacion);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoCuentaPorTipo method, of class MbdMovimientos.
     */
    public void testObtenSaldoCuentaPorTipo_int_int() throws Exception {
        System.out.println("obtenSaldoCuentaPorTipo");
        int idCuenta = 0;
        int idTipoMovimiento = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoCuentaPorTipo(idCuenta, idTipoMovimiento);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoCuentaPorTipo method, of class MbdMovimientos.
     */
    public void testObtenSaldoCuentaPorTipo_3args() throws Exception {
        System.out.println("obtenSaldoCuentaPorTipo");
        int idCuenta = 0;
        int idTipoMovimiento = 0;
        int idReferencia = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoCuentaPorTipo(idCuenta, idTipoMovimiento, idReferencia);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipante method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipante() throws Exception {
        System.out.println("obtenTotalesParticipante");
        int idCuenta = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipante(idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteYF method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteYF() throws Exception {
        System.out.println("obtenTotalesParticipanteYF");
        int idCuenta = 0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteYF(idCuenta, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteCFecha method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteCFecha() throws Exception {
        System.out.println("obtenTotalesParticipanteCFecha");
        int idCuenta = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteCFecha(idCuenta, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConRefPrestamo method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConRefPrestamo_4args() throws Exception {
        System.out.println("obtenTotalesParticipanteConRefPrestamo");
        int idCuenta = 0;
        int idReferencia = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConRefPrestamo(idCuenta, idReferencia, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConRefPrestamo method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConRefPrestamo_int_int() throws Exception {
        System.out.println("obtenTotalesParticipanteConRefPrestamo");
        int idCuenta = 0;
        int idReferencia = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConRefPrestamo(idCuenta, idReferencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConRefPrestamoYF method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConRefPrestamoYF() throws Exception {
        System.out.println("obtenTotalesParticipanteConRefPrestamoYF");
        int idCuenta = 0;
        int idReferencia = 0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConRefPrestamoYF(idCuenta, idReferencia, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipantePP method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipantePP() throws Exception {
        System.out.println("obtenTotalesParticipantePP");
        int idCuenta = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosPP expResult = null;
        ObjSaldosMovimientosPP result = instance.obtenTotalesParticipantePP(idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipanteConFecha method, of class MbdMovimientos.
     */
    public void testObtenTotalesParticipanteConFecha() throws Exception {
        System.out.println("obtenTotalesParticipanteConFecha");
        PreparedStatement ps = null;
        String idCuenta = "";
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipanteConFecha(ps, idCuenta, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaMovimientosDia method, of class MbdMovimientos.
     */
    public void testVerificaMovimientosDia() throws Exception {
        System.out.println("verificaMovimientosDia");
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.verificaMovimientosDia(idGrupo, plan, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneMaximaFechaMovimientos method, of class MbdMovimientos.
     */
    public void testObtieneMaximaFechaMovimientos() throws Exception {
        System.out.println("obtieneMaximaFechaMovimientos");
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.obtieneMaximaFechaMovimientos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneMinimaFechaMovimientos method, of class MbdMovimientos.
     */
    public void testObtieneMinimaFechaMovimientos() throws Exception {
        System.out.println("obtieneMinimaFechaMovimientos");
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.obtieneMinimaFechaMovimientos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoFA method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoFA() throws Exception {
        System.out.println("obtenTotalGrupoFA");
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoFA(idGrupo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoFAFechaDefinida method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoFAFechaDefinida() throws Exception {
        System.out.println("obtenTotalGrupoFAFechaDefinida");
        int idGrupo = 0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoFAFechaDefinida(idGrupo, fecha);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoFAFechaDefinidaMod method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoFAFechaDefinidaMod() throws Exception {
        System.out.println("obtenTotalGrupoFAFechaDefinidaMod");
        int idGrupo = 0;
        long fecha = 0L;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoFAFechaDefinidaMod(idGrupo, fecha, plan);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoFAFechaDefinidaModClasificacion method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoFAFechaDefinidaModClasificacion() throws Exception {
        System.out.println("obtenTotalGrupoFAFechaDefinidaModClasificacion");
        int idGrupo = 0;
        long fecha = 0L;
        String plan = "";
        String patronClasificacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoFAFechaDefinidaModClasificacion(idGrupo, fecha, plan, patronClasificacion);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoFASeg method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoFASeg() throws Exception {
        System.out.println("obtenTotalGrupoFASeg");
        int idGrupo = 0;
        String segmentacion = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoFASeg(idGrupo, segmentacion);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoPP method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoPP_int() throws Exception {
        System.out.println("obtenTotalGrupoPP");
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoPP(idGrupo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoPP method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoPP_int_long() throws Exception {
        System.out.println("obtenTotalGrupoPP");
        int idGrupo = 0;
        long fechaLimite = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoPP(idGrupo, fechaLimite);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalGrupoPP method, of class MbdMovimientos.
     */
    public void testObtenTotalGrupoPP_3args() throws Exception {
        System.out.println("obtenTotalGrupoPP");
        int idGrupo = 0;
        long fechaLimite = 0L;
        int idCuenta = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenTotalGrupoPP(idGrupo, fechaLimite, idCuenta);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneSaldosCuentasFA method, of class MbdMovimientos.
     */
    public void testObtieneSaldosCuentasFA() throws Exception {
        System.out.println("obtieneSaldosCuentasFA");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        String tiposMovimientosAExcluir = "";
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtieneSaldosCuentasFA(fecha, idGrupo, plan, tiposMovimientosAExcluir);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneSaldosCuentasFA_2 method, of class MbdMovimientos.
     */
    public void testObtieneSaldosCuentasFA_2() throws Exception {
        System.out.println("obtieneSaldosCuentasFA_2");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        String tiposMovimientosAExcluir = "";
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtieneSaldosCuentasFA_2(fecha, idGrupo, plan, tiposMovimientosAExcluir);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of repartePremioAlAhorro method, of class MbdMovimientos.
     */
    public void testRepartePremioAlAhorro() throws Exception {
        System.out.println("repartePremioAlAhorro");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        double monto = 0.0;
        MbdMovimientos instance = new MbdMovimientos();
        instance.repartePremioAlAhorro(fecha, idGrupo, plan, monto);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneSaldosCuentasFA2 method, of class MbdMovimientos.
     */
    public void testObtieneSaldosCuentasFA2() throws Exception {
        System.out.println("obtieneSaldosCuentasFA2");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        int idCuenta = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtieneSaldosCuentasFA2(fecha, idGrupo, plan, idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of fechaDeUltimoMovimientoPorEmpresaPorPlan method, of class MbdMovimientos.
     */
    public void testFechaDeUltimoMovimientoPorEmpresaPorPlan() throws Exception {
        System.out.println("fechaDeUltimoMovimientoPorEmpresaPorPlan");
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.fechaDeUltimoMovimientoPorEmpresaPorPlan(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of fechaDeUltimoMovimientoGeneral method, of class MbdMovimientos.
     */
    public void testFechaDeUltimoMovimientoGeneral() throws Exception {
        System.out.println("fechaDeUltimoMovimientoGeneral");
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.fechaDeUltimoMovimientoGeneral();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of fechaDeUltimoMovimientoParticipante method, of class MbdMovimientos.
     */
    public void testFechaDeUltimoMovimientoParticipante() throws Exception {
        System.out.println("fechaDeUltimoMovimientoParticipante");
        int idCuenta = 0;
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.fechaDeUltimoMovimientoParticipante(idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of ultimoMontoEspecificado method, of class MbdMovimientos.
     */
    public void testUltimoMontoEspecificado() throws Exception {
        System.out.println("ultimoMontoEspecificado");
        int idCuenta = 0;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.ultimoMontoEspecificado(idCuenta, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialDeTodosLosGrupos method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialDeTodosLosGrupos() throws Exception {
        System.out.println("obtenSaldoParcialDeTodosLosGrupos");
        PreparedStatement ps = null;
        String plan = "";
        String idTipoMovimiento = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialDeTodosLosGrupos(ps, plan, idTipoMovimiento);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcial method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcial_3args() throws Exception {
        System.out.println("obtenSaldoParcial");
        PreparedStatement ps = null;
        int idCuenta = 0;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcial(ps, idCuenta, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcial method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcial_5args_1() throws Exception {
        System.out.println("obtenSaldoParcial");
        PreparedStatement ps = null;
        String idCuenta = "";
        int tipo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcial(ps, idCuenta, tipo, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcial method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcial_5args_2() throws Exception {
        System.out.println("obtenSaldoParcial");
        PreparedStatement ps = null;
        int idCuenta = 0;
        int tipo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcial(ps, idCuenta, tipo, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupo method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupo() throws Exception {
        System.out.println("obtenSaldoParcialGrupo");
        PreparedStatement ps = null;
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupo(ps, idGrupo, idTipoMovimiento);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialGrupoPorPeriodo method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialGrupoPorPeriodo() throws Exception {
        System.out.println("obtenSaldoParcialGrupoPorPeriodo");
        PreparedStatement ps = null;
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialGrupoPorPeriodo(ps, idGrupo, idTipoMovimiento, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialParticipante method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialParticipante() throws Exception {
        System.out.println("obtenSaldoParcialParticipante");
        PreparedStatement ps = null;
        int idParticipante = 0;
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialParticipante(ps, idParticipante, idGrupo, idTipoMovimiento);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldoParcialParticipantePorPeriodo method, of class MbdMovimientos.
     */
    public void testObtenSaldoParcialParticipantePorPeriodo() throws Exception {
        System.out.println("obtenSaldoParcialParticipantePorPeriodo");
        PreparedStatement ps = null;
        int idParticipante = 0;
        int idGrupo = 0;
        int idTipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenSaldoParcialParticipantePorPeriodo(ps, idParticipante, idGrupo, idTipoMovimiento, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenDepositosFA method, of class MbdMovimientos.
     */
    public void testObtenDepositosFA() throws Exception {
        System.out.println("obtenDepositosFA");
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenDepositosFA();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenDepositosNoAplicadosFA method, of class MbdMovimientos.
     */
    public void testObtenDepositosNoAplicadosFA() throws Exception {
        System.out.println("obtenDepositosNoAplicadosFA");
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenDepositosNoAplicadosFA();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenExistenciaMovimientoGrupoPorTipo method, of class MbdMovimientos.
     */
    public void testObtenExistenciaMovimientoGrupoPorTipo() throws Exception {
        System.out.println("obtenExistenciaMovimientoGrupoPorTipo");
        int idGrupo = 0;
        String plan = "";
        int tipoMovimiento = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.obtenExistenciaMovimientoGrupoPorTipo(idGrupo, plan, tipoMovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParticipantesDeGrupo method, of class MbdMovimientos.
     */
    public void testObtenParticipantesDeGrupo() throws Exception {
        System.out.println("obtenParticipantesDeGrupo");
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenParticipantesDeGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosPorTipos method, of class MbdMovimientos.
     */
    public void testObtenMovimientosPorTipos() throws Exception {
        System.out.println("obtenMovimientosPorTipos");
        int tipoMovimiento = 0;
        int tipoMovimiento2 = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosPorTipos(tipoMovimiento, tipoMovimiento2);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParticipantesConMovimientosExtraordinarios method, of class MbdMovimientos.
     */
    public void testObtenParticipantesConMovimientosExtraordinarios() throws Exception {
        System.out.println("obtenParticipantesConMovimientosExtraordinarios");
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenParticipantesConMovimientosExtraordinarios(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientosACuentas method, of class MbdMovimientos.
     */
    public void testInsertaMovimientosACuentas() throws Exception {
        System.out.println("insertaMovimientosACuentas");
        Vector cuentas = null;
        int tipoMovimiento = 0;
        long fecha = 0L;
        double monto = 0.0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.insertaMovimientosACuentas(cuentas, tipoMovimiento, fecha, monto);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientosACuentasFA method, of class MbdMovimientos.
     */
    public void testInsertaMovimientosACuentasFA() throws Exception {
        System.out.println("insertaMovimientosACuentasFA");
        long fecha = 0L;
        Vector vectorObjSaldosMovimientosFA = null;
        double cantidad = 0.0;
        int tipoSaldo = 0;
        double saldos = 0.0;
        int tipoComision = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.insertaMovimientosACuentasFA(fecha, vectorObjSaldosMovimientosFA, cantidad, tipoSaldo, saldos, tipoComision);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientosACuentasPP method, of class MbdMovimientos.
     */
    public void testInsertaMovimientosACuentasPP() throws Exception {
        System.out.println("insertaMovimientosACuentasPP");
        long fecha = 0L;
        Vector vectorObjSaldosMovimientosPP = null;
        double cantidad = 0.0;
        int tipoSaldo = 0;
        double saldos = 0.0;
        int tipoComision = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.insertaMovimientosACuentasPP(fecha, vectorObjSaldosMovimientosPP, cantidad, tipoSaldo, saldos, tipoComision);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenCantidadDeVecesOcurridoMovimiento method, of class MbdMovimientos.
     */
    public void testObtenCantidadDeVecesOcurridoMovimiento_int_int() throws Exception {
        System.out.println("obtenCantidadDeVecesOcurridoMovimiento");
        int idCuenta = 0;
        int tipoMovimiento = 0;
        MbdMovimientos instance = new MbdMovimientos();
        int expResult = 0;
        int result = instance.obtenCantidadDeVecesOcurridoMovimiento(idCuenta, tipoMovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenCantidadDeVecesOcurridoMovimientoFA method, of class MbdMovimientos.
     */
    public void testObtenCantidadDeVecesOcurridoMovimientoFA() throws Exception {
        System.out.println("obtenCantidadDeVecesOcurridoMovimientoFA");
        int idCuenta = 0;
        long fecha1 = 0L;
        long fecha2 = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenCantidadDeVecesOcurridoMovimientoFA(idCuenta, fecha1, fecha2);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoBeneficiario method, of class MbdMovimientos.
     */
    public void testObtenerSaldoBeneficiario() throws Exception {
        System.out.println("obtenerSaldoBeneficiario");
        int idCuenta = 0;
        int tipoMovimiento = 0;
        int idBeneficiario = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSaldoBeneficiario(idCuenta, tipoMovimiento, idBeneficiario);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereTipoMovimientoOrigenDestino method, of class MbdMovimientos.
     */
    public void testTransfiereTipoMovimientoOrigenDestino_3args() throws Exception {
        System.out.println("transfiereTipoMovimientoOrigenDestino");
        int idCuenta = 0;
        int tipoMovimientoOrigen = 0;
        int tipoMovimientoDestino = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.transfiereTipoMovimientoOrigenDestino(idCuenta, tipoMovimientoOrigen, tipoMovimientoDestino);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereTipoMovimientoOrigenDestino method, of class MbdMovimientos.
     */
    public void testTransfiereTipoMovimientoOrigenDestino_4args() throws Exception {
        System.out.println("transfiereTipoMovimientoOrigenDestino");
        int idCuenta = 0;
        int tipoMovimientoOrigen = 0;
        int tipoMovimientoDestino = 0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.transfiereTipoMovimientoOrigenDestino(idCuenta, tipoMovimientoOrigen, tipoMovimientoDestino, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimiento method, of class MbdMovimientos.
     */
    public void testInsertaMovimiento() throws Exception {
        System.out.println("insertaMovimiento");
        long fecha = 0L;
        int idCuenta = 0;
        int idTipoMovimiento = 0;
        double monto = 0.0;
        double saldo = 0.0;
        MbdMovimientos instance = new MbdMovimientos();
        instance.insertaMovimiento(fecha, idCuenta, idTipoMovimiento, monto, saldo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeParticipanteAParticipante method, of class MbdMovimientos.
     */
    public void testTransfiereDeParticipanteAParticipante() throws Exception {
        System.out.println("transfiereDeParticipanteAParticipante");
        String plan = "";
        int idParticipanteOrigen = 0;
        int idParticipanteDestino = 0;
        int tipoMovimientoOrigen = 0;
        int tipoMovimientoDestino = 0;
        double monto = 0.0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeParticipanteAParticipante(plan, idParticipanteOrigen, idParticipanteDestino, tipoMovimientoOrigen, tipoMovimientoDestino, monto, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeParticipanteATodosLosParticipantesActivos method, of class MbdMovimientos.
     */
    public void testTransfiereDeParticipanteATodosLosParticipantesActivos() throws Exception {
        System.out.println("transfiereDeParticipanteATodosLosParticipantesActivos");
        int idGrupo = 0;
        String plan = "";
        int idParticipanteOrigen = 0;
        int tipoMovimientoOrigen = 0;
        int tipoMovimientoDestino = 0;
        double monto = 0.0;
        long fecha = 0L;
        boolean incluirOrigen = false;
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeParticipanteATodosLosParticipantesActivos(idGrupo, plan, idParticipanteOrigen, tipoMovimientoOrigen, tipoMovimientoDestino, monto, fecha, incluirOrigen);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeParticipanteACuentaEmpresa method, of class MbdMovimientos.
     */
    public void testTransfiereDeParticipanteACuentaEmpresa() throws Exception {
        System.out.println("transfiereDeParticipanteACuentaEmpresa");
        int idGrupo = 0;
        String plan = "";
        int idParticipante = 0;
        int tipoMovimientoOrigen = 0;
        int tipoCuentaEmpresa = 0;
        double monto = 0.0;
        long fecha = 0L;
        String descripcion = "";
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeParticipanteACuentaEmpresa(idGrupo, plan, idParticipante, tipoMovimientoOrigen, tipoCuentaEmpresa, monto, fecha, descripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeTodosLosParticipantesAUnParticipante method, of class MbdMovimientos.
     */
    public void testTransfiereDeTodosLosParticipantesAUnParticipante() throws Exception {
        System.out.println("transfiereDeTodosLosParticipantesAUnParticipante");
        int idGrupo = 0;
        String plan = "";
        int idParticipanteDestino = 0;
        int tipoMovimientoOrigen = 0;
        int tipoMovimientoDestino = 0;
        double monto = 0.0;
        long fecha = 0L;
        boolean incluirDestino = false;
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeTodosLosParticipantesAUnParticipante(idGrupo, plan, idParticipanteDestino, tipoMovimientoOrigen, tipoMovimientoDestino, monto, fecha, incluirDestino);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeTodosLosParticipantesATodosLosParticipantes method, of class MbdMovimientos.
     */
    public void testTransfiereDeTodosLosParticipantesATodosLosParticipantes() throws Exception {
        System.out.println("transfiereDeTodosLosParticipantesATodosLosParticipantes");
        int idGrupo = 0;
        String plan = "";
        int tipoMovimientoOrigen = 0;
        int tipoMovimientoDestino = 0;
        double monto = 0.0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeTodosLosParticipantesATodosLosParticipantes(idGrupo, plan, tipoMovimientoOrigen, tipoMovimientoDestino, monto, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeTodosLosParticipantesACuentaEmpresa method, of class MbdMovimientos.
     */
    public void testTransfiereDeTodosLosParticipantesACuentaEmpresa() throws Exception {
        System.out.println("transfiereDeTodosLosParticipantesACuentaEmpresa");
        int idGrupo = 0;
        String plan = "";
        int tipoMovimientoOrigen = 0;
        int tipoCuentaEmpresa = 0;
        double monto = 0.0;
        long fecha = 0L;
        String descripcion = "";
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeTodosLosParticipantesACuentaEmpresa(idGrupo, plan, tipoMovimientoOrigen, tipoCuentaEmpresa, monto, fecha, descripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeCuentaEmpresaATodosLosParticipantes method, of class MbdMovimientos.
     */
    public void testTransfiereDeCuentaEmpresaATodosLosParticipantes() throws Exception {
        System.out.println("transfiereDeCuentaEmpresaATodosLosParticipantes");
        int idGrupo = 0;
        String plan = "";
        int tipoCuentaEmpresa = 0;
        int tipoMovimientoDestino = 0;
        double monto = 0.0;
        long fecha = 0L;
        String descripcion = "";
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeCuentaEmpresaATodosLosParticipantes(idGrupo, plan, tipoCuentaEmpresa, tipoMovimientoDestino, monto, fecha, descripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeCuentaEmpresaAParticipante method, of class MbdMovimientos.
     */
    public void testTransfiereDeCuentaEmpresaAParticipante() throws Exception {
        System.out.println("transfiereDeCuentaEmpresaAParticipante");
        int idGrupo = 0;
        String plan = "";
        int idParticipante = 0;
        int tipoCuentaEmpresa = 0;
        int tipoMovimientoDestino = 0;
        double monto = 0.0;
        String descripcion = "";
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeCuentaEmpresaAParticipante(idGrupo, plan, idParticipante, tipoCuentaEmpresa, tipoMovimientoDestino, monto, descripcion, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of transfiereDeCuentaEmpresaACuentaEmpresa method, of class MbdMovimientos.
     */
    public void testTransfiereDeCuentaEmpresaACuentaEmpresa() throws Exception {
        System.out.println("transfiereDeCuentaEmpresaACuentaEmpresa");
        int idGrupo = 0;
        String plan = "";
        int tipoCuentaEmpresaOrigen = 0;
        int tipoCuentaEmpresaDestino = 0;
        double monto = 0.0;
        String descripcion = "";
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        String expResult = "";
        String result = instance.transfiereDeCuentaEmpresaACuentaEmpresa(idGrupo, plan, tipoCuentaEmpresaOrigen, tipoCuentaEmpresaDestino, monto, descripcion, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traspasaCuentaVirtualCuentaParticipante method, of class MbdMovimientos.
     */
    public void testTraspasaCuentaVirtualCuentaParticipante() throws Exception {
        System.out.println("traspasaCuentaVirtualCuentaParticipante");
        int idCuentaVirtual = 0;
        int idCuentaParticipante = 0;
        double monto = 0.0;
        double intereses = 0.0;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        instance.traspasaCuentaVirtualCuentaParticipante(idCuentaVirtual, idCuentaParticipante, monto, intereses, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneTipoDeMovimientos method, of class MbdMovimientos.
     */
    public void testObtieneTipoDeMovimientos() throws Exception {
        System.out.println("obtieneTipoDeMovimientos");
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtieneTipoDeMovimientos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenCantidadDeVecesOcurridoMovimiento method, of class MbdMovimientos.
     */
    public void testObtenCantidadDeVecesOcurridoMovimiento_4args() throws Exception {
        System.out.println("obtenCantidadDeVecesOcurridoMovimiento");
        int idCuenta = 0;
        int tipoMovimiento = 0;
        long fechaInicio = 0L;
        long fechaFinal = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        int expResult = 0;
        int result = instance.obtenCantidadDeVecesOcurridoMovimiento(idCuenta, tipoMovimiento, fechaInicio, fechaFinal);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of asignaMovimientosACuenta method, of class MbdMovimientos.
     */
    public void testAsignaMovimientosACuenta() throws Exception {
        System.out.println("asignaMovimientosACuenta");
        int idCuentaAnterior = 0;
        int idCuentaNueva = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.asignaMovimientosACuenta(idCuentaAnterior, idCuentaNueva);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginasDepositosExtraordinarios method, of class MbdMovimientos.
     */
    public void testTraerNumeroDePaginasDepositosExtraordinarios() throws Exception {
        System.out.println("traerNumeroDePaginasDepositosExtraordinarios");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        int expResult = 0;
        int result = instance.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosParticipantesGrupoPaginado method, of class MbdMovimientos.
     */
    public void testTraerTodosParticipantesGrupoPaginado() throws Exception {
        System.out.println("traerTodosParticipantesGrupoPaginado");
        int idGrupo = 0;
        String plan = "";
        String orden = "";
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.traerTodosParticipantesGrupoPaginado(idGrupo, plan, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of ajustaIntPrestamoParticipantes method, of class MbdMovimientos.
     */
    public void testAjustaIntPrestamoParticipantes() throws Exception {
        System.out.println("ajustaIntPrestamoParticipantes");
        Vector participantes = null;
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.ajustaIntPrestamoParticipantes(participantes, fecha, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSumaSaldoDeParticipantesMovsEspecificos method, of class MbdMovimientos.
     */
    public void testObtenerSumaSaldoDeParticipantesMovsEspecificos() throws Exception {
        System.out.println("obtenerSumaSaldoDeParticipantesMovsEspecificos");
        int idGrupo = 0;
        String movimientos = "";
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerSumaSaldoDeParticipantesMovsEspecificos(idGrupo, movimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSumaSaldoDeParticipanteMovsEspecificos method, of class MbdMovimientos.
     */
    public void testObtenerSumaSaldoDeParticipanteMovsEspecificos() throws Exception {
        System.out.println("obtenerSumaSaldoDeParticipanteMovsEspecificos");
        int idParticipante = 0;
        String movimientos = "";
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSumaSaldoDeParticipanteMovsEspecificos(idParticipante, movimientos);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosPorParticipanteYTipo method, of class MbdMovimientos.
     */
    public void testObtenMovimientosPorParticipanteYTipo_9args() throws Exception {
        System.out.println("obtenMovimientosPorParticipanteYTipo");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String[] tiposMovimiento = null;
        double montoMinimo = 0.0;
        double montoMaximo = 0.0;
        double saldoMinimo = 0.0;
        double saldoMaximo = 0.0;
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosPorParticipanteYTipo(fechaInicio, fechaFin, tiposMovimiento, montoMinimo, montoMaximo, saldoMinimo, saldoMaximo, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosPorParticipanteYTipo method, of class MbdMovimientos.
     */
    public void testObtenMovimientosPorParticipanteYTipo_8args() throws Exception {
        System.out.println("obtenMovimientosPorParticipanteYTipo");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String[] tiposMovimiento = null;
        double montoMinimo = 0.0;
        double montoMaximo = 0.0;
        int idGrupo = 0;
        String plan = "";
        String claveParticipante = "";
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosPorParticipanteYTipo(fechaInicio, fechaFin, tiposMovimiento, montoMinimo, montoMaximo, idGrupo, plan, claveParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarMovimientosInformativos method, of class MbdMovimientos.
     */
    public void testInsertarMovimientosInformativos() throws Exception {
        System.out.println("insertarMovimientosInformativos");
        Vector movimientosInformativos = null;
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        instance.insertarMovimientosInformativos(movimientosInformativos, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarSaldoACero method, of class MbdMovimientos.
     */
    public void testActualizarSaldoACero() throws Exception {
        System.out.println("actualizarSaldoACero");
        MbdMovimientos instance = new MbdMovimientos();
        instance.actualizarSaldoACero();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtienerMovimientosDelMesPorTipo method, of class MbdMovimientos.
     */
    public void testObtienerMovimientosDelMesPorTipo() throws Exception {
        System.out.println("obtienerMovimientosDelMesPorTipo");
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtienerMovimientosDelMesPorTipo(idGrupo, plan, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of comisionesPorCSV method, of class MbdMovimientos.
     */
    public void testComisionesPorCSV() throws Exception {
        System.out.println("comisionesPorCSV");
        int idGrupo = 0;
        Vector elementoComisionesTemp = null;
        long fecha = 0L;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        instance.comisionesPorCSV(idGrupo, elementoComisionesTemp, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of detalleMovomientosParticipante method, of class MbdMovimientos.
     */
    public void testDetalleMovomientosParticipante() throws Exception {
        System.out.println("detalleMovomientosParticipante");
        int idParticipante = 0;
        int idGrupo = 0;
        String tipoMovimientos = "";
        MbdMovimientos instance = new MbdMovimientos();
        ArrayList expResult = null;
        ArrayList result = instance.detalleMovomientosParticipante(idParticipante, idGrupo, tipoMovimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of guardarHistoricoAjusteRetroactivos method, of class MbdMovimientos.
     */
    public void testGuardarHistoricoAjusteRetroactivos() throws Exception {
        System.out.println("guardarHistoricoAjusteRetroactivos");
        int idParticipante = 0;
        int tipo = 0;
        double monto = 0.0;
        long fechaAnterior = 0L;
        long fechaNueva = 0L;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.guardarHistoricoAjusteRetroactivos(idParticipante, tipo, monto, fechaAnterior, fechaNueva, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of guardarHistoricoAjusteRetroactivosCSV method, of class MbdMovimientos.
     */
    public void testGuardarHistoricoAjusteRetroactivosCSV() throws Exception {
        System.out.println("guardarHistoricoAjusteRetroactivosCSV");
        Vector participantes = null;
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.guardarHistoricoAjusteRetroactivosCSV(participantes, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of guardarHistoricoRetroactivos method, of class MbdMovimientos.
     */
    public void testGuardarHistoricoRetroactivos() throws Exception {
        System.out.println("guardarHistoricoRetroactivos");
        int tipo = 0;
        long fechaAnterior = 0L;
        long fechaNueva = 0L;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.guardarHistoricoRetroactivos(tipo, fechaAnterior, fechaNueva, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoHistoricosPeriodo method, of class MbdMovimientos.
     */
    public void testObtenerSaldoHistoricosPeriodo() throws Exception {
        System.out.println("obtenerSaldoHistoricosPeriodo");
        long fechaIni = 0L;
        long fechafin = 0L;
        int idParticipante = 0;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSaldoHistoricosPeriodo(fechaIni, fechafin, idParticipante, idGrupo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoHistoricosYActivosPeriodo method, of class MbdMovimientos.
     */
    public void testObtenerSaldoHistoricosYActivosPeriodo() throws Exception {
        System.out.println("obtenerSaldoHistoricosYActivosPeriodo");
        long fechaIni = 0L;
        long fechafin = 0L;
        int idParticipante = 0;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSaldoHistoricosYActivosPeriodo(fechaIni, fechafin, idParticipante, idGrupo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoHistoricosaFecha method, of class MbdMovimientos.
     */
    public void testObtenerSaldoHistoricosaFecha() throws Exception {
        System.out.println("obtenerSaldoHistoricosaFecha");
        long fecha = 0L;
        int idCuenta = 0;
        int idGrupo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSaldoHistoricosaFecha(fecha, idCuenta, idGrupo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldoHistoricosaGrupo method, of class MbdMovimientos.
     */
    public void testObtenerSaldoHistoricosaGrupo() throws Exception {
        System.out.println("obtenerSaldoHistoricosaGrupo");
        long fecha = 0L;
        int idGrupo = 0;
        int estatus = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.obtenerSaldoHistoricosaGrupo(fecha, idGrupo, estatus);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerFechaMovEnPeriodo method, of class MbdMovimientos.
     */
    public void testObtenerFechaMovEnPeriodo() throws Exception {
        System.out.println("obtenerFechaMovEnPeriodo");
        long fechaIni = 0L;
        long fechaFin = 0L;
        int idParticipante = 0;
        int idGrupo = 0;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.obtenerFechaMovEnPeriodo(fechaIni, fechaFin, idParticipante, idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerFechaPrimerMovimiento method, of class MbdMovimientos.
     */
    public void testObtenerFechaPrimerMovimiento() throws Exception {
        System.out.println("obtenerFechaPrimerMovimiento");
        int idParticipante = 0;
        int idGrupo = 0;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.obtenerFechaPrimerMovimiento(idParticipante, idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerFechaUltimoMovimiento method, of class MbdMovimientos.
     */
    public void testObtenerFechaUltimoMovimiento() throws Exception {
        System.out.println("obtenerFechaUltimoMovimiento");
        int idParticipante = 0;
        int idGrupo = 0;
        int tipo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.obtenerFechaUltimoMovimiento(idParticipante, idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneSaldosCuentasFADev method, of class MbdMovimientos.
     */
    public void testObtieneSaldosCuentasFADev() throws Exception {
        System.out.println("obtieneSaldosCuentasFADev");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        String tiposMovimientosAExcluir = "";
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtieneSaldosCuentasFADev(fecha, idGrupo, plan, tiposMovimientosAExcluir);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getFechaPrestamo method, of class MbdMovimientos.
     */
    public void testGetFechaPrestamo() throws Exception {
        System.out.println("getFechaPrestamo");
        int idCuenta = 0;
        int idPrestamo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        long expResult = 0L;
        long result = instance.getFechaPrestamo(idCuenta, idPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getMontoPrestamoSolicitado method, of class MbdMovimientos.
     */
    public void testGetMontoPrestamoSolicitado() throws Exception {
        System.out.println("getMontoPrestamoSolicitado");
        int idCuenta = 0;
        int idPrestamo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.getMontoPrestamoSolicitado(idCuenta, idPrestamo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getMontoInteresGeneradoPrestamo method, of class MbdMovimientos.
     */
    public void testGetMontoInteresGeneradoPrestamo() throws Exception {
        System.out.println("getMontoInteresGeneradoPrestamo");
        int idCuenta = 0;
        int idPrestamo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.getMontoInteresGeneradoPrestamo(idCuenta, idPrestamo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipanteConIdCuenta method, of class MbdMovimientos.
     */
    public void testBuscaParticipanteConIdCuenta() throws Exception {
        System.out.println("buscaParticipanteConIdCuenta");
        int idParticipante = 0;
        MbdMovimientos instance = new MbdMovimientos();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipanteConIdCuenta(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getPagosAPrestamo method, of class MbdMovimientos.
     */
    public void testGetPagosAPrestamo() throws Exception {
        System.out.println("getPagosAPrestamo");
        int idCuenta = 0;
        int idPrestamo = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Vector expResult = null;
        Vector result = instance.getPagosAPrestamo(idCuenta, idPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getTotalMovimientoPrestamos method, of class MbdMovimientos.
     */
    public void testGetTotalMovimientoPrestamos() throws Exception {
        System.out.println("getTotalMovimientoPrestamos");
        int idParticipante = 0;
        int idGrupo = 0;
        int idPrestamo = 0;
        int tipoBusqueda = 0;
        MbdMovimientos instance = new MbdMovimientos();
        double expResult = 0.0;
        double result = instance.getTotalMovimientoPrestamos(idParticipante, idGrupo, idPrestamo, tipoBusqueda);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of tienePrestamoEnElMismoDiaDispersion method, of class MbdMovimientos.
     */
    public void testTienePrestamoEnElMismoDiaDispersion() throws Exception {
        System.out.println("tienePrestamoEnElMismoDiaDispersion");
        int idParticipante = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.tienePrestamoEnElMismoDiaDispersion(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of tieneLiquidacionDispersion method, of class MbdMovimientos.
     */
    public void testTieneLiquidacionDispersion() throws Exception {
        System.out.println("tieneLiquidacionDispersion");
        int idParticipante = 0;
        MbdMovimientos instance = new MbdMovimientos();
        boolean expResult = false;
        boolean result = instance.tieneLiquidacionDispersion(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of countPagosPrestamos method, of class MbdMovimientos.
     */
    public void testCountPagosPrestamos() {
        System.out.println("countPagosPrestamos");
        int idGrupo = 0;
        String plan = "";
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.countPagosPrestamos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesGrupoFA method, of class MbdMovimientos.
     */
    public void testObtenTotalesGrupoFA() throws Exception {
        System.out.println("obtenTotalesGrupoFA");
        int plan = 0;
        MbdMovimientos instance = new MbdMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenTotalesGrupoFA(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
