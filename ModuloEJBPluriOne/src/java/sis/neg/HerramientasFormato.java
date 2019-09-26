package sis.neg;

import java.text.*;
import java.util.*;

/**
 * Creada para : El formateo Numerico  y de Cadenas
 */
public class HerramientasFormato {
	public static final int Pronombre = 1;
	public static final int DetMasculino = 2;
	public static final int DetFemenino = 3;


	private static String[] nombresIrregulares = {
												 "", "uno", "dos", "tres",
												 "cuatro",
												 "cinco", "seis", "siete",
												 "ocho", "nueve",
												 "diez", "once", "doce",
												 "trece", "catorce",
												 "quince", "dieciseis",
												 "diecisiete", "dieciocho",
												 "diecinueve",
												 "veinte", "veintiuno",
												 "veintidos", "veintitres",
												 "veinticuatro",
												 "veinticinco", "veintiseis",
												 "veintisiete", "veintiocho",
												 "veintinueve"};

	private static String[] decenas = {"", "", "", "treinta", "cuarenta",
									  "cincuenta",
									  "sesenta", "setenta", "ochenta",
									  "noventa"};

	private static String[] centenas = {"", "", "doscient", "trescient",
									   "cuatrocient",
									   "quinient", "seiscient", "setecient",
									   "ochocient", "novecient"};

	private static String[] nombreMillonesSingular = {"", "millon", "billon",
		"trillon", "cuatrillon"};
	private static String[] nombreMillonesPlural = {"", "millones", "billones",
		"trillones", "cuatrillones"};

	/** Define el Formato de la cadena entrada  y un Patron
	 *	como mascara para el  Formato  */
	static String aFormatear(String patron, String num) {
		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern(patron);
		return df.format(Double.parseDouble(num)); // Convierte la Cadena a Doble
	}

	/** Validacion de Cadenas Vacias  */
	public static String aCadenas(String cadena) {
		if (cadena.length() < 1) {
			return "     ";
		} else {
			return cadena;
		}
	}

	public static String formatoNumero(double numero) {
		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");
		return df.format(numero);
	}
        public static String formatoNumeroS$(double numero) {
		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("###,###,###,##0.00");
		return df.format(numero);
	}
        public static String formatoNumeroS$SFormato(double numero) {
		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("##0.00");
		return df.format(numero);
	}

	/** Validacion de Numero Moneda  */
	public static String aMoneda(String num) {
		if (num.length() == 0 | num.indexOf("   ") > -1) {
			return aFormatear("$###,###,###,##0.00", "0 ");
		} else {
			return aFormatear("$###,###,###,##0.00", num);
		}
	}

	/** Validacion de Numero Decimal  */
	public static String aDecimal(String num) {
		if (num.length() == 0 | num.indexOf("   ") > -1) {
			return aFormatear("   ### ,### ,### ,##0.00#####", "0 ");
		} else {
			return aFormatear("   ### ,### ,### ,##0.00#####", num);
		}
	}

	/** Validacion de Numero   */
	public static String aNumero(String num) {
		if (num.length() == 0 | num.indexOf("   ") > -1) {
			return aFormatear("   ### ,### ,### ,##0.00", "0 ");
		} else {
			return aFormatear("   ### ,### ,### ,##0.00", num);
		}
	}

	/** Validacion de Numero   */
	public static String aEntero(String num) {
		if (num.length() == 0 | num.indexOf("   ") > -1) {
			return aFormatear("   ### ,### ,### ,##0", "0 ");
		} else {
			return aFormatear("   ### ,### ,### ,##0", num);
		}
	}

	/** Validacion de Cadenas   */
	public String aCadena(String cad) {
		return aCadenas(cad);
	}

	/**Metodo para quitar el error  de StringTokeneizer cuando NO SE ENCUENTRAN VALORES ENTRE LOS '|' PIPE  */
	public static String quitaErrorPipe(String cad) {
		while (cad.lastIndexOf("| |") > -1) {
			int a = cad.lastIndexOf("| |");
			cad = cad.substring(0, (a + 1)) + " - - - " +
				cad.substring( (a + 1), cad.length());
		} while (cad.lastIndexOf("||") > -1) {
			int a = cad.lastIndexOf("||");
			cad = cad.substring(0, (a + 1)) + " - - - " +
				cad.substring( (a + 1), cad.length());
		}
		return cad;
	}
	private static String Convierte1(int i, int t)
	   {
		   String r;
		   if ( (i==1) && (t==DetMasculino))
		   {
			   r="un";
		   }
		   else if ( (i==1) && (t==DetFemenino))
		   {
			   r="una";
		   }
		   else
		   {
			   r=nombresIrregulares[i];
		   }
		   return r;
	   }//Convierte1


