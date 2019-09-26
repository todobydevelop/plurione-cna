package sis.neg;

import java.io.File;
import java.io.BufferedReader;
import java.io.IOException;
import java.util.StringTokenizer;
import java.io.FileReader;
import java.util.*;
import java.util.Hashtable;
import java.rmi.RemoteException;
import javax.naming.NamingException;
import java.sql.SQLException;
import sis.dat.DatInformacionParticipante;
import sis.ejb.EjbParticipantesRemote;

public class NegVerificadorInformacionParticipante {

    private Vector idParticipantes;
    private Vector errroresDatos;
    private Vector errroresColumnas;
    private String mensaje = "";
    private ArrayList listadatInformacionParticipante;
    private ArrayList listadatInformacionParticipanteOrdinaria;

    Hashtable infoParticipantes;

    String nombreColumnas[] = {"CLAVEPARTICPANTE", "LOGIN", "PASSWORD"};

    String columnasApoCaja[] = {"CLAVEPARTICPANTE", "APORTACION EMPLEADO"};
    String columnasApoCajaFLEX[] = {"CLAVEPARTICPANTE", "APORTACION PATRIMONIAL", "APORTACION ORDINARIA", "APORTACION UNIVERSITARIA", "APORTACION EXTRAORDINARIA"};
    String columnasPrestamosOrdinarios[] = {"CLAVEPARTICPANTE", "SALARIO MENSUAL", "FECHA DE INGRESO A LA EMPRESA"};

