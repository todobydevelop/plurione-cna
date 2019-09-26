package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;
import java.sql.Array;
import sis.dat.DatDescripcion;
import sis.dat.DatInformacionPagos;
import sis.dat.DatInformacionTasa;
import sis.obj.ObjClasificacion;

public class NegVerificadorClasificacion {

    Set idParticipantes = new HashSet();

    Vector errroresDatos;
    Vector errroresColumnas;
    ArrayList datosAGuardar = new ArrayList();
    Hashtable infoParticipantes;
    Set codigoRegion = new HashSet();
    Set codigoSucursal = new HashSet();
    Set codigoNomina = new HashSet();
    Hashtable idClasificacion;

    String mensaje = "";

    String nombreColumnas[] = {
        "CODIGO REGION", "NOMBRE REGION", "CODIGO SUCURSAL", "NOMBRE SUCURSAL", "CODIGO NOMINA", "TASA"};

   
    String[] abcArray = {
        "@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
        "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    public double total = 0.0;

    public NegVerificadorClasificacion() {
        codigoRegion = new HashSet();
        codigoSucursal = new HashSet();
        codigoNomina = new HashSet();
        idParticipantes = new HashSet();
        errroresDatos = new Vector();
        errroresColumnas = new Vector();

    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo, String plan) throws SQLException,
            NamingException,
            RemoteException {
        verificaDatos(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    

    public String muestraErrores() {
        String cad = "";
        if (errroresColumnas.size() > 0 || errroresDatos.size() > 0) {
            cad += "Errores en el Número de Columnas: " + errroresColumnas.size() + 1 + "\n";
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

    private void verificaDatos(String nombreArchivo, int idGrupo, String plan) throws NamingException, SQLException, RemoteException {
        int i = 0;
        boolean flag = false;
       
        String identificador = "";
        idParticipantes = new HashSet();

        try {
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            identificador = (String) parametros.get("82");

            if (identificador.equals("idParticipante")) {
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporId(idGrupo, plan);
            } else {
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);
            }

            while ((s4 = bufferedreader.readLine()) != null) {
                String[] codigos = s4.split(",");

                int j = 0;
                if (errroresDatos.size() > 20) {
                    break;
                }
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                        stringtokenizer.hasMoreTokens();) {
                    String s2 = stringtokenizer.nextToken();
                    if (!reglasCumplidas(s2, j, idGrupo, plan, identificador)) {
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                + "\t" + nombreColumnas[j] + "\tError : '"
                                + s2 + "'");
                    }
                    j++;
                }

                if (j != 6) {
                    errroresColumnas.addElement("> " + (i + 1)
                            + "\tRenglon con error en Número de campos !");
                }
                if (codigos[0].equals(codigos[2]) && codigos[0].equals(codigos[4])
                        && codigos[2].equals(codigos[0]) && codigos[2].equals(codigos[4])
                        && codigos[4].equals(codigos[0]) && codigos[4].equals(codigos[2])) {
                    errroresColumnas.addElement("Códigos Repetidos en una misma Clasificación" + "\n" + "Los códigos de Región,Sucursal y Nómina deben ser distintos");
                }
                
                ObjClasificacion arrayObjetos[] = new ObjClasificacion[3];
                //Objeto Para Region
                ObjClasificacion objClasificionRegion = new ObjClasificacion();
                objClasificionRegion.setCodigo(codigos[0]);
                objClasificionRegion.setDescripcion(codigos[1]);
                arrayObjetos[0] = objClasificionRegion;
                //Objeto Para Sucursal
                ObjClasificacion objClasificionSucursal = new ObjClasificacion();
                objClasificionSucursal.setCodigo(codigos[2]);
                objClasificionSucursal.setDescripcion(codigos[3]);
                arrayObjetos[1] = objClasificionSucursal;
                //Objeto Para Nómina
                ObjClasificacion objClasificionNomina = new ObjClasificacion();
                objClasificionNomina.setCodigo(codigos[4]);
                objClasificionNomina.setDescripcion(codigos[5]);
                arrayObjetos[2] = objClasificionNomina;
                i++;
                datosAGuardar.add(arrayObjetos);
              
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
    }


    
   
    public void verificaIdParticipante(String s) throws NamingException, SQLException, NumberFormatException, RemoteException {

//        if (!codigoRegion.add(s)) {
//            errroresDatos.addElement("\n\tCÓDIGO DE REGIÓN REPETIDO: '" + s + "'");
//        }

 
    }

    public void verificaCodidoRegion(String s) throws NamingException, SQLException, NumberFormatException, RemoteException {
//        if (!codigoRegion.add(s)) {
//            errroresDatos.addElement("\n\tCÓDIGO DE REGIÓN REPETIDO: '" + s + "'");
//        }

    }

    public void verificaCodigoRegion(String s) throws NamingException, SQLException {
        try {
            codigoRegion.add(s);
        } catch (Exception e) {
            errroresDatos.addElement("El código de Región: " + s + " no es correcto.");
        }
    }

    public void verificaNombreRegion(String s) throws NamingException, SQLException {
        try {
            String nombreregion = String.valueOf(s);
        } catch (Exception e) {
            errroresDatos.addElement("El nombre de la Región: " + s + " no es correcto.");
        }
    }

   

    public void verificaCodigoSucursal(String s) throws NamingException, SQLException {

        try {
            codigoSucursal.add(s);
        } catch (Exception e) {
            errroresDatos.addElement("El código de la Sucursal: " + s + " no es correcto.");
        }
    }

    private void verificaNombreSucursal(String s) throws Exception {

        try {
            String nombresucursal = String.valueOf(s);
        } catch (Exception e) {
            errroresDatos.addElement("El nombre de la Sucursal: " + s + " no es correcto.");
        }
    }

    private void VerificaCodigoNomina(String s) throws Exception {

        try {
            int codigonomina = Integer.parseInt(s);
            String codigonominalong = String.valueOf(codigonomina);
            if (!codigonominalong.equals("1") && !codigonominalong.equals("2")
                    && !codigonominalong.equals("3") && !codigonominalong.equals("4") && !codigonominalong.equals("0")) {
                errroresDatos.addElement("El código de la Nómina: " + codigonomina + " no es correcto, valores admitidos: 0,1,2,3,4" + "\n"
                        + "1: Semanal" + "\n" + "2: Quincenal" + "\n" + "3: Mensual" + "\n" + "4: Catorcenal");
            }
            if (codigonominalong.equals("5") && codigonominalong.equals("6") && codigonominalong.equals("7")
                    && codigonominalong.equals("8") && codigonominalong.equals("9")) {
                errroresDatos.addElement("El código de la Nómina: " + codigonomina + " no es correcto");
            }
        } catch (Exception e) {

            errroresDatos.addElement("El código de la Nómina: " + s + " no es correcto.");

        }
    }

    private void VerificaNombreNomina(String s) throws Exception {

        try {
            String nombrenomina = String.valueOf(s);
        } catch (Exception e) {
            errroresDatos.addElement("El nombre de la Nómina: " + s + " no es correcto.");
        }

    }


    public double obtenTotal() {
        return total;
    }

    public boolean reglasCumplidas(String s, int i, int idGrupo, String plan, String identificador) {
        try {
            switch (i) {
                case 0:
                    if (identificador.equals("idParticipante")) {
                        verificaIdParticipante(s);
                    } else {
                        verificaCodidoRegion(s);
                    }
                    break;
//                    case 1:
//                    verificaLinea(s);
//                    break;
                case 2:
                    verificaNombreRegion(s);
                    break;
                case 3:
                    verificaNombreSucursal(s);
                    break;
                case 4:
                    VerificaCodigoNomina(s);
                    break;
                case 5:
                    verificaCodigoRegion(s);
                    break;
//                    case 6:
//                    verificaLinea(s);
//                    break;
                default:
                    break;
            }
        } catch (Exception e) {
            return false;
        }
        return s.indexOf("'") <= -1;
    }

    public boolean reglasCumplidas2(String s, int i, int idGrupo, String plan, String identificador, Hashtable referenciasPrestamos) {
        try {
            switch (i) {
                case 0:
                    if (identificador.equals("idParticipante")) {
                        verificaIdParticipante(s);
                    } else {
                        verificaCodidoRegion(s);
                    }
                    break;
                case 2:
                    verificaNombreRegion(s);
                    break;
                case 3:
                    verificaNombreSucursal(s);
                    break;
                case 4:
                    VerificaCodigoNomina(s);
                    break;
                case 5:
                    verificaCodigoRegion(s);
                    break;
                case 6:
                    VerificaNombreNomina(s);
                    break;
                default:
                    break;
            }
        } catch (Exception e) {
            return false;
        }
        return s.indexOf("'") <= -1;
    }

  
public ArrayList getDatosAGuardar() {
        return datosAGuardar;
    }
}
