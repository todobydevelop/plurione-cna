/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjAportacionesBeneficiario;
import sis.obj.ObjBeneficiario;
import sis.obj.ObjSeguroBeneficiario;

/**
 *
 * @author LENOVO
 */
public class MbdBeneficiariosTest extends TestCase {
    
    public MbdBeneficiariosTest(String testName) {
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
     * Test of traerBeneficiario method, of class MbdBeneficiarios.
     */
    public void testTraerBeneficiario() throws Exception {
        System.out.println("traerBeneficiario");
        int idBeneficiario = 0;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        ObjBeneficiario expResult = null;
        ObjBeneficiario result = instance.traerBeneficiario(idBeneficiario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getMontosUniversitarios method, of class MbdBeneficiarios.
     */
    public void testGetMontosUniversitarios() throws Exception {
        System.out.println("getMontosUniversitarios");
        int idCuenta = 0;
        long fecha = 0L;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        double[] expResult = null;
        double[] result = instance.getMontosUniversitarios(idCuenta, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaBeneficiario method, of class MbdBeneficiarios.
     */
    public void testActualizaBeneficiario() throws Exception {
        System.out.println("actualizaBeneficiario");
        ObjBeneficiario objBeneficiario = null;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        String expResult = "";
        String result = instance.actualizaBeneficiario(objBeneficiario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaBeneficiarioAportaciones method, of class MbdBeneficiarios.
     */
    public void testActualizaBeneficiarioAportaciones() throws Exception {
        System.out.println("actualizaBeneficiarioAportaciones");
        int idCuenta = 0;
        int idParticipante = 0;
        ObjAportacionesBeneficiario oab = null;
        String nombreAnterior = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        boolean expResult = false;
        boolean result = instance.actualizaBeneficiarioAportaciones(idCuenta, idParticipante, oab, nombreAnterior);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaBeneficiarioYParametroCuenta method, of class MbdBeneficiarios.
     */
    public void testInsertaBeneficiarioYParametroCuenta() throws Exception {
        System.out.println("insertaBeneficiarioYParametroCuenta");
        double monto = 0.0;
        int idCuenta = 0;
        int idParticipante = 0;
        String descripcion = "";
        String nombre = "";
        String objetivo = "";
        int edad = 0;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        instance.insertaBeneficiarioYParametroCuenta(monto, idCuenta, idParticipante, descripcion, nombre, objetivo, edad);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaBeneficiarios method, of class MbdBeneficiarios.
     */
    public void testActualizaBeneficiarios() throws Exception {
        System.out.println("actualizaBeneficiarios");
        Vector listaBeneficiarios = null;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        String expResult = "";
        String result = instance.actualizaBeneficiarios(listaBeneficiarios);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existePersonaDesignada method, of class MbdBeneficiarios.
     */
    public void testExistePersonaDesignada() throws Exception {
        System.out.println("existePersonaDesignada");
        int idGrupo = 0;
        String claveParticipante = "";
        String parentesco = "";
        long fechaNacimiento = 0L;
        String nombre = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        boolean expResult = false;
        boolean result = instance.existePersonaDesignada(idGrupo, claveParticipante, parentesco, fechaNacimiento, nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeBeneficiarioSeguro method, of class MbdBeneficiarios.
     */
    public void testExisteBeneficiarioSeguro() throws Exception {
        System.out.println("existeBeneficiarioSeguro");
        int idGrupo = 0;
        String claveParticipante = "";
        String parentesco = "";
        String nombre = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        boolean expResult = false;
        boolean result = instance.existeBeneficiarioSeguro(idGrupo, claveParticipante, parentesco, nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeBeneficiarioPorTipoDeAportacion method, of class MbdBeneficiarios.
     */
    public void testExisteBeneficiarioPorTipoDeAportacion() throws Exception {
        System.out.println("existeBeneficiarioPorTipoDeAportacion");
        int idGrupo = 0;
        String claveParticipante = "";
        String parentesco = "";
        String nombre = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        boolean expResult = false;
        boolean result = instance.existeBeneficiarioPorTipoDeAportacion(idGrupo, claveParticipante, parentesco, nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of existeSeguro method, of class MbdBeneficiarios.
     */
    public void testExisteSeguro() throws Exception {
        System.out.println("existeSeguro");
        int idGrupo = 0;
        String claveParticipante = "";
        String numPoliza = "";
        String aseguradora = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        boolean expResult = false;
        boolean result = instance.existeSeguro(idGrupo, claveParticipante, numPoliza, aseguradora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaBeneficiarios method, of class MbdBeneficiarios.
     */
    public void testInsertaBeneficiarios() throws Exception {
        System.out.println("insertaBeneficiarios");
        Vector beneficiarios = null;
        String opcion = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        instance.insertaBeneficiarios(beneficiarios, opcion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificaBeneficiarios method, of class MbdBeneficiarios.
     */
    public void testModificaBeneficiarios() throws Exception {
        System.out.println("modificaBeneficiarios");
        Vector beneficiarios = null;
        String opcion = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        instance.modificaBeneficiarios(beneficiarios, opcion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaBeneficiarios method, of class MbdBeneficiarios.
     */
    public void testEliminaBeneficiarios() throws Exception {
        System.out.println("eliminaBeneficiarios");
        Vector beneficiarios = null;
        String opcion = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        instance.eliminaBeneficiarios(beneficiarios, opcion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaBeneficiario method, of class MbdBeneficiarios.
     */
    public void testInsertaBeneficiario_ObjBeneficiario() throws Exception {
        System.out.println("insertaBeneficiario");
        ObjBeneficiario objBeneficiario = null;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        int expResult = 0;
        int result = instance.insertaBeneficiario(objBeneficiario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaBeneficiario method, of class MbdBeneficiarios.
     */
    public void testInsertaBeneficiario_ObjSeguroBeneficiario() throws Exception {
        System.out.println("insertaBeneficiario");
        ObjSeguroBeneficiario objSeguroBeneficiario = null;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        int expResult = 0;
        int result = instance.insertaBeneficiario(objSeguroBeneficiario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarBeneficiario method, of class MbdBeneficiarios.
     */
    public void testEliminarBeneficiario_int_int() throws Exception {
        System.out.println("eliminarBeneficiario");
        int idBeneficiario = 0;
        int idTipoBeneficiario = 0;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        boolean expResult = false;
        boolean result = instance.eliminarBeneficiario(idBeneficiario, idTipoBeneficiario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarBeneficiario method, of class MbdBeneficiarios.
     */
    public void testEliminarBeneficiario_4args() throws Exception {
        System.out.println("eliminarBeneficiario");
        String nombreBeneficiario = "";
        int idParticipante = 0;
        int idCuenta = 0;
        int tipo = 0;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        instance.eliminarBeneficiario(nombreBeneficiario, idParticipante, idCuenta, tipo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerClavesParticipantesConBeneficiariosSeguros method, of class MbdBeneficiarios.
     */
    public void testObtenerClavesParticipantesConBeneficiariosSeguros() throws Exception {
        System.out.println("obtenerClavesParticipantesConBeneficiariosSeguros");
        int idGrupo = 0;
        String plan = "";
        MbdBeneficiarios instance = new MbdBeneficiarios();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerClavesParticipantesConBeneficiariosSeguros(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificarBeneficiarios method, of class MbdBeneficiarios.
     */
    public void testVerificarBeneficiarios() throws Exception {
        System.out.println("verificarBeneficiarios");
        int idGrupo = 0;
        String plan = "";
        Vector elementoAportacion = null;
        MbdBeneficiarios instance = new MbdBeneficiarios();
        Vector expResult = null;
        Vector result = instance.verificarBeneficiarios(idGrupo, plan, elementoAportacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
