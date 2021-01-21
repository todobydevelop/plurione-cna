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
public class MbdReporteFiniquitoEmpresaTest extends TestCase {
    
    public MbdReporteFiniquitoEmpresaTest(String testName) {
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
     * Test of obtenParticipantes method, of class MbdReporteFiniquitoEmpresa.
     */
    public void testObtenParticipantes_int_String() throws Exception {
        System.out.println("obtenParticipantes");
        int idGrupo = 0;
        String plan = "";
        MbdReporteFiniquitoEmpresa instance = new MbdReporteFiniquitoEmpresa();
        Vector expResult = null;
        Vector result = instance.obtenParticipantes(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParticipantes method, of class MbdReporteFiniquitoEmpresa.
     */
    public void testObtenParticipantes_3args() throws Exception {
        System.out.println("obtenParticipantes");
        int idGrupo = 0;
        String plan = "";
        int idStatus = 0;
        MbdReporteFiniquitoEmpresa instance = new MbdReporteFiniquitoEmpresa();
        Vector expResult = null;
        Vector result = instance.obtenParticipantes(idGrupo, plan, idStatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenIdCuentas method, of class MbdReporteFiniquitoEmpresa.
     */
    public void testObtenIdCuentas() throws Exception {
        System.out.println("obtenIdCuentas");
        Vector participantes = null;
        String plan = "";
        MbdReporteFiniquitoEmpresa instance = new MbdReporteFiniquitoEmpresa();
        Hashtable expResult = null;
        Hashtable result = instance.obtenIdCuentas(participantes, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
