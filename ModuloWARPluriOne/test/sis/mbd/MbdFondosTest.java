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
public class MbdFondosTest extends TestCase {
    
    public MbdFondosTest(String testName) {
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
     * Test of buscaIdFondo method, of class MbdFondos.
     */
    public void testBuscaIdFondo() throws Exception {
        System.out.println("buscaIdFondo");
        int idGrupo = 0;
        String detalleFondo = "";
        String plan = "";
        MbdFondos instance = new MbdFondos();
        String expResult = "";
        String result = instance.buscaIdFondo(idGrupo, detalleFondo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaFondos method, of class MbdFondos.
     */
    public void testInsertaFondos() throws Exception {
        System.out.println("insertaFondos");
        int idGrupo = 0;
        String relacionFondos = "";
        String plan = "";
        MbdFondos instance = new MbdFondos();
        instance.insertaFondos(idGrupo, relacionFondos, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaFondo method, of class MbdFondos.
     */
    public void testBuscaFondo() throws Exception {
        System.out.println("buscaFondo");
        int idGrupo = 0;
        String descipcionFondo = "";
        String plan = "";
        MbdFondos instance = new MbdFondos();
        boolean expResult = false;
        boolean result = instance.buscaFondo(idGrupo, descipcionFondo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of borrarFondo method, of class MbdFondos.
     */
    public void testBorrarFondo() throws Exception {
        System.out.println("borrarFondo");
        int idfondo = 0;
        MbdFondos instance = new MbdFondos();
        instance.borrarFondo(idfondo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarFondo method, of class MbdFondos.
     */
    public void testModificarFondo() throws Exception {
        System.out.println("modificarFondo");
        int idGrupo = 0;
        int idFondo = 0;
        String detalleFondo = "";
        MbdFondos instance = new MbdFondos();
        boolean expResult = false;
        boolean result = instance.modificarFondo(idGrupo, idFondo, detalleFondo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaFondos method, of class MbdFondos.
     */
    public void testActualizaFondos() throws Exception {
        System.out.println("actualizaFondos");
        int idGrupo = 0;
        String plan = "";
        Vector fondos = null;
        String accion = "";
        MbdFondos instance = new MbdFondos();
        instance.actualizaFondos(idGrupo, plan, fondos, accion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of movimientosActivos method, of class MbdFondos.
     */
    public void testMovimientosActivos() throws Exception {
        System.out.println("movimientosActivos");
        String plan = "";
        MbdFondos instance = new MbdFondos();
        Vector expResult = null;
        Vector result = instance.movimientosActivos(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenFondos method, of class MbdFondos.
     */
    public void testObtenFondos() throws Exception {
        System.out.println("obtenFondos");
        int idGrupo = 0;
        String plan = "";
        MbdFondos instance = new MbdFondos();
        Vector expResult = null;
        Vector result = instance.obtenFondos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenRelacionFondos method, of class MbdFondos.
     */
    public void testObtenRelacionFondos() throws Exception {
        System.out.println("obtenRelacionFondos");
        int idGrupo = 0;
        MbdFondos instance = new MbdFondos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenRelacionFondos(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenDetalleFondo method, of class MbdFondos.
     */
    public void testObtenDetalleFondo() throws Exception {
        System.out.println("obtenDetalleFondo");
        int idFondo = 0;
        MbdFondos instance = new MbdFondos();
        String expResult = "";
        String result = instance.obtenDetalleFondo(idFondo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
