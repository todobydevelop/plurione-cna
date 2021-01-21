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
import sis.obj.ObjParametroCuenta;

/**
 *
 * @author LENOVO
 */
public class MbdParametrosCuentasTest extends TestCase {
    
    public MbdParametrosCuentasTest(String testName) {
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
     * Test of traerParametrosDeCuenta method, of class MbdParametrosCuentas.
     */
    public void testTraerParametrosDeCuenta_3args() throws Exception {
        System.out.println("traerParametrosDeCuenta");
        int idParticipante = 0;
        String plan = "";
        String descripcionParametrosCuentas = "";
        MbdParametrosCuentas instance = new MbdParametrosCuentas();
        Vector expResult = null;
        Vector result = instance.traerParametrosDeCuenta(idParticipante, plan, descripcionParametrosCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerParametrosDeCuentaArrayList method, of class MbdParametrosCuentas.
     */
    public void testTraerParametrosDeCuentaArrayList() throws Exception {
        System.out.println("traerParametrosDeCuentaArrayList");
        int idParticipante = 0;
        String plan = "";
        String descripcionParametrosCuentas = "";
        MbdParametrosCuentas instance = new MbdParametrosCuentas();
        ArrayList expResult = null;
        ArrayList result = instance.traerParametrosDeCuentaArrayList(idParticipante, plan, descripcionParametrosCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerParametrosDeCuenta method, of class MbdParametrosCuentas.
     */
    public void testTraerParametrosDeCuenta_int_String() throws Exception {
        System.out.println("traerParametrosDeCuenta");
        int idCuenta = 0;
        String descripcionParametrosCuentas = "";
        MbdParametrosCuentas instance = new MbdParametrosCuentas();
        Vector expResult = null;
        Vector result = instance.traerParametrosDeCuenta(idCuenta, descripcionParametrosCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarParametroCuenta method, of class MbdParametrosCuentas.
     */
    public void testInsertarParametroCuenta() throws Exception {
        System.out.println("insertarParametroCuenta");
        ObjParametroCuenta objParametroCuenta = null;
        MbdParametrosCuentas instance = new MbdParametrosCuentas();
        boolean expResult = false;
        boolean result = instance.insertarParametroCuenta(objParametroCuenta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of participantesConBeneficiarios method, of class MbdParametrosCuentas.
     */
    public void testParticipantesConBeneficiarios() throws Exception {
        System.out.println("participantesConBeneficiarios");
        int idGrupo = 0;
        int idTipoParametroCuenta = 0;
        int estatusParticipantes = 0;
        MbdParametrosCuentas instance = new MbdParametrosCuentas();
        Vector expResult = null;
        Vector result = instance.participantesConBeneficiarios(idGrupo, idTipoParametroCuenta, estatusParticipantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getParticipantesConBeneficiarios method, of class MbdParametrosCuentas.
     */
    public void testGetParticipantesConBeneficiarios() throws Exception {
        System.out.println("getParticipantesConBeneficiarios");
        int idGrupo = 0;
        int idTipoParametroCuenta = 0;
        int estatusParticipantes = 0;
        MbdParametrosCuentas instance = new MbdParametrosCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.getParticipantesConBeneficiarios(idGrupo, idTipoParametroCuenta, estatusParticipantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
