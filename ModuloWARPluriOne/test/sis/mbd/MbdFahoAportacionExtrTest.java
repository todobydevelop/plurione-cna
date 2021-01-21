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
public class MbdFahoAportacionExtrTest extends TestCase {
    
    public MbdFahoAportacionExtrTest(String testName) {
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
     * Test of obtenerFahoAportacionExtrs method, of class MbdFahoAportacionExtr.
     */
    public void testObtenerFahoAportacionExtrs_0args() throws Exception {
        System.out.println("obtenerFahoAportacionExtrs");
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        Vector expResult = null;
        Vector result = instance.obtenerFahoAportacionExtrs();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaEstadoAportacionesExtraordinarias method, of class MbdFahoAportacionExtr.
     */
    public void testActualizaEstadoAportacionesExtraordinarias_3args_1() throws Exception {
        System.out.println("actualizaEstadoAportacionesExtraordinarias");
        long[] transacciones = null;
        long fecha = 0L;
        Hashtable parametros = null;
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        instance.actualizaEstadoAportacionesExtraordinarias(transacciones, fecha, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaEstadoAportacionesExtraordinarias method, of class MbdFahoAportacionExtr.
     */
    public void testActualizaEstadoAportacionesExtraordinarias_3args_2() throws Exception {
        System.out.println("actualizaEstadoAportacionesExtraordinarias");
        int idTransaccion = 0;
        long fecha = 0L;
        Hashtable parametros = null;
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        instance.actualizaEstadoAportacionesExtraordinarias(idTransaccion, fecha, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerFahoAportacionExtrs method, of class MbdFahoAportacionExtr.
     */
    public void testObtenerFahoAportacionExtrs_4args() throws Exception {
        System.out.println("obtenerFahoAportacionExtrs");
        String contrato = "";
        int idGrupo = 0;
        Hashtable parametros = null;
        String plan = "";
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerFahoAportacionExtrs(contrato, idGrupo, parametros, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerFahoAportacionExtrsReporte method, of class MbdFahoAportacionExtr.
     */
    public void testObtenerFahoAportacionExtrsReporte() throws Exception {
        System.out.println("obtenerFahoAportacionExtrsReporte");
        String contrato = "";
        int idGrupo = 0;
        Hashtable parametros = null;
        String plan = "";
        String fechaIni = "";
        String fechaFin = "";
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerFahoAportacionExtrsReporte(contrato, idGrupo, parametros, plan, fechaIni, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerActivas method, of class MbdFahoAportacionExtr.
     */
    public void testObtenerActivas() throws Exception {
        System.out.println("obtenerActivas");
        String contrato = "";
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        Vector expResult = null;
        Vector result = instance.obtenerActivas(contrato);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEstatusDispersiones method, of class MbdFahoAportacionExtr.
     */
    public void testObtenerEstatusDispersiones() throws Exception {
        System.out.println("obtenerEstatusDispersiones");
        int folio = 0;
        String contratoDefinido = "";
        MbdFahoAportacionExtr instance = new MbdFahoAportacionExtr();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerEstatusDispersiones(folio, contratoDefinido);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
