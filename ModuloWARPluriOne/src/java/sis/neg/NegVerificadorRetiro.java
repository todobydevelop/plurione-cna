package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;

public class NegVerificadorRetiro {

    Vector idParticipantes;
    Vector errroresDatos;
    Vector errroresColumnas;
    String mensaje = "";

    String nombreColumnas[] = {"Id Participante", "Fecha", "Columna C", "Columna D", "Columna E", "Columna F", "Columna G",
                               "Columna H","Columna I","Columna J","Columna K",
                               "Columna L","Columna M","Columna N"};
    String[] abcArray = {
        "@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
        "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    public double total = 0.0;

    public NegVerificadorRetiro() {
        idParticipantes = new Vector();
        errroresDatos = new Vector();
        errroresColumnas = new Vector();
   }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo, String plan) throws SQLException, NamingException {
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

    private void verificaDatos(String nombreArchivo, int idGrupo, String plan) throws NamingException, SQLException {
    
        int i = 0;

        try {
            
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numeroEmpleado = (String)parametros.get("82");

            while((s4 = bufferedreader.readLine()) != null){

                int j = 0;
                
                if(errroresDatos.size()>20){break;}
                
                for(StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens(); ){
                    String s2 = stringtokenizer.nextToken();
                    
                    if(!reglasCumplidas(s2, j,idGrupo,plan,numeroEmpleado)){
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas[j] + "\tError : '" + s2 + "'");
                    }
                    j++;
                }
                if(j != nombreColumnas.length){
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de campos !");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }

        for (int l = 0; l < idParticipantes.size(); l++){
            String s5 = (String) idParticipantes.elementAt(l);
            for (int j1=0; j1<idParticipantes.size(); j1++){
                if(l != j1){
                    String s7 = (String) idParticipantes.elementAt(j1);
                    if(s5.equals(s7)){
                        errroresDatos.addElement("> " + abcArray[2] + " , " + (l + 1) + "\tParticipante repetido: '" + s5 + "'");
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

    private void verificaFecha(String s) throws Exception {
        Date fechaActual = new Date();
        String fechaDiaMesAnio = HerramientasFecha.fechaDiaMesAnio(fechaActual);
        String anioFechaActual = fechaDiaMesAnio.substring(6);

        String s2 = s.substring(0, s.indexOf('/'));
        String s1 = s.substring(s.indexOf('/') + 1);
        String s3 = s1.substring(0, s1.indexOf('/'));
        s1 = s1.substring(s1.indexOf('/') + 1);
		String s4 = s1;

        int j = Integer.parseInt(s2);  //mes
        int i = Integer.parseInt(s3);  //dia
        int k = Integer.parseInt(s4);  //anio

        if (k < Integer.parseInt(anioFechaActual)) {
            throw new Exception("anio " + s4);
        }

        if (i < 1 || i > 12) {
                byte byte0;
                if (i == 1) {
                    byte0 = 31;
                }
                if (i == 2) {

                    if ( (new GregorianCalendar()).isLeapYear(k)) {
                        byte0 = 29;
                    } else {
                        byte0 = 28;
                    }
                }
                if (i == 3) {
                    byte0 = 31;
                }
                if (i == 4) {
                    byte0 = 30;
                }
                if (i == 5) {
                    byte0 = 31;
                }
                if (i == 6) {
                    byte0 = 30;
                }
                if (i == 7) {
                    byte0 = 31;
                }
                if (i == 8) {
                    byte0 = 31;
                }
                if (i == 9) {
                    byte0 = 30;
                }
                if (i == 10) {
                    byte0 = 31;
                }
                if (i == 11) {
                    byte0 = 30;
                }
                if (i == 12) {
                    byte0 = 31;
                }
                throw new Exception("mes " + s2);
            }


            if (j < 1 || j > 31) {
                throw new Exception("dia " + s3);
            } else {
                return;
            }
    }


    public double obtenTotal() {return total;
    }

    public boolean reglasCumplidas(String s, int i,int idGrupo, String plan, String numeroEmpleado) {

        try{
            switch (i){

                case 0:
                            if(numeroEmpleado.equals("idParticipante"))
                                verificaIdParticipante(s,idGrupo,plan);
                            else
                                verificaClaveParticipante(s,idGrupo,plan);
				break;
                case 1:
                            verificaFecha(s);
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
                case 7:
                            total += new Float(s).doubleValue();
                            break;
                case 8:
                            total += new Float(s).doubleValue();
                            break;
                case 9:
                            total += new Float(s).doubleValue();
                            break;
                case 10:
                            total += new Float(s).doubleValue();
                            break;
                case 11:
                            total += new Float(s).doubleValue();
                            break;
                case 12:
                            total += new Float(s).doubleValue();
                            break;
                case 13:
                            total += new Float(s).doubleValue();
                            break;
            }
        }catch (Exception e){
            return false;
	}
	return s.indexOf("'") <= -1;
    }


}
