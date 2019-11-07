package sis.neg;

import java.io.*;
import java.util.*;
import java.sql.SQLException;
import javax.naming.NamingException;
import sis.ejb.EjbBeneficiariosRemote;
import sis.obj.ObjParticipante;
import sis.obj.ObjSeguro;

public class NegVerificadorAportacionBatch {

    Vector rfcs;
    Vector claveParticipante;
    Vector nombres;
    Vector auxNombres;
    Vector errroresDatos;
    Vector errroresColumnas;
    String mensaje = "";
    Hashtable objParticipantesJubilados;
    HashSet hashIdPrestamos = new HashSet();
    HashSet hashNumeroSeguridadSocial = new HashSet();
    HashSet hashRfc = new HashSet();
    Hashtable bancos = null;
    Hashtable regiones = null;
    Hashtable sucursales = null;
    Hashtable tipos_nomina = null;
    String nombreColumnasAportacion[] = {"ID", "NOMBRE", "RFC", "FECHA DE INGRESO", "SALARIO BRUTO", "SALARIO NETO", "APORTACION EMPRESA", "APORTACION EMPLEADO BASICA", "APORTACION EMPLEADO VOLUNTARIA", "INFORMACION ADICIONAL"};
    String nombreColumnasCargaInicial[] = {"ID", "NOMBRE", "RFC", "FECHA DE INGRESO", "APORTACION EMPRESA", "APORTACION EMPLEADO", "APORTACION VOLUNTARIA"};
    String nombreColumnasPagos[] = {"ID", "NOMBRE", "RFC", "TIPO", "APORTACIONE INICIAL GOBIERNO FEDERAL", "APORTACIONES PARTICIPANTES", "APORTACIONES SINDICALES", "APORTACIONES GOBIERNO FEDERAL"};
    static String[] abcArray;/* = {"@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};*/

    public double total = 0;
    boolean calculado = false;

    public NegVerificadorAportacionBatch() {
        rfcs = new Vector();
        claveParticipante = new Vector();
        nombres = new Vector();
        auxNombres = new Vector();
        errroresDatos = new Vector();
        errroresColumnas = new Vector();

        if (!calculado) {
            abcArray = new String[(26 * 26) + 1];
            abcArray[0] = "@";
            String p = "";
            int z = 1;
            for (int i = 0; i < 26; i++) {
                for (int j = 0; j < 26; j++, z++) {
                    abcArray[z] = p + ((char) (j + 65));
                }
                p = "" + ((char) (i + 65));
            }
            calculado = true;
        }
    }


    //Archivo de aportación por batch

