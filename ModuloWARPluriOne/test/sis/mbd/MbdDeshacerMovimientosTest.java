/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdDeshacerMovimientosTest extends TestCase {
    
    public MbdDeshacerMovimientosTest(String testName) {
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
     * Test of obtenMesesDeMovimientos method, of class MbdDeshacerMovimientos.
     */
    public void testObtenMesesDeMovimientos() throws Exception {
        System.out.println("obtenMesesDeMovimientos");
        int idGrupo = 0;
        String plan = "";
        MbdDeshacerMovimientos instance = new MbdDeshacerMovimientos();
        long[] expResult = null;
        long[] result = instance.obtenMesesDeMovimientos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMesesDeMovimientosR method, of class MbdDeshacerMovimientos.
     */
    public void testObtenMesesDeMovimientosR() throws Exception {
        System.out.println("obtenMesesDeMovimientosR");
        int idGrupo = 0;
        String plan = "";
        MbdDeshacerMovimientos instance = new MbdDeshacerMovimientos();
        long[] expResult = null;
        long[] result = instance.obtenMesesDeMovimientosR(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosDiariosPorMes method, of class MbdDeshacerMovimientos.
     */
    public void testObtenMovimientosDiariosPorMes() throws Exception {
        System.out.println("obtenMovimientosDiariosPorMes");
        long fecha = 0L;
        int ID_GRUPO = 0;
        String plan = "";
        String estadoDeRegistro = "";
        MbdDeshacerMovimientos instance = new MbdDeshacerMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosDiariosPorMes(fecha, ID_GRUPO, plan, estadoDeRegistro);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarMovimientosHistoricos method, of class MbdDeshacerMovimientos.
     */
    public void testEliminarMovimientosHistoricos() throws Exception {
        System.out.println("eliminarMovimientosHistoricos");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        MbdDeshacerMovimientos instance = new MbdDeshacerMovimientos();
        boolean expResult = false;
        boolean result = instance.eliminarMovimientosHistoricos(fecha, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarMovimientos method, of class MbdDeshacerMovimientos.
     */
    public void testEliminarMovimientos() throws Exception {
        System.out.println("eliminarMovimientos");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        MbdDeshacerMovimientos instance = new MbdDeshacerMovimientos();
        String expResult = "";
        String result = instance.eliminarMovimientos(fecha, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarMovimientosPensiones method, of class MbdDeshacerMovimientos.
     */
    public void testEliminarMovimientosPensiones() throws Exception {
        System.out.println("eliminarMovimientosPensiones");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        MbdDeshacerMovimientos instance = new MbdDeshacerMovimientos();
        String expResult = "";
        String result = instance.eliminarMovimientosPensiones(fecha, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
