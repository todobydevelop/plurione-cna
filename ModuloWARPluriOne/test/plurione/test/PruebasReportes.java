/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package plurione.test;

import java.util.Vector;
import junit.framework.TestCase;
import sis.neg.NegReporteFiniquito;
import sis.obj.ObjGrupo;

/**
 *
 * @author Cesar
 */
public class PruebasReportes extends TestCase {
    
    public PruebasReportes(String testName) {
        super(testName);
    }

    protected void setUp() throws Exception {
        super.setUp();
    }

    protected void tearDown() throws Exception {
        super.tearDown();
    }

    // No pudo probarse con JUnit 4 porque las clases tienen version anterior
    public void testReporteFiniquito1() {
        try{
            Vector grupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGrupos();
            NegReporteFiniquito nrf = new NegReporteFiniquito();
            for(int j=0; j<10; j++){
            for(int i=0; i<grupos.size(); i++){
                long inicio = System.currentTimeMillis();
                ObjGrupo objGrupo = (ObjGrupo) grupos.elementAt(i);
                int idGrupo = objGrupo.getIdGrupo();
                nrf.obtenDatosReporteAcumulados(idGrupo,null);
                long fin = System.currentTimeMillis();
                System.out.println(j+"."+i+".Probando grupo "+ idGrupo + " tiempo: " + (fin-inicio)+"ms");
            }}
        }catch(Exception ex){
            ex.printStackTrace();
        }
    }

}
