/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjCorporativo;

/**
 *
 * @author LENOVO
 */
public class MbdCorporativosTest extends TestCase {
    
    public MbdCorporativosTest(String testName) {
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
     * Test of obtenCorporativos method, of class MbdCorporativos.
     */
    public void testObtenCorporativos() throws Exception {
        System.out.println("obtenCorporativos");
        MbdCorporativos instance = new MbdCorporativos();
        Vector expResult = null;
        Vector result = instance.obtenCorporativos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenCorporativosPorAnio method, of class MbdCorporativos.
     */
    public void testObtenCorporativosPorAnio() throws Exception {
        System.out.println("obtenCorporativosPorAnio");
        MbdCorporativos instance = new MbdCorporativos();
        Vector expResult = null;
        Vector result = instance.obtenCorporativosPorAnio();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaCorporativo method, of class MbdCorporativos.
     */
    public void testBuscaCorporativo() throws Exception {
        System.out.println("buscaCorporativo");
        String nombre = "";
        MbdCorporativos instance = new MbdCorporativos();
        ObjCorporativo expResult = null;
        ObjCorporativo result = instance.buscaCorporativo(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaCorporativo method, of class MbdCorporativos.
     */
    public void testInsertaCorporativo() throws Exception {
        System.out.println("insertaCorporativo");
        String nombre = "";
        MbdCorporativos instance = new MbdCorporativos();
        instance.insertaCorporativo(nombre);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarCorporativo method, of class MbdCorporativos.
     */
    public void testModificarCorporativo() throws Exception {
        System.out.println("modificarCorporativo");
        String idCorporativo = "";
        String nombre = "";
        MbdCorporativos instance = new MbdCorporativos();
        instance.modificarCorporativo(idCorporativo, nombre);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaCorporativo method, of class MbdCorporativos.
     */
    public void testEliminaCorporativo() throws Exception {
        System.out.println("eliminaCorporativo");
        String idCorporativo = "";
        MbdCorporativos instance = new MbdCorporativos();
        instance.eliminaCorporativo(idCorporativo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosGruposDelMismoCorporativoExceptoEste method, of class MbdCorporativos.
     */
    public void testTraerTodosLosGruposDelMismoCorporativoExceptoEste() throws Exception {
        System.out.println("traerTodosLosGruposDelMismoCorporativoExceptoEste");
        int idGrupo = 0;
        MbdCorporativos instance = new MbdCorporativos();
        Vector expResult = null;
        Vector result = instance.traerTodosLosGruposDelMismoCorporativoExceptoEste(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerNombreCorporativo method, of class MbdCorporativos.
     */
    public void testObtenerNombreCorporativo() throws Exception {
        System.out.println("obtenerNombreCorporativo");
        int idCorporativo = 0;
        MbdCorporativos instance = new MbdCorporativos();
        String expResult = "";
        String result = instance.obtenerNombreCorporativo(idCorporativo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEmpDeCorporativo method, of class MbdCorporativos.
     */
    public void testObtenerEmpDeCorporativo() throws Exception {
        System.out.println("obtenerEmpDeCorporativo");
        int idCorporativo = 0;
        MbdCorporativos instance = new MbdCorporativos();
        Vector expResult = null;
        Vector result = instance.obtenerEmpDeCorporativo(idCorporativo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
