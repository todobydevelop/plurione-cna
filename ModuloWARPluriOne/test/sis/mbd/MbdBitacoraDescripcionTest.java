/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.ArrayList;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjBitacoraDescripcion;

/**
 *
 * @author LENOVO
 */
public class MbdBitacoraDescripcionTest extends TestCase {
    
    public MbdBitacoraDescripcionTest(String testName) {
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
     * Test of insertaBitacoraDescripcion method, of class MbdBitacoraDescripcion.
     */
    public void testInsertaBitacoraDescripcion() throws Exception {
        System.out.println("insertaBitacoraDescripcion");
        ObjBitacoraDescripcion objBitacoraDescripcion = null;
        MbdBitacoraDescripcion instance = new MbdBitacoraDescripcion();
        boolean expResult = false;
        boolean result = instance.insertaBitacoraDescripcion(objBitacoraDescripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeDescripcion method, of class MbdBitacoraDescripcion.
     */
    public void testExisteDescripcion() throws Exception {
        System.out.println("existeDescripcion");
        int idBitacora = 0;
        MbdBitacoraDescripcion instance = new MbdBitacoraDescripcion();
        boolean expResult = false;
        boolean result = instance.existeDescripcion(idBitacora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerDescripcion method, of class MbdBitacoraDescripcion.
     */
    public void testTraerDescripcion() throws Exception {
        System.out.println("traerDescripcion");
        int idBitacora = 0;
        MbdBitacoraDescripcion instance = new MbdBitacoraDescripcion();
        ArrayList expResult = null;
        ArrayList result = instance.traerDescripcion(idBitacora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerInformacion method, of class MbdBitacoraDescripcion.
     */
    public void testTraerInformacion_4args() throws Exception {
        System.out.println("traerInformacion");
        int idGrupo = 0;
        int tipo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacoraDescripcion instance = new MbdBitacoraDescripcion();
        Vector expResult = null;
        Vector result = instance.traerInformacion(idGrupo, tipo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerInformacion method, of class MbdBitacoraDescripcion.
     */
    public void testTraerInformacion_3args() throws Exception {
        System.out.println("traerInformacion");
        int idBitacora = 0;
        int idGrupo = 0;
        int tipo = 0;
        MbdBitacoraDescripcion instance = new MbdBitacoraDescripcion();
        ObjBitacoraDescripcion expResult = null;
        ObjBitacoraDescripcion result = instance.traerInformacion(idBitacora, idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