    String nombreColumnas2[] = {"CLAVEPARTICPANTE", "CLABE", "BANCO"};
    String nombreColumnas7[] = {"CLAVEPARTICPANTE", "AGUINALDO"};
    String nombreColumnas3[] = {"CLAVE PARTICPANTE", "FECHA DE INGRESO", "APORTACION ORDINARIA", "PAGO CAPITAL", "PAGO INTERES"};
    String nombreColumnas4[] = {"CLAVE PARTICPANTE"};
    String nombreColumnas5[] = {"CLAVE PARTICPANTE", "DESCUENTO APORTACIÓN 1", "DESCUENTO APORTACIÓN 2", "DESCUENTO APORTACIÓN 3", "DESCUENTO APORTACIÓN 4"};
    String nombreColumnas6[] = {"CLAVE PARTICPANTE", "FECHA DE INGRESO", "SALARIO MENSUAL", "SALARIO NETO SUELDO QUINCENAL", "PORCENTAJE DE DESCUENTO PENSIONADA"};
    String[] abcArray = {
        "@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
        "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};

    public NegVerificadorInformacionParticipante() {
        idParticipantes = new Vector();
        errroresDatos = new Vector();
        errroresColumnas = new Vector();
        listadatInformacionParticipante = new ArrayList();
        listadatInformacionParticipanteOrdinaria = new ArrayList();
    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo, String plan) throws SQLException,
            NamingException {
        verificaDatos(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificarNumeroCamposAdicional(String nombreArchivo, int idGrupo, String plan) throws SQLException, NamingException {
        verificaDatosAdicional(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificarNumeroCamposAdicionalEliminar(String nombreArchivo, int idGrupo, String plan) throws SQLException, NamingException {
        eliminaDatosAdicional(nombreArchivo, idGrupo, plan);
        mensaje = muestraErrores();
        return mensaje;
    }

    private void verificaDatos(String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numeroEmpleado = (String) parametros.get("82");
            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                String campo = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (!reglasCumplidas(campo, j, idGrupo, plan, numeroEmpleado)) {
                        errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas[j] + "\tError : '" + campo + "'");
                    }
                    setObjdatInformacionParticipante(j, campo, datInformacionParticipante);
                    j++;
                }
                listadatInformacionParticipante.add(datInformacionParticipante);
                if (j != 3) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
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
                        errroresDatos.addElement("> " + abcArray[1] + " , " + (l + 1)
                                + "\tPARTICIPANTE REPETIDO repetido: '" + s5 + "'");
                    }
                }
            }
        }
    }

    private void verificaDatosAdicional(String nombreArchivo, int idGrupo, String plan) throws NamingException, SQLException {
        int i = 0;
        try {

            infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);

            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numeroEmpleado = (String) parametros.get("82");

            while ((s4 = bufferedreader.readLine()) != null) {
                int j = 0;
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                String campo = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (!reglasCumplidasAdicional(campo, j, idGrupo, plan, numeroEmpleado)) {
                        errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas[j] + "\tError : '" + campo + "'");
                    }
                    setObjdatInformacionParticipante(j, campo, datInformacionParticipante);
                    j++;
                }
                listadatInformacionParticipante.add(datInformacionParticipante);
                if (j != 8) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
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
                        errroresDatos.addElement("> " + abcArray[1] + " , " + (l + 1)
                                + "\tPARTICIPANTE REPETIDO repetido: '" + s5 + "'");
                    }
                }
            }
        }
    }

    private void eliminaDatosAdicional(String nombreArchivo, int idGrupo, String plan) throws NamingException, SQLException {
        int i = 0;
        try {

            infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);

            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numeroEmpleado = (String) parametros.get("82");

            while ((s4 = bufferedreader.readLine()) != null) {
                int j = 0;
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                String campo = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (!reglasCumplidasAdicionalEliminar(campo, j, idGrupo, plan, numeroEmpleado)) {
                        errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas[j] + "\tError : '" + campo + "'");
                    }
                    setObjdatInformacionParticipante(j, campo, datInformacionParticipante);
                    j++;
                }
                listadatInformacionParticipante.add(datInformacionParticipante);
                if (j != 1) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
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
                        errroresDatos.addElement("> " + abcArray[1] + " , " + (l + 1)
                                + "\tPARTICIPANTE REPETIDO repetido: '" + s5 + "'");
                    }
                }
            }
        }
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

    public boolean reglasCumplidas(String campo, int i, int idGrupo, String plan, String numeroEmpleado) {
        try {

            switch (i) {
                case 0:

                    if (numeroEmpleado.equals("idParticipante")) {
                        verificaIdParticipante(campo, idGrupo, plan);
                    } else {
                        verificaClaveParticipante(campo, idGrupo, plan);
                    }
                    break; // '\001'
                case 2:
                    verificaPassword(campo);
                    break; // '\003'
            }
        } catch (Exception e) {
            return false;
        }

        return campo.indexOf("'") <= -1;
    }

    public boolean reglasCumplidasAguinaldo(String campo, int i, int idGrupo, String plan, String numeroEmpleado) {
        try {

            switch (i) {
                case 0:

                    if (numeroEmpleado.equals("idParticipante")) {
                           
                          verificaIdParticipante(campo, idGrupo, plan);
                    } else {
                       verificaClaveParticipante(campo, idGrupo, plan);
                    
                    }
                    break; // '\001'
                case 1:
                    verificaAguinaldo(campo);
                    break; // '\003'
            }
        } catch (Exception e) {
            return false;
        }

        return true;
    }

    public void verificaIdParticipante(String s) throws NamingException, SQLException, NumberFormatException, RemoteException {

        if (!idParticipantes.add(s)) {
            errroresDatos.addElement("\n\tPARTICIPANTE REPETIDO repetido: '" + s + "'");
        }

        if (null == infoParticipantes.get(s)) {
            errroresDatos.addElement("\n\tEl id: " + s + " no existe o no se encuentra activo.");
        }
    }

    public boolean reglasCumplidasAdicional(String campo, int i, int idGrupo, String plan, String numeroEmpleado) {
        try {
            switch (i) {

                case 0:
                    verificaIdParticipante(campo);
                    break;
                case 4:
                    if (sis.neg.HerramientasFecha.verificaFecha(campo) == false) {
                        errroresDatos.addElement("El año de maduración : " + campo + " del renglón " + i + " no es válida.");
                    }
                    break;
                case 7:
                    if (sis.neg.HerramientasFecha.verificaFecha(campo) == false) {
                        errroresDatos.addElement("La fecha de nacimiento : " + campo + " del renglón " + i + " no es válida.");
                    }
                    break;
            }
        } catch (Exception e) {
            return false;
        }
        return campo.indexOf("'") <= -1;
    }

    public boolean reglasCumplidasAdicionalEliminar(String campo, int i, int idGrupo, String plan, String numeroEmpleado) {
        try {
            switch (i) {
                case 0:
                    verificaIdParticipante(campo);
                    break;
            }
        } catch (Exception e) {
            return false;
        }
        return campo.indexOf("'") <= -1;
    }

    //Selene22-05-07
