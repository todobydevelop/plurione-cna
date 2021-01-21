/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Date;
import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjResultadoLiquidacion;

/**
 *
 * @author LENOVO
 */
public class MbdLiquidacionesTest extends TestCase {
    
    public MbdLiquidacionesTest(String testName) {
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
     * Test of liquidarParticipante method, of class MbdLiquidaciones.
     */
    public void testLiquidarParticipante() throws Exception {
        System.out.println("liquidarParticipante");
        int idCuenta = 0;
        Date fecha = null;
        int idPlan = 0;
        double monto = 0.0;
        double comision = 0.0;
        boolean conIntereses = false;
        int tipoLiquidacion = 0;
        int idGrupo = 0;
        Hashtable parametros = null;
        MbdLiquidaciones instance = new MbdLiquidaciones();
        ObjResultadoLiquidacion expResult = null;
        ObjResultadoLiquidacion result = instance.liquidarParticipante(idCuenta, fecha, idPlan, monto, comision, conIntereses, tipoLiquidacion, idGrupo, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of liquidarParticipantePensiones method, of class MbdLiquidaciones.
     */
    public void testLiquidarParticipantePensiones() throws Exception {
        System.out.println("liquidarParticipantePensiones");
        int idCuenta = 0;
        Date fecha = null;
        double liquidacionAEB = 0.0;
        double liquidacionAEAL = 0.0;
        double liquidacionIAEBL = 0.0;
        double liquidacionIAEAL = 0.0;
        double aportacionesEmpleado = 0.0;
        double interesesEmpleado = 0.0;
        double comision = 0.0;
        double comisionAdministracion = 0.0;
        boolean conIntereses = false;
        int tipoLiquidacion = 0;
        int idGrupo = 0;
        Hashtable parametros = null;
        MbdLiquidaciones instance = new MbdLiquidaciones();
        ObjResultadoLiquidacion expResult = null;
        ObjResultadoLiquidacion result = instance.liquidarParticipantePensiones(idCuenta, fecha, liquidacionAEB, liquidacionAEAL, liquidacionIAEBL, liquidacionIAEAL, aportacionesEmpleado, interesesEmpleado, comision, comisionAdministracion, conIntereses, tipoLiquidacion, idGrupo, parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenFechaLiquidacion method, of class MbdLiquidaciones.
     */
    public void testObtenFechaLiquidacion() throws Exception {
        System.out.println("obtenFechaLiquidacion");
        int idCuenta = 0;
        MbdLiquidaciones instance = new MbdLiquidaciones();
        long expResult = 0L;
        long result = instance.obtenFechaLiquidacion(idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verSaldoTransito method, of class MbdLiquidaciones.
     */
    public void testVerSaldoTransito() throws Exception {
        System.out.println("verSaldoTransito");
        int idEmpresa = 0;
        int idPlan = 0;
        MbdLiquidaciones instance = new MbdLiquidaciones();
        double expResult = 0.0;
        double result = instance.verSaldoTransito(idEmpresa, idPlan);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerParticipantesTransito method, of class MbdLiquidaciones.
     */
    public void testObtenerParticipantesTransito() throws Exception {
        System.out.println("obtenerParticipantesTransito");
        int idEmpresa = 0;
        int idPlan = 0;
        MbdLiquidaciones instance = new MbdLiquidaciones();
        Vector expResult = null;
        Vector result = instance.obtenerParticipantesTransito(idEmpresa, idPlan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of retiraTransitoParticipantes method, of class MbdLiquidaciones.
     */
    public void testRetiraTransitoParticipantes() throws Exception {
        System.out.println("retiraTransitoParticipantes");
        int cuenta = 0;
        int idPlan = 0;
        MbdLiquidaciones instance = new MbdLiquidaciones();
        boolean expResult = false;
        boolean result = instance.retiraTransitoParticipantes(cuenta, idPlan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientoLquidacionInteres method, of class MbdLiquidaciones.
     */
    public void testInsertaMovimientoLquidacionInteres() throws Exception {
        System.out.println("insertaMovimientoLquidacionInteres");
        long fecha = 0L;
        int idCuenta = 0;
        int idTipoMovimiento = 0;
        String monto = "";
        String saldo = "";
        MbdLiquidaciones instance = new MbdLiquidaciones();
        instance.insertaMovimientoLquidacionInteres(fecha, idCuenta, idTipoMovimiento, monto, saldo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aplicarDispersiones2 method, of class MbdLiquidaciones.
     */
    public void testAplicarDispersiones2() throws Exception {
        System.out.println("aplicarDispersiones2");
        String[] lista = null;
        String[] monto = null;
        String conComision = "";
        int idGrupo = 0;
        int idUsuario = 0;
        String tipoLiq = "";
        String tipo = "";
        MbdLiquidaciones instance = new MbdLiquidaciones();
        Hashtable expResult = null;
        Hashtable result = instance.aplicarDispersiones2(lista, monto, conComision, idGrupo, idUsuario, tipoLiq, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of testObteniendoFolio method, of class MbdLiquidaciones.
     */
    public void testTestObteniendoFolio() throws Exception {
        System.out.println("testObteniendoFolio");
        MbdLiquidaciones instance = new MbdLiquidaciones();
        int expResult = 0;
        int result = instance.testObteniendoFolio();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
