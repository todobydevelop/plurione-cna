/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjConstanteSistema;
import sis.obj.ObjParametro;

/**
 *
 * @author LENOVO
 */
public class MbdParametrosTest extends TestCase {
    
    public MbdParametrosTest(String testName) {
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
     * Test of fijarParametrosDefault method, of class MbdParametros.
     */
    public void testFijarParametrosDefault() throws Exception {
        System.out.println("fijarParametrosDefault");
        int idGrupo = 0;
        String imagen = "";
        String banco = "";
        String cuenta = "";
        String plan = "";
        MbdParametros instance = new MbdParametros();
        instance.fijarParametrosDefault(idGrupo, imagen, banco, cuenta, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParametroComercial method, of class MbdParametros.
     */
    public void testObtenParametroComercial() throws Exception {
        System.out.println("obtenParametroComercial");
        int idGrupo = 0;
        int idTipoParametroComercial = 0;
        MbdParametros instance = new MbdParametros();
        String expResult = "";
        String result = instance.obtenParametroComercial(idGrupo, idTipoParametroComercial);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerParametrosDeGrupo method, of class MbdParametros.
     */
    public void testObtenerParametrosDeGrupo() throws Exception {
        System.out.println("obtenerParametrosDeGrupo");
        int idGrupo = 0;
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerParametrosDeGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerParametrosEtiquetas method, of class MbdParametros.
     */
    public void testObtenerParametrosEtiquetas() throws Exception {
        System.out.println("obtenerParametrosEtiquetas");
        int idGrupo = 0;
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerParametrosEtiquetas(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of registrarParametrosEtiquetas method, of class MbdParametros.
     */
    public void testRegistrarParametrosEtiquetas() throws Exception {
        System.out.println("registrarParametrosEtiquetas");
        Vector etiquetas = null;
        MbdParametros instance = new MbdParametros();
        instance.registrarParametrosEtiquetas(etiquetas);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerNombresImagenes method, of class MbdParametros.
     */
    public void testObtenerNombresImagenes() throws Exception {
        System.out.println("obtenerNombresImagenes");
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerNombresImagenes();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarParametros method, of class MbdParametros.
     */
    public void testActualizarParametros_Vector() throws Exception {
        System.out.println("actualizarParametros");
        Vector parametros = null;
        MbdParametros instance = new MbdParametros();
        boolean expResult = false;
        boolean result = instance.actualizarParametros(parametros);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of estableceEtiquetasTipoDeMovimientosMonexMultiplan method, of class MbdParametros.
     */
    public void testEstableceEtiquetasTipoDeMovimientosMonexMultiplan() throws Exception {
        System.out.println("estableceEtiquetasTipoDeMovimientosMonexMultiplan");
        int idGrupo = 0;
        String patrimonial = "";
        String ordinaria = "";
        String universitaria = "";
        String extraordinaria = "";
        MbdParametros instance = new MbdParametros();
        instance.estableceEtiquetasTipoDeMovimientosMonexMultiplan(idGrupo, patrimonial, ordinaria, universitaria, extraordinaria);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarParametro method, of class MbdParametros.
     */
    public void testActualizarParametro() throws Exception {
        System.out.println("actualizarParametro");
        ObjParametro objParametro = null;
        MbdParametros instance = new MbdParametros();
        boolean expResult = false;
        boolean result = instance.actualizarParametro(objParametro);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerCjtoParamComerciales method, of class MbdParametros.
     */
    public void testObtenerCjtoParamComerciales() throws Exception {
        System.out.println("obtenerCjtoParamComerciales");
        int idGrupo = 0;
        MbdParametros instance = new MbdParametros();
        Vector expResult = null;
        Vector result = instance.obtenerCjtoParamComerciales(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParametrosFinancieros method, of class MbdParametros.
     */
    public void testObtenParametrosFinancieros() throws Exception {
        System.out.println("obtenParametrosFinancieros");
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenParametrosFinancieros();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of guardaParametroFinanciero method, of class MbdParametros.
     */
    public void testGuardaParametroFinanciero() throws Exception {
        System.out.println("guardaParametroFinanciero");
        String id = "";
        String valor = "";
        MbdParametros instance = new MbdParametros();
        boolean expResult = false;
        boolean result = instance.guardaParametroFinanciero(id, valor);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarParametros method, of class MbdParametros.
     */
    public void testActualizarParametros_int_Vector() throws Exception {
        System.out.println("actualizarParametros");
        int idGrupo = 0;
        Vector vec = null;
        MbdParametros instance = new MbdParametros();
        boolean expResult = false;
        boolean result = instance.actualizarParametros(idGrupo, vec);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTiposParametrosComerciales method, of class MbdParametros.
     */
    public void testObtenTiposParametrosComerciales() throws Exception {
        System.out.println("obtenTiposParametrosComerciales");
        MbdParametros instance = new MbdParametros();
        Vector expResult = null;
        Vector result = instance.obtenTiposParametrosComerciales();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of agregarTipoParametroComercial method, of class MbdParametros.
     */
    public void testAgregarTipoParametroComercial() throws Exception {
        System.out.println("agregarTipoParametroComercial");
        int idParametroComercial = 0;
        String descripcion = "";
        String valorDefault = "";
        MbdParametros instance = new MbdParametros();
        boolean expResult = false;
        boolean result = instance.agregarTipoParametroComercial(idParametroComercial, descripcion, valorDefault);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of agregarTipoParametroComercial2 method, of class MbdParametros.
     */
    public void testAgregarTipoParametroComercial2() throws Exception {
        System.out.println("agregarTipoParametroComercial2");
        int idParametroComercial = 0;
        String descripcion = "";
        String valorDefault = "";
        MbdParametros instance = new MbdParametros();
        boolean expResult = false;
        boolean result = instance.agregarTipoParametroComercial2(idParametroComercial, descripcion, valorDefault);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerConstantesDePrestamos method, of class MbdParametros.
     */
    public void testObtenerConstantesDePrestamos() throws Exception {
        System.out.println("obtenerConstantesDePrestamos");
        MbdParametros instance = new MbdParametros();
        Vector expResult = null;
        Vector result = instance.obtenerConstantesDePrestamos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerConstantesDePrestamosHash method, of class MbdParametros.
     */
    public void testObtenerConstantesDePrestamosHash() throws Exception {
        System.out.println("obtenerConstantesDePrestamosHash");
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerConstantesDePrestamosHash();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerConstantesSistema method, of class MbdParametros.
     */
    public void testObtenerConstantesSistema() throws Exception {
        System.out.println("obtenerConstantesSistema");
        MbdParametros instance = new MbdParametros();
        Vector expResult = null;
        Vector result = instance.obtenerConstantesSistema();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerConstanteSistema method, of class MbdParametros.
     */
    public void testObtenerConstanteSistema() throws Exception {
        System.out.println("obtenerConstanteSistema");
        int id = 0;
        MbdParametros instance = new MbdParametros();
        ObjConstanteSistema expResult = null;
        ObjConstanteSistema result = instance.obtenerConstanteSistema(id);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerConstantesDePrestamosActivos method, of class MbdParametros.
     */
    public void testObtenerConstantesDePrestamosActivos() throws Exception {
        System.out.println("obtenerConstantesDePrestamosActivos");
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerConstantesDePrestamosActivos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of agregarConstante method, of class MbdParametros.
     */
    public void testAgregarConstante() throws Exception {
        System.out.println("agregarConstante");
        String descripcion = "";
        String valor = "";
        MbdParametros instance = new MbdParametros();
        instance.agregarConstante(descripcion, valor);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarConstante method, of class MbdParametros.
     */
    public void testModificarConstante() throws Exception {
        System.out.println("modificarConstante");
        int id = 0;
        String descripcion = "";
        String valor = "";
        MbdParametros instance = new MbdParametros();
        instance.modificarConstante(id, descripcion, valor);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of agregarTipoPrestamo method, of class MbdParametros.
     */
    public void testAgregarTipoPrestamo() throws Exception {
        System.out.println("agregarTipoPrestamo");
        String descripcion = "";
        MbdParametros instance = new MbdParametros();
        instance.agregarTipoPrestamo(descripcion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarTipoPrestamo method, of class MbdParametros.
     */
    public void testModificarTipoPrestamo() throws Exception {
        System.out.println("modificarTipoPrestamo");
        int id = 0;
        String descripcion = "";
        MbdParametros instance = new MbdParametros();
        instance.modificarTipoPrestamo(id, descripcion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarTipoPrestamo method, of class MbdParametros.
     */
    public void testEliminarTipoPrestamo() throws Exception {
        System.out.println("eliminarTipoPrestamo");
        int id = 0;
        MbdParametros instance = new MbdParametros();
        instance.eliminarTipoPrestamo(id);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of nuevosParametrosB method, of class MbdParametros.
     */
    public void testNuevosParametrosB() throws Exception {
        System.out.println("nuevosParametrosB");
        MbdParametros instance = new MbdParametros();
        instance.nuevosParametrosB();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of nuevosParametros2B method, of class MbdParametros.
     */
    public void testNuevosParametros2B() throws Exception {
        System.out.println("nuevosParametros2B");
        MbdParametros instance = new MbdParametros();
        instance.nuevosParametros2B();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of nuevosParametros3B method, of class MbdParametros.
     */
    public void testNuevosParametros3B() throws Exception {
        System.out.println("nuevosParametros3B");
        MbdParametros instance = new MbdParametros();
        instance.nuevosParametros3B();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of nuevosParametrosValidaDispersion method, of class MbdParametros.
     */
    public void testNuevosParametrosValidaDispersion() throws Exception {
        System.out.println("nuevosParametrosValidaDispersion");
        MbdParametros instance = new MbdParametros();
        instance.nuevosParametrosValidaDispersion();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of complementarInformacionPlanes method, of class MbdParametros.
     */
    public void testComplementarInformacionPlanes() throws Exception {
        System.out.println("complementarInformacionPlanes");
        MbdParametros instance = new MbdParametros();
        instance.complementarInformacionPlanes();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParametroComercialGrupos method, of class MbdParametros.
     */
    public void testObtenParametroComercialGrupos() throws Exception {
        System.out.println("obtenParametroComercialGrupos");
        int idTipoParametroComercial = 0;
        int plan = 0;
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenParametroComercialGrupos(idTipoParametroComercial, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenEmpresasActivasPorParametro method, of class MbdParametros.
     */
    public void testObtenEmpresasActivasPorParametro() throws Exception {
        System.out.println("obtenEmpresasActivasPorParametro");
        MbdParametros instance = new MbdParametros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenEmpresasActivasPorParametro();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
