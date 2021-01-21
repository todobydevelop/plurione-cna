/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.List;
import java.util.Vector;
import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdRetirosTest extends TestCase {
    
    public MbdRetirosTest(String testName) {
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
     * Test of obtenSaldosEmpEmpl method, of class MbdRetiros.
     */
    public void testObtenSaldosEmpEmpl() throws Exception {
        System.out.println("obtenSaldosEmpEmpl");
        int idParticipante = 0;
        int idGrupo = 0;
        String plan = "";
        MbdRetiros instance = new MbdRetiros();
        double[] expResult = null;
        double[] result = instance.obtenSaldosEmpEmpl(idParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarRetirosEnMovimientos method, of class MbdRetiros.
     */
    public void testInsertarRetirosEnMovimientos() throws Exception {
        System.out.println("insertarRetirosEnMovimientos");
        Vector retiros = null;
        String plan = "";
        int idGrupo = 0;
        MbdRetiros instance = new MbdRetiros();
        instance.insertarRetirosEnMovimientos(retiros, plan, idGrupo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getSolicitudRetiro method, of class MbdRetiros.
     */
    public void testGetSolicitudRetiro() throws Exception {
        System.out.println("getSolicitudRetiro");
        int idCuenta = 0;
        int estatus = 0;
        int tipo = 0;
        MbdRetiros instance = new MbdRetiros();
        double expResult = 0.0;
        double result = instance.getSolicitudRetiro(idCuenta, estatus, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getSolicitudesRetiro method, of class MbdRetiros.
     */
    public void testGetSolicitudesRetiro() throws Exception {
        System.out.println("getSolicitudesRetiro");
        int idGrupo = 0;
        int estatus = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String tipo = "";
        MbdRetiros instance = new MbdRetiros();
        List expResult = null;
        List result = instance.getSolicitudesRetiro(idGrupo, estatus, fechaInicio, fechaFin, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getNumSolicitudes method, of class MbdRetiros.
     */
    public void testGetNumSolicitudes() throws Exception {
        System.out.println("getNumSolicitudes");
        int idCuenta = 0;
        int tipo = 0;
        MbdRetiros instance = new MbdRetiros();
        int expResult = 0;
        int result = instance.getNumSolicitudes(idCuenta, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getNumSolicitudesGrupo method, of class MbdRetiros.
     */
    public void testGetNumSolicitudesGrupo() throws Exception {
        System.out.println("getNumSolicitudesGrupo");
        int idGrupo = 0;
        int tipo = 0;
        MbdRetiros instance = new MbdRetiros();
        int expResult = 0;
        int result = instance.getNumSolicitudesGrupo(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getNumSolicitudesGrupoEstatus method, of class MbdRetiros.
     */
    public void testGetNumSolicitudesGrupoEstatus() throws Exception {
        System.out.println("getNumSolicitudesGrupoEstatus");
        int idGrupo = 0;
        int estatus = 0;
        MbdRetiros instance = new MbdRetiros();
        int expResult = 0;
        int result = instance.getNumSolicitudesGrupoEstatus(idGrupo, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaSolicitud method, of class MbdRetiros.
     */
    public void testInsertaSolicitud() throws Exception {
        System.out.println("insertaSolicitud");
        int idCuenta = 0;
        int estatus = 0;
        int tipo = 0;
        double monto = 0.0;
        MbdRetiros instance = new MbdRetiros();
        boolean expResult = false;
        boolean result = instance.insertaSolicitud(idCuenta, estatus, tipo, monto);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificaSolicitud method, of class MbdRetiros.
     */
    public void testModificaSolicitud() throws Exception {
        System.out.println("modificaSolicitud");
        int id = 0;
        int estatus = 0;
        long fecha_aplicacion = 0L;
        MbdRetiros instance = new MbdRetiros();
        boolean expResult = false;
        boolean result = instance.modificaSolicitud(id, estatus, fecha_aplicacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerIdRetiroPorGrupo method, of class MbdRetiros.
     */
    public void testObtenerIdRetiroPorGrupo() throws Exception {
        System.out.println("obtenerIdRetiroPorGrupo");
        int idGrupo = 0;
        MbdRetiros instance = new MbdRetiros();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerIdRetiroPorGrupo(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
