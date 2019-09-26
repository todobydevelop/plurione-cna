package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;

public class NegVerificadorDispersion {
    Vector idParticipantes;
    Vector errroresDatos;
    Vector errroresColumnas;
    String mensaje = "";

    String columnasLiquidacion[] = {"CLAVE_PARTICIPANTE"};
    String columnasPrestamo[] = {"CLAVE_PARTICIPANTE","MONTO"};

    Hashtable participantes = null;


    String[] abcArray = {
        "@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
        "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    public double total = 0.0;

    public NegVerificadorDispersion() {
        idParticipantes = new Vector();
        errroresDatos = new Vector();
        errroresColumnas = new Vector();

    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo,String tipo,String plan) throws SQLException,NamingException,
		RemoteException {
        participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo,plan,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
        if("0".equals(tipo))
            verificaLiquidaciones(nombreArchivo, idGrupo, plan);
        else
            verificaPrestamos(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    public String muestraErrores() {
		String cad = "";
		if (errroresColumnas.size() > 0 || errroresDatos.size() > 0) {
			cad += "Errores en el Numero de Columnas: " + errroresColumnas.size() +
				"\n";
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

       private void verificaLiquidaciones(String nombreArchivo, int idGrupo, String plan) throws
		NamingException, SQLException {
        int i = 0;

        try { // Verificando Datos en el Archivo

            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;

            while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0; //columnas
				if(errroresDatos.size()>20){break;}
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if (!reglasCumplidas(s2, j,idGrupo,plan)) {
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                            "\t" + columnasLiquidacion[j] + "\tError : '" +
                            s2 + "'");
                    }
                    j++;
                }
                if (j != columnasLiquidacion.length) {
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

       private void verificaPrestamos(String nombreArchivo, int idGrupo, String plan) throws
		NamingException, SQLException {
        int i = 0;

        try { // Verificando Datos en el Archivo

            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;

            while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0; //columnas
				if(errroresDatos.size()>20){break;}
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if (!reglasCumplidasPrestamos(s2, j,idGrupo,plan)) {
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                            "\t" + columnasLiquidacion[j] + "\tError : '" +
                            s2 + "'");
                    }
                    j++;
                }
                if (j != columnasPrestamo.length) {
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

    public void verificaClaveParticipante(String s) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		
        if(!participantes.containsKey(s)){
            errroresDatos.addElement("El id: " + s + " no existe o no se encuentra activo.");
        }
    }

	public boolean reglasCumplidas(String s, int i,int idGrupo, String plan) {
		try {
			switch (i) {
                case 0:
					verificaClaveParticipante(s);
				break;
                default: break;
            }
		} catch (Exception e) {
            e.printStackTrace();
			return false;
		}
		return s.indexOf("'") <= -1;
	}

	public boolean reglasCumplidasPrestamos(String s, int i,int idGrupo, String plan) {
		try {
			switch (i) {
                case 0:
			verificaClaveParticipante(s);
				break;
                case 1:
			total += new Float(s).doubleValue();
				break;
                default: break;
            }
		} catch (Exception e) {
            e.printStackTrace();
			return false;
		}
		return s.indexOf("'") <= -1;
	}

}
