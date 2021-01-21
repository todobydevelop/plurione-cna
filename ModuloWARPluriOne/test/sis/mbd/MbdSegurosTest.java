/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjSeguro;

/**
 *
 * @author LENOVO
 */
public class MbdSegurosTest extends TestCase {
    
    public MbdSegurosTest(String testName) {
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
     * Test of traerSeguro method, of class MbdSeguros.
     */
    public void testTraerSeguro() throws Exception {
        System.out.println("traerSeguro");
        String numeroPoliza = "";
        String mecanica = "";
        MbdSeguros instance = new MbdSeguros();
        ObjSeguro expResult = null;
        ObjSeguro result = instance.traerSeguro(numeroPoliza, mecanica);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSegurosPorFormaDePago method, of class MbdSeguros.
     */
    public void testTraerSegurosPorFormaDePago() throws Exception {
        System.out.println("traerSegurosPorFormaDePago");
        int formaDePago = 0;
        MbdSeguros instance = new MbdSeguros();
        Vector expResult = null;
        Vector result = instance.traerSegurosPorFormaDePago(formaDePago);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeguros method, of class MbdSeguros.
     */
    public void testTraerSeguros() throws Exception {
        System.out.println("traerSeguros");
        int idCuenta = 0;
        MbdSeguros instance = new MbdSeguros();
        Vector expResult = null;
        Vector result = instance.traerSeguros(idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaExistenciaSeguroXFormaDePago method, of class MbdSeguros.
     */
    public void testVerificaExistenciaSeguroXFormaDePago() throws Exception {
        System.out.println("verificaExistenciaSeguroXFormaDePago");
        int idCuenta = 0;
        String formaDePago = "";
        MbdSeguros instance = new MbdSeguros();
        boolean expResult = false;
        boolean result = instance.verificaExistenciaSeguroXFormaDePago(idCuenta, formaDePago);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaSeguroParticipante method, of class MbdSeguros.
     */
    public void testActualizaSeguroParticipante() throws Exception {
        System.out.println("actualizaSeguroParticipante");
        ObjSeguro objSeguro = null;
        MbdSeguros instance = new MbdSeguros();
        String expResult = "";
        String result = instance.actualizaSeguroParticipante(objSeguro);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaSeguro method, of class MbdSeguros.
     */
    public void testInsertaSeguro() throws Exception {
        System.out.println("insertaSeguro");
        ObjSeguro objSeguro = null;
        MbdSeguros instance = new MbdSeguros();
        String expResult = "";
        String result = instance.insertaSeguro(objSeguro);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarSeguro method, of class MbdSeguros.
     */
    public void testEliminarSeguro() throws Exception {
        System.out.println("eliminarSeguro");
        String numeroPoliza = "";
        String idParticipante = "";
        String aseguradora = "";
        MbdSeguros instance = new MbdSeguros();
        boolean expResult = false;
        boolean result = instance.eliminarSeguro(numeroPoliza, idParticipante, aseguradora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificarSeguros method, of class MbdSeguros.
     */
    public void testVerificarSeguros() throws Exception {
        System.out.println("verificarSeguros");
        int idGrupo = 0;
        String plan = "";
        Vector elementoAportacion = null;
        MbdSeguros instance = new MbdSeguros();
        Vector expResult = null;
        Vector result = instance.verificarSeguros(idGrupo, plan, elementoAportacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