	   private static String Convierte2(int i, int t)
	   {
		   StringBuffer r=new StringBuffer();
		   if (i <= 9)
		   {
			   r.append(Convierte1(i,t));
		   }
		   else if (i==21 && t!=Pronombre)
		   {
			   if (t == DetMasculino)
			   {
				   r.append("veintiun");
			   }
			   else
			   {
				   r.append("veintiuna");
			   }
		   }
		   else if (i >= 10 && i <= 29)
		   {
			   r.append(nombresIrregulares[i]);
		   }
		   else
		   {
			   r.append(decenas[i/10]);
			   if (i % 10 != 0)
			   {
				   r.append(" y ");
				   r.append(Convierte1(i%10, t));
			   }
		   }
		   return r.toString();
	   }//Convierte2

	   private static String Convierte3(int i, int t)
	   {
		   StringBuffer r=new StringBuffer();
		   if (i <= 99)
		   {
			   r.append(Convierte2(i, t));
		   }
		   else if (i == 100)
		   {
			   r.append("cien");
		   }
		   else
		   {
			   if (i >= 101 && i <= 199)
			   {
				   r.append("ciento");
			   }
			   else
			   {
				   r.append(centenas[i / 100]);
				   r.append(t == DetFemenino ? "as" : "os");
			   }
			   if (i % 100 > 0)
			   {
				   r.append(" ");
				   r.append(Convierte2(i % 100, t));
			   }
		   }
		   return r.toString();
	   } //Convierte3

	   private static String Convierte6(int i, int t)
	   {
		   StringBuffer r=new StringBuffer();
		   int tresPrimeros = i / 1000;
		   int tresUltimos = i % 1000;
		   if (tresPrimeros==1)
		   {
			   r.append("mil");
		   }
		   else if (tresPrimeros >= 2)
		   {
			   if (t==Pronombre)
				   r.append(Convierte3(tresPrimeros, DetMasculino));
			   else
				   r.append(Convierte3(tresPrimeros, t));
			   r.append(" mil");
		   }

		   if (tresUltimos > 0)
		   {
			   if (tresPrimeros > 0)
			   {
				   r.append(" ");
			   }
			   r.append(Convierte3(tresUltimos,t));
		   }
		   return r.toString();
	   }

	   private static boolean EsNumero(String s)
	   {
		   boolean resultado = true;
		   int contador=0;
		   int longitud=s.length();
		   while (resultado && contador<longitud)
		   {
			   if (s.charAt(contador) < '0' || s.charAt(contador) > '9')
			   {
				   resultado = false;
			   }
			   contador++;
		   }
		   return resultado;
	   }

	   private static String ConvierteTodo(String s, int t)
	   {
		   StringBuffer resultado=new StringBuffer();
		   int cuenta = s.length();
		   int cuentamillones = 0;
		   while (cuenta > 0)
		   {
			   int inicio = (cuenta - 6 >= 0) ? (cuenta - 6) : 0;
			   int longitud = (6 > cuenta) ? cuenta : 6;
			   String stemp = s.substring(inicio, inicio+longitud);
			   //System.out.println(stemp);
			   int i6 = Integer.parseInt(stemp);
			   if (cuentamillones > 0 && i6>0)
			   {
				   if (resultado.length() > 0)
				   {
					   resultado.insert(0, " ");
				   }
				   if (i6 > 1)
				   {
					   resultado.insert(0, nombreMillonesPlural[cuentamillones]);
				   }
				   else
				   {
					   resultado.insert(0, nombreMillonesSingular[cuentamillones]);
				   }
				   resultado.insert(0, " ");
			   }
			   resultado.insert(0, Convierte6(i6, t));
			   if (cuentamillones == 0)
			   {
				   t = DetMasculino;
			   }
			   cuentamillones++;
			   cuenta -= 6;
		   };
		   return resultado.toString();
	   }

	   public static String Convierte(String s, int t)
	   {
		   String resultado="";
		   s = s.trim();
		   if (s.length() > 30)
		   {
			   resultado = "Demasiado grande. Llego hasta 30 cifras";
		   }
		   else if (!EsNumero(s))
		   {
			   resultado = "La cadena no esta formada solo por numeros";
		   }
		   else
		   {
			   resultado = ConvierteTodo(s, t);
		   }
		   return resultado;
	   }


	public static void main(String[] args) {
		/*	System.out.println("\n\t-->" + new HerrFormato().aMoneda( "0000345.997956") );
		 System.out.println("\n\t-->" + new HerrFormato().aMoneda ( "001200345" ) );
		 System.out.println("\n\t-->" + new HerrFormato().aMoneda ( "801200345" ) );
		 System.out.println("\n\t-->" + new HerrFormato().aMoneda ( "10000345.997956" ) );
		 System.out.println("\n\t-->" + new HerrFormato().aDecimal( "0000345.997956" ) );
		 System.out.println("\n\t-->" + new HerrFormato().aEntero ( "0000345.997956" ) );
		 System.out.println("\n\t-->" + new HerrFormato().aCadena ( ".997956" ) );
		 System.out.println("\n\t-->" + new HerrFormato().aCadena ( "" ) );
		 */
		/*	String     cad = "111|        |3  33|44||66||888||00| |888|r|00";
		 System.out.println("\noriginal   -->\t"+ cad);
		 HerramientasFormato  x = new HerramientasFormato();
		 System.out.println("\ncortada     -->\t"+ x.quitaErrorPipe(cad) );
		 */
	}

}
