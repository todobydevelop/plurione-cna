package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;

public class NegVerificadorPrepago {

	Vector idParticipantes;
        Vector idPrestamos;
	Vector errroresDatos;
	Vector errroresColumnas;
	String mensaje = "";

	String nombreColumnas[] = {"IDPARTICIPANTE", "FECHA", "MONTOCAPITAL","MONTOINTERESES"};
        String nombreColumnasRetroactivos[] = {"IDPARTICIPANTE", "FECHA PREPAGO", "MONTOCAPITAL","MONTOINTERESES","NUEVA FECHA"};
	String[] abcArray = {
		"@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
		"O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
	public double total = 0.0;

	public NegVerificadorPrepago() {
		idParticipantes = new Vector();
                idPrestamos = new Vector();
		errroresDatos = new Vector();
		errroresColumnas = new Vector();

	}

	public String verificarNumeroCampos(String nombreArchivo,int idGrupo, String plan, int esSegmentado) throws SQLException,
		NamingException {
                if(esSegmentado==0){
                    verificaDatos(nombreArchivo,idGrupo,plan);
                }else{
                    verificaDatos2(nombreArchivo,idGrupo,plan);
                }
                mensaje = muestraErrores();
		return mensaje;
	}

    public String verificarNumeroCamposRetroactivos(String nombreArchivo,int idGrupo, String plan, int esSegmentado) throws SQLException,NamingException {
        verificaDatosRetroactivos(nombreArchivo,idGrupo,plan);
        mensaje = muestraErrores();
	return mensaje;
    }

	public String muestraErrores() {
		String cad = "";
		if (errroresColumnas.size() > 0 || errroresDatos.size() > 0) {
			cad += "Errores en el Numero de Columnas: " + errroresColumnas.size() + "\n";
			for (int i = 0; i < errroresColumnas.size(); i++) {
				cad += (String) errroresColumnas.elementAt(i) + "\n";
			}
			cad += "\n";
			cad += "Errores en Datos: " + errroresDatos.size() + "\n";
			for (int j = 0; j < errroresDatos.size(); j++) {
				cad += (String) errroresDatos.elementAt(j) + "\n";
			}
		}
		return cad;
	}

    private void verificaDatosRetroactivos(String nombreArchivo,int idGrupo, String plan) throws NamingException, SQLException{
        int i = 0;
	boolean flag = false;
	String s1 = "";

        try{ // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);//Selene22-05-07
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            while((s4 = bufferedreader.readLine()) != null){ // s4  Toma el renglon completo
                int j = 0;
		if(errroresDatos.size()>20){break;}

                for(StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");stringtokenizer.hasMoreTokens(); ){
                    String s2 = stringtokenizer.nextToken();
                    if(!reglasCumplidasRetroactivas(s2, j, idGrupo, plan,parametros)){
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
			"\t" + nombreColumnas[j] + "\tError : '" +
			s2 + "'");
                    }
                    j++;
		}
		if (j != nombreColumnasRetroactivos.length){
					errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Numero de  campos !");
				}
				i++;
			}
			bufferedreader.close();
			filereader.close();
		} catch (IOException ioexception) {
			ioexception.printStackTrace();
		}

		for (int l = 0; l < idParticipantes.size(); l++) {
			String s5 = (String) idParticipantes.elementAt(l);
			for (int j1 = 0; j1 < idParticipantes.size(); j1++) {
				if (l != j1) {
					String s7 = (String) idParticipantes.elementAt(j1);
					if (s5.equals(s7)) {
						errroresDatos.addElement("> " + abcArray[2] + " , " + (l + 1) +
							"\tPARTICIPANTE REPETIDO repetido: '" + s5 + "'");
					}
				}
			}
		}
	}


