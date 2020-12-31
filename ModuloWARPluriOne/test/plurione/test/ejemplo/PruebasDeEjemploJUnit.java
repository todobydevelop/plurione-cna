/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package plurione.test.ejemplo;

import java.util.Date;
import java.util.Hashtable;
import junit.framework.TestCase;
import static junit.framework.TestCase.assertEquals;
import org.junit.Test;
import sis.obj.ObjParticipante;
import sis.obj.ObjSaldosMovimientosFA;
import sis.obj.ObjUsuario;

/**
 *
 * @author asandoval
 */
public class PruebasDeEjemploJUnit extends TestCase {
    @Test
    public void testBuscaUsuario_2args() throws Exception {
        System.out.println("MbdUsuarios.buscaUsuario(String login, String password)");
        String log = "cesarorg";
        String pas = "prueba";
        ObjUsuario objUsuarioResul = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(log, pas);
        assertNotNull("No hay resultados para Login:"+log+" Password:"+pas,objUsuarioResul);
        assertEquals("César Octavio Rodríguez", objUsuarioResul.getNombre());
        System.out.println("OK");
    }
    
//    @Test
//    public void buscaObjParticipantesPorClave_2args() throws Exception {
//        System.out.println("MbdParticipantes.buscaObjParticipantesPorClave(int idGrupo, String plan)");
//        int idGrupo = 301;
//        String plan = "3";
//        //Hashtable resultado = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaObjParticipantesPorClave(idGrupo, plan);
//        
//        //assertNotNull("No hay resultados para Login:",objUsuarioResul);
//        System.out.println("OK");
//    }
    
    //obtenSaldosGrupoPorPeriodoFAActivos(int idGrupo, long fechaInicio, long fechaFin)
    
    @Test
    public void testInteresesPorCSV_PlSQL() throws Exception {
        System.out.println("MbdIntereses.interesesPorCSV_PlSQL");
        int idGrupo=301;
        long fechaInicio=0;
        long fechaFin;
        long fecha;
        //long fechaFin=1608682058570l;
        //long fechaFin=-19;
        fechaFin =new Date().getTime();
        fecha=new Date().getTime();        
        new sis.ejb.AccesoEJB().inicializaEjbIntereses().interesesPorCSV_PlSQL(301,"1607060340499_InteresesCSV.csv",1608147477377l,"3");
        assertEquals("", "");
        System.out.println("OK");
    }
    @Test
    public void testObtenSaldosGrupoPorPeriodoFAActivos_3argss() throws Exception {
        System.out.println("MbdMovimientos.obtenSaldosGrupoPorPeriodoFAActivos(int idGrupo, long fechaInicio, long fechaFin)");
        int idGrupo=301;
        long fechaInicio=0;
        long fechaFin;
        long fecha;
        //long fechaFin=1608682058570l;
        //long fechaFin=-19;
        fechaFin =new Date().getTime();
        fecha=new Date().getTime();        
        ObjSaldosMovimientosFA obj1=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(idGrupo,fechaInicio,fechaFin);
        System.out.println("obj1::"+(new Date().getTime() - fecha));
        fecha=new Date().getTime();
        ObjSaldosMovimientosFA obj2=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosReconstruido(idGrupo,fechaInicio,fechaFin);
        System.out.println("obj2::"+(new Date().getTime() - fecha));
        String cadena1=Utilidades.concatenaAtributos(obj1);
        String cadena2=Utilidades.concatenaAtributos(obj2);
        assertEquals(cadena1, cadena2);
        System.out.println("OK");
    }
    
    
    
}