    public String verificaDatosAportacionBatch(String nombreArchivo, int idGrupo, String plan) throws NumberFormatException, SQLException, NamingException, Exception, ArrayIndexOutOfBoundsException {//Monex Multiplan
        int i = 0, renglon = 0;
        boolean estadoControl = false;
        String nombreParticipante = "";
        boolean esJubilado = false;
        double apoEmpresa = 0;
        double apoEmpleado = 0;
        double apoVoluntaria = 0, sueldo = 0.0;
        String claveParticipante = "";
        Hashtable parametros = null;
        Hashtable clavesParticipantes = null;

        // recupera los participantes jubilados
        recuperaParticipantesJubilados(idGrupo, Integer.parseInt(plan));

        String s1 = "";
        try { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            Hashtable parametrosEtiquetas = null;
            if (((String) parametros.get("59")).equals("3") | ((String) parametros.get("59")).equals("6")) {
                parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);
            }
            
            bancos =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerLosBancosPorNombre();
            regiones =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().mapaClasificacionesPorDescripcion(idGrupo, 1);
            sucursales =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().mapaClasificacionesPorDescripcion(idGrupo, 2);
            tipos_nomina =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().mapaClasificacionesPorDescripcion(idGrupo, 3);

            clavesParticipantes = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().obtenerClavesParticipantesConBeneficiariosSeguros(idGrupo, plan);
            String s4;
            int k = 0;
            int indexNombre = 0;
            double minimo = Double.parseDouble((String) parametros.get("112"));

            while ((s4 = bufferedreader.readLine()) != null) {
                k++;
                int tokensFijos = 14;
                String campos[] = s4.split(",", tokensFijos + 1);
                if (campos.length < tokensFijos) {
                    errroresDatos.addElement("> Linea " + k + ": El numero de campos erroneo se necesitan al menos " + (tokensFijos + 1) + " y hay " + campos.length);
                    continue;
                }

                for (int x = 0; x < campos.length; x++) {
                    if (x < 10 && !reglasCumplidas4(campos[x], x, idGrupo, plan, parametros, parametrosEtiquetas, 0)) {
                        errroresDatos.addElement("> " + abcArray[x + 1] + ", " + k + "\t" + "\tError : '" + campos[x] + "'");
                    }
                    if (campos[x].equals("")) {
                        errroresDatos.addElement("> No puede haber campos vacios, " + abcArray[x + 1] + k);
                    }
                }
                esJubilado = verificaParticipanteJubilado(campos[0]);

                if (esJubilado) { // si es jubilado se agrega el error al vector de errores y se rompre el ciclo para revisar otros registros
                    errroresDatos.addElement("> El Participante." + campos[1] + " esta Jubilado y no puede aportar");
                }
                if (campos[8].length() != 18) {
                    errroresDatos.addElement("> Error:" + abcArray[8] + k + " el numero de cuenta debe contener 18 digitos");
                }

                try {
                    Double.parseDouble(campos[10]);
                } catch (Exception e) {
                    errroresDatos.addElement("> Error: " + abcArray[11] + k + "," + campos[12] + " no es un numero valido.");

                }
                try {
                    Double.parseDouble(campos[11]);
                } catch (Exception e) {
                    errroresDatos.addElement("> Error: " + abcArray[12] + k + "," + campos[13] + " no es un numero valido.");

                }
                try {
                    Double.parseDouble(campos[12]);
                } catch (Exception e) {
                    errroresDatos.addElement("> Error: " + abcArray[13] + k + "," + campos[14] + " no es un numero valido.");

                }
                try {
                    Double.parseDouble(campos[13]);
                } catch (Exception e) {
                    errroresDatos.addElement("> Error: " + abcArray[14] + k + "," + campos[15] + " no es un numero valido.");

                }
            }
            bufferedreader.close();
            filereader.close();
        } catch (IOException ioexception) {
            ioexception.printStackTrace();
        return muestraErrores();
        }

        for (int k = 0; k < rfcs.size(); k++) {
            String s3 = (String) rfcs.elementAt(k);
            for (int i1 = 0; i1 < rfcs.size(); i1++) {
                if (k != i1) {
                    String s6 = (String) rfcs.elementAt(i1);
                    if (s3.equals(s6)) {
                        String sw1 = "> " + abcArray[2] + " , " + (k + 1);
                        String sw2 = "\tRFC repetido: '" + s3 + "'";
                        errroresDatos.addElement(sw1 + sw2);
                    }
                }
            }
        }


