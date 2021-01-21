/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdTipoMovimientosTest extends TestCase {
    
    public MbdTipoMovimientosTest(String testName) {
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
     * Test of obtenTiposMovimiento method, of class MbdTipoMovimientos.
     */
    public void testObtenTiposMovimiento_String() throws Exception {
        System.out.println("obtenTiposMovimiento");
        String plan = "";
        MbdTipoMovimientos instance = new MbdTipoMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenTiposMovimiento(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTiposMovimiento method, of class MbdTipoMovimientos.
     */
    public void testObtenTiposMovimiento_String_int() throws Exception {
        System.out.println("obtenTiposMovimiento");
        String plan = "";
        int idGrupo = 0;
        MbdTipoMovimientos instance = new MbdTipoMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenTiposMovimiento(plan, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTiposMovimientos method, of class MbdTipoMovimientos.
     */
    public void testObtenTiposMovimientos() throws Exception {
        System.out.println("obtenTiposMovimientos");
        String plan = "";
        MbdTipoMovimientos instance = new MbdTipoMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenTiposMovimientos(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaTipoMovimiento method, of class MbdTipoMovimientos.
     */
    public void testInsertaTipoMovimiento() throws Exception {
        System.out.println("insertaTipoMovimiento");
        MbdTipoMovimientos instance = new MbdTipoMovimientos();
        instance.insertaTipoMovimiento();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTiposMovimientoPorClasificacion method, of class MbdTipoMovimientos.
     */
    public void testObtenTiposMovimientoPorClasificacion() throws Exception {
        System.out.println("obtenTiposMovimientoPorClasificacion");
        String plan = "";
        int idGrupo = 0;
        MbdTipoMovimientos instance = new MbdTipoMovimientos();
        Vector expResult = null;
        Vector result = instance.obtenTiposMovimientoPorClasificacion(plan, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTiposMovimientoPPConTextoPorParametro method, of class MbdTipoMovimientos.
     */
    public void testObtenTiposMovimientoPPConTextoPorParametro() throws Exception {
        System.out.println("obtenTiposMovimientoPPConTextoPorParametro");
        String[] encabezadoReporte = null;
        MbdTipoMovimientos instance = new MbdTipoMovimientos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenTiposMovimientoPPConTextoPorParametro(encabezadoReporte);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
