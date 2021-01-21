/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.mbd;

import java.util.Vector;
import junit.framework.TestCase;
import sis.obj.ObjBitacora;

/**
 *
 * @author LENOVO
 */
public class MbdBitacoraTest extends TestCase {
    
    public MbdBitacoraTest(String testName) {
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
     * Test of insertaBitacora method, of class MbdBitacora.
     */
    public void testInsertaBitacora() throws Exception {
        System.out.println("insertaBitacora");
        ObjBitacora objBitacora = null;
        MbdBitacora instance = new MbdBitacora();
        int expResult = 0;
        int result = instance.insertaBitacora(objBitacora);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerBitacora method, of class MbdBitacora.
     */
    public void testTraerBitacora_5args() throws Exception {
        System.out.println("traerBitacora");
        int pagina = 0;
        int tamanioDePagina = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacora instance = new MbdBitacora();
        Vector expResult = null;
        Vector result = instance.traerBitacora(pagina, tamanioDePagina, idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerBitacora method, of class MbdBitacora.
     */
    public void testTraerBitacora_4args() throws Exception {
        System.out.println("traerBitacora");
        int pagina = 0;
        int tamanioDePagina = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacora instance = new MbdBitacora();
        Vector expResult = null;
        Vector result = instance.traerBitacora(pagina, tamanioDePagina, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of fechaDeUltimoMovimientoBitacora method, of class MbdBitacora.
     */
    public void testFechaDeUltimoMovimientoBitacora() throws Exception {
        System.out.println("fechaDeUltimoMovimientoBitacora");
        int idGrupo = 0;
        MbdBitacora instance = new MbdBitacora();
        long expResult = 0L;
        long result = instance.fechaDeUltimoMovimientoBitacora(idGrupo);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of siEncontroPagina method, of class MbdBitacora.
     */
    public void testSiEncontroPagina_5args() throws Exception {
        System.out.println("siEncontroPagina");
        int pagina = 0;
        int tamanioDePagina = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacora instance = new MbdBitacora();
        boolean expResult = false;
        boolean result = instance.siEncontroPagina(pagina, tamanioDePagina, idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of siEncontroPagina method, of class MbdBitacora.
     */
    public void testSiEncontroPagina_4args() throws Exception {
        System.out.println("siEncontroPagina");
        int pagina = 0;
        int tamanioDePagina = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacora instance = new MbdBitacora();
        boolean expResult = false;
        boolean result = instance.siEncontroPagina(pagina, tamanioDePagina, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginas method, of class MbdBitacora.
     */
    public void testTraerNumeroDePaginas_4args() throws Exception {
        System.out.println("traerNumeroDePaginas");
        int tamanioDePagina = 0;
        int idGrupo = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacora instance = new MbdBitacora();
        int expResult = 0;
        int result = instance.traerNumeroDePaginas(tamanioDePagina, idGrupo, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of traerNumeroDePaginas method, of class MbdBitacora.
     */
    public void testTraerNumeroDePaginas_3args() throws Exception {
        System.out.println("traerNumeroDePaginas");
        int tamanioDePagina = 0;
        long fechaInicio = 0L;
        long fechaFin = 0L;
        MbdBitacora instance = new MbdBitacora();
        int expResult = 0;
        int result = instance.traerNumeroDePaginas(tamanioDePagina, fechaInicio, fechaFin);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of eliminaBitacora method, of class MbdBitacora.
     */
    public void testEliminaBitacora() throws Exception {
        System.out.println("eliminaBitacora");
        int idGrupo = 0;
        int idBitacora = 0;
        MbdBitacora instance = new MbdBitacora();
        instance.eliminaBitacora(idGrupo, idBitacora);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of cuentaMovimientoGrupo method, of class MbdBitacora.
     */
    public void testCuentaMovimientoGrupo() throws Exception {
        System.out.println("cuentaMovimientoGrupo");
        long fechaInicio = 0L;
        long fechaFinal = 0L;
        int idGrupo = 0;
        int tipoMovimiento = 0;
        MbdBitacora instance = new MbdBitacora();
        int expResult = 0;
        int result = instance.cuentaMovimientoGrupo(fechaInicio, fechaFinal, idGrupo, tipoMovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of movimientoUsuario method, of class MbdBitacora.
     */
    public void testMovimientoUsuario() throws Exception {
        System.out.println("movimientoUsuario");
        long fechaInicio = 0L;
        long fechaFinal = 0L;
        int tipoUsuario = 0;
        int tipoMovimiento = 0;
        int idUsuario = 0;
        MbdBitacora instance = new MbdBitacora();
        Vector expResult = null;
        Vector result = instance.movimientoUsuario(fechaInicio, fechaFinal, tipoUsuario, tipoMovimiento, idUsuario);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of UsuariosRepetidos method, of class MbdBitacora.
     */
    public void testUsuariosRepetidos() throws Exception {
        System.out.println("UsuariosRepetidos");
        long fechaInicio = 0L;
        long fechaFinal = 0L;
        int tipousuario = 0;
        int tipoMovimiento = 0;
        MbdBitacora instance = new MbdBitacora();
        int[] expResult = null;
        int[] result = instance.UsuariosRepetidos(fechaInicio, fechaFinal, tipousuario, tipoMovimiento);
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerVersion method, of class MbdBitacora.
     */
    public void testObtenerVersion() {
        System.out.println("obtenerVersion");
        MbdBitacora instance = new MbdBitacora();
        String expResult = "";
        String result = instance.obtenerVersion();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerVersionBD method, of class MbdBitacora.
     */
    public void testObtenerVersionBD() throws Exception {
        System.out.println("obtenerVersionBD");
        MbdBitacora instance = new MbdBitacora();
        String expResult = "";
        String result = instance.obtenerVersionBD();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of obtenerVersionIntereses method, of class MbdBitacora.
     */
    public void testObtenerVersionIntereses() throws Exception {
        System.out.println("obtenerVersionIntereses");
        MbdBitacora instance = new MbdBitacora();
        String expResult = "";
        String result = instance.obtenerVersionIntereses();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificacionCreacionTabla method, of class MbdBitacora.
     */
    public void testVerificacionCreacionTabla() throws Exception {
        System.out.println("verificacionCreacionTabla");
        MbdBitacora instance = new MbdBitacora();
        String expResult = "";
        String result = instance.verificacionCreacionTabla();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of verificacionComponentes method, of class MbdBitacora.
     */
    public void testVerificacionComponentes() throws Exception {
        System.out.println("verificacionComponentes");
        MbdBitacora instance = new MbdBitacora();
        String expResult = "";
        String result = instance.verificacionComponentes();
        assertEquals(expResult, result);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
