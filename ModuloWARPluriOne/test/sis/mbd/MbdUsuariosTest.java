/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.dat.DatInformacionUsuario;
import sis.obj.ObjUsuario;

/**
 *
 * @author LENOVO
 */
public class MbdUsuariosTest extends TestCase {
    
    public MbdUsuariosTest(String testName) {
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
     * Test of insertaUsuario method, of class MbdUsuarios.
     */
    public void testInsertaUsuario() throws Exception {
        System.out.println("insertaUsuario");
        ObjUsuario objUsuario = null;
        MbdUsuarios instance = new MbdUsuarios();
        boolean expResult = false;
        boolean result = instance.insertaUsuario(objUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaUsuarioConPermisoAGrupo method, of class MbdUsuarios.
     */
    public void testInsertaUsuarioConPermisoAGrupo() throws Exception {
        System.out.println("insertaUsuarioConPermisoAGrupo");
        ObjUsuario objUsuario = null;
        int idGrupo = 0;
        int idPlan = 0;
        MbdUsuarios instance = new MbdUsuarios();
        int expResult = 0;
        int result = instance.insertaUsuarioConPermisoAGrupo(objUsuario, idGrupo, idPlan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaUsuarioConPermisoAGrupoConNivelAut method, of class MbdUsuarios.
     */
    public void testInsertaUsuarioConPermisoAGrupoConNivelAut() throws Exception {
        System.out.println("insertaUsuarioConPermisoAGrupoConNivelAut");
        ObjUsuario objUsuario = null;
        int idGrupo = 0;
        int idPlan = 0;
        MbdUsuarios instance = new MbdUsuarios();
        int expResult = 0;
        int result = instance.insertaUsuarioConPermisoAGrupoConNivelAut(objUsuario, idGrupo, idPlan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaUsuario method, of class MbdUsuarios.
     */
    public void testBuscaUsuario_int() throws Exception {
        System.out.println("buscaUsuario");
        int idUsuario = 0;
        MbdUsuarios instance = new MbdUsuarios();
        ObjUsuario expResult = null;
        ObjUsuario result = instance.buscaUsuario(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaUsuario method, of class MbdUsuarios.
     */
    public void testBuscaUsuario_String() throws Exception {
        System.out.println("buscaUsuario");
        String login = "";
        MbdUsuarios instance = new MbdUsuarios();
        boolean expResult = false;
        boolean result = instance.buscaUsuario(login);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traeLogin method, of class MbdUsuarios.
     */
    public void testTraeLogin() throws Exception {
        System.out.println("traeLogin");
        int idUsuario = 0;
        MbdUsuarios instance = new MbdUsuarios();
        String expResult = "";
        String result = instance.traeLogin(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaUsuario method, of class MbdUsuarios.
     */
    public void testBuscaUsuario_String_String() throws Exception {
        System.out.println("buscaUsuario");
        String login = "";
        String password = "";
        MbdUsuarios instance = new MbdUsuarios();
        ObjUsuario expResult = null;
        ObjUsuario result = instance.buscaUsuario(login, password);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaUsuarioCorporativo method, of class MbdUsuarios.
     */
    public void testBuscaUsuarioCorporativo() throws Exception {
        System.out.println("buscaUsuarioCorporativo");
        String login = "";
        String password = "";
        MbdUsuarios instance = new MbdUsuarios();
        ObjUsuario expResult = null;
        ObjUsuario result = instance.buscaUsuarioCorporativo(login, password);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaUsuarioDeCorporativo method, of class MbdUsuarios.
     */
    public void testBuscaUsuarioDeCorporativo() throws Exception {
        System.out.println("buscaUsuarioDeCorporativo");
        String idCorporativo = "";
        MbdUsuarios instance = new MbdUsuarios();
        ObjUsuario expResult = null;
        ObjUsuario result = instance.buscaUsuarioDeCorporativo(idCorporativo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNombresUsuarios method, of class MbdUsuarios.
     */
    public void testTraerNombresUsuarios() throws Exception {
        System.out.println("traerNombresUsuarios");
        int tipo = 0;
        MbdUsuarios instance = new MbdUsuarios();
        Hashtable expResult = null;
        Hashtable result = instance.traerNombresUsuarios(tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosUsuarios method, of class MbdUsuarios.
     */
    public void testTraerTodosLosUsuarios_int() throws Exception {
        System.out.println("traerTodosLosUsuarios");
        int tipo = 0;
        MbdUsuarios instance = new MbdUsuarios();
        Vector expResult = null;
        Vector result = instance.traerTodosLosUsuarios(tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosUsuarios method, of class MbdUsuarios.
     */
    public void testTraerTodosLosUsuarios_String() throws Exception {
        System.out.println("traerTodosLosUsuarios");
        String tipo = "";
        MbdUsuarios instance = new MbdUsuarios();
        Vector expResult = null;
        Vector result = instance.traerTodosLosUsuarios(tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosUsuariosParaGrupo method, of class MbdUsuarios.
     */
    public void testTraerTodosLosUsuariosParaGrupo_int_int() throws Exception {
        System.out.println("traerTodosLosUsuariosParaGrupo");
        int tipo = 0;
        int idGrupo = 0;
        MbdUsuarios instance = new MbdUsuarios();
        Vector expResult = null;
        Vector result = instance.traerTodosLosUsuariosParaGrupo(tipo, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosUsuariosParaGrupo method, of class MbdUsuarios.
     */
    public void testTraerTodosLosUsuariosParaGrupo_String_int() throws Exception {
        System.out.println("traerTodosLosUsuariosParaGrupo");
        String tipo = "";
        int idGrupo = 0;
        MbdUsuarios instance = new MbdUsuarios();
        Vector expResult = null;
        Vector result = instance.traerTodosLosUsuariosParaGrupo(tipo, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerUsuarios method, of class MbdUsuarios.
     */
    public void testObtenerUsuarios() throws Exception {
        System.out.println("obtenerUsuarios");
        MbdUsuarios instance = new MbdUsuarios();
        Vector expResult = null;
        Vector result = instance.obtenerUsuarios();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getContrasValidacionAP method, of class MbdUsuarios.
     */
    public void testGetContrasValidacionAP() throws Exception {
        System.out.println("getContrasValidacionAP");
        MbdUsuarios instance = new MbdUsuarios();
        Vector expResult = null;
        Vector result = instance.getContrasValidacionAP();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaUsuario method, of class MbdUsuarios.
     */
    public void testActualizaUsuario_ObjUsuario() throws Exception {
        System.out.println("actualizaUsuario");
        ObjUsuario objUsuario = null;
        MbdUsuarios instance = new MbdUsuarios();
        String expResult = "";
        String result = instance.actualizaUsuario(objUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaUsuario method, of class MbdUsuarios.
     */
    public void testActualizaUsuario_int_ObjUsuario() throws Exception {
        System.out.println("actualizaUsuario");
        int idUsuario = 0;
        ObjUsuario objUsuario = null;
        MbdUsuarios instance = new MbdUsuarios();
        boolean expResult = false;
        boolean result = instance.actualizaUsuario(idUsuario, objUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerIdUsuario method, of class MbdUsuarios.
     */
    public void testObtenerIdUsuario() throws Exception {
        System.out.println("obtenerIdUsuario");
        String nombre = "";
        MbdUsuarios instance = new MbdUsuarios();
        int expResult = 0;
        int result = instance.obtenerIdUsuario(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of validaUsuario method, of class MbdUsuarios.
     */
    public void testValidaUsuario() throws Exception {
        System.out.println("validaUsuario");
        String login = "";
        MbdUsuarios instance = new MbdUsuarios();
        ObjUsuario expResult = null;
        ObjUsuario result = instance.validaUsuario(login);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaUsuarioMonex method, of class MbdUsuarios.
     */
    public void testBuscaUsuarioMonex() throws Exception {
        System.out.println("buscaUsuarioMonex");
        String login = "";
        MbdUsuarios instance = new MbdUsuarios();
        ObjUsuario expResult = null;
        ObjUsuario result = instance.buscaUsuarioMonex(login);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaUsuario method, of class MbdUsuarios.
     */
    public void testEliminaUsuario() throws Exception {
        System.out.println("eliminaUsuario");
        int idUsuario = 0;
        MbdUsuarios instance = new MbdUsuarios();
        instance.eliminaUsuario(idUsuario);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaInformacionUsuario method, of class MbdUsuarios.
     */
    public void testInsertaInformacionUsuario() throws Exception {
        System.out.println("insertaInformacionUsuario");
        DatInformacionUsuario datInformacionUsuario = null;
        MbdUsuarios instance = new MbdUsuarios();
        boolean expResult = false;
        boolean result = instance.insertaInformacionUsuario(datInformacionUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerInformacionUsuario method, of class MbdUsuarios.
     */
    public void testTraerInformacionUsuario() throws Exception {
        System.out.println("traerInformacionUsuario");
        int idUsuario = 0;
        MbdUsuarios instance = new MbdUsuarios();
        DatInformacionUsuario expResult = null;
        DatInformacionUsuario result = instance.traerInformacionUsuario(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionUsuario method, of class MbdUsuarios.
     */
    public void testActualizaInformacionUsuario() throws Exception {
        System.out.println("actualizaInformacionUsuario");
        DatInformacionUsuario datInformacionUsuario = null;
        MbdUsuarios instance = new MbdUsuarios();
        boolean expResult = false;
        boolean result = instance.actualizaInformacionUsuario(datInformacionUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaInformacionUsuario method, of class MbdUsuarios.
     */
    public void testEliminaInformacionUsuario() throws Exception {
        System.out.println("eliminaInformacionUsuario");
        int idUsuario = 0;
        MbdUsuarios instance = new MbdUsuarios();
        boolean expResult = false;
        boolean result = instance.eliminaInformacionUsuario(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerMaxId method, of class MbdUsuarios.
     */
    public void testObtenerMaxId() throws Exception {
        System.out.println("obtenerMaxId");
        MbdUsuarios instance = new MbdUsuarios();
        int expResult = 0;
        int result = instance.obtenerMaxId();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerUsuariosPorRegion method, of class MbdUsuarios.
     */
    public void testObtenerUsuariosPorRegion() throws Exception {
        System.out.println("obtenerUsuariosPorRegion");
        int idGrupo = 0;
        MbdUsuarios instance = new MbdUsuarios();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerUsuariosPorRegion(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
