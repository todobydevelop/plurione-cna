/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.neg;

import java.io.*;
import java.rmi.RemoteException;
import java.sql.SQLException;
import java.util.*;
import javax.naming.NamingException;
import sis.obj.ObjSaldosMovimientosFA;

/**
 *
 * @author Alejandro Ramos
 */
public class NegVerificadorMovimientos {

    private List erroresDatos;
    private List erroresColumnas;
    Set claves = new HashSet();



    static String[] abcArray = {"@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    String nombreColumnas[] = {"CLAVE_PARTICIPANTE",
    "Aportación Patrimonial", 
    "Aportación Ordinaria", 
    "Aportación Universitaria", 
    "Aportación Extraordinaria", 
    "Interés Aportación Patrimonial", 
    "Interés Aportación Ordinaria", 
    "Interés Aportación Universitaria", 
    "Interés Aportación Extraordinaria", 
    "Préstamo",
    "Interés de Préstamo",
    "Interés Recibido por Préstamo",
    "Comisión Préstamo",
    "Pago Capital",
    "Pago Interés",
    "Retiro Aportación Patrimonial",
    "Retiro Aportación Ordinaria",
    "Retiro Aportación Universitaria",
    "Retiro Aportación Extraordinaria",
    "Pago Excedido",
    "Interés de Pago Excedido",
    "Comisión Depósitos Extraordinarios",
    "Comisión por Administración"};


    public NegVerificadorMovimientos() {
        erroresDatos = new Vector();
        erroresColumnas = new Vector();
    }

        public String muestraErrores() {
        String cad = "";
        if (erroresColumnas.size() > 0 || erroresDatos.size() > 0) {
            cad += "Error en el número de columnas: " + erroresColumnas.size() + "\n";

            for (int i = 0; i < erroresColumnas.size(); i++) {
                if (i >= sis.neg.NegConstantes.MAXIMO_ERRORES_EN_VISTA) {
                    cad += ">\t\tDEMASIADOS ERRORES PARA MOSTRARSE...\n";
                    return cad;
                }

                cad += (String) erroresColumnas.get(i) + "\n";
            }

            cad += "\n";

            cad += "Error en datos: " + erroresDatos.size() + "\n";

            for (int j = 0; j < erroresDatos.size(); j++) {
                if (j >= sis.neg.NegConstantes.MAXIMO_ERRORES_EN_VISTA) {
                    cad += ">\t\tDEMASIADOS ERRORES PARA MOSTRARSE...\n";
                    return cad;
                }
                cad += (String) erroresDatos.get(j) + "\n";
            }
        }
        return cad;
    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo,String plan) throws SQLException, NamingException, RemoteException {

        int i = 0, renglon = 0;
        String clave = "";
        //Se busca que las claves de participantes por lo menos tengan una cuenta activa
        Hashtable participantesActivos = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerIdCuentasActivas(idGrupo, plan);

	try{ 
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);

            String s4;
            while ((s4 = bufferedreader.readLine()) != null) {
                int j = 0;
                int numeroColumna = 0;
		renglon++;
                if(erroresDatos.size()>20){break;}
                    for (StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
                        String elementoActual = stringtokenizer.nextToken();

                        if (numeroColumna == 0){
                        //Agrega claves
                            clave = elementoActual;
                            if (!claves.add(elementoActual)){
                                    if (erroresDatos.size() > 20){
                                        erroresDatos.add(">\t\tDEMASIADOS ERRORES PARA MOSTRARSE...");
                                        break;
                            }
                            erroresDatos.add("Fila #" + (i+1) + " : Clave de participante repetida.");
                            }

                            if (participantesActivos.get(clave) == null ){
                                erroresDatos.add("Fila #" + (i+1) + " : Clave de participante inactiva o no registrada.");
                            }

                        }else{
                        
                        try{
                            new Float(elementoActual).doubleValue();
                        }catch(Exception e){
                            erroresDatos.add("Fila #" + (i+1) + " : " + elementoActual + " no es un número");
                        }
                        }
                        //Verifica datos


                        numeroColumna++;
                    }
                    if (numeroColumna != nombreColumnas.length) {
                        erroresColumnas.add("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
                    }
                    i++;
        	}
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
        return muestraErrores();
    }

}
