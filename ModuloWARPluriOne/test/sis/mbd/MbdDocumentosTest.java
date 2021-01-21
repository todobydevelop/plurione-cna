/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjDocumento;

/**
 *
 * @author LENOVO
 */
public class MbdDocumentosTest extends TestCase {
    
    public MbdDocumentosTest(String testName) {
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
     * Test of agregarDocumento method, of class MbdDocumentos.
     */
    public void testAgregarDocumento() throws Exception {
        System.out.println("agregarDocumento");
        ObjDocumento objDocumento = null;
        MbdDocumentos instance = new MbdDocumentos();
        instance.agregarDocumento(objDocumento);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneDocumentosCliente method, of class MbdDocumentos.
     */
    public void testObtieneDocumentosCliente() throws Exception {
        System.out.println("obtieneDocumentosCliente");
        int idGrupo = 0;
        int plan = 0;
        MbdDocumentos instance = new MbdDocumentos();
        Vector expResult = null;
        Vector result = instance.obtieneDocumentosCliente(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneUltimoDocumento method, of class MbdDocumentos.
     */
    public void testObtieneUltimoDocumento() throws Exception {
        System.out.println("obtieneUltimoDocumento");
        MbdDocumentos instance = new MbdDocumentos();
        int expResult = 0;
        int result = instance.obtieneUltimoDocumento();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarDocumento method, of class MbdDocumentos.
     */
    public void testEliminarDocumento() throws Exception {
        System.out.println("eliminarDocumento");
        String idDocumento = "";
        String nombre = "";
        MbdDocumentos instance = new MbdDocumentos();
        instance.eliminarDocumento(idDocumento, nombre);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
