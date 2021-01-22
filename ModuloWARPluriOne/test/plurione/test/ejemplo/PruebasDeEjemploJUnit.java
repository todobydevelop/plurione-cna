/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package plurione.test.ejemplo;

import java.util.Date;
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Vector;
import junit.framework.TestCase;
import static junit.framework.TestCase.assertEquals;
import org.junit.Test;
import sis.ejb.EjbEstadoDeCuentaClienteRemote;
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
    
    @Test
    public void testObtenTotalesDeMovimientosDetallePensiones() throws Exception {
        System.out.println("obtenTotalesDeMovimientosDetallePensiones");
        Vector idCuentas = new Vector();//Creamos el Vector
        idCuentas.add("2076574");//llenamos el Vector
        idCuentas.add("2076572");
        //MbdEstadoDeCuentaCliente instance = new MbdEstadoDeCuentaCliente();//quitamos esto
        EjbEstadoDeCuentaClienteRemote instance = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente();
  
        //Hashtable expResult = null;//quitamos esto
        String cadenaResult ="";//vamos a concatenar los valores del resultado en la variable cadenaResult
        String cadenaResultEsperado =//definimos el valor concatenado que se espera
                "Interés de la Aportación del Empleado:38299.1578947367\n" +
                "Interes Aportacion Extraordinaria:13.1578947369\n" +
                "Interés de Préstamo:104192.0\n" +
                "Intereses Recibidos por Préstamo:86359.52649911313\n" +
                "Aportación del Empleado:8000.0\n" +
                "Fondo 1:314555.31597279746\n" +
                "Aportación Voluntaria:400.0\n" +
                "Interés de la Aportación de la Empresa:23982.3157894738\n" +
                "Interés de la Aportación Voluntaria:52109.1578947369\n" +
                "Aportación de la Empresa:800.0\n" +
                "Aportacion Extraordinaria:400.0";
        
        Hashtable result = instance.obtenTotalesDeMovimientosDetallePensiones(idCuentas);//ejecutamos el método a probar
        Enumeration llaves=result.keys();//obtenemos los identificadores
        
        String llave;
        //Una forma de validar un resultado del tipo colección de datos (Arreglo, Vector, Hashtable, ArrayList,...etc)
        //es recorrer y concatenar los valores de la colección con un ciclo, 
        //y al final comparar el valor concatenado con un valor de cadena esperada
        while(llaves.hasMoreElements()){//recorremos los identificadores 
            llave=(String)llaves.nextElement();
            cadenaResult+=llave+ ":" + result.get(llave)+"\n";//concatenando valores
        }
        assertEquals(cadenaResultEsperado, cadenaResult);//comparando
    }
    
}
