package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;

public class NegVerificadorIntereses {

	Vector idParticipantes;
	Vector errroresDatos;
	Vector errroresColumnas;
	String mensaje = "";
	String mensaje2 = "";
        String archivo = "";

	String nombreColumnas[] = {"IDPARTICIPANTE", "INTERESES EMPRESA", "INTERESES EMPLEADO","INTERESES EMPLEADO VOLUNTARIA","INTERESES DE PRESTAMO - REPARTIRLOS","INTERESES REPARTIDOS POR PRESTAMO","INTERESES DE PRESTAMO - SIN REPARTIR","ID PRESTAMO"};
	String columnasIntRetroactivos[] = {"Id Participante", "Fecha Anterior", "Fecha Nueva","Monto","Id Prestamo"};

        String[] abcArray = {
		"@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
		"O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
	public double total = 0.0;

	public NegVerificadorIntereses() {
		idParticipantes = new Vector();
		errroresDatos = new Vector();
		errroresColumnas = new Vector();
	}

	public String verificarNumeroCampos(String nombreArchivo,int idGrupo, String plan) throws SQLException,
		NamingException {
		verificaDatos(nombreArchivo,idGrupo,plan);
		mensaje = muestraErrores();
		return mensaje;
	}

    public String verificarMaximoAPrestar(String nombreArchivo,int idGrupo, String plan) throws SQLException,
		NamingException {
		verificaMaximoAPrestar(nombreArchivo,idGrupo,plan);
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

	private void verificaDatos(String nombreArchivo,int idGrupo, String plan) throws
		NamingException, SQLException {
		int i = 0;
		boolean flag = false;
		String s1 = "";
                int maximoCampos = 8;
                
                if(plan.equals("2")){
                    maximoCampos = 7;
                }
                
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			BufferedReader bufferedreader = new BufferedReader(filereader);
			String s4;
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				if(errroresDatos.size()>20){break;}
                                archivo+=s4+"\n";
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
					stringtokenizer.hasMoreTokens(); ) {
					String s2 = stringtokenizer.nextToken();
					if (!reglasCumplidas(s2, j, idGrupo, plan, parametros)) {
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
							"\t" + nombreColumnas[j] + "\tError : '" +
							s2 + "'");
					}
					j++;
				}
				if (j != maximoCampos) {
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

	private void verificaIntRetroactivos(String nombreArchivo,int idGrupo, String plan) throws
		NamingException, SQLException {
		int i = 0;
		boolean flag = false;
		String s1 = "";
		try {
			FileReader filereader = new FileReader(new File(nombreArchivo));
			BufferedReader bufferedreader = new BufferedReader(filereader);
			String s4;
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			while ( (s4 = bufferedreader.readLine()) != null) {
				int j = 0;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
					stringtokenizer.hasMoreTokens(); ) {
					String s2 = stringtokenizer.nextToken();
					if (!reglasIntRetroactivos(s2, j, idGrupo, plan, parametros)) {
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
							"\t" + nombreColumnas[j] + "\tError : '" +
							s2 + "'");
					}
					j++;
				}
				if (j != columnasIntRetroactivos.length) {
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

        private void verificaMaximoAPrestar(String nombreArchivo,int idGrupo, String plan) throws
		NamingException, SQLException {
		int i = 0;
		String s1 = "";
        String clave = "";
        Set claves = new HashSet();
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			BufferedReader bufferedreader = new BufferedReader(filereader);
			String s4;
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
					stringtokenizer.hasMoreTokens(); ) {
					String s2 = stringtokenizer.nextToken();

                    if (j == 0)
                    {
                        clave = s2.trim();
                        if (!claves.add(s2.trim())) {//Checar que la clave no este repetida
                            if (s2.length() > sis.neg.NegConstantes.MAX_LONGITUD_CLAVE_PARTICIPANTE)
                                errroresDatos.add("Fila #" + j + " : La clave del participante no debe ser mayor de " + sis.neg.NegConstantes.MAX_LONGITUD_CLAVE_PARTICIPANTE + " caracteres.");

                            if (errroresDatos.size() >= sis.neg.NegConstantes.MAXIMO_ERRORES_EN_VISTA)
                            {
                                errroresDatos.add(new String(">\t\tDEMASIADOS ERRORES PARA MOSTRARSE..."));
                                return;
                            }
                            errroresDatos.add("Fila #" + j + " : Clave del participante repetida.");
                        }
                    }

					if (!reglasCumplidasMaxPrestamo(s2, j, idGrupo, plan, parametros)) {
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
							"\t" + nombreColumnas[j] + "\tError : '" +
							s2 + "'");
					}
					j++;
				}
				if (j != 2) {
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

	public boolean reglasCumplidas(String s, int i, int idGrupo, String plan,Hashtable parametros) {
		try {
			switch (i) {
				case 0:
					//Selene21-05-07
				String numeroEmpleado	= (String)parametros.get("82");
				if(numeroEmpleado.equals("idParticipante"))
					verificaIdParticipante(s, idGrupo, plan);
				else
					verificaClaveParticipante(s, idGrupo, plan);
				break; // '\001'

				case 1:
					total += new Float(s).doubleValue();
					break; // '\003'
				case 2:
					total += new Float(s).doubleValue();
					break; // '\003'
				case 3:
					total += new Float(s).doubleValue();
					break; // '\003'
				case 4:
					total += new Float(s).doubleValue();
					break; // '\003'
				case 5:
				total += new Float(s).doubleValue();
				break; // '\003'

                                case 6:
				total += new Float(s).doubleValue();
				break; // '\003'

				default:	break;
				}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

    public boolean reglasIntRetroactivos(String s, int i, int idGrupo, String plan,Hashtable parametros) {
        try{
            switch (i){
                        case 0:
                            String numeroEmpleado	= (String)parametros.get("82");
                            if(numeroEmpleado.equals("idParticipante"))
                                verificaIdParticipante(s, idGrupo, plan);
                            else
                                verificaClaveParticipante(s, idGrupo, plan);
                            break;
			case 1:
					total += new Float(s).doubleValue();
					break;
				case 2:
					total += new Float(s).doubleValue();
					break;
				case 3:
					total += new Float(s).doubleValue();
					break;
				case 4:
					total += new Float(s).doubleValue();
					break;
				case 5:
				total += new Float(s).doubleValue();
				break;

                                case 6:
				total += new Float(s).doubleValue();
				break;

				default:	break;
				}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

	public boolean reglasCumplidasMaxPrestamo(String s, int i, int idGrupo, String plan,Hashtable parametros) {
		try {
			switch (i) {
				case 0:
				String numeroEmpleado	= (String)parametros.get("82");
				if(numeroEmpleado.equals("idParticipante"))
					verificaIdParticipante(s, idGrupo, plan);
				else
					verificaClaveParticipante(s, idGrupo, plan);
				break; // '\001'
				case 1:
					total += new Float(s).doubleValue();
					break; // '\003'
				default:	break;
				}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

    public String getArchivo() {
        return archivo;
    }
        
        
}
