/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package plurione.test.ejemplo;

import java.util.Date;
import java.util.Hashtable;
import java.util.ResourceBundle;
import java.util.Vector;
import junit.framework.TestCase;
import static junit.framework.TestCase.assertEquals;
import static junit.framework.TestCase.fail;
import org.junit.Test;
import sis.dat.DatIntereses;
import sis.neg.HerramientasArchivo;
import sis.neg.NegBitacora;
import sis.neg.NegVerificadorIntereses;
import sis.obj.ObjSaldosMovimientosFA;

/**
 *
 * @author asandoval
 */
public class PruebaArchivoIntereses extends TestCase {

//    @Test
//    public void testVerificaArchivo() throws Exception {
//        System.out.println("NegVerificadorIntereses.verificarNumeroCampos(String nombreArchivo,int idGrupo, String plan)");
//        String rutaArchivosIntereses = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrueba");
//        String ArchivoBien = rutaArchivosIntereses + "pruebaInteresesBien.csv";
//        String ArchivoMal = rutaArchivosIntereses + "pruebaInteresesMal.csv";
//        int idGrupo = 301;
//        String plan = "3";
//
//        String resulEsperado = "";
//        String result = new NegVerificadorIntereses().verificarNumeroCampos(ArchivoBien, idGrupo, plan);
//        assertEquals(resulEsperado, result);
//        resulEsperado
//                = "Errores en el Numero de Columnas: 2\n"
//                + "> 1	Renglon con error en Numero de  campos !\n"
//                + "> 6	Renglon con error en Numero de  campos !\n"
//                + "\n"
//                + "Errores en Datos: 9\n"
//                + "> D, 8	INTERESES EMPLEADO VOLUNTARIA	Error : '37c'\n"
//                + "> C, 9	INTERESES EMPLEADO	Error : '28c'\n"
//                + "> E, 9	INTERESES DE PRESTAMO - REPARTIRLOS	Error : '58c'\n"
//                + "> B, 10	INTERESES EMPRESA	Error : '19c'\n"
//                + "> F, 10	INTERESES REPARTIDOS POR PRESTAMO	Error : '29c'\n"
//                + "La clave: pp no existe o no se encuentra activa.\n"
//                + "> G, 11	INTERESES DE PRESTAMO - SIN REPARTIR	Error : '19c'\n"
//                + "> B , 2	PARTICIPANTE REPETIDO repetido: '02'\n"
//                + "> B , 12	PARTICIPANTE REPETIDO repetido: '02'\n";
//        result = new NegVerificadorIntereses().verificarNumeroCampos(ArchivoMal, idGrupo, plan);
//        assertEquals(resulEsperado, result);
//        System.out.println("OK\n\n");
//    }
//
//    @Test
//    public void testInteresesPorCSV() throws Exception {
//        System.out.println("MbdIntereses.interesesPorCSV(int idGrupo, Vector elementoInteresesTemp, long fecha, String plan)");
//        
//        int idGrupo = 301;
//        long fecha = new Date().getTime();
//        String plan = "3";
//
//        double montoMinimo = 9;
//        double montoMaximo = 60;
//        String claveParticipante = "";
//        System.out.println("fecha"+fecha);
//
//        String rutaArchivosIntereses = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrueba");
//        String ArchivoBien = rutaArchivosIntereses + "pruebaInteresesBien.csv";
//        Vector elementoIntereses = HerramientasArchivo.obtenElementosArchivoIntereses(ArchivoBien);
//        //Ejecucion del metodo a validar
//        //new sis.ejb.AccesoEJB().inicializaEjbIntereses().interesesPorCSV(idGrupo, elementoIntereses, fecha, plan);
//        //validando los elementos insertados
//        String[] tiposMovimiento = {"1004", "1005", "1006", "1008", "1022"};
//        for (int i = 0; i < elementoIntereses.size(); i++) {
//            DatIntereses datIntereses = (DatIntereses) elementoIntereses.elementAt(i);
//            claveParticipante=datIntereses.getIdParticipante();
//            System.out.println("claveParticipante::"+claveParticipante);
//           //obtenMovimientos(String [] fechas,String [] idCuentas, String[] tiposMovimiento, String[] montos, String[] saldos,String[] edoRegistros,String[] fechasAplicacion) throws SQLException, RemoteException, NamingException {
//        }
//        System.out.println("OK\n\n");
//    }
    @Test
    public void testInteresesPorCSV_PlSQL() throws Exception {
        System.out.println("MbdIntereses.interesesPorCSV_PlSQL");
        int idGrupoOriginal = 301;
        //System.out.println(Integer.parseInt(new sis.ejb.AccesoEJB().inicializaEjbGrupos().clonarGrupoPLSQL(idGrupoOriginal)));
        //int idGrupoClonado=502;
        int idGrupoClonado = 517;
        System.out.println("Grupo clonado::" + idGrupoClonado);

        long fecha = 0;
        String plan = "3";
        String errPLSQL = "";
        //Verificando el archivo en ambas empresas
            //String rutaArchivosIntereses = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrueba");
            String rutaArchivosIntereses = ".\\test\\plurione\\test\\archivos\\";
            String ArchivoBien = rutaArchivosIntereses + "pruebaInteresesBien.csv";
            String nombreArchivoAux = new java.util.Date().getTime() + "_pruebaInteresesBien.csv";
            Vector elementoIntereses = new Vector();
            NegVerificadorIntereses negVerificadorIntereses_1 = new NegVerificadorIntereses();
            NegVerificadorIntereses negVerificadorIntereses_2 = new NegVerificadorIntereses();
            String erroresNumeroCampos_1 = negVerificadorIntereses_1.verificarNumeroCampos(ArchivoBien, idGrupoOriginal, plan);
            String erroresNumeroCampos_2 = negVerificadorIntereses_2.verificarNumeroCampos(ArchivoBien, idGrupoClonado, plan);
            if (erroresNumeroCampos_1.equals("") || erroresNumeroCampos_1.equals("\n")
                    || erroresNumeroCampos_2.equals("") || erroresNumeroCampos_2.equals("\n")) {
                new sis.ejb.AccesoEJB().inicializaEjbArchivos().insertaArchivoTemporal(nombreArchivoAux, negVerificadorIntereses_2.getArchivo());
                elementoIntereses = HerramientasArchivo.obtenElementosArchivoIntereses(ArchivoBien);
            } else {
                fail("Error, el archivo tiene los siguientes errores:\n"
                        + "Empresa Original:\n" + erroresNumeroCampos_1 + "\n"
                        + "Empresa Clonada :\n" + erroresNumeroCampos_2 + "");
            }
        //Parametros
        //No,Si,5,No,0,Si,Si,Si,3  original
        Hashtable parametrosOriginal = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupoOriginal);
        Hashtable parametros_Clonado = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupoClonado);
        String cadenaParamOriginal = (String) parametrosOriginal.get("184") + "," + (String) parametrosOriginal.get("86") + ","+ (String) parametrosOriginal.get("152") + "," + (String) parametrosOriginal.get("72") + ","+ (String) parametrosOriginal.get("172") + "," + (String) parametrosOriginal.get("124")+ "," + (String) parametrosOriginal.get("71")+ "," + (String) parametrosOriginal.get("76")+ "," + (String) parametrosOriginal.get("59");
        String cadenaParamClonado  = (String) parametros_Clonado.get("184") + "," + (String) parametros_Clonado.get("86") + ","+ (String) parametros_Clonado.get("152") + "," + (String) parametros_Clonado.get("72") + ","+ (String) parametros_Clonado.get("172") + "," + (String) parametros_Clonado.get("124")+ "," + (String) parametros_Clonado.get("71")+ "," + (String) parametros_Clonado.get("76")+ "," + (String) parametros_Clonado.get("59");
        System.out.println(cadenaParamOriginal);
        assertEquals(cadenaParamOriginal, cadenaParamClonado);
        Hashtable conbinacionesDeParametros = Utilidades.obtenerCombinacionesDeParametros();
        int fijo=5;
        for (int k = 0; k < conbinacionesDeParametros.size(); k++) {
        //for (int k = fijo-1; k < fijo; k++) {
        //for (int k = 0; k < fijo; k++) {
            fecha = new Date().getTime();
            String[] param = (String[]) conbinacionesDeParametros.get(k);
            Vector paramOriginal = Utilidades.construirVectorObjParametros(idGrupoOriginal, param);
            Vector paramClonado = Utilidades.construirVectorObjParametros(idGrupoClonado, param);
            new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(paramOriginal);
            new sis.ejb.AccesoEJB().inicializaEjbParametros().actualizarParametros(paramClonado);
            System.out.println("Prueba:"+(k+1)+"/"+conbinacionesDeParametros.size()+"\tparam184_:" + param[0] + " param86_:" + param[1]+ " param152_:" + param[2] + " param72_:" + param[3]+ " param172_:" + param[4] + " param124_:" + param[5]+ " param71_:" + param[6] + " param76_:" + param[7] + " param59_:" + param[8]);
            //Comparando datos iniciales
//        Vector saldosPartipntsOriginal = (Vector) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fecha, idGrupoOriginal, plan,"").get("cuentasPositivas");
//        Vector saldosPartipntsClonado  = (Vector) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA(fecha, idGrupoClonado , plan,"").get("cuentasPositivas");
            Vector saldosPartipntsOriginal = (Vector) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha, idGrupoOriginal, plan, null).get("cuentasPositivas");
            Vector saldosPartipntsClonado = (Vector) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha, idGrupoClonado, plan, null).get("cuentasPositivas");

            assertEquals(saldosPartipntsOriginal.size(), saldosPartipntsClonado.size());
            for (int i = 0; i < saldosPartipntsOriginal.size(); i++) {
                ObjSaldosMovimientosFA osmfa_1 = (ObjSaldosMovimientosFA) saldosPartipntsOriginal.elementAt(i);
                ObjSaldosMovimientosFA osmfa_2 = (ObjSaldosMovimientosFA) saldosPartipntsClonado.elementAt(i);

                //System.out.println("Identificador " + osmfa_1.identificador + "::" + osmfa_2.identificador + " Son iguales?:" + Utilidades.sonIgualesObjSaldosMovimientosFA(osmfa_1, osmfa_2)+ " Saldo Participante Original:" + osmfa_1.getSaldo() + "\tSaldo Participante Clonado:" + osmfa_2.getSaldo());
                assertEquals(osmfa_1.getSaldo(), osmfa_2.getSaldo());
            }
            System.out.println("\tSaldos Iniciales Participantes:OK");
            
            long fechaIncial = new Date().getTime();
            new sis.ejb.AccesoEJB().inicializaEjbIntereses().interesesPorCSV(idGrupoOriginal, elementoIntereses, fecha, plan);
            System.out.println("\tEl proceso original tardó:" + (new Date().getTime() - fechaIncial) + " milisegundos {"+idGrupoOriginal+","+ fecha+","+ plan+"}");
            fechaIncial = new Date().getTime();
            errPLSQL=new sis.ejb.AccesoEJB().inicializaEjbIntereses().interesesPorCSV_PlSQL(idGrupoClonado, nombreArchivoAux, fecha, plan);
            System.out.println("\tEl proceso nuevo tardó:" + (new Date().getTime() - fechaIncial) + " milisegundos {"+idGrupoClonado+","+nombreArchivoAux+","+ fecha+","+ plan+","+(errPLSQL==null?"":errPLSQL.replace("\n", ""))+"}");
            //Comparando datos despues del proceso
