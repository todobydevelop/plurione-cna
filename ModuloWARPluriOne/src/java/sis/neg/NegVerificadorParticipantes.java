/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package sis.neg;

import java.io.*;
import java.sql.SQLException;
import java.util.*;
import javax.naming.NamingException;
import sis.obj.ObjParticipante;

/**
 *
 * @author Cesar
 */
public class NegVerificadorParticipantes {

    Vector datosAGuardar = new Vector();
    Vector datosAEliminar = new Vector();
    Hashtable informacion = new Hashtable();
    String mensaje = "";

    public String verificaDatos(String nombreArchivo, int idGrupo){
        Vector participantes = new Vector();
        int renglon = 0;

        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);

            String s1;
            while ((s1 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                String [] elementos = s1.split(",");
                renglon++;
                if(elementos!=null && elementos.length==3){
                    elementos[0] = elementos[0].trim();
                    elementos[2] = elementos[2].trim();
                    try{
                        int participante = Integer.parseInt(elementos[0]);
                        participantes.addElement(elementos[0]);
                    }catch(NumberFormatException e){
                        mensaje+="\nError en el renglón "+renglon+": El primer campo debe de ser un entero";
                    }
                    
                    if (!(sis.neg.NegValidacion.validarNombre(elementos[1])).equals("")) {
			mensaje+="\nEl nombre: '" + elementos[1] + "', en el renglón "+renglon+" tiene caracteres invalidos.";
                    }
                    
                    if (!sis.neg.NegValidacion.validaFecha(elementos[2])) {
			mensaje+="\nLa fecha: '" + elementos[2] + "', en el renglón "+renglon+" está mal escrita.";
                    }
                    datosAGuardar.add(elementos);
                }else mensaje+="\n Error en el numero de campos en el renglón "+renglon;
                
            }
            if(mensaje.equals("") && participantes.size()>0){
                mensaje += new sis.ejb.AccesoEJB().inicializaEjbParticipantes().verificaParticipantes(participantes, idGrupo);
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            mensaje+="\n Error: El archivo no tiene datos";
        }
        
        return mensaje;

    }

    public String verificaActualizacionIdentificadores(String nombreArchivo, int idGrupo, String plan) throws SQLException, NamingException{
        int renglon = 0;

        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);

