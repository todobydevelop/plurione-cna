/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.ArrayList;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjBitacoraArchivos;

/**
 *
 * @author LENOVO
 */
public class MbdBitacoraArchivosTest extends TestCase {
    
    public MbdBitacoraArchivosTest(String testName) {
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
     * Test of insertaBitacoraArchivos method, of class MbdBitacoraArchivos.
     */
    public void testInsertaBitacoraArchivos() throws Exception {
        System.out.println("insertaBitacoraArchivos");
        ObjBitacoraArchivos objBitacoraArchivos = null;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        boolean expResult = false;
        boolean result = instance.insertaBitacoraArchivos(objBitacoraArchivos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNombreArchivo method, of class MbdBitacoraArchivos.
     */
    public void testTraerNombreArchivo() throws Exception {
        System.out.println("traerNombreArchivo");
        int idBitacora = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        String expResult = "";
        String result = instance.traerNombreArchivo(idBitacora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of leerBitacora method, of class MbdBitacoraArchivos.
     */
    public void testLeerBitacora() throws Exception {
        System.out.println("leerBitacora");
        int idBitacora = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        ArrayList expResult = null;
        ArrayList result = instance.leerBitacora(idBitacora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of leerArchivoBitacora method, of class MbdBitacoraArchivos.
     */
    public void testLeerArchivoBitacora() throws Exception {
        System.out.println("leerArchivoBitacora");
        int idBitacora = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        byte[] expResult = null;
        byte[] result = instance.leerArchivoBitacora(idBitacora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNombresArchivos method, of class MbdBitacoraArchivos.
     */
    public void testTraerNombresArchivos() throws Exception {
        System.out.println("traerNombresArchivos");
        int idUsuario = 0;
        int idGrupo = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        Vector expResult = null;
        Vector result = instance.traerNombresArchivos(idUsuario, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNombresArchivosArrayList method, of class MbdBitacoraArchivos.
     */
    public void testTraerNombresArchivosArrayList() throws Exception {
        System.out.println("traerNombresArchivosArrayList");
        int idUsuario = 0;
        int idGrupo = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        ArrayList expResult = null;
        ArrayList result = instance.traerNombresArchivosArrayList(idUsuario, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerArchivos method, of class MbdBitacoraArchivos.
     */
    public void testTraerArchivos() throws Exception {
        System.out.println("traerArchivos");
        int idGrupo = 0;
        int tipo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        Vector expResult = null;
        Vector result = instance.traerArchivos(idGrupo, tipo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerArchivosOrdenados method, of class MbdBitacoraArchivos.
     */
    public void testTraerArchivosOrdenados() throws Exception {
        System.out.println("traerArchivosOrdenados");
        int idGrupo = 0;
        int tipo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        Vector expResult = null;
        Vector result = instance.traerArchivosOrdenados(idGrupo, tipo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerDatoArchPrestamo method, of class MbdBitacoraArchivos.
     */
    public void testTraerDatoArchPrestamo() throws Exception {
        System.out.println("traerDatoArchPrestamo");
        int idGrupo = 0;
        int tipo = 0;
        int idParticipante = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        Vector expResult = null;
        Vector result = instance.traerDatoArchPrestamo(idGrupo, tipo, idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarArchivo method, of class MbdBitacoraArchivos.
     */
    public void testEliminarArchivo() throws Exception {
        System.out.println("eliminarArchivo");
        int id = 0;
        MbdBitacoraArchivos instance = new MbdBitacoraArchivos();
        instance.eliminarArchivo(id);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
