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
public class MbdEstadoDeCuentaParticipanteTest extends TestCase {
    
    public MbdEstadoDeCuentaParticipanteTest(String testName) {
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
     * Test of obtenTotalesPorFechasEnPeriodoEspecifico method, of class MbdEstadoDeCuentaParticipante.
     */
    public void testObtenTotalesPorFechasEnPeriodoEspecifico() throws Exception {
        System.out.println("obtenTotalesPorFechasEnPeriodoEspecifico");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        int idParticipante = 0;
        int idGrupo = 0;
        String plan = "";
        MbdEstadoDeCuentaParticipante instance = new MbdEstadoDeCuentaParticipante();
        Vector expResult = null;
        Vector result = instance.obtenTotalesPorFechasEnPeriodoEspecifico(fechaInicio, fechaFin, idParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesPorFechasEnPeriodoEspecifico2 method, of class MbdEstadoDeCuentaParticipante.
     */
    public void testObtenTotalesPorFechasEnPeriodoEspecifico2() throws Exception {
        System.out.println("obtenTotalesPorFechasEnPeriodoEspecifico2");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        int idParticipante = 0;
        int idGrupo = 0;
        int tipoUsuario = 0;
        String plan = "";
        MbdEstadoDeCuentaParticipante instance = new MbdEstadoDeCuentaParticipante();
        Vector expResult = null;
        Vector result = instance.obtenTotalesPorFechasEnPeriodoEspecifico2(fechaInicio, fechaFin, idParticipante, idGrupo, tipoUsuario, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
