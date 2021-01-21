/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjPermiso;
import sis.obj.ObjPermisoGrupo;

/**
 *
 * @author LENOVO
 */
public class MbdPermisosTest extends TestCase {
    
    public MbdPermisosTest(String testName) {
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
     * Test of borraPermisosAdministrador method, of class MbdPermisos.
     */
    public void testBorraPermisosAdministrador() throws Exception {
        System.out.println("borraPermisosAdministrador");
        int idUsuario = 0;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.borraPermisosAdministrador(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaPermisos method, of class MbdPermisos.
     */
    public void testEliminaPermisos() throws Exception {
        System.out.println("eliminaPermisos");
        int idUsuario = 0;
        MbdPermisos instance = new MbdPermisos();
        instance.eliminaPermisos(idUsuario);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaPermiso method, of class MbdPermisos.
     */
    public void testInsertaPermiso() throws Exception {
        System.out.println("insertaPermiso");
        ObjPermiso objPermiso = null;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.insertaPermiso(objPermiso);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaPermisos method, of class MbdPermisos.
     */
    public void testInsertaPermisos() throws Exception {
        System.out.println("insertaPermisos");
        int idUsuario = 0;
        Vector permisos = null;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.insertaPermisos(idUsuario, permisos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaPermisosAdministrador method, of class MbdPermisos.
     */
    public void testBuscaPermisosAdministrador() throws Exception {
        System.out.println("buscaPermisosAdministrador");
        int idUsuario = 0;
        MbdPermisos instance = new MbdPermisos();
        Vector expResult = null;
        Vector result = instance.buscaPermisosAdministrador(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaPermisosGrupo method, of class MbdPermisos.
     */
    public void testEliminaPermisosGrupo() throws Exception {
        System.out.println("eliminaPermisosGrupo");
        int idUsuario = 0;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.eliminaPermisosGrupo(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaPermisoGrupo method, of class MbdPermisos.
     */
    public void testInsertaPermisoGrupo() throws Exception {
        System.out.println("insertaPermisoGrupo");
        ObjPermisoGrupo objPermisoGrupo = null;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.insertaPermisoGrupo(objPermisoGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaPermisos method, of class MbdPermisos.
     */
    public void testBuscaPermisos() throws Exception {
        System.out.println("buscaPermisos");
        int idUsuario = 0;
        MbdPermisos instance = new MbdPermisos();
        Hashtable expResult = null;
        Hashtable result = instance.buscaPermisos(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existePermisoGrupo method, of class MbdPermisos.
     */
    public void testExistePermisoGrupo() throws Exception {
        System.out.println("existePermisoGrupo");
        int idUsuario = 0;
        int idGrupo = 0;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.existePermisoGrupo(idUsuario, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaPermisosReporte method, of class MbdPermisos.
     */
    public void testBuscaPermisosReporte() throws Exception {
        System.out.println("buscaPermisosReporte");
        MbdPermisos instance = new MbdPermisos();
        Hashtable expResult = null;
        Hashtable result = instance.buscaPermisosReporte();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existePermisoReporte method, of class MbdPermisos.
     */
    public void testExistePermisoReporte() throws Exception {
        System.out.println("existePermisoReporte");
        int idUsuario = 0;
        int idGrupo = 0;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.existePermisoReporte(idUsuario, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaPermisosGrupo method, of class MbdPermisos.
     */
    public void testInsertaPermisosGrupo() throws Exception {
        System.out.println("insertaPermisosGrupo");
        Vector permisos = null;
        MbdPermisos instance = new MbdPermisos();
        boolean expResult = false;
        boolean result = instance.insertaPermisosGrupo(permisos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
