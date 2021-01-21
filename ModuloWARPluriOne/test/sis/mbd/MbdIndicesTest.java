/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdIndicesTest extends TestCase {
    
    public MbdIndicesTest(String testName) {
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
     * Test of obtenIndice method, of class MbdIndices.
     */
    public void testObtenIndice() throws Exception {
        System.out.println("obtenIndice");
        long fecha = 0L;
        int idIndice = 0;
        MbdIndices instance = new MbdIndices();
        double expResult = 0.0;
        double result = instance.obtenIndice(fecha, idIndice);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenUltimoIndice method, of class MbdIndices.
     */
    public void testObtenUltimoIndice() throws Exception {
        System.out.println("obtenUltimoIndice");
        int idIndice = 0;
        MbdIndices instance = new MbdIndices();
        double expResult = 0.0;
        double result = instance.obtenUltimoIndice(idIndice);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenIndices method, of class MbdIndices.
     */
    public void testObtenIndices() throws Exception {
        System.out.println("obtenIndices");
        long fecha = 0L;
        MbdIndices instance = new MbdIndices();
        double[] expResult = null;
        double[] result = instance.obtenIndices(fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMaximaFechaIndices method, of class MbdIndices.
     */
    public void testObtenMaximaFechaIndices() throws Exception {
        System.out.println("obtenMaximaFechaIndices");
        MbdIndices instance = new MbdIndices();
        long expResult = 0L;
        long result = instance.obtenMaximaFechaIndices();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenUltimosIndices method, of class MbdIndices.
     */
    public void testObtenUltimosIndices() throws Exception {
        System.out.println("obtenUltimosIndices");
        MbdIndices instance = new MbdIndices();
        double[] expResult = null;
        double[] result = instance.obtenUltimosIndices();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarIndices method, of class MbdIndices.
     */
    public void testActualizarIndices() throws Exception {
        System.out.println("actualizarIndices");
        long fecha = 0L;
        double[] indices = null;
        MbdIndices instance = new MbdIndices();
        boolean expResult = false;
        boolean result = instance.actualizarIndices(fecha, indices);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarIndice method, of class MbdIndices.
     */
    public void testActualizarIndice() throws Exception {
        System.out.println("actualizarIndice");
        long fecha = 0L;
        int tipo = 0;
        double valor = 0.0;
        MbdIndices instance = new MbdIndices();
        boolean expResult = false;
        boolean result = instance.actualizarIndice(fecha, tipo, valor);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
