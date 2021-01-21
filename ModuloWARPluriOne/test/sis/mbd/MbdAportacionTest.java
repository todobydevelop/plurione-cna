/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.List;
import java.util.Vector;
import junit.framework.TestCase;
import sis.dat.DatAportacionInfonavit;
import sis.dat.DatClasificacionParticipante;
import sis.obj.ObjArchivo;
import sis.obj.ObjArchivoAportacion;
import sis.obj.ObjElementoCargaInicial;
import sis.obj.ObjGrupo;
import sis.obj.ObjInsertaAportacion;

/**
 *
 * @author LENOVO
 */
public class MbdAportacionTest extends TestCase {
    
    public MbdAportacionTest(String testName) {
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
     * Test of verificarParticipantesFaltantes method, of class MbdAportacion.
     */
    public void testVerificarParticipantesFaltantes() throws Exception {
        System.out.println("verificarParticipantesFaltantes");
        int idGrupo = 0;
        String plan = "";
        Vector elementoAportacion = null;
        MbdAportacion instance = new MbdAportacion();
        Vector expResult = null;
        Vector result = instance.verificarParticipantesFaltantes(idGrupo, plan, elementoAportacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificarParticipantesFaltantesArrayList method, of class MbdAportacion.
     */
    public void testVerificarParticipantesFaltantesArrayList() throws Exception {
        System.out.println("verificarParticipantesFaltantesArrayList");
        int idGrupo = 0;
        String plan = "";
        ArrayList elementoAportacion = null;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.verificarParticipantesFaltantesArrayList(idGrupo, plan, elementoAportacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaAportacionesExtraordinarias method, of class MbdAportacion.
     */
    public void testInsertaAportacionesExtraordinarias() throws Exception {
        System.out.println("insertaAportacionesExtraordinarias");
        Vector movimientos = null;
        Hashtable parametros = null;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaAportacionesExtraordinarias(movimientos, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificarReingresos method, of class MbdAportacion.
     */
    public void testVerificarReingresos() throws Exception {
        System.out.println("verificarReingresos");
        int idGrupo = 0;
        String plan = "";
        Vector elementosArchivo = null;
        MbdAportacion instance = new MbdAportacion();
        Hashtable expResult = null;
        Hashtable result = instance.verificarReingresos(idGrupo, plan, elementosArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificarReingresosArrayList method, of class MbdAportacion.
     */
    public void testVerificarReingresosArrayList() throws Exception {
        System.out.println("verificarReingresosArrayList");
        int idGrupo = 0;
        String plan = "";
        ArrayList elementosArchivo = null;
        MbdAportacion instance = new MbdAportacion();
        HashMap expResult = null;
        HashMap result = instance.verificarReingresosArrayList(idGrupo, plan, elementosArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarInfonavit method, of class MbdAportacion.
     */
    public void testAportarInfonavit() throws Exception {
        System.out.println("aportarInfonavit");
        int idGrupo = 0;
        Vector elementosArchivo = null;
        Date fecha = null;
        String plan = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarInfonavit(idGrupo, elementosArchivo, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarInfonavit method, of class MbdAportacion.
     */
    public void testActualizarInfonavit_3args() throws Exception {
        System.out.println("actualizarInfonavit");
        int idGrupo = 0;
        Vector elementosArchivo = null;
        Date fecha = null;
        MbdAportacion instance = new MbdAportacion();
        instance.actualizarInfonavit(idGrupo, elementosArchivo, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarInfonavit method, of class MbdAportacion.
     */
    public void testActualizarInfonavit_DatAportacionInfonavit_int() throws Exception {
        System.out.println("actualizarInfonavit");
        DatAportacionInfonavit datAportacionInfonavit = null;
        int idParticipante = 0;
        MbdAportacion instance = new MbdAportacion();
        String expResult = "";
        String result = instance.actualizarInfonavit(datAportacionInfonavit, idParticipante);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarNormal method, of class MbdAportacion.
     */
    public void testAportarNormal() throws Exception {
        System.out.println("aportarNormal");
        int idGrupo = 0;
        Vector normales = null;
        Vector reingresos = null;
        Vector nuevosTodo = null;
        Date fecha = null;
        String plan = "";
        String actualizarNombres = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarNormal(idGrupo, normales, reingresos, nuevosTodo, fecha, plan, actualizarNombres);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarNormalArrayList method, of class MbdAportacion.
     */
    public void testAportarNormalArrayList() throws Exception {
        System.out.println("aportarNormalArrayList");
        int idGrupo = 0;
        ArrayList normales = null;
        ArrayList reingresos = null;
        ArrayList nuevosTodo = null;
        Date fecha = null;
        String plan = "";
        String actualizarNombres = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarNormalArrayList(idGrupo, normales, reingresos, nuevosTodo, fecha, plan, actualizarNombres);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaClasificacion method, of class MbdAportacion.
     */
    public void testInsertaClasificacion() throws Exception {
        System.out.println("insertaClasificacion");
        PreparedStatement ps2Clasif = null;
        int idParticipante = 0;
        int idGrupo = 0;
        DatClasificacionParticipante datClasificacionParticipante = null;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaClasificacionSeg method, of class MbdAportacion.
     */
    public void testInsertaClasificacionSeg() throws Exception {
        System.out.println("insertaClasificacionSeg");
        PreparedStatement ps2Clasif = null;
        int idParticipante = 0;
        int idGrupo = 0;
        String claveParticipante = "";
        Hashtable parametros = null;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaClasificacionSeg(ps2Clasif, idParticipante, idGrupo, claveParticipante, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaClasificacionSeg method, of class MbdAportacion.
     */
    public void testActualizaClasificacionSeg() throws Exception {
        System.out.println("actualizaClasificacionSeg");
        PreparedStatement ps2Clasif = null;
        int idParticipante = 0;
        int idGrupo = 0;
        String claveParticipante = "";
        Hashtable parametros = null;
        MbdAportacion instance = new MbdAportacion();
        instance.actualizaClasificacionSeg(ps2Clasif, idParticipante, idGrupo, claveParticipante, parametros);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizaClasificacion method, of class MbdAportacion.
     */
    public void testActualizaClasificacion() throws Exception {
        System.out.println("actualizaClasificacion");
        PreparedStatement ps2Clasif = null;
        int idParticipante = 0;
        int idGrupo = 0;
        DatClasificacionParticipante datClasificacionParticipante = null;
        MbdAportacion instance = new MbdAportacion();
        instance.actualizaClasificacion(ps2Clasif, idParticipante, idGrupo, datClasificacionParticipante);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarConPrepago method, of class MbdAportacion.
     */
    public void testAportarConPrepago() throws Exception {
        System.out.println("aportarConPrepago");
        Hashtable prepagos = null;
        ObjGrupo objGrupo = null;
        Date fecha = null;
        String plan = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarConPrepago(prepagos, objGrupo, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarConPrepagoArrayList method, of class MbdAportacion.
     */
    public void testAportarConPrepagoArrayList() throws Exception {
        System.out.println("aportarConPrepagoArrayList");
        Hashtable prepagos = null;
        ObjGrupo objGrupo = null;
        Date fecha = null;
        String plan = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarConPrepagoArrayList(prepagos, objGrupo, fecha, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarParticipanteNoIdentificado method, of class MbdAportacion.
     */
    public void testAportarParticipanteNoIdentificado() throws Exception {
        System.out.println("aportarParticipanteNoIdentificado");
        Vector participantesNoIdentificados = null;
        int idGrupo = 0;
        String plan = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarParticipanteNoIdentificado(participantesNoIdentificados, idGrupo, plan);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificaParticipantesAportacionesPensionesPLSQL method, of class MbdAportacion.
     */
    public void testVerificaParticipantesAportacionesPensionesPLSQL() throws Exception {
        System.out.println("verificaParticipantesAportacionesPensionesPLSQL");
        int ID_GRUPO = 0;
        String plan = "";
        String NOMBRE_ARCHIVO = "";
        MbdAportacion instance = new MbdAportacion();
        String expResult = "";
        String result = instance.verificaParticipantesAportacionesPensionesPLSQL(ID_GRUPO, plan, NOMBRE_ARCHIVO);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportacionPensionesPLSQL method, of class MbdAportacion.
     */
    public void testAportacionPensionesPLSQL() throws Exception {
        System.out.println("aportacionPensionesPLSQL");
        int ID_GRUPO = 0;
        String plan = "";
        String NOMBRE_ARCHIVO = "";
        long fecha = 0L;
        MbdAportacion instance = new MbdAportacion();
        instance.aportacionPensionesPLSQL(ID_GRUPO, plan, NOMBRE_ARCHIVO, fecha);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaArchivoTemporal method, of class MbdAportacion.
     */
    public void testInsertaArchivoTemporal() throws Exception {
        System.out.println("insertaArchivoTemporal");
        ObjArchivo objArchivo = null;
        MbdAportacion instance = new MbdAportacion();
        boolean expResult = false;
        boolean result = instance.insertaArchivoTemporal(objArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of leerArchivo method, of class MbdAportacion.
     */
    public void testLeerArchivo() throws Exception {
        System.out.println("leerArchivo");
        String nombreArchivo = "";
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.leerArchivo(nombreArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSolicitudesAportacion method, of class MbdAportacion.
     */
    public void testTraerSolicitudesAportacion() throws Exception {
        System.out.println("traerSolicitudesAportacion");
        int idGrupo = 0;
        long fechaAplicacion = 0L;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.traerSolicitudesAportacion(idGrupo, fechaAplicacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerArchivosParaRevisionDeSolicitudCargaInicial method, of class MbdAportacion.
     */
    public void testTraerArchivosParaRevisionDeSolicitudCargaInicial() throws Exception {
        System.out.println("traerArchivosParaRevisionDeSolicitudCargaInicial");
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.traerArchivosParaRevisionDeSolicitudCargaInicial(estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSolicitudAportacionPorStatus method, of class MbdAportacion.
     */
    public void testTraerSolicitudAportacionPorStatus() throws Exception {
        System.out.println("traerSolicitudAportacionPorStatus");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        HashMap expResult = null;
        HashMap result = instance.traerSolicitudAportacionPorStatus(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSolicitudAportacionPorStatusCargaInicial method, of class MbdAportacion.
     */
    public void testTraerSolicitudAportacionPorStatusCargaInicial() throws Exception {
        System.out.println("traerSolicitudAportacionPorStatusCargaInicial");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        HashMap expResult = null;
        HashMap result = instance.traerSolicitudAportacionPorStatusCargaInicial(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSolicitudAportacion method, of class MbdAportacion.
     */
    public void testTraerSolicitudAportacion() throws Exception {
        System.out.println("traerSolicitudAportacion");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        ObjArchivoAportacion expResult = null;
        ObjArchivoAportacion result = instance.traerSolicitudAportacion(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSolicitudAportacionCargaInicial method, of class MbdAportacion.
     */
    public void testTraerSolicitudAportacionCargaInicial() throws Exception {
        System.out.println("traerSolicitudAportacionCargaInicial");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        ObjElementoCargaInicial expResult = null;
        ObjElementoCargaInicial result = instance.traerSolicitudAportacionCargaInicial(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of enviarSolicitudesAportacionAProcesamiento method, of class MbdAportacion.
     */
    public void testEnviarSolicitudesAportacionAProcesamiento() throws Exception {
        System.out.println("enviarSolicitudesAportacionAProcesamiento");
        int idGrupo = 0;
        int idArchivo = 0;
        long fechaAportacion = 0L;
        MbdAportacion instance = new MbdAportacion();
        instance.enviarSolicitudesAportacionAProcesamiento(idGrupo, idArchivo, fechaAportacion);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of rechazarSolicitudesAportacion method, of class MbdAportacion.
     */
    public void testRechazarSolicitudesAportacion() throws Exception {
        System.out.println("rechazarSolicitudesAportacion");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.rechazarSolicitudesAportacion(idGrupo, idArchivo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerArchivosParaRevisionDeSolicitudAportacion method, of class MbdAportacion.
     */
    public void testTraerArchivosParaRevisionDeSolicitudAportacion() throws Exception {
        System.out.println("traerArchivosParaRevisionDeSolicitudAportacion");
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.traerArchivosParaRevisionDeSolicitudAportacion(estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusElementosCargaInicial method, of class MbdAportacion.
     */
    public void testCambiarEstatusElementosCargaInicial() throws Exception {
        System.out.println("cambiarEstatusElementosCargaInicial");
        List elementosValidados = null;
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.cambiarEstatusElementosCargaInicial(elementosValidados, idArchivo, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusArchivoAportacion method, of class MbdAportacion.
     */
    public void testCambiarEstatusArchivoAportacion() throws Exception {
        System.out.println("cambiarEstatusArchivoAportacion");
        List elementosValidados = null;
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.cambiarEstatusArchivoAportacion(elementosValidados, idArchivo, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerElementosParaRevisionDeCargaInicial method, of class MbdAportacion.
     */
    public void testTraerElementosParaRevisionDeCargaInicial() throws Exception {
        System.out.println("traerElementosParaRevisionDeCargaInicial");
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.traerElementosParaRevisionDeCargaInicial(idArchivo, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerElementosParaRevisionDeSolicitudAportacion method, of class MbdAportacion.
     */
    public void testTraerElementosParaRevisionDeSolicitudAportacion() throws Exception {
        System.out.println("traerElementosParaRevisionDeSolicitudAportacion");
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.traerElementosParaRevisionDeSolicitudAportacion(idArchivo, estatus);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusElementosAportacion method, of class MbdAportacion.
     */
    public void testCambiarEstatusElementosAportacion() throws Exception {
        System.out.println("cambiarEstatusElementosAportacion");
        List elementosValidados = null;
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.cambiarEstatusElementosAportacion(elementosValidados, idArchivo, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusElementosPagos method, of class MbdAportacion.
     */
    public void testCambiarEstatusElementosPagos() throws Exception {
        System.out.println("cambiarEstatusElementosPagos");
        List elementosValidados = null;
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.cambiarEstatusElementosPagos(elementosValidados, idArchivo, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of actualizarSolicitudesAportacion method, of class MbdAportacion.
     */
    public void testActualizarSolicitudesAportacion() throws Exception {
        System.out.println("actualizarSolicitudesAportacion");
        int idGrupo = 0;
        int idArchivo = 0;
        int estatus = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.actualizarSolicitudesAportacion(idGrupo, idArchivo, estatus);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificarReingresosPorSolicitud method, of class MbdAportacion.
     */
    public void testVerificarReingresosPorSolicitud() throws Exception {
        System.out.println("verificarReingresosPorSolicitud");
        int idGrupo = 0;
        String plan = "";
        ArrayList elementosAportacion = null;
        MbdAportacion instance = new MbdAportacion();
        ObjInsertaAportacion expResult = null;
        ObjInsertaAportacion result = instance.verificarReingresosPorSolicitud(idGrupo, plan, elementosAportacion);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarNormalBatch method, of class MbdAportacion.
     */
    public void testAportarNormalBatch() throws Exception {
        System.out.println("aportarNormalBatch");
        int idGrupo = 0;
        ObjInsertaAportacion objInsertaAportacion = null;
        Date fecha = null;
        String plan = "";
        String actualizarNombres = "";
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.aportarNormalBatch(idGrupo, objInsertaAportacion, fecha, plan, actualizarNombres, idArchivo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of aportarNormalCargaInicial method, of class MbdAportacion.
     */
    public void testAportarNormalCargaInicial() throws Exception {
        System.out.println("aportarNormalCargaInicial");
        int idGrupo = 0;
        int idArchivo = 0;
        ArrayList arrElementoCargaInicial = null;
        Date fecha = null;
        String plan = "";
        String actualizarNombres = "";
        MbdAportacion instance = new MbdAportacion();
        instance.aportarNormalCargaInicial(idGrupo, idArchivo, arrElementoCargaInicial, fecha, plan, actualizarNombres);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of sumaTotalArchivoAportacion method, of class MbdAportacion.
     */
    public void testSumaTotalArchivoAportacion() throws Exception {
        System.out.println("sumaTotalArchivoAportacion");
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        ObjArchivoAportacion expResult = null;
        ObjArchivoAportacion result = instance.sumaTotalArchivoAportacion(idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaClasificacionCargaInicial method, of class MbdAportacion.
     */
    public void testInsertaClasificacionCargaInicial() throws Exception {
        System.out.println("insertaClasificacionCargaInicial");
        PreparedStatement ps2Clasif = null;
        int idParticipante = 0;
        int idGrupo = 0;
        ObjElementoCargaInicial objElementoCargaInicial = null;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaClasificacionCargaInicial(ps2Clasif, idParticipante, idGrupo, objElementoCargaInicial);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of consultaRepetidosCargaInicial method, of class MbdAportacion.
     */
    public void testConsultaRepetidosCargaInicial() throws Exception {
        System.out.println("consultaRepetidosCargaInicial");
        int idArchivo = 0;
        int idGrupo = 0;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.consultaRepetidosCargaInicial(idArchivo, idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of consultaRepetidosCargaInicialYParticipantes method, of class MbdAportacion.
     */
    public void testConsultaRepetidosCargaInicialYParticipantes() throws Exception {
        System.out.println("consultaRepetidosCargaInicialYParticipantes");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        ArrayList expResult = null;
        ArrayList result = instance.consultaRepetidosCargaInicialYParticipantes(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarObservacionesCargaInicial method, of class MbdAportacion.
     */
    public void testCambiarObservacionesCargaInicial() throws Exception {
        System.out.println("cambiarObservacionesCargaInicial");
        String observaciones = "";
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        String expResult = "";
        String result = instance.cambiarObservacionesCargaInicial(observaciones, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusYObservacionesCargaInicial method, of class MbdAportacion.
     */
    public void testCambiarEstatusYObservacionesCargaInicial() throws Exception {
        System.out.println("cambiarEstatusYObservacionesCargaInicial");
        String observaciones = "";
        int estatus = 0;
        int idArchivo = 0;
        ArrayList elementos = null;
        MbdAportacion instance = new MbdAportacion();
        int expResult = 0;
        int result = instance.cambiarEstatusYObservacionesCargaInicial(observaciones, estatus, idArchivo, elementos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cambiarEstatusYObservacionesVerificacionAportacion method, of class MbdAportacion.
     */
    public void testCambiarEstatusYObservacionesVerificacionAportacion() throws Exception {
        System.out.println("cambiarEstatusYObservacionesVerificacionAportacion");
        String observaciones = "";
        int estatus = 0;
        int idArchivo = 0;
        ArrayList elementos = null;
        MbdAportacion instance = new MbdAportacion();
        int expResult = 0;
        int result = instance.cambiarEstatusYObservacionesVerificacionAportacion(observaciones, estatus, idArchivo, elementos);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of contarElementosAportados method, of class MbdAportacion.
     */
    public void testContarElementosAportados() throws Exception {
        System.out.println("contarElementosAportados");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        int[] expResult = null;
        int[] result = instance.contarElementosAportados(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of contarElementosAportadosAntesDeFecha method, of class MbdAportacion.
     */
    public void testContarElementosAportadosAntesDeFecha() throws Exception {
        System.out.println("contarElementosAportadosAntesDeFecha");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        int[] expResult = null;
        int[] result = instance.contarElementosAportadosAntesDeFecha(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerSolicitudAportacionPorStatusPago method, of class MbdAportacion.
     */
    public void testTraerSolicitudAportacionPorStatusPago() throws Exception {
        System.out.println("traerSolicitudAportacionPorStatusPago");
        int idGrupo = 0;
        int idArchivo = 0;
        MbdAportacion instance = new MbdAportacion();
        HashMap expResult = null;
        HashMap result = instance.traerSolicitudAportacionPorStatusPago(idGrupo, idArchivo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaVerificacionAportacionPorBatch method, of class MbdAportacion.
     */
    public void testInsertaVerificacionAportacionPorBatch() throws Exception {
        System.out.println("insertaVerificacionAportacionPorBatch");
        Vector elementosAportacion = null;
        String nombreArchivo = "";
        int idGrupo = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaVerificacionAportacionPorBatch(elementosAportacion, nombreArchivo, idGrupo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaVerificacionCargaInicialPorBatch method, of class MbdAportacion.
     */
    public void testInsertaVerificacionCargaInicialPorBatch() throws Exception {
        System.out.println("insertaVerificacionCargaInicialPorBatch");
        Vector elementosAportacion = null;
        String nombreArchivo = "";
        int idGrupo = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaVerificacionCargaInicialPorBatch(elementosAportacion, nombreArchivo, idGrupo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of insertaVerificacionPagosPorBatch method, of class MbdAportacion.
     */
    public void testInsertaVerificacionPagosPorBatch() throws Exception {
        System.out.println("insertaVerificacionPagosPorBatch");
        Vector elementosAportacion = null;
        String nombreArchivo = "";
        int idGrupo = 0;
        MbdAportacion instance = new MbdAportacion();
        instance.insertaVerificacionPagosPorBatch(elementosAportacion, nombreArchivo, idGrupo);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
