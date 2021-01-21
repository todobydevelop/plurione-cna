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

/**
 *
 * @author LENOVO
 */
public class MbdPrepagosTest extends TestCase {
    
    public MbdPrepagosTest(String testName) {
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
     * Test of verificaPrestamosParticipante method, of class MbdPrepagos.
     */
    public void testVerificaPrestamosParticipante() throws Exception {
        System.out.println("verificaPrestamosParticipante");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        Hashtable parametros = null;
        int idReferencia = 0;
        int validarReferencia = 0;
        MbdPrepagos instance = new MbdPrepagos();
        double expResult = 0.0;
        double result = instance.verificaPrestamosParticipante(claveParticipante, idGrupo, plan, parametros, idReferencia, validarReferencia);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaPrestamosParticipanteLista method, of class MbdPrepagos.
     */
    public void testVerificaPrestamosParticipanteLista() throws Exception {
        System.out.println("verificaPrestamosParticipanteLista");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        int idReferencia = 0;
        int validarReferencia = 0;
        MbdPrepagos instance = new MbdPrepagos();
        double expResult = 0.0;
        double result = instance.verificaPrestamosParticipanteLista(claveParticipante, idGrupo, plan, idReferencia, validarReferencia);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosSinPrestamo method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosSinPrestamo() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosSinPrestamo");
        Vector prepagos = null;
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosSinPrestamo(prepagos, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosSinPrestamoArrayList method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosSinPrestamoArrayList() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosSinPrestamoArrayList");
        ArrayList prepagos = null;
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosSinPrestamoArrayList(prepagos, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosNormales method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosNormales() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosNormales");
        Vector prepagos = null;
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosNormales(prepagos, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosNormalesDefiniendoId method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosNormalesDefiniendoId() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosNormalesDefiniendoId");
        Vector prepagos = null;
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosNormalesDefiniendoId(prepagos, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of ajustarPagosDeInteresesDePrestamo method, of class MbdPrepagos.
     */
    public void testAjustarPagosDeInteresesDePrestamo() throws Exception {
        System.out.println("ajustarPagosDeInteresesDePrestamo");
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.ajustarPagosDeInteresesDePrestamo(idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosExcedido method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosExcedido() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosExcedido");
        Vector prepagos = null;
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosExcedido(prepagos, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosExcedidoArrayList method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosExcedidoArrayList() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosExcedidoArrayList");
        ArrayList prepagos = null;
        int idGrupo = 0;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosExcedidoArrayList(prepagos, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of fechasDePrepagos method, of class MbdPrepagos.
     */
    public void testFechasDePrepagos() throws Exception {
        System.out.println("fechasDePrepagos");
        int idCuenta = 0;
        int idReferencia = 0;
        long fecha = 0L;
        long fechaInicio = 0L;
        MbdPrepagos instance = new MbdPrepagos();
        Vector expResult = null;
        Vector result = instance.fechasDePrepagos(idCuenta, idReferencia, fecha, fechaInicio);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of PagoExcedidoPorCSV method, of class MbdPrepagos.
     */
    public void testPagoExcedidoPorCSV() throws Exception {
        System.out.println("PagoExcedidoPorCSV");
        int idGrupo = 0;
        Vector elementoPagoExc = null;
        long fecha = 0L;
        String plan = "";
        MbdPrepagos instance = new MbdPrepagos();
        instance.PagoExcedidoPorCSV(idGrupo, elementoPagoExc, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaMovimientoPE method, of class MbdPrepagos.
     */
    public void testInsertaMovimientoPE() throws Exception {
        System.out.println("insertaMovimientoPE");
        PreparedStatement ps = null;
        long fecha = 0L;
        String idCuenta = "";
        int idTipoMovimiento = 0;
        double monto = 0.0;
        double saldo = 0.0;
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertaMovimientoPE(ps, fecha, idCuenta, idTipoMovimiento, monto, saldo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerElementosDeSolicitudPago method, of class MbdPrepagos.
     */
    public void testTraerElementosDeSolicitudPago() throws Exception {
        System.out.println("traerElementosDeSolicitudPago");
        int idArchivo = 0;
        int idGrupo = 0;
        int estatus = 0;
        MbdPrepagos instance = new MbdPrepagos();
        ArrayList expResult = null;
        ArrayList result = instance.traerElementosDeSolicitudPago(idArchivo, idGrupo, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosSinPrestamoBatch method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosSinPrestamoBatch() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosSinPrestamoBatch");
        ArrayList prepagos = null;
        int idGrupo = 0;
        String plan = "";
        int idArchivo = 0;
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosSinPrestamoBatch(prepagos, idGrupo, plan, idArchivo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarPrepagosEnMovimientosExcedidoBatch method, of class MbdPrepagos.
     */
    public void testInsertarPrepagosEnMovimientosExcedidoBatch() throws Exception {
        System.out.println("insertarPrepagosEnMovimientosExcedidoBatch");
        ArrayList prepagos = null;
        int idGrupo = 0;
        String plan = "";
        int idArchivo = 0;
        MbdPrepagos instance = new MbdPrepagos();
        instance.insertarPrepagosEnMovimientosExcedidoBatch(prepagos, idGrupo, plan, idArchivo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
