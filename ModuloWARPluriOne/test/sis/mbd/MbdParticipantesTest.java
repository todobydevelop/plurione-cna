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
import sis.dat.DatClasificacionParticipante;
import sis.dat.DatInformacionParticipante;
import sis.dat.DatValCalculadoraUniversal;
import sis.obj.ObjDeposito;
import sis.obj.ObjGrupo;
import sis.obj.ObjParticipante;
import sis.obj.ObjParticipanteCuenta;

/**
 *
 * @author LENOVO
 */
public class MbdParticipantesTest extends TestCase {
    
    public MbdParticipantesTest(String testName) {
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
     * Test of buscaParticipante method, of class MbdParticipantes.
     */
    public void testBuscaParticipante_int() throws Exception {
        System.out.println("buscaParticipante");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipante(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantePorCuenta method, of class MbdParticipantes.
     */
    public void testBuscaParticipantePorCuenta() throws Exception {
        System.out.println("buscaParticipantePorCuenta");
        int idCuenta = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipantePorCuenta(idCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantePorClave method, of class MbdParticipantes.
     */
    public void testBuscaParticipantePorClave() throws Exception {
        System.out.println("buscaParticipantePorClave");
        String claveParticipante = "";
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipantePorClave(claveParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdParticipanteYCuentaPorClave method, of class MbdParticipantes.
     */
    public void testBuscaIdParticipanteYCuentaPorClave() throws Exception {
        System.out.println("buscaIdParticipanteYCuentaPorClave");
        String claveParticipante = "";
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaIdParticipanteYCuentaPorClave(claveParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClaveParticipante method, of class MbdParticipantes.
     */
    public void testBuscaClaveParticipante_String_int() throws Exception {
        System.out.println("buscaClaveParticipante");
        String claveParticipante = "";
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaClaveParticipante(claveParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipante method, of class MbdParticipantes.
     */
    public void testBuscaParticipante_String() throws Exception {
        System.out.println("buscaParticipante");
        String login = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaParticipante(login);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdParticipante method, of class MbdParticipantes.
     */
    public void testBuscaIdParticipante() throws Exception {
        System.out.println("buscaIdParticipante");
        String id = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaIdParticipante(id);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdParticipanteActivo method, of class MbdParticipantes.
     */
    public void testBuscaIdParticipanteActivo() throws Exception {
        System.out.println("buscaIdParticipanteActivo");
        String id = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaIdParticipanteActivo(id, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantesActivosporId method, of class MbdParticipantes.
     */
    public void testBuscaParticipantesActivosporId() throws Exception {
        System.out.println("buscaParticipantesActivosporId");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.buscaParticipantesActivosporId(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantesActivosporClave method, of class MbdParticipantes.
     */
    public void testBuscaParticipantesActivosporClave() throws Exception {
        System.out.println("buscaParticipantesActivosporClave");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.buscaParticipantesActivosporClave(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClaveParticipante method, of class MbdParticipantes.
     */
    public void testBuscaClaveParticipante_int_int() throws Exception {
        System.out.println("buscaClaveParticipante");
        int clave = 0;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaClaveParticipante(clave, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeLogin method, of class MbdParticipantes.
     */
    public void testTraeLogin() throws Exception {
        System.out.println("traeLogin");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.traeLogin(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerLosBancos method, of class MbdParticipantes.
     */
    public void testTraerLosBancos() throws Exception {
        System.out.println("traerLosBancos");
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerLosBancos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerLosBancosPorNombre method, of class MbdParticipantes.
     */
    public void testTraerLosBancosPorNombre() throws Exception {
        System.out.println("traerLosBancosPorNombre");
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerLosBancosPorNombre();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeOtroLoginIgual method, of class MbdParticipantes.
     */
    public void testExisteOtroLoginIgual() throws Exception {
        System.out.println("existeOtroLoginIgual");
        String login = "";
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.existeOtroLoginIgual(login, idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipante method, of class MbdParticipantes.
     */
    public void testBuscaParticipante_String_String() throws Exception {
        System.out.println("buscaParticipante");
        String login = "";
        String password = "";
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipante(login, password);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipanteConGrupo method, of class MbdParticipantes.
     */
    public void testBuscaParticipanteConGrupo() throws Exception {
        System.out.println("buscaParticipanteConGrupo");
        String login = "";
        String password = "";
        String idGrupo = "";
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipanteConGrupo(login, password, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdParticipantesActivos method, of class MbdParticipantes.
     */
    public void testBuscaIdParticipantesActivos() throws Exception {
        System.out.println("buscaIdParticipantesActivos");
        int idParticipante = 0;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        int[] expResult = null;
        int[] result = instance.buscaIdParticipantesActivos(idParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantes method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantes_0args() throws Exception {
        System.out.println("traerTodosLosParticipantes");
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantes();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantes method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantes_StringArr() throws Exception {
        System.out.println("traerTodosLosParticipantes");
        String[] lista = null;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantes(lista);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesGrupoPaginado method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesGrupoPaginado_6args() throws Exception {
        System.out.println("traerListaParticipantesGrupoPaginado");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String orden = "";
        String estatus = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesGrupoPaginado(idGrupo, plan, pagina, tamanioDePagina, orden, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesGrupoPaginadoSeg method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesGrupoPaginadoSeg_7args() throws Exception {
        System.out.println("traerListaParticipantesGrupoPaginadoSeg");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String orden = "";
        String estatus = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesGrupoPaginadoSeg(idGrupo, plan, pagina, tamanioDePagina, orden, estatus, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesGrupoPaginado method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesGrupoPaginado_8args() throws Exception {
        System.out.println("traerListaParticipantesGrupoPaginado");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String criterioDeBusqueda = "";
        String criterio = "";
        String orden = "";
        String estatus = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesGrupoPaginado(idGrupo, plan, pagina, tamanioDePagina, criterioDeBusqueda, criterio, orden, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesGrupoPaginadoSeg method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesGrupoPaginadoSeg_9args() throws Exception {
        System.out.println("traerListaParticipantesGrupoPaginadoSeg");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String criterioDeBusqueda = "";
        String criterio = "";
        String orden = "";
        String estatus = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesGrupoPaginadoSeg(idGrupo, plan, pagina, tamanioDePagina, criterioDeBusqueda, criterio, orden, estatus, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesDeUnGrupo_int_String() throws Exception {
        System.out.println("traerTodosLosParticipantesDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesDeUnGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerParticipantesActDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerParticipantesActDeUnGrupo() throws Exception {
        System.out.println("traerParticipantesActDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerParticipantesActDeUnGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNombreBancos method, of class MbdParticipantes.
     */
    public void testTraerNombreBancos() throws Exception {
        System.out.println("traerNombreBancos");
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerNombreBancos(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesDeUnGrupoEstatus method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesDeUnGrupoEstatus() throws Exception {
        System.out.println("traerTodosLosParticipantesDeUnGrupoEstatus");
        int idGrupo = 0;
        String plan = "";
        String estatus = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesDeUnGrupoEstatus(idGrupo, plan, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesDeUnGrupoSeg method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesDeUnGrupoSeg() throws Exception {
        System.out.println("traerTodosLosParticipantesDeUnGrupoSeg");
        int idGrupo = 0;
        String plan = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesDeUnGrupoSeg(idGrupo, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerParticipantesActDeUnGrupoSeg method, of class MbdParticipantes.
     */
    public void testTraerParticipantesActDeUnGrupoSeg() throws Exception {
        System.out.println("traerParticipantesActDeUnGrupoSeg");
        int idGrupo = 0;
        String plan = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerParticipantesActDeUnGrupoSeg(idGrupo, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of participantesBaseDePrestamos method, of class MbdParticipantes.
     */
    public void testParticipantesBaseDePrestamos() throws Exception {
        System.out.println("participantesBaseDePrestamos");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.participantesBaseDePrestamos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesYcuentasDeUnGrupoFiltro method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesYcuentasDeUnGrupoFiltro() throws Exception {
        System.out.println("traerTodosLosParticipantesYcuentasDeUnGrupoFiltro");
        int idGrupo = 0;
        String plan = "";
        ArrayList arrayIds = null;
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerTodosLosParticipantesYcuentasDeUnGrupoFiltro(idGrupo, plan, arrayIds);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesYcuentasDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesYcuentasDeUnGrupo() throws Exception {
        System.out.println("traerTodosLosParticipantesYcuentasDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerTodosLosParticipantesYcuentasDeUnGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesYcuentasDeUnGrupo_Orden method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesYcuentasDeUnGrupo_Orden() throws Exception {
        System.out.println("traerTodosLosParticipantesYcuentasDeUnGrupo_Orden");
        int idGrupo = 0;
        String plan = "";
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupoFiltro method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupoFiltro() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupoFiltro");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupoFiltro(idGrupo, plan, pagInicio, pagFinal, arrayIds);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupoFiltro_Orden(idGrupo, plan, pagInicio, pagFinal, arrayIds, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupoFiltroN method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupoFiltroN() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupoFiltroN");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        String consultaIds = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupoFiltroN(idGrupo, plan, pagInicio, pagFinal, arrayIds, consultaIds);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        String consultaIds = "";
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden(idGrupo, plan, pagInicio, pagFinal, arrayIds, consultaIds, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupo() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupo(idGrupo, plan, pagInicio, pagFinal, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupo_Orden method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupo_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupo_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        String patronClasificacion = "";
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan, pagInicio, pagFinal, patronClasificacion, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesSeleccionadaPorId method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesSeleccionadaPorId() throws Exception {
        System.out.println("traerListaParticipantesSeleccionadaPorId");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesSeleccionadaPorId(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesPorIdConInfMov method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesPorIdConInfMov() throws Exception {
        System.out.println("traerListaParticipantesPorIdConInfMov");
        Vector participantes = null;
        int idGrupo = 0;
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesPorIdConInfMov(participantes, idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesGrupo method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesGrupo() throws Exception {
        System.out.println("traerListaParticipantesGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnGrupo() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getClavesActivasDeUnGrupo method, of class MbdParticipantes.
     */
    public void testGetClavesActivasDeUnGrupo() throws Exception {
        System.out.println("getClavesActivasDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.getClavesActivasDeUnGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnGrupoPorClaveASC method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnGrupoPorClaveASC() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnGrupoPorClaveASC");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnGrupoPorClaveASC(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesDeUnGrupo_3args() throws Exception {
        System.out.println("traerTodosLosParticipantesDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        String estatus = "";
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerTodosLosParticipantesDeUnGrupo(idGrupo, plan, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnGrupoPorLetra method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnGrupoPorLetra() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnGrupoPorLetra");
        int idGrupo = 0;
        String plan = "";
        String letra = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnGrupoPorLetra(idGrupo, plan, letra);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnGrupoPorClave method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnGrupoPorClave() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnGrupoPorClave");
        int idGrupo = 0;
        String plan = "";
        String clave = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnGrupoPorClave(idGrupo, plan, clave);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnGrupoConOrden method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnGrupoConOrden() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnGrupoConOrden");
        int idGrupo = 0;
        String plan = "";
        String orden = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnGrupoConOrden(idGrupo, plan, orden, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnGrupoPaginado method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnGrupoPaginado() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnGrupoPaginado");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnGrupoPaginado(idGrupo, plan, pagina, tamanioDePagina, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerListaParticipantesActivos method, of class MbdParticipantes.
     */
    public void testTraerListaParticipantesActivos() throws Exception {
        System.out.println("traerListaParticipantesActivos");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerListaParticipantesActivos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesConPrestamo method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesConPrestamo() throws Exception {
        System.out.println("traerTodosLosParticipantesConPrestamo");
        int estatusPrestamo = 0;
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesConPrestamo(estatusPrestamo, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesEliminadosDeUnGrupo method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesEliminadosDeUnGrupo() throws Exception {
        System.out.println("traerTodosLosParticipantesEliminadosDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesEliminadosDeUnGrupo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaParticipante method, of class MbdParticipantes.
     */
    public void testActualizaParticipante() throws Exception {
        System.out.println("actualizaParticipante");
        ObjParticipante objParticipante = null;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.actualizaParticipante(objParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaParticipante method, of class MbdParticipantes.
     */
    public void testEliminaParticipante() throws Exception {
        System.out.println("eliminaParticipante");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        instance.eliminaParticipante(idParticipante);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParticipantes method, of class MbdParticipantes.
     */
    public void testObtenParticipantes() throws Exception {
        System.out.println("obtenParticipantes");
        int idGrupo = 0;
        int plan = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.obtenParticipantes(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenParticipante method, of class MbdParticipantes.
     */
    public void testObtenParticipante() throws Exception {
        System.out.println("obtenParticipante");
        int idParticipante = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.obtenParticipante(idParticipante, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenNumeroParticipantes method, of class MbdParticipantes.
     */
    public void testObtenNumeroParticipantes() throws Exception {
        System.out.println("obtenNumeroParticipantes");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.obtenNumeroParticipantes(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenNumeroParticipantesDeSegmento method, of class MbdParticipantes.
     */
    public void testObtenNumeroParticipantesDeSegmento() throws Exception {
        System.out.println("obtenNumeroParticipantesDeSegmento");
        int idGrupo = 0;
        String plan = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.obtenNumeroParticipantesDeSegmento(idGrupo, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenIdCuentas method, of class MbdParticipantes.
     */
    public void testObtenIdCuentas() throws Exception {
        System.out.println("obtenIdCuentas");
        Vector participantes = null;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.obtenIdCuentas(participantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarParticipantesAGrupo method, of class MbdParticipantes.
     */
    public void testCambiarParticipantesAGrupo() throws Exception {
        System.out.println("cambiarParticipantesAGrupo");
        String[] lista = null;
        String idGrupoNuevo = "";
        MbdParticipantes instance = new MbdParticipantes();
        instance.cambiarParticipantesAGrupo(lista, idGrupoNuevo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of numeroParticipantesActivos method, of class MbdParticipantes.
     */
    public void testNumeroParticipantesActivos() throws Exception {
        System.out.println("numeroParticipantesActivos");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.numeroParticipantesActivos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of numeroParticipantesActivosAFecha method, of class MbdParticipantes.
     */
    public void testNumeroParticipantesActivosAFecha() throws Exception {
        System.out.println("numeroParticipantesActivosAFecha");
        int idGrupo = 0;
        String plan = "";
        long fecha = 0L;
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.numeroParticipantesActivosAFecha(idGrupo, plan, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClaveParticipante2 method, of class MbdParticipantes.
     */
    public void testBuscaClaveParticipante2() throws Exception {
        System.out.println("buscaClaveParticipante2");
        String claveParticipante = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaClaveParticipante2(claveParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of siEncontroPagina method, of class MbdParticipantes.
     */
    public void testSiEncontroPagina() throws Exception {
        System.out.println("siEncontroPagina");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.siEncontroPagina(idGrupo, plan, pagina, tamanioDePagina);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginas method, of class MbdParticipantes.
     */
    public void testTraerNumeroDePaginas_3args() throws Exception {
        System.out.println("traerNumeroDePaginas");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.traerNumeroDePaginas(tamanioDePagina, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginasSeg method, of class MbdParticipantes.
     */
    public void testTraerNumeroDePaginasSeg_4args() throws Exception {
        System.out.println("traerNumeroDePaginasSeg");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        String plan = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.traerNumeroDePaginasSeg(tamanioDePagina, idGrupo, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginas method, of class MbdParticipantes.
     */
    public void testTraerNumeroDePaginas_5args() throws Exception {
        System.out.println("traerNumeroDePaginas");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        String plan = "";
        String criterioDeBusqueda = "";
        String criterio = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.traerNumeroDePaginas(tamanioDePagina, idGrupo, plan, criterioDeBusqueda, criterio);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginasSeg method, of class MbdParticipantes.
     */
    public void testTraerNumeroDePaginasSeg_6args() throws Exception {
        System.out.println("traerNumeroDePaginasSeg");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        String plan = "";
        String criterioDeBusqueda = "";
        String criterio = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.traerNumeroDePaginasSeg(tamanioDePagina, idGrupo, plan, criterioDeBusqueda, criterio, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipanteConCuenta method, of class MbdParticipantes.
     */
    public void testBuscaParticipanteConCuenta() throws Exception {
        System.out.println("buscaParticipanteConCuenta");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        String identificador = "";
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipanteCuenta expResult = null;
        ObjParticipanteCuenta result = instance.buscaParticipanteConCuenta(claveParticipante, idGrupo, plan, identificador);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdParticipantePorClave method, of class MbdParticipantes.
     */
    public void testBuscaIdParticipantePorClave() throws Exception {
        System.out.println("buscaIdParticipantePorClave");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.buscaIdParticipantePorClave(claveParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaObjParticipantePorClave method, of class MbdParticipantes.
     */
    public void testBuscaObjParticipantePorClave() throws Exception {
        System.out.println("buscaObjParticipantePorClave");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaObjParticipantePorClave(claveParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaObjParticipantesPorClave method, of class MbdParticipantes.
     */
    public void testBuscaObjParticipantesPorClave() throws Exception {
        System.out.println("buscaObjParticipantesPorClave");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.buscaObjParticipantesPorClave(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClaveParticipante method, of class MbdParticipantes.
     */
    public void testBuscaClaveParticipante_3args_1() throws Exception {
        System.out.println("buscaClaveParticipante");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaClaveParticipante(claveParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClaveParticipanteActivo method, of class MbdParticipantes.
     */
    public void testBuscaClaveParticipanteActivo() throws Exception {
        System.out.println("buscaClaveParticipanteActivo");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        String patronClasificacion = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaClaveParticipanteActivo(claveParticipante, idGrupo, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClaveParticipante method, of class MbdParticipantes.
     */
    public void testBuscaClaveParticipante_3args_2() throws Exception {
        System.out.println("buscaClaveParticipante");
        int clave = 0;
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.buscaClaveParticipante(clave, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesConPrestamoConOrdenYRef method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesConPrestamoConOrdenYRef() throws Exception {
        System.out.println("traerTodosLosParticipantesConPrestamoConOrdenYRef");
        int estatusPrestamo = 0;
        int idGrupo = 0;
        String plan = "";
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesConPrestamoConOrdenYRef(estatusPrestamo, idGrupo, plan, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesConPrestamoConOrden method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesConPrestamoConOrden() throws Exception {
        System.out.println("traerTodosLosParticipantesConPrestamoConOrden");
        int estatusPrestamo = 0;
        int idGrupo = 0;
        String plan = "";
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesConPrestamoConOrden(estatusPrestamo, idGrupo, plan, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerParticipantesDeUnGrupoUltimaAportacion method, of class MbdParticipantes.
     */
    public void testTraerParticipantesDeUnGrupoUltimaAportacion() throws Exception {
        System.out.println("traerParticipantesDeUnGrupoUltimaAportacion");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerParticipantesDeUnGrupoUltimaAportacion(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipante method, of class MbdParticipantes.
     */
    public void testBuscaParticipante_3args() throws Exception {
        System.out.println("buscaParticipante");
        int idGrupo = 0;
        String idEmpleado = "";
        boolean buscarPorClave = false;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipante(idGrupo, idEmpleado, buscarPorClave);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaObjParticipante method, of class MbdParticipantes.
     */
    public void testBuscaObjParticipante() throws Exception {
        System.out.println("buscaObjParticipante");
        int idGrupo = 0;
        String idEmpleado = "";
        String plan = "";
        boolean buscarPorClave = false;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaObjParticipante(idGrupo, idEmpleado, plan, buscarPorClave);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaObjParticipantes method, of class MbdParticipantes.
     */
    public void testBuscaObjParticipantes() throws Exception {
        System.out.println("buscaObjParticipantes");
        int idGrupo = 0;
        String plan = "";
        boolean buscarPorClave = false;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.buscaObjParticipantes(idGrupo, plan, buscarPorClave);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaObjParticipantePorId method, of class MbdParticipantes.
     */
    public void testBuscaObjParticipantePorId() throws Exception {
        System.out.println("buscaObjParticipantePorId");
        String idParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaObjParticipantePorId(idParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaObjParticipantesPorId method, of class MbdParticipantes.
     */
    public void testBuscaObjParticipantesPorId() throws Exception {
        System.out.println("buscaObjParticipantesPorId");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.buscaObjParticipantesPorId(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaNombreParticipantePorId method, of class MbdParticipantes.
     */
    public void testBuscaNombreParticipantePorId() throws Exception {
        System.out.println("buscaNombreParticipantePorId");
        String idParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.buscaNombreParticipantePorId(idParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantesConCuenta method, of class MbdParticipantes.
     */
    public void testBuscaParticipantesConCuenta() throws Exception {
        System.out.println("buscaParticipantesConCuenta");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.buscaParticipantesConCuenta(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantesVirtuales method, of class MbdParticipantes.
     */
    public void testBuscaParticipantesVirtuales() throws Exception {
        System.out.println("buscaParticipantesVirtuales");
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.buscaParticipantesVirtuales(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeDatClasificacionParticipante method, of class MbdParticipantes.
     */
    public void testTraeDatClasificacionParticipante_int() throws Exception {
        System.out.println("traeDatClasificacionParticipante");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        DatClasificacionParticipante expResult = null;
        DatClasificacionParticipante result = instance.traeDatClasificacionParticipante(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeDatClasificacionParticipante method, of class MbdParticipantes.
     */
    public void testTraeDatClasificacionParticipante_ObjGrupo() throws Exception {
        System.out.println("traeDatClasificacionParticipante");
        ObjGrupo objGrupo = null;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traeDatClasificacionParticipante(objGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeInformacionParticipantePorGrupo method, of class MbdParticipantes.
     */
    public void testTraeInformacionParticipantePorGrupo() throws Exception {
        System.out.println("traeInformacionParticipantePorGrupo");
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traeInformacionParticipantePorGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeInformacionParticipante method, of class MbdParticipantes.
     */
    public void testTraeInformacionParticipante_int() throws Exception {
        System.out.println("traeInformacionParticipante");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        DatInformacionParticipante expResult = null;
        DatInformacionParticipante result = instance.traeInformacionParticipante(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeInformacionParticipante method, of class MbdParticipantes.
     */
    public void testTraeInformacionParticipante_int_int() throws Exception {
        System.out.println("traeInformacionParticipante");
        int idGrupo = 0;
        int plan = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traeInformacionParticipante(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosParticipantesGrupoPaginado method, of class MbdParticipantes.
     */
    public void testTraerTodosParticipantesGrupoPaginado_6args() throws Exception {
        System.out.println("traerTodosParticipantesGrupoPaginado");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String orden = "";
        String estatus = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosParticipantesGrupoPaginado(idGrupo, plan, pagina, tamanioDePagina, orden, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosParticipantesGrupoPaginado method, of class MbdParticipantes.
     */
    public void testTraerTodosParticipantesGrupoPaginado_8args() throws Exception {
        System.out.println("traerTodosParticipantesGrupoPaginado");
        int idGrupo = 0;
        String plan = "";
        int pagina = 0;
        int tamanioDePagina = 0;
        String criterioDeBusqueda = "";
        String criterio = "";
        String orden = "";
        String estatus = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosParticipantesGrupoPaginado(idGrupo, plan, pagina, tamanioDePagina, criterioDeBusqueda, criterio, orden, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginasDepositosExtraordinarios method, of class MbdParticipantes.
     */
    public void testTraerNumeroDePaginasDepositosExtraordinarios() throws Exception {
        System.out.println("traerNumeroDePaginasDepositosExtraordinarios");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        int expResult = 0;
        int result = instance.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of revisionClasificaciones method, of class MbdParticipantes.
     */
    public void testRevisionClasificaciones_int() throws Exception {
        System.out.println("revisionClasificaciones");
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.revisionClasificaciones(tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of revisionClasificaciones method, of class MbdParticipantes.
     */
    public void testRevisionClasificaciones_3args() throws Exception {
        System.out.println("revisionClasificaciones");
        int tipo = 0;
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.revisionClasificaciones(tipo, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionParticipantes method, of class MbdParticipantes.
     */
    public void testActualizaInformacionParticipantes() throws Exception {
        System.out.println("actualizaInformacionParticipantes");
        ArrayList participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaInformacionParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescripcionClasificacion method, of class MbdParticipantes.
     */
    public void testGetDescripcionClasificacion() {
        System.out.println("getDescripcionClasificacion");
        int idGrupo = 0;
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getDescripcionClasificacion(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescripcionClasificacionConCatalogo method, of class MbdParticipantes.
     */
    public void testGetDescripcionClasificacionConCatalogo() {
        System.out.println("getDescripcionClasificacionConCatalogo");
        int idGrupo = 0;
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getDescripcionClasificacionConCatalogo(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescripcionClasificacionConCodigo method, of class MbdParticipantes.
     */
    public void testGetDescripcionClasificacionConCodigo() {
        System.out.println("getDescripcionClasificacionConCodigo");
        int idGrupo = 0;
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getDescripcionClasificacionConCodigo(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescripcionClasificacionSeg method, of class MbdParticipantes.
     */
    public void testGetDescripcionClasificacionSeg() {
        System.out.println("getDescripcionClasificacionSeg");
        int idGrupo = 0;
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getDescripcionClasificacionSeg(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerDatosSegmento method, of class MbdParticipantes.
     */
    public void testObtenerDatosSegmento() {
        System.out.println("obtenerDatosSegmento");
        int idGrupo = 0;
        int idTipo = 0;
        String codigo = "";
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.obtenerDatosSegmento(idGrupo, idTipo, codigo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getIdParticipantesConFiltro method, of class MbdParticipantes.
     */
    public void testGetIdParticipantesConFiltro() {
        System.out.println("getIdParticipantesConFiltro");
        String query = "";
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getIdParticipantesConFiltro(query);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenBeneficiosAdquiridosParticipanteAfecha method, of class MbdParticipantes.
     */
    public void testObtenBeneficiosAdquiridosParticipanteAfecha() {
        System.out.println("obtenBeneficiosAdquiridosParticipanteAfecha");
        int idParticipante = 0;
        long fechaLiq = 0L;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.obtenBeneficiosAdquiridosParticipanteAfecha(idParticipante, fechaLiq);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosParticipantesGrupoSegmentado method, of class MbdParticipantes.
     */
    public void testTraerTodosParticipantesGrupoSegmentado() throws Exception {
        System.out.println("traerTodosParticipantesGrupoSegmentado");
        int idGrupo = 0;
        String plan = "";
        String criterioDeBusqueda = "";
        String criterio = "";
        String orden = "";
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String[] tiposMov = null;
        double montoMinimo = 0.0;
        double montoMaximo = 0.0;
        double saldoMinimo = 0.0;
        double saldoMaximo = 0.0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosParticipantesGrupoSegmentado(idGrupo, plan, criterioDeBusqueda, criterio, orden, fechaInicio, fechaFin, tiposMov, montoMinimo, montoMaximo, saldoMinimo, saldoMaximo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnaLista method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnaLista() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnaLista");
        int idGrupo = 0;
        String plan = "";
        ArrayList arrayIds = null;
        int pagina = 0;
        int tamanioDePagina = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnaLista(idGrupo, plan, arrayIds, pagina, tamanioDePagina);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesActivosDeUnaListaN method, of class MbdParticipantes.
     */
    public void testTraerTodosLosParticipantesActivosDeUnaListaN() throws Exception {
        System.out.println("traerTodosLosParticipantesActivosDeUnaListaN");
        int idGrupo = 0;
        String plan = "";
        ArrayList arrayIds = null;
        int pagina = 0;
        int tamanioDePagina = 0;
        String consultaIds = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosParticipantesActivosDeUnaListaN(idGrupo, plan, arrayIds, pagina, tamanioDePagina, consultaIds);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaParticipantes method, of class MbdParticipantes.
     */
    public void testVerificaParticipantes() {
        System.out.println("verificaParticipantes");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.verificaParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarParticipantes method, of class MbdParticipantes.
     */
    public void testActualizarParticipantes() {
        System.out.println("actualizarParticipantes");
        Vector participantes = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizarParticipantes(participantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarContrasenia method, of class MbdParticipantes.
     */
    public void testActualizarContrasenia() {
        System.out.println("actualizarContrasenia");
        int idParticipante = 0;
        String contraseniaNueva = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizarContrasenia(idParticipante, contraseniaNueva);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of reiniciarContrasenia method, of class MbdParticipantes.
     */
    public void testReiniciarContrasenia() throws Exception {
        System.out.println("reiniciarContrasenia");
        int idParticipante = 0;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.reiniciarContrasenia(idParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarIdentificadoresParticipantes method, of class MbdParticipantes.
     */
    public void testActualizarIdentificadoresParticipantes() throws Exception {
        System.out.println("actualizarIdentificadoresParticipantes");
        Hashtable participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizarIdentificadoresParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of ingresaActualizaFechasDeIngreso method, of class MbdParticipantes.
     */
    public void testIngresaActualizaFechasDeIngreso() throws Exception {
        System.out.println("ingresaActualizaFechasDeIngreso");
        ArrayList participantes = null;
        int idGrupo = 0;
        String plan = "";
        int[] tipos = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.ingresaActualizaFechasDeIngreso(participantes, idGrupo, plan, tipos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of ingresaActualizaInfoParticipantes method, of class MbdParticipantes.
     */
    public void testIngresaActualizaInfoParticipantes() throws Exception {
        System.out.println("ingresaActualizaInfoParticipantes");
        ArrayList participantes = null;
        int idGrupo = 0;
        String plan = "";
        int[] tipos = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.ingresaActualizaInfoParticipantes(participantes, idGrupo, plan, tipos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of ingresaActualizaInfoOrdinarios method, of class MbdParticipantes.
     */
    public void testIngresaActualizaInfoOrdinarios() throws Exception {
        System.out.println("ingresaActualizaInfoOrdinarios");
        ArrayList participantes = null;
        int idGrupo = 0;
        String plan = "";
        int[] tipos = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.ingresaActualizaInfoOrdinarios(participantes, idGrupo, plan, tipos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionParticipante method, of class MbdParticipantes.
     */
    public void testActualizaInformacionParticipante() throws Exception {
        System.out.println("actualizaInformacionParticipante");
        int idParticipante = 0;
        int idTipo = 0;
        String valor = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaInformacionParticipante(idParticipante, idTipo, valor);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaFechasDeIngreso method, of class MbdParticipantes.
     */
    public void testEliminaFechasDeIngreso() throws Exception {
        System.out.println("eliminaFechasDeIngreso");
        ArrayList participantes = null;
        int idGrupo = 0;
        String plan = "";
        int[] tipos = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.eliminaFechasDeIngreso(participantes, idGrupo, plan, tipos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaInformacionDeParticipante method, of class MbdParticipantes.
     */
    public void testBuscaInformacionDeParticipante() throws Exception {
        System.out.println("buscaInformacionDeParticipante");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        int idTipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.buscaInformacionDeParticipante(claveParticipante, idGrupo, plan, idTipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaDescuentosDeParticipantes method, of class MbdParticipantes.
     */
    public void testBuscaDescuentosDeParticipantes() throws Exception {
        System.out.println("buscaDescuentosDeParticipantes");
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.buscaDescuentosDeParticipantes(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaClabeYBanco method, of class MbdParticipantes.
     */
    public void testActualizaClabeYBanco_ArrayList_int() throws Exception {
        System.out.println("actualizaClabeYBanco");
        ArrayList participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaClabeYBanco(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaClabeYBancoParticipante method, of class MbdParticipantes.
     */
    public void testBuscaClabeYBancoParticipante() throws Exception {
        System.out.println("buscaClabeYBancoParticipante");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        DatInformacionParticipante expResult = null;
        DatInformacionParticipante result = instance.buscaClabeYBancoParticipante(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaClabeYBanco method, of class MbdParticipantes.
     */
    public void testActualizaClabeYBanco_DatInformacionParticipante_boolean() throws Exception {
        System.out.println("actualizaClabeYBanco");
        DatInformacionParticipante datInformacionParticipante = null;
        boolean insertar = false;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaClabeYBanco(datInformacionParticipante, insertar);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeBanco method, of class MbdParticipantes.
     */
    public void testExisteBanco() throws Exception {
        System.out.println("existeBanco");
        String banco = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.existeBanco(banco);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosBancos method, of class MbdParticipantes.
     */
    public void testTraerTodosLosBancos() throws Exception {
        System.out.println("traerTodosLosBancos");
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.traerTodosLosBancos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerBancos method, of class MbdParticipantes.
     */
    public void testTraerBancos() throws Exception {
        System.out.println("traerBancos");
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerBancos();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaAccesoParticipantes method, of class MbdParticipantes.
     */
    public void testActualizaAccesoParticipantes() throws Exception {
        System.out.println("actualizaAccesoParticipantes");
        int idGrupo = 0;
        String[] datosID = null;
        String[] datosLogin = null;
        String[] datosPassword = null;
        String[] cambioEstatus = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaAccesoParticipantes(idGrupo, datosID, datosLogin, datosPassword, cambioEstatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipantesDependientesXPrestamo method, of class MbdParticipantes.
     */
    public void testBuscaParticipantesDependientesXPrestamo() throws Exception {
        System.out.println("buscaParticipantesDependientesXPrestamo");
        int idparticipante = 0;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.buscaParticipantesDependientesXPrestamo(idparticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerClabeEInformacionParticipante method, of class MbdParticipantes.
     */
    public void testTraerClabeEInformacionParticipante() throws Exception {
        System.out.println("traerClabeEInformacionParticipante");
        Vector participantes = null;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerClabeEInformacionParticipante(participantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerClaverPorIdCuenta method, of class MbdParticipantes.
     */
    public void testTraerClaverPorIdCuenta() throws Exception {
        System.out.println("traerClaverPorIdCuenta");
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.traerClaverPorIdCuenta(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerRegionesYSucursales method, of class MbdParticipantes.
     */
    public void testObtenerRegionesYSucursales() throws Exception {
        System.out.println("obtenerRegionesYSucursales");
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.obtenerRegionesYSucursales(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaEliminarParticipantes method, of class MbdParticipantes.
     */
    public void testVerificaEliminarParticipantes() {
        System.out.println("verificaEliminarParticipantes");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.verificaEliminarParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneEliminarParticipantes method, of class MbdParticipantes.
     */
    public void testObtieneEliminarParticipantes() {
        System.out.println("obtieneEliminarParticipantes");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.obtieneEliminarParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaEliminarParticipantes method, of class MbdParticipantes.
     */
    public void testActualizaEliminarParticipantes() {
        System.out.println("actualizaEliminarParticipantes");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaEliminarParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of recuperarParticipantesEliminados method, of class MbdParticipantes.
     */
    public void testRecuperarParticipantesEliminados() {
        System.out.println("recuperarParticipantesEliminados");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.recuperarParticipantesEliminados(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInfoPrestamosUniversal method, of class MbdParticipantes.
     */
    public void testActualizaInfoPrestamosUniversal() throws Exception {
        System.out.println("actualizaInfoPrestamosUniversal");
        DatValCalculadoraUniversal datValCalculadoraUniversal = null;
        int idGrupo = 0;
        String plan = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaInfoPrestamosUniversal(datValCalculadoraUniversal, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInfoAdicional method, of class MbdParticipantes.
     */
    public void testActualizaInfoAdicional() throws Exception {
        System.out.println("actualizaInfoAdicional");
        Vector participantes = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaInfoAdicional(participantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInfoAdicionalEdpecifica method, of class MbdParticipantes.
     */
    public void testActualizaInfoAdicionalEdpecifica() throws Exception {
        System.out.println("actualizaInfoAdicionalEdpecifica");
        int idParticipante = 0;
        int id_tipo = 0;
        String valor = "";
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaInfoAdicionalEdpecifica(idParticipante, id_tipo, valor);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaInfoAdicional method, of class MbdParticipantes.
     */
    public void testEliminaInfoAdicional() throws Exception {
        System.out.println("eliminaInfoAdicional");
        Vector participantes = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.eliminaInfoAdicional(participantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerValoresCalculadoraUniversal method, of class MbdParticipantes.
     */
    public void testObtenerValoresCalculadoraUniversal() throws Exception {
        System.out.println("obtenerValoresCalculadoraUniversal");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        DatValCalculadoraUniversal expResult = null;
        DatValCalculadoraUniversal result = instance.obtenerValoresCalculadoraUniversal(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaParticipanteAgregaCuenta method, of class MbdParticipantes.
     */
    public void testBuscaParticipanteAgregaCuenta() throws Exception {
        System.out.println("buscaParticipanteAgregaCuenta");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        ObjParticipante expResult = null;
        ObjParticipante result = instance.buscaParticipanteAgregaCuenta(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        String consultaIdsParticipante = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS(idGrupo, plan, pagInicio, pagFinal, consultaIdsParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden method, of class MbdParticipantes.
     */
    public void testTraerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        String consultaIdsParticipante = "";
        String orden = "";
        MbdParticipantes instance = new MbdParticipantes();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, pagInicio, pagFinal, consultaIdsParticipante, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of asignaMenorFechaUnificacion method, of class MbdParticipantes.
     */
    public void testAsignaMenorFechaUnificacion() throws Exception {
        System.out.println("asignaMenorFechaUnificacion");
        int idParticipanteAnterior = 0;
        int idParticipanteNuevo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.asignaMenorFechaUnificacion(idParticipanteAnterior, idParticipanteNuevo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaDeposito method, of class MbdParticipantes.
     */
    public void testInsertaDeposito() throws Exception {
        System.out.println("insertaDeposito");
        ObjDeposito objDeposito = null;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.insertaDeposito(objDeposito);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDepositos method, of class MbdParticipantes.
     */
    public void testGetDepositos() throws Exception {
        System.out.println("getDepositos");
        int idGrupo = 0;
        String plan = "";
        long fechaInicial = 0L;
        long fechaFinal = 0L;
        MbdParticipantes instance = new MbdParticipantes();
        Vector expResult = null;
        Vector result = instance.getDepositos(idGrupo, plan, fechaInicial, fechaFinal);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerValorBanco method, of class MbdParticipantes.
     */
    public void testObtenerValorBanco() throws Exception {
        System.out.println("obtenerValorBanco");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.obtenerValorBanco(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerClabeParticipante method, of class MbdParticipantes.
     */
    public void testObtenerClabeParticipante() throws Exception {
        System.out.println("obtenerClabeParticipante");
        int idParticipante = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.obtenerClabeParticipante(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaAguinaldo method, of class MbdParticipantes.
     */
    public void testActualizaAguinaldo() throws Exception {
        System.out.println("actualizaAguinaldo");
        ArrayList participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaAguinaldo(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescripcionSucursalConCatalogo method, of class MbdParticipantes.
     */
    public void testGetDescripcionSucursalConCatalogo() {
        System.out.println("getDescripcionSucursalConCatalogo");
        int idGrupo = 0;
        String region = "";
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getDescripcionSucursalConCatalogo(idGrupo, region);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescripcionSucursalConCodigo method, of class MbdParticipantes.
     */
    public void testGetDescripcionSucursalConCodigo() {
        System.out.println("getDescripcionSucursalConCodigo");
        int idGrupo = 0;
        String region = "";
        MbdParticipantes instance = new MbdParticipantes();
        ArrayList expResult = null;
        ArrayList result = instance.getDescripcionSucursalConCodigo(idGrupo, region);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of nuevosTiposInformacionParticipante method, of class MbdParticipantes.
     */
    public void testNuevosTiposInformacionParticipante() throws Exception {
        System.out.println("nuevosTiposInformacionParticipante");
        MbdParticipantes instance = new MbdParticipantes();
        instance.nuevosTiposInformacionParticipante();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaClabeYBancoSeparado method, of class MbdParticipantes.
     */
    public void testActualizaClabeYBancoSeparado() throws Exception {
        System.out.println("actualizaClabeYBancoSeparado");
        ArrayList participantes = null;
        int idGrupo = 0;
        boolean esClave = false;
        MbdParticipantes instance = new MbdParticipantes();
        boolean expResult = false;
        boolean result = instance.actualizaClabeYBancoSeparado(participantes, idGrupo, esClave);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaRecuperarParticipantes method, of class MbdParticipantes.
     */
    public void testVerificaRecuperarParticipantes() {
        System.out.println("verificaRecuperarParticipantes");
        Vector participantes = null;
        int idGrupo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        String expResult = "";
        String result = instance.verificaRecuperarParticipantes(participantes, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of mapaClasificacionesPorDescripcion method, of class MbdParticipantes.
     */
    public void testMapaClasificacionesPorDescripcion() {
        System.out.println("mapaClasificacionesPorDescripcion");
        int idGrupo = 0;
        int tipo = 0;
        MbdParticipantes instance = new MbdParticipantes();
        Hashtable expResult = null;
        Hashtable result = instance.mapaClasificacionesPorDescripcion(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
