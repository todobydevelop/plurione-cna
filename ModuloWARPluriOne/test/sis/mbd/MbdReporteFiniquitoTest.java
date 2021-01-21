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
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjSaldosMovimientosPP;

/**
 *
 * @author LENOVO
 */
public class MbdReporteFiniquitoTest extends TestCase {
    
    public MbdReporteFiniquitoTest(String testName) {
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
     * Test of obtenSaldosParticipanteAFecha method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipanteAFecha() throws Exception {
        System.out.println("obtenSaldosParticipanteAFecha");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        int tipoUsuario = 0;
        Hashtable parametros = null;
        String cadFechaInicio = "";
        String cadFechaFin = "";
        String segmentacion = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenSaldosParticipanteAFecha(fecha, idGrupo, plan, tipoUsuario, parametros, cadFechaInicio, cadFechaFin, segmentacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipanteInfo method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipanteInfo() throws Exception {
        System.out.println("obtenSaldosParticipanteInfo");
        long fecha = 0L;
        long fechaIni = 0L;
        int idGrupo = 0;
        String plan = "";
        int tipoUsuario = 0;
        Hashtable parametros = null;
        String cadFechaInicio = "";
        String cadFechaFin = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenSaldosParticipanteInfo(fecha, fechaIni, idGrupo, plan, tipoUsuario, parametros, cadFechaInicio, cadFechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerRendimientoParticipante method, of class MbdReporteFiniquito.
     */
    public void testObtenerRendimientoParticipante() throws Exception {
        System.out.println("obtenerRendimientoParticipante");
        int idGrupo = 0;
        int idCuenta = 0;
        String cadFechaInicio = "";
        String cadFechaFin = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        String expResult = "";
        String result = instance.obtenerRendimientoParticipante(idGrupo, idCuenta, cadFechaInicio, cadFechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipanteAFechaPP method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipanteAFechaPP() throws Exception {
        System.out.println("obtenSaldosParticipanteAFechaPP");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        int tipoUsuario = 0;
        Hashtable parametros = null;
        Vector tipoDeMovimientos = null;
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenSaldosParticipanteAFechaPP(fecha, idGrupo, plan, tipoUsuario, parametros, tipoDeMovimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesPorPeriodoPLSQL method, of class MbdReporteFiniquito.
     */
    public void testObtenTotalesPorPeriodoPLSQL() throws Exception {
        System.out.println("obtenTotalesPorPeriodoPLSQL");
        String cadFechaInicio = "";
        String cadFechaFin = "";
        String cadPeriodo = "";
        int idGrupo = 0;
        String plan = "";
        String patronClasificacion = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        String expResult = "";
        String result = instance.obtenTotalesPorPeriodoPLSQL(cadFechaInicio, cadFechaFin, cadPeriodo, idGrupo, plan, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesPorPeriodoPP_PLSQL method, of class MbdReporteFiniquito.
     */
    public void testObtenTotalesPorPeriodoPP_PLSQL() throws Exception {
        System.out.println("obtenTotalesPorPeriodoPP_PLSQL");
        String cadFechaInicio = "";
        String cadFechaFin = "";
        String cadPeriodo = "";
        int idGrupo = 0;
        String plan = "";
        Vector tipoDeMovimientos = null;
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        String expResult = "";
        String result = instance.obtenTotalesPorPeriodoPP_PLSQL(cadFechaInicio, cadFechaFin, cadPeriodo, idGrupo, plan, tipoDeMovimientos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipantesArchivoReporteFA method, of class MbdReporteFiniquito.
     */
    public void testObtenTotalesParticipantesArchivoReporteFA() {
        System.out.println("obtenTotalesParticipantesArchivoReporteFA");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesParticipantesArchivoReporteFA(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesParticipantesArchivoReportePP method, of class MbdReporteFiniquito.
     */
    public void testObtenTotalesParticipantesArchivoReportePP() {
        System.out.println("obtenTotalesParticipantesArchivoReportePP");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        ObjSaldosMovimientosPP expResult = null;
        ObjSaldosMovimientosPP result = instance.obtenTotalesParticipantesArchivoReportePP(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantesArchivoReporteFA method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipantesArchivoReporteFA() {
        System.out.println("obtenSaldosParticipantesArchivoReporteFA");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector expResult = null;
        Vector result = instance.obtenSaldosParticipantesArchivoReporteFA(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipantesArchivoReportePP method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipantesArchivoReportePP() {
        System.out.println("obtenSaldosParticipantesArchivoReportePP");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector expResult = null;
        Vector result = instance.obtenSaldosParticipantesArchivoReportePP(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenElementosArchivoReporteFA method, of class MbdReporteFiniquito.
     */
    public void testObtenElementosArchivoReporteFA_String() {
        System.out.println("obtenElementosArchivoReporteFA");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector expResult = null;
        Vector result = instance.obtenElementosArchivoReporteFA(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenElementosArchivoReporteFA method, of class MbdReporteFiniquito.
     */
    public void testObtenElementosArchivoReporteFA_String_Vector() {
        System.out.println("obtenElementosArchivoReporteFA");
        String nombre = "";
        Vector periodos = null;
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenElementosArchivoReporteFA(nombre, periodos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenElementosArchivoReportePP method, of class MbdReporteFiniquito.
     */
    public void testObtenElementosArchivoReportePP() {
        System.out.println("obtenElementosArchivoReportePP");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector expResult = null;
        Vector result = instance.obtenElementosArchivoReportePP(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesArchivoReporteFA method, of class MbdReporteFiniquito.
     */
    public void testObtenTotalesArchivoReporteFA() throws Exception {
        System.out.println("obtenTotalesArchivoReporteFA");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        ObjSaldosMovimientosFA expResult = null;
        ObjSaldosMovimientosFA result = instance.obtenTotalesArchivoReporteFA(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenTotalesArchivoReportePP method, of class MbdReporteFiniquito.
     */
    public void testObtenTotalesArchivoReportePP() throws Exception {
        System.out.println("obtenTotalesArchivoReportePP");
        String nombre = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        ObjSaldosMovimientosPP expResult = null;
        ObjSaldosMovimientosPP result = instance.obtenTotalesArchivoReportePP(nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro method, of class MbdReporteFiniquito.
     */
    public void testTraerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro() throws Exception {
        System.out.println("traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro");
        int idGrupo = 0;
        String plan = "";
        ArrayList arrayIds = null;
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro(idGrupo, plan, arrayIds);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion method, of class MbdReporteFiniquito.
     */
    public void testTraerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion() throws Exception {
        System.out.println("traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion");
        int idGrupo = 0;
        String plan = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden method, of class MbdReporteFiniquito.
     */
    public void testTraerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden() throws Exception {
        System.out.println("traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden");
        int idGrupo = 0;
        String plan = "";
        String orden = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden(idGrupo, plan, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYCuentasDeUnGrupo method, of class MbdReporteFiniquito.
     */
    public void testTraerSeccionParticipantesYCuentasDeUnGrupo() throws Exception {
        System.out.println("traerSeccionParticipantesYCuentasDeUnGrupo");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        String patronDeClasificacion = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYCuentasDeUnGrupo(idGrupo, plan, pagInicio, pagFinal, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYCuentasDeUnGrupo_Orden method, of class MbdReporteFiniquito.
     */
    public void testTraerSeccionParticipantesYCuentasDeUnGrupo_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYCuentasDeUnGrupo_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        String patronDeClasificacion = "";
        String orden = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYCuentasDeUnGrupo_Orden(idGrupo, plan, pagInicio, pagFinal, patronDeClasificacion, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYCuentasDeUnGrupoFiltro method, of class MbdReporteFiniquito.
     */
    public void testTraerSeccionParticipantesYCuentasDeUnGrupoFiltro() throws Exception {
        System.out.println("traerSeccionParticipantesYCuentasDeUnGrupoFiltro");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYCuentasDeUnGrupoFiltro(idGrupo, plan, pagInicio, pagFinal, arrayIds);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden method, of class MbdReporteFiniquito.
     */
    public void testTraerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        String orden = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden(idGrupo, plan, pagInicio, pagFinal, arrayIds, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYCuentasDeUnGrupoFiltroN method, of class MbdReporteFiniquito.
     */
    public void testTraerSeccionParticipantesYCuentasDeUnGrupoFiltroN() throws Exception {
        System.out.println("traerSeccionParticipantesYCuentasDeUnGrupoFiltroN");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        String consulta = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYCuentasDeUnGrupoFiltroN(idGrupo, plan, pagInicio, pagFinal, arrayIds, consulta);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden method, of class MbdReporteFiniquito.
     */
    public void testTraerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden() throws Exception {
        System.out.println("traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden");
        int idGrupo = 0;
        String plan = "";
        int pagInicio = 0;
        int pagFinal = 0;
        ArrayList arrayIds = null;
        String consulta = "";
        String orden = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Vector[] expResult = null;
        Vector[] result = instance.traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden(idGrupo, plan, pagInicio, pagFinal, arrayIds, consulta, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenDatosReporteAcumulados method, of class MbdReporteFiniquito.
     */
    public void testObtenDatosReporteAcumulados() throws Exception {
        System.out.println("obtenDatosReporteAcumulados");
        int idGrupo = 0;
        String patronDeClasificacion = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenDatosReporteAcumulados(idGrupo, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipanteActivosAFecha method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipanteActivosAFecha() throws Exception {
        System.out.println("obtenSaldosParticipanteActivosAFecha");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        int tipoUsuario = 0;
        Hashtable parametros = null;
        Vector tipoDeMovimientos = null;
        String filtroNombre = "";
        String filtroClabe = "";
        String orden = "";
        String idsParticipantes = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenSaldosParticipanteActivosAFecha(fecha, idGrupo, plan, tipoUsuario, parametros, tipoDeMovimientos, filtroNombre, filtroClabe, orden, idsParticipantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenSaldosParticipanteActivosDisp method, of class MbdReporteFiniquito.
     */
    public void testObtenSaldosParticipanteActivosDisp() throws Exception {
        System.out.println("obtenSaldosParticipanteActivosDisp");
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        int tipoUsuario = 0;
        Hashtable parametros = null;
        Vector tipoDeMovimientos = null;
        String filtroNombre = "";
        String filtroClabe = "";
        String orden = "";
        String idsParticipantes = "";
        MbdReporteFiniquito instance = new MbdReporteFiniquito();
        Hashtable expResult = null;
        Hashtable result = instance.obtenSaldosParticipanteActivosDisp(fecha, idGrupo, plan, tipoUsuario, parametros, tipoDeMovimientos, filtroNombre, filtroClabe, orden, idsParticipantes);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
