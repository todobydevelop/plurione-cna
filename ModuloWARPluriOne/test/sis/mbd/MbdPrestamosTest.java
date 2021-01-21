/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjAutorizacionPrestamos;
import sis.obj.ObjInformacionPrestamo;
import sis.obj.ObjParticipante;
import sis.obj.ObjPrestamo;
import sis.obj.ObjPrestamoComplemento;

/**
 *
 * @author LENOVO
 */
public class MbdPrestamosTest extends TestCase {
    
    public MbdPrestamosTest(String testName) {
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
     * Test of insertarPrestamos method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos_ObjPrestamo() throws Exception {
        System.out.println("insertarPrestamos");
        ObjPrestamo objPrestamo = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertarPrestamos(objPrestamo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarSolicitudPrestamos method, of class MbdPrestamos.
     */
    public void testInsertarSolicitudPrestamos() throws Exception {
        System.out.println("insertarSolicitudPrestamos");
        ObjPrestamo objPrestamo = null;
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.insertarSolicitudPrestamos(objPrestamo, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarSolicitudPrestamosComplemento method, of class MbdPrestamos.
     */
    public void testInsertarSolicitudPrestamosComplemento() throws Exception {
        System.out.println("insertarSolicitudPrestamosComplemento");
        ObjPrestamoComplemento objPrestamoComplemento = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertarSolicitudPrestamosComplemento(objPrestamoComplemento);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerReporteDePrestamos method, of class MbdPrestamos.
     */
    public void testObtenerReporteDePrestamos_6args() throws Exception {
        System.out.println("obtenerReporteDePrestamos");
        int idGrupo = 0;
        long fechaInicial = 0L;
        long fechaFinal = 0L;
        int tipo = 0;
        String estatus = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerReporteDePrestamos(idGrupo, fechaInicial, fechaFinal, tipo, estatus, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerReporteDePrestamosDetalle method, of class MbdPrestamos.
     */
    public void testObtenerReporteDePrestamosDetalle() throws Exception {
        System.out.println("obtenerReporteDePrestamosDetalle");
        int idGrupo = 0;
        long fechaInicial = 0L;
        long fechaFinal = 0L;
        int tipo = 0;
        String estatus = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerReporteDePrestamosDetalle(idGrupo, fechaInicial, fechaFinal, tipo, estatus, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerReporteDePrestamos method, of class MbdPrestamos.
     */
    public void testObtenerReporteDePrestamos_7args() throws Exception {
        System.out.println("obtenerReporteDePrestamos");
        int idGrupo = 0;
        long fechaInicial = 0L;
        long fechaFinal = 0L;
        int tipo = 0;
        String estatus = "";
        ArrayList idparticipantes = null;
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerReporteDePrestamos(idGrupo, fechaInicial, fechaFinal, tipo, estatus, idparticipantes, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerReporteDePrestamos2 method, of class MbdPrestamos.
     */
    public void testObtenerReporteDePrestamos2() throws Exception {
        System.out.println("obtenerReporteDePrestamos2");
        int idGrupo = 0;
        long fechaInicial = 0L;
        long fechaFinal = 0L;
        String plan = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerReporteDePrestamos2(idGrupo, fechaInicial, fechaFinal, plan, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamos method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos_Vector() throws Exception {
        System.out.println("insertarPrestamos");
        Vector prestamos = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertarPrestamos(prestamos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of convierteTasa method, of class MbdPrestamos.
     */
    public void testConvierteTasa() {
        System.out.println("convierteTasa");
        double valor = 0.0;
        String tipo = "";
        MbdPrestamos instance = new MbdPrestamos();
        double expResult = 0.0;
        double result = instance.convierteTasa(valor, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaPrestamosParticipante method, of class MbdPrestamos.
     */
    public void testVerificaPrestamosParticipante() throws Exception {
        System.out.println("verificaPrestamosParticipante");
        int idParticipante = 0;
        long fecha = 0L;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.verificaPrestamosParticipante(idParticipante, fecha, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNumeroPrestamosTipo method, of class MbdPrestamos.
     */
    public void testObtieneNumeroPrestamosTipo() throws Exception {
        System.out.println("obtieneNumeroPrestamosTipo");
        ObjParticipante objParticipante = null;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneNumeroPrestamosTipo(objParticipante, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNumeroPrestamosCondedidosOEnEspera method, of class MbdPrestamos.
     */
    public void testObtieneNumeroPrestamosCondedidosOEnEspera_ObjParticipante_String() throws Exception {
        System.out.println("obtieneNumeroPrestamosCondedidosOEnEspera");
        ObjParticipante objParticipante = null;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNumeroPrestamosCondedidosOEnEspera method, of class MbdPrestamos.
     */
    public void testObtieneNumeroPrestamosCondedidosOEnEspera_3args() throws Exception {
        System.out.println("obtieneNumeroPrestamosCondedidosOEnEspera");
        ObjParticipante objParticipante = null;
        String plan = "";
        int idDescripcion = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan, idDescripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos method, of class MbdPrestamos.
     */
    public void testObtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos_ObjParticipante_String() throws Exception {
        System.out.println("obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos");
        ObjParticipante objParticipante = null;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado method, of class MbdPrestamos.
     */
    public void testObtieneNumeroPrestamosCondedidosOEnEsperayLiquidado() throws Exception {
        System.out.println("obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado");
        ObjParticipante objParticipante = null;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado(objParticipante, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos method, of class MbdPrestamos.
     */
    public void testObtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos_3args() throws Exception {
        System.out.println("obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos");
        ObjParticipante objParticipante = null;
        String plan = "";
        int idDescripcion = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante, plan, idDescripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitados method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitados() throws Exception {
        System.out.println("listaPrestamosSolicitados");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitados(idGrupo, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitadosConRef method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitadosConRef() throws Exception {
        System.out.println("listaPrestamosSolicitadosConRef");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitadosConRef(idGrupo, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInformacionPrestamo method, of class MbdPrestamos.
     */
    public void testObtenerInformacionPrestamo() throws Exception {
        System.out.println("obtenerInformacionPrestamo");
        int idGrupo = 0;
        String plan = "";
        int folio = 0;
        int idCuenta = 0;
        double monto = 0.0;
        long fecha = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        ObjPrestamo expResult = null;
        ObjPrestamo result = instance.obtenerInformacionPrestamo(idGrupo, plan, folio, idCuenta, monto, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitadosParticipantes method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitadosParticipantes() throws Exception {
        System.out.println("listaPrestamosSolicitadosParticipantes");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitadosParticipantes(idGrupo, estatus, plan, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitadosParticipantesN1 method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitadosParticipantesN1() throws Exception {
        System.out.println("listaPrestamosSolicitadosParticipantesN1");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitadosParticipantesN1(idGrupo, estatus, plan, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitadosParticipantesN2 method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitadosParticipantesN2() throws Exception {
        System.out.println("listaPrestamosSolicitadosParticipantesN2");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitadosParticipantesN2(idGrupo, estatus, plan, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitadosParticipantesN3 method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitadosParticipantesN3() throws Exception {
        System.out.println("listaPrestamosSolicitadosParticipantesN3");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitadosParticipantesN3(idGrupo, estatus, plan, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaPrestamosSolicitadosParticipantesConInfo method, of class MbdPrestamos.
     */
    public void testListaPrestamosSolicitadosParticipantesConInfo() throws Exception {
        System.out.println("listaPrestamosSolicitadosParticipantesConInfo");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String patronDeClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaPrestamosSolicitadosParticipantesConInfo(idGrupo, estatus, plan, patronDeClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarPrestamo method, of class MbdPrestamos.
     */
    public void testActualizarPrestamo() throws Exception {
        System.out.println("actualizarPrestamo");
        ObjPrestamo objPrestamo = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.actualizarPrestamo(objPrestamo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of numeroPrestmosEnInternet method, of class MbdPrestamos.
     */
    public void testNumeroPrestmosEnInternet() throws Exception {
        System.out.println("numeroPrestmosEnInternet");
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.numeroPrestmosEnInternet(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of modificarPrestamos method, of class MbdPrestamos.
     */
    public void testModificarPrestamos() throws Exception {
        System.out.println("modificarPrestamos");
        int idCuenta = 0;
        double tasa = 0.0;
        long fecha = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        instance.modificarPrestamos(idCuenta, tasa, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarPrestamo method, of class MbdPrestamos.
     */
    public void testEliminarPrestamo() throws Exception {
        System.out.println("eliminarPrestamo");
        int idCuenta = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.eliminarPrestamo(idCuenta);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of listaObjPrestamosSolicitados method, of class MbdPrestamos.
     */
    public void testListaObjPrestamosSolicitados() throws Exception {
        System.out.println("listaObjPrestamosSolicitados");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.listaObjPrestamosSolicitados(idGrupo, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of enviarMail method, of class MbdPrestamos.
     */
    public void testEnviarMail_7args() throws Exception {
        System.out.println("enviarMail");
        String host = "";
        String from = "";
        String to = "";
        String cco = "";
        String subject = "";
        String message = "";
        String cc = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.enviarMail(host, from, to, cco, subject, message, cc);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of enviarMail method, of class MbdPrestamos.
     */
    public void testEnviarMail_9args() throws Exception {
        System.out.println("enviarMail");
        String host = "";
        String from = "";
        String to = "";
        String cco = "";
        String subject = "";
        String message = "";
        String cc = "";
        String nombreArchivoConRuta = "";
        String nombreArchivoVisualizacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.enviarMail(host, from, to, cco, subject, message, cc, nombreArchivoConRuta, nombreArchivoVisualizacion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of enviarMail method, of class MbdPrestamos.
     */
    public void testEnviarMail_11args() throws Exception {
        System.out.println("enviarMail");
        String host = "";
        String from = "";
        String to = "";
        String cco = "";
        String subject = "";
        String message = "";
        String cc = "";
        String nombreArchivoConRuta = "";
        String nombreArchivoVisualizacion = "";
        String nombreArchivoConRuta2 = "";
        String nombreArchivoVisualizacion2 = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.enviarMail(host, from, to, cco, subject, message, cc, nombreArchivoConRuta, nombreArchivoVisualizacion, nombreArchivoConRuta2, nombreArchivoVisualizacion2);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of enviarMailLocal method, of class MbdPrestamos.
     */
    public void testEnviarMailLocal_9args() throws Exception {
        System.out.println("enviarMailLocal");
        String host = "";
        String from = "";
        String to = "";
        String cco = "";
        String subject = "";
        String message = "";
        String cc = "";
        String nombreArchivoConRuta = "";
        String nombreArchivoVisualizacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.enviarMailLocal(host, from, to, cco, subject, message, cc, nombreArchivoConRuta, nombreArchivoVisualizacion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of enviarMailLocal method, of class MbdPrestamos.
     */
    public void testEnviarMailLocal_11args() throws Exception {
        System.out.println("enviarMailLocal");
        String host = "";
        String from = "";
        String to = "";
        String cco = "";
        String subject = "";
        String message = "";
        String cc = "";
        String nombreArchivoConRuta = "";
        String nombreArchivoVisualizacion = "";
        String nombreArchivoConRuta2 = "";
        String nombreArchivoVisualizacion2 = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.enviarMailLocal(host, from, to, cco, subject, message, cc, nombreArchivoConRuta, nombreArchivoVisualizacion, nombreArchivoConRuta2, nombreArchivoVisualizacion2);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamosEnMovimientos method, of class MbdPrestamos.
     */
    public void testInsertarPrestamosEnMovimientos() throws Exception {
        System.out.println("insertarPrestamosEnMovimientos");
        Vector prestamos = null;
        int idGrupo = 0;
        long fecha = 0L;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertarPrestamosEnMovimientos(prestamos, idGrupo, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of reparteInteresDePrestamosFA method, of class MbdPrestamos.
     */
    public void testReparteInteresDePrestamosFA() throws Exception {
        System.out.println("reparteInteresDePrestamosFA");
        double totalInteresesPrestamo = 0.0;
        long fecha = 0L;
        int idGrupo = 0;
        String plan = "";
        Hashtable saldosParticipantes = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.reparteInteresDePrestamosFA(totalInteresesPrestamo, fecha, idGrupo, plan, saldosParticipantes);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of maximoAPrestarPorCSV method, of class MbdPrestamos.
     */
    public void testMaximoAPrestarPorCSV() throws Exception {
        System.out.println("maximoAPrestarPorCSV");
        int idGrupo = 0;
        Vector elementos = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.maximoAPrestarPorCSV(idGrupo, elementos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaInformacionParticipante method, of class MbdPrestamos.
     */
    public void testInsertaInformacionParticipante() throws Exception {
        System.out.println("insertaInformacionParticipante");
        PreparedStatement ps = null;
        PreparedStatement ps2 = null;
        String idParticipante = "";
        int idTipoInformacion = 0;
        double maximoAPrestar = 0.0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertaInformacionParticipante(ps, ps2, idParticipante, idTipoInformacion, maximoAPrestar);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminarMontosMaximos method, of class MbdPrestamos.
     */
    public void testEliminarMontosMaximos() throws Exception {
        System.out.println("eliminarMontosMaximos");
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        String expResult = "";
        String result = instance.eliminarMontosMaximos(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of procesaSolicitudesDePrestamo method, of class MbdPrestamos.
     */
    public void testProcesaSolicitudesDePrestamo() throws Exception {
        System.out.println("procesaSolicitudesDePrestamo");
        Vector objPrestamos = null;
        int estatus = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.procesaSolicitudesDePrestamo(objPrestamos, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerMontoPrestamosXParticipante method, of class MbdPrestamos.
     */
    public void testObtenerMontoPrestamosXParticipante() throws Exception {
        System.out.println("obtenerMontoPrestamosXParticipante");
        Vector objPrestamos = null;
        int estatus = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.obtenerMontoPrestamosXParticipante(objPrestamos, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoParticipante method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoParticipante() throws Exception {
        System.out.println("obtenerInfPrestamoParticipante");
        int idGrupo = 0;
        int idParticipante = 0;
        int estatus = 0;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfPrestamoParticipante(idGrupo, idParticipante, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoPorNominaLiquidacion method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoPorNominaLiquidacion_3args() throws Exception {
        System.out.println("obtenerInfPrestamoPorNominaLiquidacion");
        int idGrupo = 0;
        int idParticipante = 0;
        int estatus = 0;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfPrestamoPorNominaLiquidacion(idGrupo, idParticipante, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoPorNominaLiquidacion method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoPorNominaLiquidacion_4args() throws Exception {
        System.out.println("obtenerInfPrestamoPorNominaLiquidacion");
        int idGrupo = 0;
        int idParticipante = 0;
        int estatus = 0;
        int id = 0;
        MbdPrestamos instance = new MbdPrestamos();
        ObjInformacionPrestamo expResult = null;
        ObjInformacionPrestamo result = instance.obtenerInfPrestamoPorNominaLiquidacion(idGrupo, idParticipante, estatus, id);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoParticipantePorId method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoParticipantePorId_4args() throws Exception {
        System.out.println("obtenerInfPrestamoParticipantePorId");
        int idGrupo = 0;
        int idParticipante = 0;
        int estatus = 0;
        int idPrestamo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        ObjInformacionPrestamo expResult = null;
        ObjInformacionPrestamo result = instance.obtenerInfPrestamoParticipantePorId(idGrupo, idParticipante, estatus, idPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoParticipantePorId method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoParticipantePorId_3args() throws Exception {
        System.out.println("obtenerInfPrestamoParticipantePorId");
        int idGrupo = 0;
        int idParticipante = 0;
        int idPrestamo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        ObjInformacionPrestamo expResult = null;
        ObjInformacionPrestamo result = instance.obtenerInfPrestamoParticipantePorId(idGrupo, idParticipante, idPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoParticipanteCuenta method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoParticipanteCuenta() throws Exception {
        System.out.println("obtenerInfPrestamoParticipanteCuenta");
        int idGrupo = 0;
        int idCuenta = 0;
        int estatus = 0;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfPrestamoParticipanteCuenta(idGrupo, idCuenta, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerPrestamosNivelAut method, of class MbdPrestamos.
     */
    public void testObtenerPrestamosNivelAut() throws Exception {
        System.out.println("obtenerPrestamosNivelAut");
        int idGrupo = 0;
        long fechaSelecc1 = 0L;
        long fechaSelecc2 = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerPrestamosNivelAut(idGrupo, fechaSelecc1, fechaSelecc2);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfGralPrestamos method, of class MbdPrestamos.
     */
    public void testObtenerInfGralPrestamos_6args_1() throws Exception {
        System.out.println("obtenerInfGralPrestamos");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String seleccionTipo = "";
        long fechaSeleccionada = 0L;
        long fechaSeleccionada2 = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfGralPrestamos(idGrupo, estatus, plan, seleccionTipo, fechaSeleccionada, fechaSeleccionada2);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfGralPrestamos method, of class MbdPrestamos.
     */
    public void testObtenerInfGralPrestamos_6args_2() throws Exception {
        System.out.println("obtenerInfGralPrestamos");
        int idGrupo = 0;
        int estatus = 0;
        int idParticipante = 0;
        String plan = "";
        String orden = "";
        String tipoPrestamo = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfGralPrestamos(idGrupo, estatus, idParticipante, plan, orden, tipoPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfGralPrestamosTodos method, of class MbdPrestamos.
     */
    public void testObtenerInfGralPrestamosTodos() throws Exception {
        System.out.println("obtenerInfGralPrestamosTodos");
        int idGrupo = 0;
        int estatus = 0;
        int idParticipante = 0;
        String plan = "";
        String orden = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfGralPrestamosTodos(idGrupo, estatus, idParticipante, plan, orden);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfGralPrestamosSeg method, of class MbdPrestamos.
     */
    public void testObtenerInfGralPrestamosSeg() throws Exception {
        System.out.println("obtenerInfGralPrestamosSeg");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        String seleccionTipo = "";
        long fechaSeleccionada = 0L;
        long fechaSeleccionada2 = 0L;
        String patronClasificacion = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfGralPrestamosSeg(idGrupo, estatus, plan, seleccionTipo, fechaSeleccionada, fechaSeleccionada2, patronClasificacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of asignarIdDePrestamos method, of class MbdPrestamos.
     */
    public void testAsignarIdDePrestamos() throws Exception {
        System.out.println("asignarIdDePrestamos");
        MbdPrestamos instance = new MbdPrestamos();
        instance.asignarIdDePrestamos();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of asignarIdDePrestamosAMovs method, of class MbdPrestamos.
     */
    public void testAsignarIdDePrestamosAMovs() throws Exception {
        System.out.println("asignarIdDePrestamosAMovs");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.asignarIdDePrestamosAMovs(idGrupo, estatus, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarInfoPrestamos method, of class MbdPrestamos.
     */
    public void testActualizarInfoPrestamos() throws Exception {
        System.out.println("actualizarInfoPrestamos");
        Vector prestamos = null;
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.actualizarInfoPrestamos(prestamos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenPrestamosPorParticipanteYTipo method, of class MbdPrestamos.
     */
    public void testObtenPrestamosPorParticipanteYTipo() throws Exception {
        System.out.println("obtenPrestamosPorParticipanteYTipo");
        long fechaInicio = 0L;
        long fechaFin = 0L;
        double montoMinimo = 0.0;
        double montoMaximo = 0.0;
        double saldoMinimo = 0.0;
        double saldoMaximo = 0.0;
        double tasaMinima = 0.0;
        double tasaMaxima = 0.0;
        int pagos = 0;
        String formaDeposito = "";
        String estatus = "";
        String tipoNomina = "";
        int idGrupo = 0;
        String plan = "";
        String claveParticipante = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenPrestamosPorParticipanteYTipo(fechaInicio, fechaFin, montoMinimo, montoMaximo, saldoMinimo, saldoMaximo, tasaMinima, tasaMaxima, pagos, formaDeposito, estatus, tipoNomina, idGrupo, plan, claveParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamos method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos_ObjPrestamo_int() throws Exception {
        System.out.println("insertarPrestamos");
        ObjPrestamo objPrestamo = null;
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.insertarPrestamos(objPrestamo, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamos method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos_Vector_int() throws Exception {
        System.out.println("insertarPrestamos");
        Vector prestamos = null;
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertarPrestamos(prestamos, idGrupo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamos2 method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos2_Vector_int() throws Exception {
        System.out.println("insertarPrestamos2");
        Vector prestamos = null;
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.insertarPrestamos2(prestamos, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamos3 method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos3() throws Exception {
        System.out.println("insertarPrestamos3");
        Vector prestamos = null;
        int idGrupo = 0;
        long fechaAplicacion = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.insertarPrestamos3(prestamos, idGrupo, fechaAplicacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrestamos2 method, of class MbdPrestamos.
     */
    public void testInsertarPrestamos2_ObjPrestamo_int() throws Exception {
        System.out.println("insertarPrestamos2");
        ObjPrestamo objPrestamo = null;
        int idGrupo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.insertarPrestamos2(objPrestamo, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionDescripciones method, of class MbdPrestamos.
     */
    public void testActualizaInformacionDescripciones() throws Exception {
        System.out.println("actualizaInformacionDescripciones");
        ArrayList prestamos = null;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.actualizaInformacionDescripciones(prestamos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionDescripcionesIDAnterior method, of class MbdPrestamos.
     */
    public void testActualizaInformacionDescripcionesIDAnterior() throws Exception {
        System.out.println("actualizaInformacionDescripcionesIDAnterior");
        ArrayList prestamos = null;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.actualizaInformacionDescripcionesIDAnterior(prestamos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionFecha method, of class MbdPrestamos.
     */
    public void testActualizaInformacionFecha() throws Exception {
        System.out.println("actualizaInformacionFecha");
        int id = 0;
        int numPagosNomina = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.actualizaInformacionFecha(id, numPagosNomina);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionNumPagosPrestamos method, of class MbdPrestamos.
     */
    public void testActualizaInformacionNumPagosPrestamos() throws Exception {
        System.out.println("actualizaInformacionNumPagosPrestamos");
        int id = 0;
        int numPagos = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.actualizaInformacionNumPagosPrestamos(id, numPagos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaInformacionNumPagosPrestamosSegmentados method, of class MbdPrestamos.
     */
    public void testActualizaInformacionNumPagosPrestamosSegmentados() throws Exception {
        System.out.println("actualizaInformacionNumPagosPrestamosSegmentados");
        int id = 0;
        int numPagos = 0;
        MbdPrestamos instance = new MbdPrestamos();
        instance.actualizaInformacionNumPagosPrestamosSegmentados(id, numPagos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerIdentificadoresDePrestamos method, of class MbdPrestamos.
     */
    public void testObtenerIdentificadoresDePrestamos() throws Exception {
        System.out.println("obtenerIdentificadoresDePrestamos");
        int idGrupo = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerIdentificadoresDePrestamos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerIdentificadoresDePrestamosTodos method, of class MbdPrestamos.
     */
    public void testObtenerIdentificadoresDePrestamosTodos() throws Exception {
        System.out.println("obtenerIdentificadoresDePrestamosTodos");
        int idGrupo = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerIdentificadoresDePrestamosTodos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obteneDatDescripcionDePrestamos method, of class MbdPrestamos.
     */
    public void testObteneDatDescripcionDePrestamos() throws Exception {
        System.out.println("obteneDatDescripcionDePrestamos");
        int idGrupo = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Hashtable expResult = null;
        Hashtable result = instance.obteneDatDescripcionDePrestamos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerIdsParticipantesConPrestamo method, of class MbdPrestamos.
     */
    public void testObtenerIdsParticipantesConPrestamo() throws Exception {
        System.out.println("obtenerIdsParticipantesConPrestamo");
        int idGrupo = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerIdsParticipantesConPrestamo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerIdParticipantesConPrestamo method, of class MbdPrestamos.
     */
    public void testObtenerIdParticipantesConPrestamo() throws Exception {
        System.out.println("obtenerIdParticipantesConPrestamo");
        int idGrupo = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerIdParticipantesConPrestamo(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerCronoPagoDePrestamos method, of class MbdPrestamos.
     */
    public void testObtenerCronoPagoDePrestamos() throws Exception {
        System.out.println("obtenerCronoPagoDePrestamos");
        int idParticipante = 0;
        int idGrupo = 0;
        Vector cronograma = null;
        MbdPrestamos instance = new MbdPrestamos();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerCronoPagoDePrestamos(idParticipante, idGrupo, cronograma);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfPrestamoUltimosRegistros method, of class MbdPrestamos.
     */
    public void testObtenerInfPrestamoUltimosRegistros() throws Exception {
        System.out.println("obtenerInfPrestamoUltimosRegistros");
        int idGrupo = 0;
        int idPlan = 0;
        int cantidad = 0;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfPrestamoUltimosRegistros(idGrupo, idPlan, cantidad);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getNumeroDePagos method, of class MbdPrestamos.
     */
    public void testGetNumeroDePagos() throws Exception {
        System.out.println("getNumeroDePagos");
        int idCuenta = 0;
        int idPrestamo = 0;
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.getNumeroDePagos(idCuenta, idPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cancelarSolicitudPrestamo method, of class MbdPrestamos.
     */
    public void testCancelarSolicitudPrestamo() throws Exception {
        System.out.println("cancelarSolicitudPrestamo");
        int idCuenta = 0;
        int folio = 0;
        int idPrestamo = 0;
        long fecha = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        instance.cancelarSolicitudPrestamo(idCuenta, folio, idPrestamo, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescuentosProximoPago method, of class MbdPrestamos.
     */
    public void testGetDescuentosProximoPago() throws Exception {
        System.out.println("getDescuentosProximoPago");
        int idGrupo = 0;
        long aFecha = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.getDescuentosProximoPago(idGrupo, aFecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getDescuentosProximoPagoTV method, of class MbdPrestamos.
     */
    public void testGetDescuentosProximoPagoTV() throws Exception {
        System.out.println("getDescuentosProximoPagoTV");
        int idGrupo = 0;
        long aFecha = 0L;
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.getDescuentosProximoPagoTV(idGrupo, aFecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarAutorizacionPrestamos method, of class MbdPrestamos.
     */
    public void testInsertarAutorizacionPrestamos() throws Exception {
        System.out.println("insertarAutorizacionPrestamos");
        ObjAutorizacionPrestamos objAutPrestamosAux = null;
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.insertarAutorizacionPrestamos(objAutPrestamosAux);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaAutorizacionPrestamosN2 method, of class MbdPrestamos.
     */
    public void testActualizaAutorizacionPrestamosN2() throws Exception {
        System.out.println("actualizaAutorizacionPrestamosN2");
        ObjAutorizacionPrestamos objAutPrestamosAux = null;
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.actualizaAutorizacionPrestamosN2(objAutPrestamosAux);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaAutorizacionPrestamosN3 method, of class MbdPrestamos.
     */
    public void testActualizaAutorizacionPrestamosN3() throws Exception {
        System.out.println("actualizaAutorizacionPrestamosN3");
        ObjAutorizacionPrestamos objAutPrestamosAux = null;
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.actualizaAutorizacionPrestamosN3(objAutPrestamosAux);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneEstatusPretamos method, of class MbdPrestamos.
     */
    public void testObtieneEstatusPretamos() throws Exception {
        System.out.println("obtieneEstatusPretamos");
        int idPrestamo = 0;
        String estatusPrestamo = "";
        MbdPrestamos instance = new MbdPrestamos();
        int expResult = 0;
        int result = instance.obtieneEstatusPretamos(idPrestamo, estatusPrestamo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarSobretasaPrestamo method, of class MbdPrestamos.
     */
    public void testActualizarSobretasaPrestamo() throws Exception {
        System.out.println("actualizarSobretasaPrestamo");
        Vector datArchivoSobretasa = null;
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.actualizarSobretasaPrestamo(datArchivoSobretasa);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarPagosPrestamo method, of class MbdPrestamos.
     */
    public void testActualizarPagosPrestamo() throws Exception {
        System.out.println("actualizarPagosPrestamo");
        Vector datArchivoPagos = null;
        MbdPrestamos instance = new MbdPrestamos();
        boolean expResult = false;
        boolean result = instance.actualizarPagosPrestamo(datArchivoPagos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of marcarPrestamosComoPagadosEnPrepago method, of class MbdPrestamos.
     */
    public void testMarcarPrestamosComoPagadosEnPrepago() throws Exception {
        System.out.println("marcarPrestamosComoPagadosEnPrepago");
        Vector datArchivoPagos = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.marcarPrestamosComoPagadosEnPrepago(datArchivoPagos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of marcarPrestamosComoPagados method, of class MbdPrestamos.
     */
    public void testMarcarPrestamosComoPagados() throws Exception {
        System.out.println("marcarPrestamosComoPagados");
        Vector prestamosPagados = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.marcarPrestamosComoPagados(prestamosPagados);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfGralPrestamos method, of class MbdPrestamos.
     */
    public void testObtenerInfGralPrestamos_3args() throws Exception {
        System.out.println("obtenerInfGralPrestamos");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfGralPrestamos(idGrupo, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of marcarPrestamosComoPagadosEnPrepagoBatch method, of class MbdPrestamos.
     */
    public void testMarcarPrestamosComoPagadosEnPrepagoBatch() throws Exception {
        System.out.println("marcarPrestamosComoPagadosEnPrepagoBatch");
        ArrayList prepagos = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.marcarPrestamosComoPagadosEnPrepagoBatch(prepagos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of marcarPrestamosNoIdentificadosComoPagadosEnPrepago method, of class MbdPrestamos.
     */
    public void testMarcarPrestamosNoIdentificadosComoPagadosEnPrepago() throws Exception {
        System.out.println("marcarPrestamosNoIdentificadosComoPagadosEnPrepago");
        Vector prepagos = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.marcarPrestamosNoIdentificadosComoPagadosEnPrepago(prepagos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaOActualizaInformacionParticipante method, of class MbdPrestamos.
     */
    public void testInsertaOActualizaInformacionParticipante() throws Exception {
        System.out.println("insertaOActualizaInformacionParticipante");
        String consultaSelect = "";
        String consultaInsert = "";
        String consultaUpdate = "";
        PreparedStatement ps = null;
        String idParticipante = "";
        int idTipoInformacion = 0;
        String maximoAPrestar = "";
        MbdPrestamos instance = new MbdPrestamos();
        instance.insertaOActualizaInformacionParticipante(consultaSelect, consultaInsert, consultaUpdate, ps, idParticipante, idTipoInformacion, maximoAPrestar);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerInfGralPrestamosNoIdentificados method, of class MbdPrestamos.
     */
    public void testObtenerInfGralPrestamosNoIdentificados() throws Exception {
        System.out.println("obtenerInfGralPrestamosNoIdentificados");
        int idGrupo = 0;
        int estatus = 0;
        String plan = "";
        MbdPrestamos instance = new MbdPrestamos();
        Vector expResult = null;
        Vector result = instance.obtenerInfGralPrestamosNoIdentificados(idGrupo, estatus, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of marcarPrestamosNoIdentificadosComoPagados method, of class MbdPrestamos.
     */
    public void testMarcarPrestamosNoIdentificadosComoPagados() throws Exception {
        System.out.println("marcarPrestamosNoIdentificadosComoPagados");
        Vector prestamosPagados = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.marcarPrestamosNoIdentificadosComoPagados(prestamosPagados);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarMaximoAPrestarPorCSV method, of class MbdPrestamos.
     */
    public void testActualizarMaximoAPrestarPorCSV() throws Exception {
        System.out.println("actualizarMaximoAPrestarPorCSV");
        int idGrupo = 0;
        Vector elementos = null;
        MbdPrestamos instance = new MbdPrestamos();
        instance.actualizarMaximoAPrestarPorCSV(idGrupo, elementos);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
