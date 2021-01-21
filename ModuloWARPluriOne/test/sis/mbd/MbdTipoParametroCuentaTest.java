/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdTipoParametroCuentaTest extends TestCase {
    
    public MbdTipoParametroCuentaTest(String testName) {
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
     * Test of obtenerIdTipoParametroCuenta method, of class MbdTipoParametroCuenta.
     */
    public void testObtenerIdTipoParametroCuenta() throws Exception {
        System.out.println("obtenerIdTipoParametroCuenta");
        String descripcion = "";
        MbdTipoParametroCuenta instance = new MbdTipoParametroCuenta();
        int expResult = 0;
        int result = instance.obtenerIdTipoParametroCuenta(descripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerDescripcionTipoParametroCuenta method, of class MbdTipoParametroCuenta.
     */
    public void testObtenerDescripcionTipoParametroCuenta() throws Exception {
        System.out.println("obtenerDescripcionTipoParametroCuenta");
        int idTipoParametroCuenta = 0;
        MbdTipoParametroCuenta instance = new MbdTipoParametroCuenta();
        String expResult = "";
        String result = instance.obtenerDescripcionTipoParametroCuenta(idTipoParametroCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
