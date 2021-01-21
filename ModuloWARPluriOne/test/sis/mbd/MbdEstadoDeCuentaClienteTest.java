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
public class MbdEstadoDeCuentaClienteTest extends TestCase {
    
    public MbdEstadoDeCuentaClienteTest(String testName) {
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
     * Test of obtenTotalesPorFechasEnPeriodoEspecifico method, of class MbdEstadoDeCuentaCliente.
     */
    public void testObtenTotalesPorFechasEnPeriodoEspecifico() throws Exception {
        System.out.println("obtenTotalesPorFechasEnPeriodoEspecifico");
        long fechaInicio = 0L;
        long fechaSeleccionada = 0L;
        int idGrupo = 0;
        String plan = "";
        MbdEstadoDeCuentaCliente instance = new MbdEstadoDeCuentaCliente();
        Vector expResult = null;
        Vector result = instance.obtenTotalesPorFechasEnPeriodoEspecifico(fechaInicio, fechaSeleccionada, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMontosPorPeriodoEspecificoPP method, of class MbdEstadoDeCuentaCliente.
     */
    public void testObtenMontosPorPeriodoEspecificoPP() throws Exception {
        System.out.println("obtenMontosPorPeriodoEspecificoPP");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Vector idCuentas = null;
        MbdEstadoDeCuentaCliente instance = new MbdEstadoDeCuentaCliente();
        Vector expResult = null;
        Vector result = instance.obtenMontosPorPeriodoEspecificoPP(fechaInicio, fechaFin, idCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMontosPP method, of class MbdEstadoDeCuentaCliente.
     */
    public void testObtenMontosPP() throws Exception {
        System.out.println("obtenMontosPP");
        long fechaFin = 0L;
        Vector idCuentas = null;
        MbdEstadoDeCuentaCliente instance = new MbdEstadoDeCuentaCliente();
        Vector expResult = null;
        Vector result = instance.obtenMontosPP(fechaFin, idCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesDeMovimientosDetallePensiones method, of class MbdEstadoDeCuentaCliente.
     */
    public void testObtenTotalesDeMovimientosDetallePensiones() throws Exception {
        System.out.println("obtenTotalesDeMovimientosDetallePensiones");
        Vector idCuentas = null;
        MbdEstadoDeCuentaCliente instance = new MbdEstadoDeCuentaCliente();
        Hashtable expResult = null;
        Hashtable result = instance.obtenTotalesDeMovimientosDetallePensiones(idCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
