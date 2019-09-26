package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;

public class NegVerificadorLiquidacion {
    Vector idParticipantes;
    Vector errroresDatos;
    Vector errroresColumnas;
    String mensaje = "";

    String nombreColumnas[] = {
        "TIPO","IDPARTICIPANTE", "FECHA", "MONTO", "TIPO LIQUIDACION", "COBRAR COMISION"};
    String nombreColumnasPP[] = {
        "IDPARTICIPANTE","TIPO LIQUIDACION", "COBRAR COMISION"};
    String[] abcArray = {
        "@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
        "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    public double total = 0.0;

    public NegVerificadorLiquidacion() {
        idParticipantes = new Vector();
        errroresDatos = new Vector();
        errroresColumnas = new Vector();

    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo,String plan) throws SQLException,
		NamingException {
        if("2".equals(plan))
            verificaDatosPP(nombreArchivo, idGrupo);
        else
            verificaDatos(nombreArchivo, idGrupo,plan);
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

    private void verificaDatos(String nombreArchivo, int idGrupo,String plan) throws
		NamingException, SQLException {
        int i = 0;
        boolean flag = false;
        String s1 = "";
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String s4;
            while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
				if(errroresDatos.size()>20){break;}
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if (!reglasCumplidas(s2, j,idGrupo,plan,parametros)) {
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                            "\t" + nombreColumnas[j] + "\tError : '" +
                            s2 + "'");
                    }
                    j++;
                }
                if (j != 6) {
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

    private void verificaDatosPP(String nombreArchivo, int idGrupo) throws
		NamingException, SQLException {
        int i = 0;
        boolean flag = false;
        String s1 = "";
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
			Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String s4;
            while ( (s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
				if(errroresDatos.size()>20){break;}
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if (!reglasCumplidasPP(s2, j,idGrupo,parametros)) {
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                            "\t" + nombreColumnas[j] + "\tError : '" +
                            s2 + "'");
                    }
                    j++;
                }
                if (j != nombreColumnasPP.length) {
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


    public double obtenTotal() {return total;
    }

    public void verificaTipo(String s) throws NamingException,
        SQLException {
        if((s.equals("0") || s.equals("1"))){

        }else{
			errroresDatos.addElement("El tipo " + s + " no existe.");
		}
    }
	// Demian 28 - mayo - 2007
	public void verificaTipoLiquidacion(String s,Hashtable parametros) throws NamingException,
		SQLException {

		int tipoBaja=Integer.parseInt(s);


		if(((String)parametros.get("59")).equals("4")){ // FONAC
			if (tipoBaja==3 || ((tipoBaja >= 301) && (tipoBaja <=309))){
				// PARAMETRO ACEPTADO
					//System.out.println(tipoBaja);
			}else{
				errroresDatos.addElement("El tipo " + s + " no pertenece al Plan FONAC ");
			}
		}

		if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ // fONAC
			if ((tipoBaja==3) || (tipoBaja == 310) || (tipoBaja == 312) || (tipoBaja==313) ){
				// PARAMETRO ACEPTADO
					//System.out.println(tipoBaja);
			}else{
				errroresDatos.addElement("El tipo " + s + " no pertenece al Plan Caja de Ahorro Multiplan ");
			}
		}

}

	public void verificaAplicacion(String s) throws NamingException,
		SQLException {
		if((s.equals("Si") || s.equals("No"))){

		}else{
			errroresDatos.addElement("El parametro " + s + " no es valido.");
		}
    }

	//Selene21-05-07
	public void verificaIdParticipante(String s,int idGrupo, String plan) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		idParticipantes.addElement(s);
		boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipanteActivo(s,null);
		if(!existe)errroresDatos.addElement("El id: " + s + " no existe o no se encuentra activo.");
	}
	//
	//Selene21-05-07
	public void verificaClaveParticipante(String s,int idGrupo, String plan) throws NamingException,
		SQLException, NumberFormatException, RemoteException {
		idParticipantes.addElement(s);
		boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClaveParticipanteActivo(s, idGrupo,plan,null);
		if(!existe)errroresDatos.addElement("La clave: " + s + " no existe o no se encuentra activa.");
	}
	//

	public boolean reglasCumplidas(String s, int i,int idGrupo,String plan, Hashtable parametros) {
		try {
			switch (i) {
			case 0:
				verificaTipo(s);
				break; // '\001'
			case 1:
				//Selene21-05-07
				String numeroEmpleado	= (String)parametros.get("82");
				if(numeroEmpleado.equals("idParticipante"))
					verificaIdParticipante(s, idGrupo, plan);
				else
					verificaClaveParticipante(s, idGrupo, plan);
				break; // '\001'
			case 3:
				total += new Float(s).doubleValue();
				break; // '\003'
			case 4:
				verificaTipoLiquidacion(s,parametros);
				break; // '\003'
			case 5:
				verificaAplicacion(s); // aplica comisiones o no
				break; // '\003'
			default : break;
			}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

    public boolean reglasCumplidasPP(String s, int i,int idGrupo, Hashtable parametros) {
		try {
			switch (i) {
			case 0:
				String numeroEmpleado	= (String)parametros.get("82");
				if(numeroEmpleado.equals("idParticipante"))
					verificaIdParticipante(s, idGrupo, "2");
				else
					verificaClaveParticipante(s, idGrupo, "2");
				break; 
			case 1:
				verificaTipoLiquidacion(s,parametros);
				break; // '\003'
			case 2:
				verificaAplicacion(s); // aplica comisiones o no
				break; // '\003'
			default : break;
			}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}
}
