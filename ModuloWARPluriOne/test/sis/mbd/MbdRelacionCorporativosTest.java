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
public class MbdRelacionCorporativosTest extends TestCase {
    
    public MbdRelacionCorporativosTest(String testName) {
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
     * Test of traerGruposSeleccionables method, of class MbdRelacionCorporativos.
     */
    public void testTraerGruposSeleccionables() throws Exception {
        System.out.println("traerGruposSeleccionables");
        String idCorporativo = "";
        MbdRelacionCorporativos instance = new MbdRelacionCorporativos();
        Vector expResult = null;
        Vector result = instance.traerGruposSeleccionables(idCorporativo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerIdentificadoresGrupoEnEsteCorporativo method, of class MbdRelacionCorporativos.
     */
    public void testTraerIdentificadoresGrupoEnEsteCorporativo() throws Exception {
        System.out.println("traerIdentificadoresGrupoEnEsteCorporativo");
        String idCorporativo = "";
        MbdRelacionCorporativos instance = new MbdRelacionCorporativos();
        Hashtable expResult = null;
        Hashtable result = instance.traerIdentificadoresGrupoEnEsteCorporativo(idCorporativo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaRelaciones method, of class MbdRelacionCorporativos.
     */
    public void testInsertaRelaciones() throws Exception {
        System.out.println("insertaRelaciones");
        String idCorporativo = "";
        Vector relaciones = null;
        MbdRelacionCorporativos instance = new MbdRelacionCorporativos();
        boolean expResult = false;
        boolean result = instance.insertaRelaciones(idCorporativo, relaciones);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEmpresasPorPlan method, of class MbdRelacionCorporativos.
     */
    public void testObtenerEmpresasPorPlan() throws Exception {
        System.out.println("obtenerEmpresasPorPlan");
        int idCorporativo = 0;
        MbdRelacionCorporativos instance = new MbdRelacionCorporativos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerEmpresasPorPlan(idCorporativo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
