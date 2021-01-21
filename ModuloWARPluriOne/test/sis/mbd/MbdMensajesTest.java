/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjMensaje;

/**
 *
 * @author LENOVO
 */
public class MbdMensajesTest extends TestCase {
    
    public MbdMensajesTest(String testName) {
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
     * Test of agregarMensaje method, of class MbdMensajes.
     */
    public void testAgregarMensaje() throws Exception {
        System.out.println("agregarMensaje");
        ObjMensaje objMensaje = null;
        MbdMensajes instance = new MbdMensajes();
        instance.agregarMensaje(objMensaje);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneMensajesCliente method, of class MbdMensajes.
     */
    public void testObtieneMensajesCliente() throws Exception {
        System.out.println("obtieneMensajesCliente");
        int idGrupo = 0;
        int plan = 0;
        MbdMensajes instance = new MbdMensajes();
        Vector expResult = null;
        Vector result = instance.obtieneMensajesCliente(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneUltimoMensaje method, of class MbdMensajes.
     */
    public void testObtieneUltimoMensaje() throws Exception {
        System.out.println("obtieneUltimoMensaje");
        MbdMensajes instance = new MbdMensajes();
        int expResult = 0;
        int result = instance.obtieneUltimoMensaje();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarMensaje method, of class MbdMensajes.
     */
    public void testEliminarMensaje() throws Exception {
        System.out.println("eliminarMensaje");
        String idMensaje = "";
        String mensaje = "";
        MbdMensajes instance = new MbdMensajes();
        instance.eliminarMensaje(idMensaje, mensaje);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarMensaje method, of class MbdMensajes.
     */
    public void testModificarMensaje() throws Exception {
        System.out.println("modificarMensaje");
        int idGrupo = 0;
        int idMensaje = 0;
        String mensaje = "";
        String descripcion = "";
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdMensajes instance = new MbdMensajes();
        boolean expResult = false;
        boolean result = instance.modificarMensaje(idGrupo, idMensaje, mensaje, descripcion, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
