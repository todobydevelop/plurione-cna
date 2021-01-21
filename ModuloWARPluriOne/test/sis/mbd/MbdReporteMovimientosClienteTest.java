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
public class MbdReporteMovimientosClienteTest extends TestCase {
    
    public MbdReporteMovimientosClienteTest(String testName) {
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
     * Test of obtenTotalesPorFechasEnPeriodoEspecifico method, of class MbdReporteMovimientosCliente.
     */
    public void testObtenTotalesPorFechasEnPeriodoEspecifico() throws Exception {
        System.out.println("obtenTotalesPorFechasEnPeriodoEspecifico");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        Vector idCuentas = null;
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Hashtable expResult = null;
        Hashtable result = instance.obtenTotalesPorFechasEnPeriodoEspecifico(fechaInicio, fechaFin, idCuentas);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosParticipante method, of class MbdReporteMovimientosCliente.
     */
    public void testObtenMovimientosParticipante_Vector_long() throws Exception {
        System.out.println("obtenMovimientosParticipante");
        Vector idCuentas = null;
        long fecha = 0L;
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosParticipante(idCuentas, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosParticipante method, of class MbdReporteMovimientosCliente.
     */
    public void testObtenMovimientosParticipante_4args() throws Exception {
        System.out.println("obtenMovimientosParticipante");
        int idGrupo = 0;
        long fechaIncio = 0L;
        long fechaFin = 0L;
        String plan = "";
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosParticipante(idGrupo, fechaIncio, fechaFin, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosParticipanteSeg method, of class MbdReporteMovimientosCliente.
     */
    public void testObtenMovimientosParticipanteSeg() throws Exception {
        System.out.println("obtenMovimientosParticipanteSeg");
        int idGrupo = 0;
        long fechaIncio = 0L;
        long fechaFin = 0L;
        String plan = "";
        String patronClasificacion = "";
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosParticipanteSeg(idGrupo, fechaIncio, fechaFin, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosParticipante method, of class MbdReporteMovimientosCliente.
     */
    public void testObtenMovimientosParticipante_3args() throws Exception {
        System.out.println("obtenMovimientosParticipante");
        int idGrupo = 0;
        long fecha = 0L;
        String plan = "";
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosParticipante(idGrupo, fecha, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneMovimientosEstadisticos method, of class MbdReporteMovimientosCliente.
     */
    public void testObtieneMovimientosEstadisticos() throws Exception {
        System.out.println("obtieneMovimientosEstadisticos");
        int anioVigencia = 0;
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Vector expResult = null;
        Vector result = instance.obtieneMovimientosEstadisticos(anioVigencia);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneMovimientosEstadisticos2 method, of class MbdReporteMovimientosCliente.
     */
    public void testObtieneMovimientosEstadisticos2() throws Exception {
        System.out.println("obtieneMovimientosEstadisticos2");
        int anioVigencia = 0;
        String plan = "";
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        Vector expResult = null;
        Vector result = instance.obtieneMovimientosEstadisticos2(anioVigencia, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getMovs method, of class MbdReporteMovimientosCliente.
     */
    public void testGetMovs() throws Exception {
        System.out.println("getMovs");
        String plan = "";
        String movimientos = "";
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        double expResult = 0.0;
        double result = instance.getMovs(plan, movimientos, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getMovsR method, of class MbdReporteMovimientosCliente.
     */
    public void testGetMovsR() throws Exception {
        System.out.println("getMovsR");
        String plan = "";
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdReporteMovimientosCliente instance = new MbdReporteMovimientosCliente();
        double expResult = 0.0;
        double result = instance.getMovsR(plan, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
