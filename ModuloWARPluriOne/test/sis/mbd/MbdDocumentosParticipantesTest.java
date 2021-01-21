/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjDocumentoParticipante;

/**
 *
 * @author LENOVO
 */
public class MbdDocumentosParticipantesTest extends TestCase {
    
    public MbdDocumentosParticipantesTest(String testName) {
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
     * Test of traerDocumentoParticipante method, of class MbdDocumentosParticipantes.
     */
    public void testTraerDocumentoParticipante() throws Exception {
        System.out.println("traerDocumentoParticipante");
        int idDocumentoParticipante = 0;
        MbdDocumentosParticipantes instance = new MbdDocumentosParticipantes();
        ObjDocumentoParticipante expResult = null;
        ObjDocumentoParticipante result = instance.traerDocumentoParticipante(idDocumentoParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaDocumentoParticipante method, of class MbdDocumentosParticipantes.
     */
    public void testActualizaDocumentoParticipante() throws Exception {
        System.out.println("actualizaDocumentoParticipante");
        ObjDocumentoParticipante objDocumento = null;
        MbdDocumentosParticipantes instance = new MbdDocumentosParticipantes();
        String expResult = "";
        String result = instance.actualizaDocumentoParticipante(objDocumento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaDocumentosParticipante method, of class MbdDocumentosParticipantes.
     */
    public void testActualizaDocumentosParticipante() throws Exception {
        System.out.println("actualizaDocumentosParticipante");
        Vector listaDocumentos = null;
        MbdDocumentosParticipantes instance = new MbdDocumentosParticipantes();
        String expResult = "";
        String result = instance.actualizaDocumentosParticipante(listaDocumentos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaDocumentoParticipante method, of class MbdDocumentosParticipantes.
     */
    public void testInsertaDocumentoParticipante() throws Exception {
        System.out.println("insertaDocumentoParticipante");
        ObjDocumentoParticipante objDocumento = null;
        MbdDocumentosParticipantes instance = new MbdDocumentosParticipantes();
        int expResult = 0;
        int result = instance.insertaDocumentoParticipante(objDocumento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarDocumentoParticipante method, of class MbdDocumentosParticipantes.
     */
    public void testEliminarDocumentoParticipante() throws Exception {
        System.out.println("eliminarDocumentoParticipante");
        int idDocumento = 0;
        MbdDocumentosParticipantes instance = new MbdDocumentosParticipantes();
        boolean expResult = false;
        boolean result = instance.eliminarDocumentoParticipante(idDocumento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
