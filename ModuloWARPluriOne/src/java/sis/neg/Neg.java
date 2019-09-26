package sis.neg;

import java.util.*;

public class Neg{
	public Neg(){}

	public static String formaUTF8(String s){
		String out = null;
		try{
			if(s == null){
				return null;
			}
			out = new String(s.getBytes("ISO-8859-1"),"UTF-8");
		}
		catch(java.io.UnsupportedEncodingException e){
			return null;
		}
		return out;
	}

	public static String formato(String s){
		String out = null;
		try{
			if(s == null){
				return null;
			}
			out = new String(s.getBytes("ISO-8859-1"),"UTF-8");
		}
		catch(java.io.UnsupportedEncodingException e){
			return null;
		}
		return out;
	}

	public static String desformato(String s){
		String out = null;
		try{
			if(s == null){
				return null;
			}
			out = new String(s.getBytes("UTF-8"),"ISO-8859-1");
		}
		catch(java.io.UnsupportedEncodingException e){
			return null;
		}
		return out;
	}

	public static long fechaRecorta(String fecha){
		int ind1 = fecha.indexOf("/");
		int ind2 = fecha.substring(ind1 + 1).indexOf("/") + ind1 + 1;

		Calendar cal = Calendar.getInstance();
		int dia = Integer.parseInt(fecha.substring(0,ind1));
		int mes = Integer.parseInt(fecha.substring(ind1 + 1,ind2));
		int yea = Integer.parseInt(fecha.substring(ind2 + 1));

		cal.set(yea,mes - 1,dia,0,0,0);
		//System.out.println(yea + " " + (mes + 1) + " " + dia);
		return(cal.getTimeInMillis() / 1000) * 1000;
	}

	public static long fechaRecorta(String fecha,String horaEnt,String minutosEnt){
		int ind1 = fecha.indexOf("/");
		int ind2 = fecha.substring(ind1 + 1).indexOf("/") + ind1 + 1;

		Calendar cal = Calendar.getInstance();
		int dia = Integer.parseInt(fecha.substring(0,ind1));
		int mes = Integer.parseInt(fecha.substring(ind1 + 1,ind2));
		int yea = Integer.parseInt(fecha.substring(ind2 + 1));

		if(horaEnt == null){
			horaEnt = "0";
		}
		if(minutosEnt == null){
			minutosEnt = "0";
		}

		int hora = Integer.parseInt(horaEnt);
		int minutos = Integer.parseInt(minutosEnt);

		cal.set(yea,mes - 1,dia,hora,minutos,0);
		//System.out.println(yea + " " + (mes + 1) + " " + dia);
		return(cal.getTimeInMillis() / 1000) * 1000;
	}

	public static void main(String args[]){

		//System.out.println(formato(";ÃÃ±"));
	}
}