	private void verificaDatos(String nombreArchivo,int idGrupo, String plan) throws
		NamingException, SQLException {
		int i = 0;
		boolean flag = false;
		String s1 = "";
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);//Selene22-05-07
			BufferedReader bufferedreader = new BufferedReader(filereader);
			String s4;
			while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
					stringtokenizer.hasMoreTokens(); ) {
					String s2 = stringtokenizer.nextToken();
					if (!reglasCumplidas(s2, j, idGrupo, plan,parametros)) {
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
							"\t" + nombreColumnas[j] + "\tError : '" +
							s2 + "'");
					}
					j++;
				}
				if (j != 4) {
					errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Numero de  campos !");
				}
				i++;
			}
			bufferedreader.close();
			filereader.close();
		} catch (IOException ioexception) {
			ioexception.printStackTrace();
		}

		for (int l = 0; l < idParticipantes.size(); l++) {
			String s5 = (String) idParticipantes.elementAt(l);
			for (int j1 = 0; j1 < idParticipantes.size(); j1++) {
				if (l != j1) {
					String s7 = (String) idParticipantes.elementAt(j1);
					if (s5.equals(s7)) {
						errroresDatos.addElement("> " + abcArray[2] + " , " + (l + 1) +
							"\tPARTICIPANTE REPETIDO repetido: '" + s5 + "'");
					}
				}
			}
		}
	}

	private void verificaDatos2(String nombreArchivo,int idGrupo, String plan) throws
		NamingException, SQLException {
		int i = 0;
		boolean flag = false;
		String s1 = "";
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);//Selene22-05-07
			BufferedReader bufferedreader = new BufferedReader(filereader);
			String s4;
			while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
					stringtokenizer.hasMoreTokens(); ) {
					String s2 = stringtokenizer.nextToken();
					if (!reglasCumplidas2(s2, j, idGrupo, plan,parametros)) {
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
							"\t" + nombreColumnas[j] + "\tError : '" +
							s2 + "'");
					}
					j++;
				}
				if (j != 5) {
					errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Numero de  campos !");
				}
				i++;
			}
			bufferedreader.close();
			filereader.close();
		} catch (IOException ioexception) {
			ioexception.printStackTrace();
		}

                for (int l = 0; l < idPrestamos.size(); l++) {
			String s5 = (String) idPrestamos.elementAt(l);
			for (int j1 = 0; j1 < idPrestamos.size(); j1++) {
				if (l != j1) {
					String s7 = (String) idPrestamos.elementAt(j1);
					if (s5.equals(s7)) {
						errroresDatos.addElement("> " + abcArray[2] + " , " + (l + 1) +
							"\tID PRESTAMO REPETIDO repetido: '" + s5 + "'");
					}
				}
			}
		}

	}

	public void verificaIdParticipante(String s,int idGrupo,String plan) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		idParticipantes.addElement(s);
		boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteActivo(s,null);
		if(!existe)errroresDatos.addElement("El id: " + s + " no existe o no se encuentra activo.");
	}

	public void verificaClaveParticipante(String s,int idGrupo, String plan) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		idParticipantes.addElement(s);
		boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClaveParticipanteActivo(s, idGrupo,plan,null);
		if(!existe)errroresDatos.addElement("La clave: " + s + " no existe o no se encuentra activa.");
	}

	public double obtenTotal() {return total;
	}

    public boolean reglasCumplidasRetroactivas(String s, int i, int idGrupo, String plan, Hashtable parametros) {
        try{
            switch (i){
                        case 0:
                                String numeroEmpleado	= (String)parametros.get("82");
                                if(numeroEmpleado.equals("idParticipante"))
                                    verificaIdParticipante(s,idGrupo,plan);
				else
                                    verificaClaveParticipante(s,idGrupo,plan);
				break;
                        case 1:
                                if(sis.neg.HerramientasFecha.verificaFecha(s) == false){
                                    errroresDatos.addElement("La fecha inicicial : " + s + " del renglon " + i + " no es valida.");
                                }
				break;
			case 2:
                                total += new Float(s).doubleValue();
				break;
                        case 3:
                                total += new Float(s).doubleValue();
				break;
                        case 4:
				if(sis.neg.HerramientasFecha.verificaFecha(s) == false){
                                    errroresDatos.addElement("La fecha nueva : " + s + " del renglon " + i + " no es valida.");
                                }
				break;
                        default:	break;
                    }
        }catch (Exception e){
            return false;
	}
	return s.indexOf("'") <= -1;
    }

	public boolean reglasCumplidas(String s, int i, int idGrupo, String plan, Hashtable parametros) {
		try {
			switch (i) {
				case 0:
					String numeroEmpleado	= (String)parametros.get("82");
					if(numeroEmpleado.equals("idParticipante"))
						verificaIdParticipante(s,idGrupo,plan);
					else
						verificaClaveParticipante(s,idGrupo,plan);

					break; // '\001'
				case 2:
					total += new Float(s).doubleValue();
					break; // '\003'
				case 3:
					total += new Float(s).doubleValue();
					break; // '\003'
				default:	break;
				}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

        	public boolean reglasCumplidas2(String s, int i, int idGrupo, String plan, Hashtable parametros) {
		try {
			switch (i) {
				case 0:
					String numeroEmpleado	= (String)parametros.get("82");
					if(numeroEmpleado.equals("idParticipante"))
						verificaIdParticipante(s,idGrupo,plan);
					else
						verificaClaveParticipante(s,idGrupo,plan);

					break; // '\001'
				case 2:
					total += new Float(s).doubleValue();
					break; // '\003'
				case 3:
					total += new Float(s).doubleValue();
					break; // '\003'
                                case 4:
					total += new Integer(s).intValue();
                                        if(!s.equals("0")){
                                            idPrestamos.addElement(s);
                                        }
					break; // '\003'
				default:	break;
				}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

}
