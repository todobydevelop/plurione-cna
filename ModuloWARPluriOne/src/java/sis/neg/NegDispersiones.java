/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

package sis.neg;

/**
 *
 * @author Alejandro Ramos
 */
public class NegDispersiones {

    public String concatenaInformacion(String []informacion, String defParametro){
        StringBuffer resultado = new StringBuffer();

        for(int i=0; i<informacion.length; i++){
            resultado.append(defParametro+informacion[i]);
        }

        return resultado.toString();
    }

    public boolean existiraHojaDeFirmas(int numeroParticipantes, int numeroFirmas){
        boolean resultado = false;

        //Se verificará si se muestra o no la leyenda de Hoja de Firmas

        //Los que entran en una página - contando los participantes y firmas
        if((numeroParticipantes+numeroFirmas) > 13){
            resultado = true;
        }

     return resultado;
    }

}
