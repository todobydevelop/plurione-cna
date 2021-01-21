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
public class MbdResumenDeEmpresasTest extends TestCase {
    
    public MbdResumenDeEmpresasTest(String testName) {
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
     * Test of obtieneInformacionGruposPP method, of class MbdResumenDeEmpresas.
     */
    public void testObtieneInformacionGruposPP() throws Exception {
        System.out.println("obtieneInformacionGruposPP");
        int plan = 0;
        MbdResumenDeEmpresas instance = new MbdResumenDeEmpresas();
        Vector expResult = null;
        Vector result = instance.obtieneInformacionGruposPP(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneInformacionGruposFA method, of class MbdResumenDeEmpresas.
     */
    public void testObtieneInformacionGruposFA() throws Exception {
        System.out.println("obtieneInformacionGruposFA");
        int plan = 0;
        MbdResumenDeEmpresas instance = new MbdResumenDeEmpresas();
        instance.obtieneInformacionGruposFA(plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of guardaReporte method, of class MbdResumenDeEmpresas.
     */
    public void testGuardaReporte() throws Exception {
        System.out.println("guardaReporte");
        Vector informacionGrupos = null;
        int plan = 0;
        MbdResumenDeEmpresas instance = new MbdResumenDeEmpresas();
        instance.guardaReporte(informacionGrupos, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
