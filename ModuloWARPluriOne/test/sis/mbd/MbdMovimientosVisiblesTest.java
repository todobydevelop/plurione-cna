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
public class MbdMovimientosVisiblesTest extends TestCase {
    
    public MbdMovimientosVisiblesTest(String testName) {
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
     * Test of obtenerMovimientosVisiblesDeGrupo method, of class MbdMovimientosVisibles.
     */
    public void testObtenerMovimientosVisiblesDeGrupo() throws Exception {
        System.out.println("obtenerMovimientosVisiblesDeGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdMovimientosVisibles instance = new MbdMovimientosVisibles();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerMovimientosVisiblesDeGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarMovimientosVisibles method, of class MbdMovimientosVisibles.
     */
    public void testActualizarMovimientosVisibles() throws Exception {
        System.out.println("actualizarMovimientosVisibles");
        int idGrupo = 0;
        String plan = "";
        Vector movimientosQueSeVen = null;
        MbdMovimientosVisibles instance = new MbdMovimientosVisibles();
        boolean expResult = false;
        boolean result = instance.actualizarMovimientosVisibles(idGrupo, plan, movimientosQueSeVen);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
