/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjClasificacion;
import sis.obj.ObjGrupo;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjUsuario;

/**
 *
 * @author LENOVO
 */
public class MbdGruposTest extends TestCase {
    
    public MbdGruposTest(String testName) {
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
     * Test of insertaGrupo method, of class MbdGrupos.
     */
    public void testInsertaGrupo() throws Exception {
        System.out.println("insertaGrupo");
        ObjGrupo objGrupo = null;
        MbdGrupos instance = new MbdGrupos();
        int expResult = 0;
        int result = instance.insertaGrupo(objGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaGrupo method, of class MbdGrupos.
     */
    public void testBuscaGrupo_String_String() throws Exception {
        System.out.println("buscaGrupo");
        String login = "";
        String password = "";
        MbdGrupos instance = new MbdGrupos();
        ObjGrupo expResult = null;
        ObjGrupo result = instance.buscaGrupo(login, password);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaGrupo method, of class MbdGrupos.
     */
    public void testBuscaGrupo_String_int() throws Exception {
        System.out.println("buscaGrupo");
        String nombre = "";
        int anioVigencia = 0;
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.buscaGrupo(nombre, anioVigencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaGrupoVec method, of class MbdGrupos.
     */
    public void testBuscaGrupoVec() throws Exception {
        System.out.println("buscaGrupoVec");
        String nombre = "";
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.buscaGrupoVec(nombre, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaGrupo method, of class MbdGrupos.
     */
    public void testBuscaGrupo_int() throws Exception {
        System.out.println("buscaGrupo");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        ObjGrupo expResult = null;
        ObjGrupo result = instance.buscaGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosGrupos method, of class MbdGrupos.
     */
    public void testTraerTodosLosGrupos() throws Exception {
        System.out.println("traerTodosLosGrupos");
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.traerTodosLosGrupos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNombreEmpresa method, of class MbdGrupos.
     */
    public void testObtieneNombreEmpresa() throws Exception {
        System.out.println("obtieneNombreEmpresa");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.obtieneNombreEmpresa(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosGruposParaUsuario method, of class MbdGrupos.
     */
    public void testTraerTodosLosGruposParaUsuario_3args() throws Exception {
        System.out.println("traerTodosLosGruposParaUsuario");
        ObjUsuario objUsuario = null;
        String plan = "";
        int anioVigencia = 0;
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.traerTodosLosGruposParaUsuario(objUsuario, plan, anioVigencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosGruposParaUsuario method, of class MbdGrupos.
     */
    public void testTraerTodosLosGruposParaUsuario_ObjUsuario_String() throws Exception {
        System.out.println("traerTodosLosGruposParaUsuario");
        ObjUsuario objUsuario = null;
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.traerTodosLosGruposParaUsuario(objUsuario, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerGrupoParaUsuarioCliente method, of class MbdGrupos.
     */
    public void testTraerGrupoParaUsuarioCliente() throws Exception {
        System.out.println("traerGrupoParaUsuarioCliente");
        ObjUsuario objUsuario = null;
        MbdGrupos instance = new MbdGrupos();
        ObjGrupo expResult = null;
        ObjGrupo result = instance.traerGrupoParaUsuarioCliente(objUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificaGrupo method, of class MbdGrupos.
     */
    public void testModificaGrupo() throws Exception {
        System.out.println("modificaGrupo");
        ObjGrupo objGrupo = null;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.modificaGrupo(objGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaGrupo method, of class MbdGrupos.
     */
    public void testEliminaGrupo() throws Exception {
        System.out.println("eliminaGrupo");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.eliminaGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerNombreGrupos method, of class MbdGrupos.
     */
    public void testObtenerNombreGrupos() throws Exception {
        System.out.println("obtenerNombreGrupos");
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.obtenerNombreGrupos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of borrarGrupo method, of class MbdGrupos.
     */
    public void testBorrarGrupo() throws Exception {
        System.out.println("borrarGrupo");
        String idGrupo = "";
        MbdGrupos instance = new MbdGrupos();
        instance.borrarGrupo(idGrupo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of borrarPlan method, of class MbdGrupos.
     */
    public void testBorrarPlan() throws Exception {
        System.out.println("borrarPlan");
        String idGrupo = "";
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        instance.borrarPlan(idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeGrupo method, of class MbdGrupos.
     */
    public void testExisteGrupo() throws Exception {
        System.out.println("existeGrupo");
        String nombre = "";
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.existeGrupo(nombre, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaEmpresaEnSistemaCliente method, of class MbdGrupos.
     */
    public void testBuscaEmpresaEnSistemaCliente() throws Exception {
        System.out.println("buscaEmpresaEnSistemaCliente");
        String contrato = "";
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.buscaEmpresaEnSistemaCliente(contrato);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosGruposDeUnPlan method, of class MbdGrupos.
     */
    public void testTraerTodosLosGruposDeUnPlan() throws Exception {
        System.out.println("traerTodosLosGruposDeUnPlan");
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.traerTodosLosGruposDeUnPlan(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of sinInteresLiquidado method, of class MbdGrupos.
     */
    public void testSinInteresLiquidado() throws Exception {
        System.out.println("sinInteresLiquidado");
        String idGrupoStr = "";
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.sinInteresLiquidado(idGrupoStr);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiaClaveRfc method, of class MbdGrupos.
     */
    public void testCambiaClaveRfc() throws Exception {
        System.out.println("cambiaClaveRfc");
        String idGrupoStr = "";
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.cambiaClaveRfc(idGrupoStr);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaLiquidados method, of class MbdGrupos.
     */
    public void testActualizaLiquidados() throws Exception {
        System.out.println("actualizaLiquidados");
        String idGrupoStr = "";
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.actualizaLiquidados(idGrupoStr);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of AplicarMigracionClasificacion method, of class MbdGrupos.
     */
    public void testAplicarMigracionClasificacion() {
        System.out.println("AplicarMigracionClasificacion");
        ArrayList arrayIdsGrupo = null;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.AplicarMigracionClasificacion(arrayIdsGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aplicarParametrosPorDefaultClasificaciones method, of class MbdGrupos.
     */
    public void testAplicarParametrosPorDefaultClasificaciones() throws Exception {
        System.out.println("aplicarParametrosPorDefaultClasificaciones");
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.aplicarParametrosPorDefaultClasificaciones();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerExtremosAniosVigentes method, of class MbdGrupos.
     */
    public void testTraerExtremosAniosVigentes() throws Exception {
        System.out.println("traerExtremosAniosVigentes");
        ObjUsuario objUsuario = null;
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        int[] expResult = null;
        int[] result = instance.traerExtremosAniosVigentes(objUsuario, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenBeneficiosAdquiridos method, of class MbdGrupos.
     */
    public void testObtenBeneficiosAdquiridos() throws Exception {
        System.out.println("obtenBeneficiosAdquiridos");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.obtenBeneficiosAdquiridos(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenBeneficiosAdquiridosPorTipo method, of class MbdGrupos.
     */
    public void testObtenBeneficiosAdquiridosPorTipo() throws Exception {
        System.out.println("obtenBeneficiosAdquiridosPorTipo");
        int idGrupo = 0;
        int tipomovimiento = 0;
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.obtenBeneficiosAdquiridosPorTipo(idGrupo, tipomovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of agregarBeneficiosAdquiridos method, of class MbdGrupos.
     */
    public void testAgregarBeneficiosAdquiridos() throws Exception {
        System.out.println("agregarBeneficiosAdquiridos");
        Vector ba = null;
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.agregarBeneficiosAdquiridos(ba);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarBeneficioAdquirido method, of class MbdGrupos.
     */
    public void testEliminarBeneficioAdquirido() throws Exception {
        System.out.println("eliminarBeneficioAdquirido");
        int idGrupo = 0;
        int tipoMovimiento = 0;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.eliminarBeneficioAdquirido(idGrupo, tipoMovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificaNombreDeGrupo method, of class MbdGrupos.
     */
    public void testModificaNombreDeGrupo() throws Exception {
        System.out.println("modificaNombreDeGrupo");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.modificaNombreDeGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaGrupoLigadoAContrato method, of class MbdGrupos.
     */
    public void testVerificaGrupoLigadoAContrato() throws Exception {
        System.out.println("verificaGrupoLigadoAContrato");
        String contrato = "";
        String nombreEmpresa = "";
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.verificaGrupoLigadoAContrato(contrato, nombreEmpresa);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerPlanDeUnGrupo method, of class MbdGrupos.
     */
    public void testObtenerPlanDeUnGrupo() throws Exception {
        System.out.println("obtenerPlanDeUnGrupo");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        int expResult = 0;
        int result = instance.obtenerPlanDeUnGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of clonarGrupoPLSQL method, of class MbdGrupos.
     */
    public void testClonarGrupoPLSQL() throws Exception {
        System.out.println("clonarGrupoPLSQL");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.clonarGrupoPLSQL(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClasificacion method, of class MbdGrupos.
     */
    public void testBuscaClasificacion_int() throws Exception {
        System.out.println("buscaClasificacion");
        int id = 0;
        MbdGrupos instance = new MbdGrupos();
        ObjClasificacion expResult = null;
        ObjClasificacion result = instance.buscaClasificacion(id);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClasificacion method, of class MbdGrupos.
     */
    public void testBuscaClasificacion_5args() throws Exception {
        System.out.println("buscaClasificacion");
        int idGrupo = 0;
        String codigo = "";
        String descripcion = "";
        int idTipoClasificacion = 0;
        int idDependencia = 0;
        MbdGrupos instance = new MbdGrupos();
        ObjClasificacion expResult = null;
        ObjClasificacion result = instance.buscaClasificacion(idGrupo, codigo, descripcion, idTipoClasificacion, idDependencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaClasificacion method, of class MbdGrupos.
     */
    public void testInsertaClasificacion() throws Exception {
        System.out.println("insertaClasificacion");
        ObjClasificacion objClasificacion = null;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.insertaClasificacion(objClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTiposClasificacion method, of class MbdGrupos.
     */
    public void testTraerTiposClasificacion() throws Exception {
        System.out.println("traerTiposClasificacion");
        MbdGrupos instance = new MbdGrupos();
        Hashtable expResult = null;
        Hashtable result = instance.traerTiposClasificacion();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNivelesClasificacion method, of class MbdGrupos.
     */
    public void testTraerNivelesClasificacion() throws Exception {
        System.out.println("traerNivelesClasificacion");
        int idGrupo = 0;
        int idTipoClasificacion = 0;
        int idDependencia = 0;
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.traerNivelesClasificacion(idGrupo, idTipoClasificacion, idDependencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerCodigoOrigen method, of class MbdGrupos.
     */
    public void testObtenerCodigoOrigen() {
        System.out.println("obtenerCodigoOrigen");
        int idClasificacion = 0;
        MbdGrupos instance = new MbdGrupos();
        ObjClasificacion expResult = null;
        ObjClasificacion result = instance.obtenerCodigoOrigen(idClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerPatronSegmentacion method, of class MbdGrupos.
     */
    public void testObtenerPatronSegmentacion() {
        System.out.println("obtenerPatronSegmentacion");
        int idGrupo = 0;
        int idUsuario = 0;
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.obtenerPatronSegmentacion(idGrupo, idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEtiquetaPatronSegmentacion method, of class MbdGrupos.
     */
    public void testObtenerEtiquetaPatronSegmentacion() {
        System.out.println("obtenerEtiquetaPatronSegmentacion");
        int idGrupo = 0;
        int idUsuario = 0;
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.obtenerEtiquetaPatronSegmentacion(idGrupo, idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEtiquetaPatronSegmentacionSinTitulo method, of class MbdGrupos.
     */
    public void testObtenerEtiquetaPatronSegmentacionSinTitulo() {
        System.out.println("obtenerEtiquetaPatronSegmentacionSinTitulo");
        int idGrupo = 0;
        int idUsuario = 0;
        MbdGrupos instance = new MbdGrupos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerEtiquetaPatronSegmentacionSinTitulo(idGrupo, idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEtiquetasDeCodigo method, of class MbdGrupos.
     */
    public void testObtenerEtiquetasDeCodigo() {
        System.out.println("obtenerEtiquetasDeCodigo");
        String patronCodigo = "";
        int idGrupo = 0;
        int niveles = 0;
        ObjSaldosMovimientosFA osmfaOrig = null;
        MbdGrupos instance = new MbdGrupos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerEtiquetasDeCodigo(patronCodigo, idGrupo, niveles, osmfaOrig);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerEtiquetasDeCodigo2 method, of class MbdGrupos.
     */
    public void testObtenerEtiquetasDeCodigo2() {
        System.out.println("obtenerEtiquetasDeCodigo2");
        String patronCodigo = "";
        int idGrupo = 0;
        int niveles = 0;
        ObjSaldosMovimientosFA osmfaOrig = null;
        MbdGrupos instance = new MbdGrupos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerEtiquetasDeCodigo2(patronCodigo, idGrupo, niveles, osmfaOrig);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarNivelClasificacion method, of class MbdGrupos.
     */
    public void testEliminarNivelClasificacion() throws Exception {
        System.out.println("eliminarNivelClasificacion");
        int idGrupo = 0;
        int id = 0;
        int idUsuario = 0;
        int tipo = 0;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.eliminarNivelClasificacion(idGrupo, id, idUsuario, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarClasificacion method, of class MbdGrupos.
     */
    public void testModificarClasificacion() throws Exception {
        System.out.println("modificarClasificacion");
        ObjClasificacion objClasificacion = null;
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.modificarClasificacion(objClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaSubNivelClasificacion method, of class MbdGrupos.
     */
    public void testVerificaSubNivelClasificacion() throws Exception {
        System.out.println("verificaSubNivelClasificacion");
        int idGrupo = 0;
        int idDependencia = 0;
        MbdGrupos instance = new MbdGrupos();
        Vector expResult = null;
        Vector result = instance.verificaSubNivelClasificacion(idGrupo, idDependencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaCodigoClasificacionXSegmento method, of class MbdGrupos.
     */
    public void testVerificaCodigoClasificacionXSegmento() throws Exception {
        System.out.println("verificaCodigoClasificacionXSegmento");
        int idGrupo = 0;
        int idTipoClasificacion = 0;
        int idDependencia = 0;
        String codigo = "";
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.verificaCodigoClasificacionXSegmento(idGrupo, idTipoClasificacion, idDependencia, codigo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cierreDeGrupoAportacion_TraspasoIntegro method, of class MbdGrupos.
     */
    public void testCierreDeGrupoAportacion_TraspasoIntegro() throws Exception {
        System.out.println("cierreDeGrupoAportacion_TraspasoIntegro");
        Vector participantes = null;
        int idGrupoAnt = 0;
        int idGrupoN = 0;
        String plan = "";
        String formaSaldos = "";
        MbdGrupos instance = new MbdGrupos();
        boolean expResult = false;
        boolean result = instance.cierreDeGrupoAportacion_TraspasoIntegro(participantes, idGrupoAnt, idGrupoN, plan, formaSaldos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of export_Empresa method, of class MbdGrupos.
     */
    public void testExport_Empresa() throws Exception {
        System.out.println("export_Empresa");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        StringBuffer expResult = null;
        StringBuffer result = instance.export_Empresa(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of generaMovimientos method, of class MbdGrupos.
     */
    public void testGeneraMovimientos() throws Exception {
        System.out.println("generaMovimientos");
        int idGrupo = 0;
        MbdGrupos instance = new MbdGrupos();
        StringBuffer expResult = null;
        StringBuffer result = instance.generaMovimientos(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of totalEmpresas method, of class MbdGrupos.
     */
    public void testTotalEmpresas() throws Exception {
        System.out.println("totalEmpresas");
        String plan = "";
        MbdGrupos instance = new MbdGrupos();
        int expResult = 0;
        int result = instance.totalEmpresas(plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaClasificacionPorArchivo method, of class MbdGrupos.
     */
    public void testInsertaClasificacionPorArchivo() throws Exception {
        System.out.println("insertaClasificacionPorArchivo");
        ArrayList regionSucursalNomina = null;
        int idGrupo = 0;
        int idPlan = 0;
        MbdGrupos instance = new MbdGrupos();
        String expResult = "";
        String result = instance.insertaClasificacionPorArchivo(regionSucursalNomina, idGrupo, idPlan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