        /**
         * Verifica que los nombres de los participante no se dupliquen, solo se revisa el nombre;
         *  NO se revisa la pareja ordenada de clave / nombre del participante
         */
        for (int k = 0; k < auxNombres.size(); k++) {
            String s3 = (String) auxNombres.elementAt(k);
            for (int i1 = 0; i1 < auxNombres.size(); i1++) {
                if (k != i1) {
                    String s6 = (String) auxNombres.elementAt(i1);
                    if (s3.equals(s6)) {
                        String sw1 = "> " + abcArray[1] + " , " + (k + 1);
                        String sw2 = "\tNombre repetido: '" + s3 + "'";
                        errroresDatos.addElement(sw1 + sw2);
                    }
                }
            }
        }
        return muestraErrores();
    } // fin de metodo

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

    public boolean reglasCumplidas4(String s, int i, int idGrupo, String plan, Hashtable parametros, Hashtable parametrosEtiquetas, double salario) {//Monex Multiplan
        try {
            switch (i) {
                case 1:
                    verificaNombre(s); // Agrega un elemento al vector nombres donde posteriormente se revisara si hay duplicado
                    break;
                case 2:
                    verificaRFC(s);
                    break; // '\002'
                case 3:
                    verificaRegion(s);
                    break; // '\002'
                case 4:
                    verificaSucursal(s);
                    break; // '\002'
                case 5:
                    verificaTipoNomina(s);
                    break; // '\002'
                case 6:
                    //Verifica sueldo.
                    new Float(s).doubleValue();
                    break; 
                case 7:
                    verificaFormatoFecha(s);
                    break; // Cesar 280607
                case 8:
                    verificaCLABE(s);
                    break; // '\n'
                case 9:
                    verificaNombreBanco(s);
                    break; // '\n'
                case 10:
                    double ap = new Float(s).doubleValue();
                    double minimopctj = 0,
                     maximopctj = 0,
                     minimo = 0,
                     maximo = 0,
                     inc = 0;
                    minimo = Double.parseDouble((String) parametros.get("103"));
                    maximo = Double.parseDouble((String) parametros.get("101"));
                    minimopctj = (Double.parseDouble((String) parametros.get("102")) / 100) * salario;
                    maximopctj = (Double.parseDouble((String) parametros.get("100")) / 100) * salario;
                    inc = (Double.parseDouble((String) parametros.get("104")) / 100) * salario;
                    if (salario != 0) {
                        if (ap > maximopctj) {
                            errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String) (parametrosEtiquetas.get("1001")) + " (" + parametros.get("100") + "% del Salario) con $" + s);
                            return false;
                        }
                        if (ap < minimopctj) {
                            errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String) (parametrosEtiquetas.get("1001")) + " (" + parametros.get("102") + "% del Salario) con $" + s);
                            return false;
                        }
                        if ((ap - minimopctj) % inc != 0) {
                            errroresDatos.addElement("> La cantidad $" + s + " no cumple con los incrementos requeridos de Aportación " + (String) (parametrosEtiquetas.get("1001")) + " " + parametros.get("104") + "% del salario ($" + inc + ")");
                            return false;
                        }
                    }
                    if (ap > maximo) {
                        errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String) (parametrosEtiquetas.get("1001")) + " ($" + parametros.get("101") + " Monto) con $" + s);
                        return false;
                    }
                    if (ap < minimo) {
                        errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String) (parametrosEtiquetas.get("1001")) + " ($" + parametros.get("103") + " Monto) con $" + s);
                        return false;
                    }
                    break;

                case 11:
                    ap = new Float(s).doubleValue();
                    minimopctj = 0;
                    maximopctj = 0;
                    minimo = 0;
                    maximo = 0;
                    minimo = Double.parseDouble((String) parametros.get("108"));
                    maximo = Double.parseDouble((String) parametros.get("106"));
                    minimopctj = (Double.parseDouble((String) parametros.get("107")) / 100) * salario;
                    maximopctj = (Double.parseDouble((String) parametros.get("105")) / 100) * salario;
                    if (salario != 0) {
                        if (ap > maximopctj) {
                            errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String) (parametrosEtiquetas.get("1002")) + " (" + parametros.get("105") + "% del Salario) con $" + s);
                            return false;
                        }
                        if (ap < minimopctj) {
                            errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String) (parametrosEtiquetas.get("1002")) + " (" + parametros.get("107") + "% del Salario) con $" + s);
                            return false;
                        }
                    }
                    if (ap > maximo) {
                        errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String) (parametrosEtiquetas.get("1002")) + " ($" + parametros.get("106") + " Monto) con $" + s);
                        return false;
                    }
                    if (ap < minimo) {
                        errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String) (parametrosEtiquetas.get("1002")) + " ($" + parametros.get("108") + " Monto) con $" + s);
                        return false;
                    }
                    break;

                case 12:
                    ap = new Float(s).doubleValue();
                    minimopctj = 0;
                    maximopctj = 0;
                    minimo = 0;
                    maximo = 0;
                    minimo = Double.parseDouble((String) parametros.get("112"));
                    maximo = Double.parseDouble((String) parametros.get("110"));
                    minimopctj = (Double.parseDouble((String) parametros.get("111")) / 100) * salario;
                    maximopctj = (Double.parseDouble((String) parametros.get("109")) / 100) * salario;
                    if (salario != 0) {
                        if (ap > maximopctj) {
                            errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String) (parametrosEtiquetas.get("1003")) + " (" + parametros.get("109") + "% del Salario) con $" + s);
                            return false;
                        }
                        if (ap < minimopctj) {
                            errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String) (parametrosEtiquetas.get("1003")) + " (" + parametros.get("111") + "% del Salario) con $" + s);
                            return false;
                        }
                    }
                    if (ap > maximo) {
                        errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String) (parametrosEtiquetas.get("1003")) + " ($" + parametros.get("110") + " Monto) con $" + s);
                        return false;
                    }

                    if (ap < minimo) {
                        errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String) (parametrosEtiquetas.get("1003")) + " ($" + parametros.get("112") + " Monto) con $" + s);
                        return false;
                    }


                    break;
                case 13:
                    ap = new Float(s).doubleValue();
                    break;
                default:
                    break;
            }
        } catch (Exception e) {
            return false;
        }
        return s.indexOf("'") <= -1;
    }

    public void verificaNombre(String nombre) throws Exception {
        if (nombre != null) {
            auxNombres.addElement(nombre);

            if (!(sis.neg.NegValidacion.validarNombre(nombre)).equals("")) {
                errroresDatos.addElement("El nombre: '" + nombre + "' tiene caracteres invalidos.");
            }

        } else {
            return;
        }
    }

    public void verificaRFC(String s) throws Exception {
        rfcs.addElement(s);
        if (s.indexOf(' ') > 0) {
            throw new Exception("cad");
        } else {
            return;
        }
    }

    public void verificaNumeroMaximo(String s, int numMax) throws Exception {
        int num = new Integer(s).intValue();
        if (num > numMax) {
            errroresDatos.addElement(s + ": En datos de la clasificacion, el numero debe de ser menor o igual a " + numMax);
        } else {
            return;
        }
    }

    public void verificaCLABE(String s) throws Exception {
        if (s.length() < 18) {
            errroresDatos.addElement("La CLABE debe ser de 18 digitos.");
        }
    }

    private boolean verificaParticipanteJubilado(String idParticipante) {
        boolean encontrado = false;

        if (!objParticipantesJubilados.isEmpty()) {
            String estado = (String) objParticipantesJubilados.get(idParticipante);
            if (estado != null) {
                encontrado = true;
            }
        }
        return encontrado;
    }

    private void recuperaParticipantesJubilados(int idGrupo, int plan) {
        try {
            objParticipantesJubilados = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtenIdCuentasEstadoJubilado(312, idGrupo, plan);
        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    public void verificaRegion(String s) throws Exception {
        if(!s.equals("0") && regiones.get(s)==null){
            errroresDatos.addElement("La región no se encontró ("+s+").");
        }
    }

    public void verificaSucursal(String s) throws Exception {
        if(!s.equals("0") && sucursales.get(s)==null){
            errroresDatos.addElement("La sucursal no se encontró ("+s+").");
        }
    }

    public void verificaTipoNomina(String s) throws Exception {
        if(!s.equals("0") && tipos_nomina.get(s)==null){
            errroresDatos.addElement("El tipo de nómina no se encontró ("+s+").");
        }
    }

    public void verificaFormatoFecha(String s) throws Exception {
        long fecha = HerramientasFecha.convierteCadenaCortaALong(s);
        if(fecha<=0) {
            errroresDatos.addElement("La fecha no tiene un formato válido ("+s+").");
        }
    }

    public void verificaNombreBanco(String s) throws Exception {
        if(bancos.get(s)==null){
            errroresDatos.addElement("El banco no se encontró ("+s+").");
        }
    }
}
