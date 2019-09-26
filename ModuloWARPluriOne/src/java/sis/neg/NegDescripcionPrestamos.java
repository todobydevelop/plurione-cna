package sis.neg;

import java.io.File;
import java.io.BufferedReader;
import java.io.IOException;
import java.util.StringTokenizer;
import java.io.FileReader;
import java.util.*;
import java.util.Hashtable;
import javax.naming.NamingException;
import java.sql.SQLException;
import sis.dat.DatDescripcion;

public class NegDescripcionPrestamos {

    private ArrayList listadatInformacionParticipante;
    private String mensaje = "";
    private Vector errroresColumnas = new Vector();
    Vector errroresDatos = new Vector();

    String nombreColumnas[] = {"ID PRESTAMO", "ID_REFERENCIA"};

    String[] abcArray = {
        "@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
        "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};

    public NegDescripcionPrestamos() {
        listadatInformacionParticipante = new ArrayList();
    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo, String plan) throws SQLException,
            NamingException {
        verificaDatos(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    private void verificaDatos(String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo

            //Se obtienen los ID Referencia válidos para los préstamos
            Hashtable referenciasPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamosActivos();

            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            int opcion = 0;
            String idPrestamo = "";

            Hashtable prestamosActuales = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdentificadoresDePrestamosTodos(idGrupo, plan);

            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                DatDescripcion datDescripcion = new DatDescripcion();
                String campo = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (j == 0) {
                        try {
                            idPrestamo = campo;
                            Integer.parseInt(idPrestamo);
                            if (prestamosActuales.contains(idPrestamo)) {
                                datDescripcion.setIdPrestamo(Integer.parseInt(idPrestamo));
                            } else {
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "No es un identificador de prestamo de esta empresa.");
                            }
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es un ID Préstamo válida, son sólo números.");
                        }
                    }
                    if (j == 1) {
                        try {
                            opcion = Integer.parseInt(campo);
                            if (referenciasPrestamos.containsKey(campo)) {
                                datDescripcion.setIdDescripcion(opcion);
                            } else {
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "No es una opción válida..");
                            }
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es una opción válida, son sólo números.");
                        }

                    }
                    j++;
                }
                listadatInformacionParticipante.add(datDescripcion);
                if (j != 2) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }

    }

    public String verificarNumeroCamposIDAnterior(String nombreArchivo, int idGrupo, String plan) throws SQLException,
            NamingException {
        verificaDatosIDAnterior(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    private void verificaDatosIDAnterior(String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo

            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;

            Hashtable participantesPrestamosActuales = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obteneDatDescripcionDePrestamos(idGrupo, plan);

            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                DatDescripcion datDescripcion = new DatDescripcion();
                String idPrestamo = "";
                String idPrestamoAnterior = "";
                String claveParticipante = "";
                String campo = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (j == 0) {
                        claveParticipante = campo;
                    }
                    if (j == 1) {
                        idPrestamo = campo;
                    }
                    if (j == 2) {
                        idPrestamoAnterior = campo;
                    }
                    j++;
                }

                if (idPrestamo != null) {
                    DatDescripcion datDescripcionObtenida = (DatDescripcion) participantesPrestamosActuales.get(idPrestamo);
                    if (datDescripcionObtenida != null) {
                        try {
                            if (claveParticipante != null && datDescripcionObtenida.getClaveParticipante() != null && datDescripcionObtenida.getClaveParticipante().equals(claveParticipante)) {
                                if (claveParticipante.length() < 21) {
                                    datDescripcion.setClaveParticipante(claveParticipante);
                                } else {
                                    errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                            + "\t" + "La clave de participante no puede tener más de 30 caracteres.");
                                }
                            } else {
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "No es una clave de participante válida en esta empresa.");
                            }
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es una clave de participante válida, debe de tener un valor.");
                        }

                        try {
                            datDescripcion.setIdPrestamo(Integer.parseInt(idPrestamo));
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es un ID Préstamo válida, son sólo números.");
                        }

                        try {
                            if (idPrestamoAnterior != null) {

                                if (idPrestamoAnterior.length() < 31) {
                                    datDescripcion.setIdPrestamoAnterior(idPrestamoAnterior);
                                } else {
                                    errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                            + "\t" + "El identificador de prestamo de la empresa no puede ser mayor a 30 caracteres.");
                                }
                            } else {
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "No es un identificador de prestamo anterior válido de esta empresa.");
                            }
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es un identificador de prestamo anterior válido de esta empresa.");
                        }
                    } else {
                        errroresDatos.addElement("> " + idPrestamo + ", " + (i + 1)
                                + "\t" + "No pudo encontrarse un prestamo con este identificador en esta empresa (" + idPrestamo + ").");
                    }
                } else {
                    errroresDatos.addElement("> " + idPrestamo + ", " + (i + 1)
                            + "\t" + "No pudo obtenerse el identificador de prestamo de esta empresa.");
                }
                listadatInformacionParticipante.add(datDescripcion);
                if (j != 3) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de campos (" + j + "), deben de ser 3 campos!");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }

    }

    public String muestraErrores() {
        String cad = "";
        if (errroresColumnas.size() > 0 || errroresDatos.size() > 0) {
            cad += "Errores en el Numero de Columnas: " + errroresColumnas.size()
                    + "\n";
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

    public ArrayList getListadatInformacionParticipantes() {
        return listadatInformacionParticipante;
    }

}
