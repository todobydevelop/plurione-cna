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
public class MbdResumenDeControlEmpresasTest extends TestCase {
    
    public MbdResumenDeControlEmpresasTest(String testName) {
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
     * Test of obtieneInformacionGruposConMovimientos method, of class MbdResumenDeControlEmpresas.
     */
    public void testObtieneInformacionGruposConMovimientos() throws Exception {
        System.out.println("obtieneInformacionGruposConMovimientos");
        int plan = 0;
        MbdResumenDeControlEmpresas instance = new MbdResumenDeControlEmpresas();
        Vector expResult = null;
        Vector result = instance.obtieneInformacionGruposConMovimientos(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneInformacionGruposSinMovimientos method, of class MbdResumenDeControlEmpresas.
     */
    public void testObtieneInformacionGruposSinMovimientos() throws Exception {
        System.out.println("obtieneInformacionGruposSinMovimientos");
        int plan = 0;
        MbdResumenDeControlEmpresas instance = new MbdResumenDeControlEmpresas();
        Vector expResult = null;
        Vector result = instance.obtieneInformacionGruposSinMovimientos(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
