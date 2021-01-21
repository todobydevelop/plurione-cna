/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.io.File;
import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdArchivosTest extends TestCase {
    
    public MbdArchivosTest(String testName) {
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
     * Test of insertaArchivo method, of class MbdArchivos.
     */
    public void testInsertaArchivo() throws Exception {
        System.out.println("insertaArchivo");
        int idGrupo = 0;
        String plan = "";
        File archivo = null;
        int tipo = 0;
        MbdArchivos instance = new MbdArchivos();
        boolean expResult = false;
        boolean result = instance.insertaArchivo(idGrupo, plan, archivo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerImagen method, of class MbdArchivos.
     */
    public void testTraerImagen() throws Exception {
        System.out.println("traerImagen");
        int idGrupo = 0;
        String plan = "";
        MbdArchivos instance = new MbdArchivos();
        byte[] expResult = null;
        byte[] result = instance.traerImagen(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaArchivoTemporal method, of class MbdArchivos.
     */
    public void testInsertaArchivoTemporal() throws Exception {
        System.out.println("insertaArchivoTemporal");
        String nombreArchivo = "";
        String archivo = "";
        MbdArchivos instance = new MbdArchivos();
        String expResult = "";
        String result = instance.insertaArchivoTemporal(nombreArchivo, archivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