//descripcion: Principal modificacion en linea 103
    public void verificaIdParticipante(String s, int idGrupo, String plan) throws NamingException,
            SQLException, NumberFormatException, RemoteException {
        idParticipantes.addElement(s);
        boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaIdParticipante(s);
        if (!existe) {
            errroresDatos.addElement("El id: " + s + " no existe.");
        }
    }

    //Selene22-05-07
//descripcion: agregar este metodo

    public void verificaClaveParticipante(String campo, int idGrupo, String plan) throws NamingException,
            SQLException, NumberFormatException, RemoteException {
        idParticipantes.addElement(campo);
        boolean existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClaveParticipante(campo, idGrupo, plan);
        if (!existe) {
            errroresDatos.addElement("La clave: " + campo + " no existe.");
        }
    }

    public boolean verificaClave(String campo, int idGrupo, String plan) throws NamingException,
            SQLException, NumberFormatException, RemoteException {
        idParticipantes.addElement(campo);
        return new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClaveParticipante(campo, idGrupo, plan);
    }

    public void verificaPassword(String password) {
        try {
            if (password.length() <= 10 & password.length() >= 5) {
                return;
            } else {
                throw new Exception("password invalido: " + password);
            }
        } catch (Exception e) {
            errroresDatos.addElement("password invalido: " + password + " El password debe ser mayor a 5 y menor a 10 digitos");
        }

    }

    public boolean verificaAguinaldo(String aguinaldo) {

        try {
            Double.parseDouble(aguinaldo);
            return true;
        } catch (NumberFormatException nfe) {
             errroresDatos.addElement("Aguinaldo invalido: " + aguinaldo + " El Aguinaldo debe ser un número");
        }
        return false;
    }

    public void setObjdatInformacionParticipante(int columna, String valorCampo, DatInformacionParticipante datInformacionParticipante) {
        switch (columna) {
            case 0:
                datInformacionParticipante.setClaveParticipante(valorCampo);
                break;
            case 1:
                datInformacionParticipante.setLogin(valorCampo);
                break;
            case 2:
                datInformacionParticipante.setPassword(valorCampo);
                break;
        }

    }

    public ArrayList getListadatInformacionParticipantes() {
        return listadatInformacionParticipante;
    }

    public ArrayList getListadatInformacionParticipantesOrdinaria() {
        return listadatInformacionParticipanteOrdinaria;
    }

    public String verificaDatosClabeYBanco(String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numeroEmpleado = (String) parametros.get("82");
            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                String campo = null;
                String valClabeTemp = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (j == 0 && !reglasCumplidas(campo, j, idGrupo, plan, numeroEmpleado)) {
                        errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas2[j] + "\tError : '" + campo + "'");
                    }

                    if (j == 1) {
                        valClabeTemp = campo;
                    }
                    if (j == 2) {

                        String valClabe = NegValidacion.validaClabe(valClabeTemp, campo);
                        if (valClabe != null && !valClabe.equals("")) {
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas2[j] + "\tError : '" + valClabe + "'");
                        }

                        String valBanco = NegValidacion.validaBanco(campo);
                        if (valBanco != null && !valBanco.equals("")) {
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas2[j] + "\tError : '" + valBanco + "'");
                        }
                    }
                    setDatInformacionParticipanteClabeYBanco(j, campo, datInformacionParticipante);
                    j++;
                }
                listadatInformacionParticipante.add(datInformacionParticipante);
                if (j != 3) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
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
                        errroresDatos.addElement("> " + abcArray[1] + " , " + (l + 1)
                                + "\tPARTICIPANTE REPETIDO: '" + s5 + "'");
                    }
                }
            }
        }

        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificaDatosAguinaldo(String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            String valAguinaldoTemp = null;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            String numeroEmpleado = (String) parametros.get("82");
            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                String campo = null;

                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (!reglasCumplidasAguinaldo(campo, j, idGrupo, plan, numeroEmpleado)) {
                        errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas7[j] + "\tError : '" + campo + "'");
                    }
                     
                   
                    setDatInformacionAguinaldo(j, campo, datInformacionParticipante);
                    j++;
                }
                listadatInformacionParticipante.add(datInformacionParticipante);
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

        for (int l = 0; l < idParticipantes.size(); l++) {
            String s5 = (String) idParticipantes.elementAt(l);
            for (int j1 = 0; j1 < idParticipantes.size(); j1++) {
                if (l != j1) {
                    String s7 = (String) idParticipantes.elementAt(j1);
                    if (s5.equals(s7)) {
                        errroresDatos.addElement("> " + abcArray[1] + " , " + (l + 1)
                                + "\tPARTICIPANTE REPETIDO: '" + s5 + "'");
                    }
                }
            }
        }

        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificaDatosFechaIngreso(String nombreArchivo, int idGrupo, String plan, String tipo, String calculadora) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
            int numColumnas = 0;

            if (calculadora.equals("9")) { // Calculadora: Límite calculadora por descuentos mensuales
                numColumnas = nombreColumnas3.length;
            } else if (calculadora.equals("10")) { // Calculadora E|Y
                numColumnas = nombreColumnas6.length;
            }

            if (tipo.equals("1")) { // Agregar - Modificar
                while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                    int j = 0;
                    DatInformacionParticipante dIP = new DatInformacionParticipante();
                    String campo = null;
                    for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                        campo = stringtokenizer.nextToken().trim();
                        if (j == 0) {
                            if (verificaClave(campo, idGrupo, plan)) {
                                String valor = ejbP.buscaInformacionDeParticipante(campo, idGrupo, plan, 47); //47 = Fecha de Ingreso
                                if (valor.equals("")) { //Tiene datos el participante?
                                    dIP.setClaveParticipante(campo);
                                    dIP.setExiste(false);
                                } else {
                                    dIP.setClaveParticipante(campo);
                                    dIP.setExiste(true);
                                }
                            } else { //No existe el participante
                                errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas3[j] + "\tError : '" + campo + "' No existe el participante con esta clave.");
                            }
                        }
                        if (j == 1) {
                            if (NegValidacion.validaFecha(campo)) { //Fecha válida
                                dIP.setFechaIngreso(campo);
                            } else { //Fecha inválida
                                errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas3[j] + "\tError : '" + campo + "' Fecha no válida.");
                            }
                        }

                        if (calculadora.equals("9")) { //Calculadora Promeco
                            if (j == 2) {
                                if (NegValidacion.pruebaMonto(campo)) { //Monto válido
                                    dIP.setAportacionOrdinaria(campo);
                                } else { //Monto inválido
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas3[j] + "\tError : '" + campo + "' Monto no válido.");
                                }
                            }
                            if (j == 3) {
                                if (NegValidacion.pruebaMonto(campo)) { //Monto válido
                                    dIP.setPagoCapital(campo);
                                } else { //Monto inválido
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas3[j] + "\tError : '" + campo + "' Monto no válido.");
                                }
                            }
                            if (j == 4) {
                                if (NegValidacion.pruebaMonto(campo)) { //Monto válido
                                    dIP.setPagoInteres(campo);
                                    listadatInformacionParticipante.add(dIP); //Lo agregamos de una vez, ya que éste es el último campo
                                } else { //Monto inválido
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas3[j] + "\tError : '" + campo + "' Monto no válido.");
                                }
                            }
                        }

                        if (calculadora.equals("10")) { //Calculadora E|Y
                            if (j == 2) {
                                if (NegValidacion.pruebaMonto(campo)) { //Monto válido
                                    dIP.setSalarioMensual(campo);
                                } else { //Monto inválido
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas6[j] + "\tError : '" + campo + "' Monto no válido.");
                                }
                            }
                            if (j == 3) {
                                if (NegValidacion.pruebaMonto(campo)) { //Monto válido
                                    dIP.setSalarioNetoQuincenal(campo);
                                } else { //Monto inválido
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas6[j] + "\tError : '" + campo + "' Monto no válido.");
                                }
                            }
                            if (j == 4) {
                                if (NegValidacion.pruebaMonto(campo)) { //Porcentaje válido
                                    dIP.setPorcentaje(campo);
                                    listadatInformacionParticipante.add(dIP); //Lo agregamos de una vez, ya que éste es el último campo
                                } else { //Monto inválido
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas6[j] + "\tError : '" + campo + "' Porcentaje no válido.");
                                }
                            }
                        }
                        j++;
                    }

                    if (j != numColumnas) {
                        errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de campos.");
                    }
                    i++;
                }
            } else if (tipo.equals("2")) { // Eliminar
                String campo = null;
                while ((campo = bufferedreader.readLine()) != null) { // campo  Toma el renglon completo
                    DatInformacionParticipante dIP = new DatInformacionParticipante();
                    campo = campo.trim();
                    if (verificaClave(campo, idGrupo, plan)) {
                        dIP.setClaveParticipante(campo);
                        listadatInformacionParticipante.add(dIP); //Lo agregamos de una vez, ya que éste fue el último campo, y sí existe la clave
                    } else {
                        errroresDatos.addElement(">" + abcArray[1] + ", " + (i + 1) + "\t" + nombreColumnas4[0] + "\tError : '" + campo + "' No existe el participante con esta clave.");
                    }
                    i++;
                }
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificaDatosDescuentos(String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
        int i = 0;
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                DatInformacionParticipante dIP = new DatInformacionParticipante();
                String campo = null;
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken().trim();
                    if (j == 0) {
                        if (verificaClave(campo, idGrupo, plan)) {
                            dIP.setClaveParticipante(campo);
                        } else { //No existe
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' No existe el participante con esta clave.");
                        }
                    }
                    if (j == 1) {
                        if (NegValidacion.pruebaMonto(campo)) { //número double válido
                            dIP.setDescuentoApo1(campo);
                        } else {
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' cantidad numérica no válida.");
                        }
                    }
                    if (j == 2) {
                        if (NegValidacion.pruebaMonto(campo)) { //número double válido
                            dIP.setDescuentoApo2(campo);
                        } else {
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' cantidad numérica no válida.");
                        }
                    }
                    if (j == 3) {
                        if (NegValidacion.pruebaMonto(campo)) { //número double válido
                            dIP.setDescuentoApo3(campo);
                        } else {
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' cantidad numérica no válida.");
                        }
                    }
                    if (j == 4) {
                        if (NegValidacion.pruebaMonto(campo)) { //número double válido
                            dIP.setDescuentoApo4(campo);
                        } else {
                            errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' cantidad numérica no válida.");
                        }
                        listadatInformacionParticipante.add(dIP); //Lo agregamos de una vez, ya que éste fue el último campo
                    }
                    j++;
                }
                if (j != nombreColumnas5.length) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de campos");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificaDatosDescuentosC(String nombreArchivo, int idGrupo, String plan, String tipoArchivoAportacion) throws NamingException, SQLException {
        int i = 0;

        try {
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
            String resultadoValidacion = "";

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            double limiteEmpresa = 0, limiteEmpleado = 0, limiteVoluntaria = 0, limiteExtraordinaria = 0;

            limiteEmpresa = Double.parseDouble((String) parametros.get("249"));
            limiteEmpleado = Double.parseDouble((String) parametros.get("250"));
            limiteVoluntaria = Double.parseDouble((String) parametros.get("251"));
            limiteExtraordinaria = Double.parseDouble((String) parametros.get("252"));

            if (tipoArchivoAportacion.equals("3")) {

                while ((s4 = bufferedreader.readLine()) != null) {
                    int j = 0;
                    DatInformacionParticipante dIP = new DatInformacionParticipante();
                    String campo = null;

                    for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                        campo = stringtokenizer.nextToken().trim();

                        switch (j) {
                            case 0:
                                if (verificaClave(campo, idGrupo, plan)) {
                                    dIP.setClaveParticipante(campo);
                                } else { //No existe
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' No existe el participante con esta clave.");
                                }
                                break;
                            case 1:
                                resultadoValidacion = NegValidacion.pruebaMontoLimite(campo, limiteEmpresa);
                                if (resultadoValidacion.equals("Correcto")) {
                                    dIP.setDescuentoApo1(campo);
                                } else {
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + resultadoValidacion);
                                }
                                break;
                            case 2:
                                resultadoValidacion = NegValidacion.pruebaMontoLimite(campo, limiteEmpleado);
                                if (resultadoValidacion.equals("Correcto")) { //número double válido
                                    dIP.setDescuentoApo2(campo);
                                } else {
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + resultadoValidacion);
                                }
                                break;
                            case 3:
                                resultadoValidacion = NegValidacion.pruebaMontoLimite(campo, limiteVoluntaria);
                                if (resultadoValidacion.equals("Correcto")) { //número double válido
                                    dIP.setDescuentoApo3(campo);
                                } else {
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + resultadoValidacion);
                                }
                                break;
                            case 4:
                                resultadoValidacion = NegValidacion.pruebaMontoLimite(campo, limiteExtraordinaria);
                                if (resultadoValidacion.equals("Correcto")) { //número double válido
                                    dIP.setDescuentoApo4(campo);
                                } else {
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + resultadoValidacion);
                                }
                                listadatInformacionParticipante.add(dIP); //Lo agregamos de una vez, ya que éste fue el último campo
                                break;
                            default:
                                break;
                        }
                        j++;
                    }
                    if (j != columnasApoCajaFLEX.length) {
                        errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de campos");
                    }
                    i++;
                }

            } else {

                while ((s4 = bufferedreader.readLine()) != null) {
                    int j = 0;
                    DatInformacionParticipante dIP = new DatInformacionParticipante();
                    String campo = null;

                    for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                        campo = stringtokenizer.nextToken().trim();

                        switch (j) {
                            case 0:
                                if (verificaClave(campo, idGrupo, plan)) {
                                    dIP.setClaveParticipante(campo);
                                } else { //No existe
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' No existe el participante con esta clave.");
                                }
                                break;
                            case 1:
                                resultadoValidacion = NegValidacion.pruebaMontoLimite(campo, limiteEmpleado);
                                if (resultadoValidacion.equals("Correcto")) { //número double válido
                                    dIP.setDescuentoApo2(campo);
                                } else {
                                    errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + resultadoValidacion);
                                }
                                listadatInformacionParticipante.add(dIP); //Lo agregamos de una vez, ya que éste fue el último campo
                                break;
                            default:
                                break;
                        }
                        j++;
                    }
                    if (j != columnasApoCaja.length) {
                        errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de campos");
                    }
                    i++;
                }

            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
        mensaje = muestraErrores();
        return mensaje;
    }

    public String verificaInformacionOrdinaria(String nombreArchivo, int idGrupo, String plan) throws NamingException, SQLException {
        int i = 0;

        try {
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;

            while ((s4 = bufferedreader.readLine()) != null) {
                int j = 0;
                DatInformacionParticipante dIP = new DatInformacionParticipante();
                String campo = null;

                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken().trim();

                    switch (j) {
                        case 0:
                            if (verificaClave(campo, idGrupo, plan)) {
                                dIP.setClaveParticipante(campo);
                            } else { //No existe
                                errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' No existe el participante con esta clave.");
                            }
                            break;
                        case 1:
                            if (!NegValidacion.pruebaMonto(campo)) {
                                errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' no cumple con el formato de número.");
                            } else {
                                dIP.setSalarioMensual(campo);
                            }
                            break;
                        case 2:
                            if (!sis.neg.HerramientasVarias.validaFecha2(campo)) {
                                errroresDatos.addElement(">" + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas5[j] + "\tError : '" + campo + "' no es una fecha válida.");
                            } else {
                                dIP.setFechaIngreso(campo);
                            }
                            listadatInformacionParticipanteOrdinaria.add(dIP);
                            break;
                        default:
                            break;
                    }
                    j++;
                }
                if (j != columnasPrestamosOrdinarios.length) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de campos");
                }
                i++;
            }

            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
        mensaje = muestraErrores();
        return mensaje;
    }

    public void setDatInformacionParticipanteClabeYBanco(int columna, String valorCampo, DatInformacionParticipante datInformacionParticipante) {
        switch (columna) {
            case 0:
                datInformacionParticipante.setClaveParticipante(valorCampo);
                break;
            case 1:
                datInformacionParticipante.setClabe(valorCampo);
                break;
            case 2:
                datInformacionParticipante.setBanco(valorCampo);
                break;
        }

    }

    public void setDatInformacionAguinaldo(int columna, String valorCampo, DatInformacionParticipante datInformacionParticipante) {
        switch (columna) {
            case 0:
                datInformacionParticipante.setClaveParticipante(valorCampo);
                break;
            case 1:
                datInformacionParticipante.setAguinaldo(valorCampo);
                break;

        }

    }

}
