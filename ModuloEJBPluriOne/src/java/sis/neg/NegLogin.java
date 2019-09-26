package sis.neg;

import java.lang.String;
import java.util.*;

public class NegLogin {

	/*****************************************************/
	/* Obtiene el login de un empleado en particular */
	/****************************************************/
	public static String generaLoginParticipante(String idUsuario, String nombre, int idEmpresa) {
		String cadena = nombre.toUpperCase();
        cadena = cadena.replaceAll("Ñ", "");
		StringTokenizer token1;
		String cad1;
		token1 = new StringTokenizer(cadena, " ");
		int numTokens = token1.countTokens();
		cad1 = token1.nextToken();
		if (cad1.length() < 4) {
			if (numTokens > 1) {
				cad1 = token1.nextToken();
			}
			{
				if (cad1.length() < 4) {
					if (numTokens > 2) {
						cad1 = token1.nextToken();
					}
				}
			}
		}
        Random ran = new Random();
		return (cad1 +  idUsuario + ran.nextInt(10) + cadena.substring(cadena.length()-1,cadena.length())).trim() ;
	}

	public static String generaLoginGrupo(String nombreGrupo, int idGrupo){
		int count=0;
		Random rnd=new Random();
		String loginGrupo=nombreGrupo.toUpperCase();
		StringTokenizer token1;
		String cad1="";
		String logon="";

		token1 = new StringTokenizer(loginGrupo, " ");
		int numTokens = token1.countTokens();

		while(token1.hasMoreElements()){
		cad1 = token1.nextToken();
			if (numTokens==1){
					if (cad1.length()>=4 ){
						cad1=cad1.substring(0,4);
						logon=cad1;
						break;

					}else{
						cad1=cad1.substring(0,2);
						logon=cad1;
						break;
						}
			}
			if (cad1.length()>=3 ){
			cad1=cad1.substring(0,3);
			}else{
			cad1=cad1.substring(0,1) + "AD";
			}
		logon+=cad1;
		}


		logon+= (int) (Math.random() * 1000);

                if(logon.length() >= 4){
                    logon = (logon.substring(0,4)) + idGrupo;
                }else{
                    logon += idGrupo;
                }

		return logon;

	}

}