            Hashtable participantesActuales = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo,plan,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);

            String s1;
            while ((s1 = bufferedreader.readLine()) != null) {
                String [] elementos = s1.split(",");
                renglon++;
                if(elementos!=null && elementos.length==2){
                    elementos[0] = elementos[0].trim();
                    elementos[1] = elementos[1].trim();



                        if(null == participantesActuales.get(elementos[0])){
                            mensaje+="\nEl identificador: '" + elementos[0] + "', en el renglón "+renglon+" no se encuentra dado de alta, verificar.";
                        }else if(elementos[0].length() > 20 ){
                            mensaje+="\nEl identificador: '" + elementos[0] + "', en el renglón "+renglon+" debe tener una longitud no mayor a 20 caracteres, verificar.";
                        }else{
                            informacion.put(elementos[0], elementos[1]);
                        }
                }else{
                    mensaje+="\n Error en el numero de campos en el renglón "+renglon;
                }
            }
                        
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            mensaje+="\n Error: El archivo no tiene datos";
        }

        return mensaje;

    }

    public String verificaInfoCalcuUniversal(String nombreArchivo, int idGrupo, String plan) throws SQLException, NamingException{
        int renglon = 0;

        try {
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);

            Hashtable participantesActuales = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo,plan,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);

            String s1;
            while ((s1 = bufferedreader.readLine()) != null) {
                String [] elementos = s1.split(",");
                renglon++;
                if(elementos!=null && elementos.length==6){

                    double r1 = 0, r2 = 0, r3 = 0, r4 = 0,comprobacion = 0;

                    elementos[0] = elementos[0].trim();
                    elementos[1] = elementos[1].trim();
                    elementos[2] = elementos[2].trim();
                    elementos[3] = elementos[3].trim();
                    elementos[4] = elementos[4].trim();
                    elementos[5] = elementos[5].trim();

                    if(null == participantesActuales.get(elementos[0])){
                        mensaje+="\nEl identificador: '" + elementos[0] + "', en el renglón "+renglon+" no se encuentra activo, verificar.";
                    }
                    if(!(elementos[1].equals("Semanal") || elementos[1].equals("Catorcenal") || elementos[1].equals("Quincenal") || elementos[1].equals("Mensual") || elementos[1].equals("Anual") || elementos[1].equals("Bimestral"))){
                        mensaje+="\nLa periodicidad: '" + elementos[1] + "' en el renglón "+renglon+" no es válida.";
                    }
                    try{
                        r1 = Double.parseDouble(elementos[2]);
                    }catch(Exception e){
                        mensaje+="\nEl tope máximo a prestar definido : '" + elementos[2] + "' en el renglón "+renglon+" no es válido.";
                    }
                    try{
                        r2 = Double.parseDouble(elementos[3]);
                    }catch(Exception e){
                        mensaje+="\nEl valor de aguinaldo definido : '" + elementos[3] + "' en el renglón "+renglon+" no es válido.";
                    }
                    try{
                        r3 = Double.parseDouble(elementos[4]);
                    }catch(Exception e){
                        mensaje+="\nEl valor de fondo de ahorro definido : '" + elementos[4] + "' en el renglón "+renglon+" no es válido.";
                    }
                    try{
                        r4 = Double.parseDouble(elementos[5]);
                        comprobacion = (r1/2) + r2 + r3;
                        if(r4 != comprobacion)mensaje+="\nEl valor del resultado definido : '" + elementos[5] + "' del renglón "+renglon + " no coincide con la suma de los valores definidos.";

                    }catch(Exception e){
                        mensaje+="\nEl valor del resultado definido : '" + elementos[5] + "' en el renglón "+renglon+" no es válido.";
                    }
                }else{
                    mensaje+="\n Error en el numero de campos en el renglón "+renglon;
                }
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            mensaje+="\n Error: El archivo no tiene datos";
        }
        return mensaje;
    }

    public String verificaDatosEliminar(String nombreArchivo, int idGrupo){
        Vector participantes = new Vector();
        int renglon = 0;

        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);

            String s1;
            while ((s1 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                ObjParticipante objParticipante = new ObjParticipante();
                String [] elementos = s1.split(",");
                renglon++;
                if(elementos!=null && elementos.length==3){
                    elementos[0] = elementos[0].trim();
                    elementos[1] = elementos[1].trim();
                    elementos[2] = elementos[2].trim();

                    if (!(sis.neg.NegValidacion.validaCadenaNoVacia(elementos[0])).equals("")) {
			mensaje+="\nLa clave: '" + elementos[0] + "', en el renglón "+renglon+" tiene caracteres invalidos.";
                    }
                    if (!(sis.neg.NegValidacion.validarNombre(elementos[1])).equals("")) {
			mensaje+="\nEl nombre: '" + elementos[1] + "', en el renglón "+renglon+" tiene caracteres invalidos.";
                    }

                    long fechaLiquidacion = 0;
                    if (elementos[2].equals("0")){
                        fechaLiquidacion = Long.parseLong(elementos[2]);
                    }else if (!(sis.neg.NegValidacion.validaFecha(elementos[2]))) {
			mensaje+="\nLa fecha: '" + elementos[2] + "', en el renglón "+renglon+" no es valida.";
                    }else{
                        fechaLiquidacion = HerramientasFecha.convierteCadenaCortaALong(elementos[2]);
                    }

                    objParticipante.setClave(elementos[0]);
                    objParticipante.setNombre(elementos[1]);
                    objParticipante.setFechaLiquidacion(fechaLiquidacion);
                    participantes.addElement(objParticipante);
                }else mensaje+="\n Error en el numero de campos en el renglón "+renglon;
            }
            datosAEliminar = participantes;
            if(mensaje.equals("") && participantes.size()>0){
                mensaje += new sis.ejb.AccesoEJB().inicializaEjbParticipantes().verificaEliminarParticipantes(participantes, idGrupo);
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            mensaje+="\n Error: El archivo no tiene datos";
        }

        return mensaje;

    }

    public Vector getDatosAGuardar(){
        return datosAGuardar;
    }

    public Vector getDatosAEliminar(){
        return datosAEliminar;
    }

    public Hashtable getInformacion(){
        return informacion;
    }

    public String verificarParticipantesARecuperar(Vector participantesARecuperar, int idGrupo){

        for (int i=0;i<participantesARecuperar.size();i++){
            ObjParticipante objParticipante = (ObjParticipante)participantesARecuperar.elementAt(i);
            for (int j=0;j<participantesARecuperar.size();j++){
                ObjParticipante objParticipanteAComparar = (ObjParticipante)participantesARecuperar.elementAt(j);
		if (objParticipante.getClave().equals(objParticipanteAComparar.getClave())){
			mensaje+="El participante "+objParticipante.getNombre()+" con clave "+objParticipante.getClave()+
                                        " está duplicado. No será posible recuperar ambos participantes.</br>";
		}
            }
        
	}
        
        try { 
            mensaje+= new sis.ejb.AccesoEJB().inicializaEjbParticipantes().verificaRecuperarParticipantes(participantesARecuperar, idGrupo);
        } catch (IOException ioexception) {
            mensaje+="\n Error: El archivo no tiene datos";
        }

        return mensaje;

    }

}
