/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;

/**
 *
 * @author LENOVO
 */
public class MbdReporteMovimientosParticipanteTest extends TestCase {
    
    public MbdReporteMovimientosParticipanteTest(String testName) {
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
     * Test of obtenMovimientosParticipante method, of class MbdReporteMovimientosParticipante.
     */
    public void testObtenMovimientosParticipante_3args() throws Exception {
        System.out.println("obtenMovimientosParticipante");
        int idParticipante = 0;
        long fecha = 0L;
        String plan = "";
        MbdReporteMovimientosParticipante instance = new MbdReporteMovimientosParticipante();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosParticipante(idParticipante, fecha, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenMovimientosParticipante method, of class MbdReporteMovimientosParticipante.
     */
    public void testObtenMovimientosParticipante_7args() throws Exception {
        System.out.println("obtenMovimientosParticipante");
        int idParticipante = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        String plan = "";
        String esParticipante = "";
        int estatus = 0;
        int idGrupo = 0;
        MbdReporteMovimientosParticipante instance = new MbdReporteMovimientosParticipante();
        Vector expResult = null;
        Vector result = instance.obtenMovimientosParticipante(idParticipante, fechaInicio, fechaFin, plan, esParticipante, estatus, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
