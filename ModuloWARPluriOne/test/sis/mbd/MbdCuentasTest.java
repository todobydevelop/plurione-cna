/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjCuenta;

/**
 *
 * @author LENOVO
 */
public class MbdCuentasTest extends TestCase {
    
    public MbdCuentasTest(String testName) {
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
     * Test of obtieneIdCuenta method, of class MbdCuentas.
     */
    public void testObtieneIdCuenta_int_String() throws Exception {
        System.out.println("obtieneIdCuenta");
        int idParticipante = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        int expResult = 0;
        int result = instance.obtieneIdCuenta(idParticipante, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneIdCuenta method, of class MbdCuentas.
     */
    public void testObtieneIdCuenta_3args() throws Exception {
        System.out.println("obtieneIdCuenta");
        String claveParticipante = "";
        String plan = "";
        int idGrupo = 0;
        MbdCuentas instance = new MbdCuentas();
        int expResult = 0;
        int result = instance.obtieneIdCuenta(claveParticipante, plan, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusDeCuenta method, of class MbdCuentas.
     */
    public void testCambiarEstatusDeCuenta() throws Exception {
        System.out.println("cambiarEstatusDeCuenta");
        int idCuenta = 0;
        int estatus = 0;
        MbdCuentas instance = new MbdCuentas();
        instance.cambiarEstatusDeCuenta(idCuenta, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerDatosDeCuentas method, of class MbdCuentas.
     */
    public void testTraerDatosDeCuentas() throws Exception {
        System.out.println("traerDatosDeCuentas");
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.traerDatosDeCuentas(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerIdCuentasActivas method, of class MbdCuentas.
     */
    public void testTraerIdCuentasActivas() throws Exception {
        System.out.println("traerIdCuentasActivas");
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.traerIdCuentasActivas(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerDatosDeCuenta method, of class MbdCuentas.
     */
    public void testTraerDatosDeCuenta_int_String() throws Exception {
        System.out.println("traerDatosDeCuenta");
        int idParticipante = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        ObjCuenta expResult = null;
        ObjCuenta result = instance.traerDatosDeCuenta(idParticipante, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerDatosDeCuenta method, of class MbdCuentas.
     */
    public void testTraerDatosDeCuenta_3args() throws Exception {
        System.out.println("traerDatosDeCuenta");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        ObjCuenta expResult = null;
        ObjCuenta result = instance.traerDatosDeCuenta(claveParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtieneIdentificadoresCuentaValidos method, of class MbdCuentas.
     */
    public void testObtieneIdentificadoresCuentaValidos() throws Exception {
        System.out.println("obtieneIdentificadoresCuentaValidos");
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        Vector expResult = null;
        Vector result = instance.obtieneIdentificadoresCuentaValidos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdCuentaPorClave method, of class MbdCuentas.
     */
    public void testBuscaIdCuentaPorClave() throws Exception {
        System.out.println("buscaIdCuentaPorClave");
        String claveParticipante = "";
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        int expResult = 0;
        int result = instance.buscaIdCuentaPorClave(claveParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaIdCuentaPorId method, of class MbdCuentas.
     */
    public void testBuscaIdCuentaPorId() throws Exception {
        System.out.println("buscaIdCuentaPorId");
        int idParticipante = 0;
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        int expResult = 0;
        int result = instance.buscaIdCuentaPorId(idParticipante, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerPlanesDeParticipante method, of class MbdCuentas.
     */
    public void testTraerPlanesDeParticipante_int() throws Exception {
        System.out.println("traerPlanesDeParticipante");
        int idParticipante = 0;
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.traerPlanesDeParticipante(idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerPlanesDeParticipante method, of class MbdCuentas.
     */
    public void testTraerPlanesDeParticipante_3args() throws Exception {
        System.out.println("traerPlanesDeParticipante");
        String rfc = "";
        int idGrupo = 0;
        String nombre = "";
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.traerPlanesDeParticipante(rfc, idGrupo, nombre);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenIdCuentas method, of class MbdCuentas.
     */
    public void testObtenIdCuentas() throws Exception {
        System.out.println("obtenIdCuentas");
        Vector participantes = null;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        Vector expResult = null;
        Vector result = instance.obtenIdCuentas(participantes, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenFechasIdCuentasLiquidadas method, of class MbdCuentas.
     */
    public void testObtenFechasIdCuentasLiquidadas() throws Exception {
        System.out.println("obtenFechasIdCuentasLiquidadas");
        int idGrupo = 0;
        int estatus = 0;
        int tipo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        Vector expResult = null;
        Vector result = instance.obtenFechasIdCuentasLiquidadas(idGrupo, estatus, tipo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenCuentasParticipantesActivos method, of class MbdCuentas.
     */
    public void testObtenCuentasParticipantesActivos() throws Exception {
        System.out.println("obtenCuentasParticipantesActivos");
        int idGrupo = 0;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        int[] expResult = null;
        int[] result = instance.obtenCuentasParticipantesActivos(idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenIdCuentasEstado method, of class MbdCuentas.
     */
    public void testObtenIdCuentasEstado() throws Exception {
        System.out.println("obtenIdCuentasEstado");
        Vector participantes = null;
        String plan = "";
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.obtenIdCuentasEstado(participantes, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenIdCuentasEstadoJubilado method, of class MbdCuentas.
     */
    public void testObtenIdCuentasEstadoJubilado() throws Exception {
        System.out.println("obtenIdCuentasEstadoJubilado");
        int estatus = 0;
        int idGrupo = 0;
        int plan = 0;
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.obtenIdCuentasEstadoJubilado(estatus, idGrupo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of consultarCuentaEmpresa method, of class MbdCuentas.
     */
    public void testConsultarCuentaEmpresa() throws Exception {
        System.out.println("consultarCuentaEmpresa");
        int idGrupo = 0;
        int tipo = 0;
        MbdCuentas instance = new MbdCuentas();
        double expResult = 0.0;
        double result = instance.consultarCuentaEmpresa(idGrupo, tipo);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarMovimientoCuentaEmpresa method, of class MbdCuentas.
     */
    public void testInsertarMovimientoCuentaEmpresa_4args() throws Exception {
        System.out.println("insertarMovimientoCuentaEmpresa");
        int idGrupo = 0;
        int tipo = 0;
        double monto = 0.0;
        String descripcion = "";
        MbdCuentas instance = new MbdCuentas();
        boolean expResult = false;
        boolean result = instance.insertarMovimientoCuentaEmpresa(idGrupo, tipo, monto, descripcion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertarMovimientoCuentaEmpresa method, of class MbdCuentas.
     */
    public void testInsertarMovimientoCuentaEmpresa_5args() throws Exception {
        System.out.println("insertarMovimientoCuentaEmpresa");
        int idGrupo = 0;
        int tipo = 0;
        double monto = 0.0;
        String descripcion = "";
        long fecha = 0L;
        MbdCuentas instance = new MbdCuentas();
        boolean expResult = false;
        boolean result = instance.insertarMovimientoCuentaEmpresa(idGrupo, tipo, monto, descripcion, fecha);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaCuenta method, of class MbdCuentas.
     */
    public void testEliminaCuenta() throws Exception {
        System.out.println("eliminaCuenta");
        int idCuenta = 0;
        MbdCuentas instance = new MbdCuentas();
        instance.eliminaCuenta(idCuenta);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldosCuentasEmpresa method, of class MbdCuentas.
     */
    public void testObtenerSaldosCuentasEmpresa() throws Exception {
        System.out.println("obtenerSaldosCuentasEmpresa");
        int idGrupo = 0;
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerSaldosCuentasEmpresa(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerSaldosCuentasEmpresaPlan method, of class MbdCuentas.
     */
    public void testObtenerSaldosCuentasEmpresaPlan() throws Exception {
        System.out.println("obtenerSaldosCuentasEmpresaPlan");
        int tipo = 0;
        int plan = 0;
        MbdCuentas instance = new MbdCuentas();
        Hashtable expResult = null;
        Hashtable result = instance.obtenerSaldosCuentasEmpresaPlan(tipo, plan);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerMontoCuentaEmpresaPorPeriodo method, of class MbdCuentas.
     */
    public void testObtenerMontoCuentaEmpresaPorPeriodo() throws Exception {
        System.out.println("obtenerMontoCuentaEmpresaPorPeriodo");
        int idGrupo = 0;
        int tipoCuenta = 0;
        String tipoMovimiento = "";
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdCuentas instance = new MbdCuentas();
        double expResult = 0.0;
        double result = instance.obtenerMontoCuentaEmpresaPorPeriodo(idGrupo, tipoCuenta, tipoMovimiento, fechaInicio, fechaFin);
        assertEquals(expResult, result, 0.0);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of buscaCuentasParticipantesActivos method, of class MbdCuentas.
     */
    public void testBuscaCuentasParticipantesActivos() throws Exception {
        System.out.println("buscaCuentasParticipantesActivos");
        int idParticipante = 0;
        int idGrupo = 0;
        MbdCuentas instance = new MbdCuentas();
        int[] expResult = null;
        int[] result = instance.buscaCuentasParticipantesActivos(idParticipante, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of getMovsCuentaEmpresa method, of class MbdCuentas.
     */
    public void testGetMovsCuentaEmpresa() throws Exception {
        System.out.println("getMovsCuentaEmpresa");
        int idGrupo = 0;
        int tipo = 0;
        MbdCuentas instance = new MbdCuentas();
        Vector expResult = null;
        Vector result = instance.getMovsCuentaEmpresa(idGrupo, tipo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
