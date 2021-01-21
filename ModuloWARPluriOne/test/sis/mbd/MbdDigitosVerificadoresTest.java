/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import junit.framework.TestCase;
import sis.obj.ObjDigitoVerificador;

/**
 *
 * @author LENOVO
 */
public class MbdDigitosVerificadoresTest extends TestCase {
    
    public MbdDigitosVerificadoresTest(String testName) {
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
     * Test of traerDigitoVerificador method, of class MbdDigitosVerificadores.
     */
    public void testTraerDigitoVerificador() throws Exception {
        System.out.println("traerDigitoVerificador");
        String idParticipante = "";
        MbdDigitosVerificadores instance = new MbdDigitosVerificadores();
        ObjDigitoVerificador expResult = null;
        ObjDigitoVerificador result = instance.traerDigitoVerificador(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaDigitoVerificador method, of class MbdDigitosVerificadores.
     */
    public void testInsertaDigitoVerificador() throws Exception {
        System.out.println("insertaDigitoVerificador");
        ObjDigitoVerificador objDigito = null;
        MbdDigitosVerificadores instance = new MbdDigitosVerificadores();
        boolean expResult = false;
        boolean result = instance.insertaDigitoVerificador(objDigito);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaDigitoVerificador method, of class MbdDigitosVerificadores.
     */
    public void testActualizaDigitoVerificador() throws Exception {
        System.out.println("actualizaDigitoVerificador");
        ObjDigitoVerificador objDigito = null;
        MbdDigitosVerificadores instance = new MbdDigitosVerificadores();
        boolean expResult = false;
        boolean result = instance.actualizaDigitoVerificador(objDigito);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaDigitoVerificador method, of class MbdDigitosVerificadores.
     */
    public void testEliminaDigitoVerificador_ObjDigitoVerificador() throws Exception {
        System.out.println("eliminaDigitoVerificador");
        ObjDigitoVerificador objDigito = null;
        MbdDigitosVerificadores instance = new MbdDigitosVerificadores();
        boolean expResult = false;
        boolean result = instance.eliminaDigitoVerificador(objDigito);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaDigitoVerificador method, of class MbdDigitosVerificadores.
     */
    public void testEliminaDigitoVerificador_int() throws Exception {
        System.out.println("eliminaDigitoVerificador");
        int idCuenta = 0;
        MbdDigitosVerificadores instance = new MbdDigitosVerificadores();
        instance.eliminaDigitoVerificador(idCuenta);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
