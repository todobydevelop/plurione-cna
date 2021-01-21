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
public class MbdConsultasTest extends TestCase {
    
    public MbdConsultasTest(String testName) {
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
     * Test of realizaConsulta method, of class MbdConsultas.
     */
    public void testRealizaConsulta() throws Exception {
        System.out.println("realizaConsulta");
        String consultaSeleccionada = "";
        MbdConsultas instance = new MbdConsultas();
        String expResult = "";
        String result = instance.realizaConsulta(consultaSeleccionada);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cargaInformacionBancos method, of class MbdConsultas.
     */
    public void testCargaInformacionBancos() throws Exception {
        System.out.println("cargaInformacionBancos");
        MbdConsultas instance = new MbdConsultas();
        boolean expResult = false;
        boolean result = instance.cargaInformacionBancos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