//            try {
//                Thread.sleep(5000);
//            } catch (Exception e) {
//            }
            System.out.println("\tComparando datos despues del proceso");
            saldosPartipntsOriginal = (Vector) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha, idGrupoOriginal, plan, null).get("cuentasPositivas");
            saldosPartipntsClonado = (Vector) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneSaldosCuentasFA_2(fecha, idGrupoClonado, plan, null).get("cuentasPositivas");

            assertEquals(saldosPartipntsOriginal.size(), saldosPartipntsClonado.size());
            for (int i = 0; i < saldosPartipntsOriginal.size(); i++) {
                ObjSaldosMovimientosFA osmfa_1 = (ObjSaldosMovimientosFA) saldosPartipntsOriginal.elementAt(i);
                ObjSaldosMovimientosFA osmfa_2 = (ObjSaldosMovimientosFA) saldosPartipntsClonado.elementAt(i);

                //System.out.println("Identificador " + osmfa_1.identificador + "::" + osmfa_2.identificador + " Son iguales?:" + Utilidades.sonIgualesObjSaldosMovimientosFA(osmfa_1, osmfa_2)+ " Saldo Participante Original:" + osmfa_1.getSaldo() + "\tSaldo Participante Clonado:" + osmfa_2.getSaldo());
                assertEquals(osmfa_1.getSaldo(), osmfa_2.getSaldo());
            }
            System.out.println("\tSaldos Finales Participantes:OK Prueba:"+(k+1)+" OK");
        }
        System.out.println("OK__MbdIntereses.interesesPorCSV_PlSQL\n\n");
    }

}
