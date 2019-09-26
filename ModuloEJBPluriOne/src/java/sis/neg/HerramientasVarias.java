/**
 * @author Adriana Bonnet
 */
package sis.neg;

import java.math.BigDecimal;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.regex.Pattern;

public class HerramientasVarias {
    /**
     * Metodo que dice si una secuencia de caracteres es un numero
     * @param cadena
     * @return boolean
     */
    public static boolean esNumero(String cadena) {
        try {
            BigDecimal numero = new BigDecimal(cadena.trim());
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    public static boolean esPorcentaje(String cadena) {
        try {
            double numero = Double.parseDouble(cadena.trim());
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    /**
     * Metodo que valida si una secuencia de caracteres cumple con un patron dado,
     * el patron debe estar formado con expresiones regulares.
     * @param patron
     * @param cadena
     * @return boolean
     */
    public static boolean validarFormato(String patron, String cadena)
    {
        if (Pattern.compile(patron).matcher(cadena).matches())
        {
            return true;
        } else {

            return false;
        }

    }

    /**
     *
     * @param numero
     * @return boolean
     */
    public static boolean validarMes(String numero) {
        int mes = Integer.parseInt(numero.trim());
        if (mes > 0 & mes < 13) {
          //log.debug("Mes valido " + mes);
            return true;
        } else {
            return false;
        }
    }

    /**
     * Metodo que identifica si los dias de un mes son los correspondientes
     * @param String mes
     * @param String dia
     * @return booelan
     */
    public static boolean validarFecha(String mes, String dia) {
        int mesInt = Integer.parseInt(mes.trim());
        int diaInt = Integer.parseInt(dia.trim());
        boolean valido = false;
        if (mesInt == 1 | mesInt == 3 | mesInt == 5 | mesInt == 7 | mesInt == 8 | mesInt == 10 | mesInt == 12) {
            if (diaInt > 0 & diaInt < 32) {
                valido = true;
            } else {
                valido = false;
            }
        }
        if (mesInt == 4 | mesInt == 6 | mesInt == 9 | mesInt == 11) {
            if (diaInt > 0 & diaInt < 31) {
                valido = true;
            } else {
                valido = false;
            }
        }
        if (mesInt == 2) {
            if (diaInt > 0 & diaInt < 30) {
                valido = true;
            } else {
                valido = false;
            }
        }
        return valido;

    }

    public static String concatenaNombre(String nombre, String apellidoPaterno, String apellidoMaterno, String formato) {
        String nombreCompleto = "";
        if (apellidoMaterno != null) {
            if (!apellidoMaterno.trim().toUpperCase().equals("SA")) {
                nombreCompleto = apellidoPaterno + " " + apellidoMaterno + " " + nombre;
            } else {
                nombreCompleto = apellidoPaterno + " " + nombre;
            }
        } else {
            nombreCompleto = apellidoPaterno + " " + nombre;
        }


        return nombreCompleto;

    }
 /**
     * Metodo que identifica si una fecha es valida
     * @param fecha en formato  dd/mm/yyyy
     * @return booelan
     */
    public static boolean validaFecha2(String fecha) {
        try {
            int dd=Integer.parseInt(fecha.substring(0,2));
            int mm=Integer.parseInt(fecha.substring(3,5));
            int yy=Integer.parseInt(fecha.substring(6,10));
            Calendar cal = new GregorianCalendar();
            cal.setLenient(false);
            cal.set(GregorianCalendar.YEAR, yy);
            cal.set(GregorianCalendar.MONTH, (mm-1));
            cal.set(GregorianCalendar.DATE, dd);
            cal.getTime();

            if(fecha.length()>10){
                return false;
            }else{
                 return true;
            }
        } catch (Exception e) {
            return false;
        }
    }

    public double convierteTasa(double valor, String tipo){
        double resultado = 0.0;
        if(tipo.equals("Semanal")) resultado = Math.pow(1+valor,52.0)-1;
        else if(tipo.equals("Catorcenal")) resultado = Math.pow(1+valor,26.0)-1;
	else if(tipo.equals("Quincenal")) resultado = Math.pow(1+valor,24.0)-1;
	else if(tipo.equals("Mensual")) resultado = Math.pow(1+valor,12.0)-1;
        else if(tipo.equals("Bimestral")) resultado = Math.pow(1+valor,6.0)-1;
	else resultado = valor;
	return resultado;
	}

    public int obtenerNumeroParaPeriodo(int periodo){
            int numPeriodicidad = 0;
            if(periodo == 0){
                numPeriodicidad = 7;
            }else if(periodo == 1){
                numPeriodicidad = 14;
            }else if(periodo == 2){
                numPeriodicidad = 15;
            }else if(periodo == 3){
                numPeriodicidad = 30;
            }else if(periodo == 4){
                numPeriodicidad = 60;
            }
            return numPeriodicidad;
	}

        public int obtenerIndicePeriodo(String periodo){
            int indice = 0;

            for(int i = 0 ; i<sis.neg.NegConstantes.TIPO_DE_NOMINA.length; i++){
                if(sis.neg.NegConstantes.TIPO_DE_NOMINA[i].equals(periodo)){
                    indice = i;

                }
            }

            return indice;
	}

    public static double obtenerDiasPeriodo(String periodicidad, double diasPorAnio) {
		if(periodicidad.equals("Semanal")) return 7;
		else if(periodicidad.equals("Catorcenal")) return 14;
		else if(periodicidad.equals("Quincenal")) return 15;
		else if(periodicidad.equals("Mensual")) return 30;
                else if(periodicidad.equals("Bimestral")) return 60;
		else return diasPorAnio;
	}
}
