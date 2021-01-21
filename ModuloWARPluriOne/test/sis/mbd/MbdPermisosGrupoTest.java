/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import junit.framework.TestCase;
import sis.obj.ObjPermisoGrupo;

/**
 *
 * @author LENOVO
 */
public class MbdPermisosGrupoTest extends TestCase {
    
    public MbdPermisosGrupoTest(String testName) {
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
     * Test of insertaPermiso method, of class MbdPermisosGrupo.
     */
    public void testInsertaPermiso() throws Exception {
        System.out.println("insertaPermiso");
        ObjPermisoGrupo objPermisoGrupo = null;
        MbdPermisosGrupo instance = new MbdPermisosGrupo();
        boolean expResult = false;
        boolean result = instance.insertaPermiso(objPermisoGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaPermisoParaUsuarioDeGrupo method, of class MbdPermisosGrupo.
     */
    public void testBuscaPermisoParaUsuarioDeGrupo() throws Exception {
        System.out.println("buscaPermisoParaUsuarioDeGrupo");
        int idGrupo = 0;
        int plan = 0;
        int tipoUsuario = 0;
        MbdPermisosGrupo instance = new MbdPermisosGrupo();
        int expResult = 0;
        int result = instance.buscaPermisoParaUsuarioDeGrupo(idGrupo, plan, tipoUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenPlanesQuePuedeManejar method, of class MbdPermisosGrupo.
     */
    public void testObtenPlanesQuePuedeManejar() throws Exception {
        System.out.println("obtenPlanesQuePuedeManejar");
        int idUsuario = 0;
        MbdPermisosGrupo instance = new MbdPermisosGrupo();
        Hashtable expResult = null;
        Hashtable result = instance.obtenPlanesQuePuedeManejar(idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaEjecutivoEnCero method, of class MbdPermisosGrupo.
     */
    public void testActualizaEjecutivoEnCero() throws Exception {
        System.out.println("actualizaEjecutivoEnCero");
        int idGrupo = 0;
        int tipoUsuario = 0;
        MbdPermisosGrupo instance = new MbdPermisosGrupo();
        int expResult = 0;
        int result = instance.actualizaEjecutivoEnCero(idGrupo, tipoUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of borraPermisosDeECParaUnGupo method, of class MbdPermisosGrupo.
     */
    public void testBorraPermisosDeECParaUnGupo() throws Exception {
        System.out.println("borraPermisosDeECParaUnGupo");
        int idGrupo = 0;
        MbdPermisosGrupo instance = new MbdPermisosGrupo();
        int expResult = 0;
        int result = instance.borraPermisosDeECParaUnGupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
