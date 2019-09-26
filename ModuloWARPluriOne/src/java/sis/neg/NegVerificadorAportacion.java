package sis.neg;

import java.io.*;
import java.util.*;
import java.sql.SQLException;
import javax.naming.NamingException;
import sis.ejb.EjbBeneficiariosRemote;
import sis.obj.ObjParticipante;
import sis.obj.ObjSeguro;

public class NegVerificadorAportacion {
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

    String nombreColumnas2[] = {"ID", "NOMBRE", "RFC", "FECHA DE INGRESO", "SALARIO BRUTO", "SALARIO NETO", "APORTACION EMPRESA", "APORTACION EMPLEADO BASICA", "APORTACION EMPLEADO VOLUNTARIA", "INFORMACION ADICIONAL"};
    String nombreColumnas1[] = {"ID", "NOMBRE", "RFC", "FECHA DE INGRESO", "APORTACION EMPRESA", "APORTACION EMPLEADO", "APORTACION VOLUNTARIA"};
    String columnasInfonavit[] = {"Número de Préstamo",
                                    "Número Seguridad Social",
                                    "Nombre",
                                    "Apellido Paterno",
                                    "Apellido Materno",
                                    "Edad",
                                    "RFC",
                                    "Identificación",
                                    "Número Identificación",
                                    "Fecha Validez Identificación",
                                    "Sexo (F ó M)",
                                    "Estado Civil",
                                    "Dirección",
                                    "Número Exterior",
                                    "Número Interior",
                                    "Colonia o Fraccionamiento",
                                    "Municipio o Delegación",
                                    "Clave Estado",
                                    "Código Postal",
                                    "Prefijo Teléfono 1 Clave Lada",
                                    "Número Telefónico 1",
                                    "Número Celular",
                                    "Email",
                                    "Fecha de otorgamiento crédito Infonavit",
                                    "Fecha de otorgamiento crédito Monex",
                                    "Número crédito Infonavit",
                                    "Plazo del crédito meses",
                                    "Monto total de crédito",
                                    "Monto disponible efectivo",
                                    "Pago mensual",
                                    "Número tarjeta Sí Vale",
                                    "Tasa de interés",
                                    "CAT",
                                    "Saldo Subcuenta Vivienda 97",
                                    "Folio Buró",
                                    "Código Ocupación",
                                    "Fecha de pago",
                                    "Fecha de corte"
    };

    String nombreColumnas4[] = {"ID", "NOMBRE", "RFC", "TIPO", "APORTACIONE INICIAL GOBIERNO FEDERAL", "APORTACIONES PARTICIPANTES", "APORTACIONES SINDICALES", "APORTACIONES GOBIERNO FEDERAL"};
    String nombreColumnasAportacionPensiones[] = {"ID", "NOMBRE", "RFC", "FECHA DE INGRESO", "APORTACION EMPRESA BASICA", "APORTACION EMPRESA ADICIONAL", "APORTACION EMPLEADO BASICA", "APORTACION EMPLEADO ADICIONAL", "APORTACION EMPLEADO COMPLEMENTARIA"};
    
    String nombreColumnasEducacional[] = {  "Etiqueta",
                                            "Nombre",
                                            "Id",
                                            "Clasificacion 1",
                                            "Clasificacion 2",
                                            "Clasificacion 3",
                                            "Clasificacion 4",
                                            "Clasificacion 5",
                                            "Clasificacion 6",
                                            "Numero de Cuenta",
                                            "Spei",
                                            "Aportación 1",
                                            "Aportación 2",
                                            "Aportación 3"};

    static String[] abcArray;/* = {"@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};*/
    public double total = 0;
    boolean calculado = false;

    public NegVerificadorAportacion() {
        rfcs = new Vector();
	claveParticipante = new Vector();
	nombres = new Vector();
	auxNombres = new Vector();
	errroresDatos = new Vector();
	errroresColumnas = new Vector();

        if(!calculado){
            abcArray = new String[(26 * 26)+1];
            abcArray[0] = "@";
            String p = "";
            int z = 1;
            for(int i = 0; i < 26; i++){
                for(int j = 0; j < 26; j++, z++){
                    abcArray[z] = p + ((char) (j + 65));
		}
		p = "" + ((char) (i + 65));
            }
            calculado = true;
	}
    }

    public String verificarNumeroCampos(String nombreArchivo, int idGrupo, String plan, String tipo) throws SQLException, NumberFormatException, NamingException, Exception {
        if(plan.equals("1") | plan.equals("3") | plan.equals("4")){
            if(tipo.equals("0"))verificaDatos1(nombreArchivo,idGrupo,plan); //Sin informacion de Salarios
            else if(tipo.equals("1"))verificaDatos2(nombreArchivo,idGrupo,plan); //Con informacion de Salarios
            else if(tipo.equals("2"))verificaDatos3(nombreArchivo,idGrupo,plan); //Monex
            else if(tipo.equals("3"))verificaDatos4(nombreArchivo,idGrupo,plan); //Monex Multiplan
            else if(tipo.equals("4"))verificaDatos5(nombreArchivo,idGrupo,plan); //Fonac
            else if(tipo.equals("6"))verificaEducacional(nombreArchivo,idGrupo,plan); //Educacional
            else if(tipo.equals("7"))verificaSinInfDeSalarioConFechaNac(nombreArchivo,idGrupo,plan); //Jabil
        }else if(plan.equals("2")){
            verificaDatosAportacionSinInfSalarioPensiones(nombreArchivo,idGrupo,plan);
        }
            mensaje = muestraErrores();
            return mensaje;
    }
    
    public String verificarDatosCamposCajasFlexibles(String nombreArchivo, int idGrupo, String plan, String opcion) throws SQLException, NumberFormatException, NamingException, Exception
    {

        //Hashtable clavesParticipantes = null;
        //recuperaParticipantesJubilados(idGrupo,Integer.parseInt(plan));

        try
        { // Verificando Datos en el Archivo
            FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
            BufferedReader bufferedreader = new BufferedReader(filereader);
            //Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);
            Vector clavesActivas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getClavesActivasDeUnGrupo(idGrupo, plan);
            EjbBeneficiariosRemote beanBeneficiarios = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios();
            //clavesParticipantes = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().obtenerClavesParticipantesConBeneficiariosSeguros(idGrupo,plan);
            String s4;
            int k = 0;
            Vector segurosExistentes = new Vector();
            while ((s4 = bufferedreader.readLine()) != null)
            {
                k++;
                if (errroresDatos.size() > 20)
                {
                    break;
                }
                if (opcion.equals("1-1")) //Personas Designadas - AGREGAR
                {
                    int tokensFijos = 7;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    // <editor-fold defaultstate="collapsed" desc="Fecha">
//                    if (NegValidacion.validaFecha(campos[2]))
//                    {
//                        errroresDatos.addElement("> Error:" + abcArray[3] + k + " la fecha de nacimiento no es correcta");
//                    }
//                    if (NegValidacion.validaFecha(campos[3]))
//                    {
//                        errroresDatos.addElement("> Error:" + abcArray[4] + k + " la fecha de alta no es correcta");
//                    }
                        // </editor-fold>
                    if (!HerramientasVarias.esPorcentaje(campos[4]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[5] + k + " el Objetivo debe ser numérico, no es correcto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[6]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[7] + k + " el campo de porcentaje no es numérico o es incorrecto [" + campos[6] + "]");
                    }
                }
                else if (opcion.equals("1-2")) //Personas Designadas - MODIFICAR
                {
                    int tokensFijos = 10;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existePersonaDesignada(idGrupo, campos[0].trim(), campos[1].trim(), HerramientasFecha.convierteCadenaCortaALong(campos[2].trim()), campos[3].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe la persona designada con esos datos");
                        }
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[7]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[8] + k + " el Objetivo debe ser numérico, no es correcto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[9]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[10] + k + " el campo de porcentaje no es numérico o es incorrecto [" + campos[9] + "]");
                    }
                }
                else if (opcion.equals("1-3")) //Personas Designadas - ELIMINAR
                {
                    int tokensFijos = 4;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existePersonaDesignada(idGrupo, campos[0].trim(), campos[1].trim(), HerramientasFecha.convierteCadenaCortaALong(campos[2].trim()), campos[3].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe la persona designada con esos datos");
                        }
                    }
                }
                else if (opcion.equals("2-1")) //Beneficiarios Seguros - AGREGAR
                {
                    int tokensFijos = 4;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[3]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[4] + k + " el campo de porcentaje no es numérico o es incorrecto");
                    }
                }
                else if (opcion.equals("2-2")) //Beneficiarios Seguros - MODIFICAR
                {
                    int tokensFijos = 6;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existeBeneficiarioSeguro(idGrupo, campos[0].trim(), campos[1].trim(), campos[2].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe el beneficiario seguro con esos datos " );
                        }
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[3]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[4] + k + " el campo de porcentaje no es numérico o es incorrecto");
                    }
                }
                else if (opcion.equals("2-3")) //Beneficiarios Seguros - ELIMINAR
                {
                    int tokensFijos = 3;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existeBeneficiarioSeguro(idGrupo, campos[0].trim(), campos[1].trim(), campos[2].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe el beneficiario seguro con esos datos");
                        }
                    }
                }
                else if (opcion.equals("3-1")) //Beneficiarios Por Tipo de Aportación - AGREGAR
                {
                    int tokensFijos = 7;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[3]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[4] + k + " el campo de Aportación Patrimonial no es numérico o es incorrecto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[4]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[5] + k + " el campo de Aportación Ordinaria no es numérico o es incorrecto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[5]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[6] + k + " el campo de Aportación Universitaria no es numérico o es incorrecto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[6]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[7] + k + " el campo de Aportación Extraordinaria no es numérico o es incorrecto");
                    }
                }
                else if (opcion.equals("3-2")) //Beneficiarios Por Tipo de Aportación - MODIFICAR
                {
                    int tokensFijos = 9;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existeBeneficiarioPorTipoDeAportacion(idGrupo, campos[0].trim(), campos[1].trim(), campos[2].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe el beneficiario por tipo de aportación con esos datos");
                        }
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[5]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[6] + k + " el campo de Aportación Patrimonial no es numérico o es incorrecto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[6]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[7] + k + " el campo de Aportación Ordinaria no es numérico o es incorrecto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[7]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[8] + k + " el campo de Aportación Universitaria no es numérico o es incorrecto");
                    }
                    if (!HerramientasVarias.esPorcentaje(campos[8]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[9] + k + " el campo de Aportación Extraordinaria no es numérico o es incorrecto");
                    }
                }
                else if (opcion.equals("3-3")) //Beneficiarios Por Tipo de Aportación - ELIMINAR
                {
                    int tokensFijos = 3;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existeBeneficiarioPorTipoDeAportacion(idGrupo, campos[0].trim(), campos[1].trim(), campos[2].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe el beneficiario por tipo de aportación con esos datos");
                        }
                    }
                }
                else if (opcion.equals("4-1")) //Seguros - AGREGAR
                {
                    int tokensFijos = 8;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        String cadena = campos[0].trim() + campos[4].trim() + campos[5].trim();
                        if(segurosExistentes.contains(cadena))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": el Número de Póliza y Aseguradora ya existen en el archivo para este participante, estos datos no deben repetirse");
                        }
                        else
                        {
                            segurosExistentes.add(cadena);
                        }
                    }
                    if ((campos[2].trim().toLowerCase().equals("mensual")) || (campos[2].trim().toLowerCase().equals("anual")))
                    {}else
                     {
                        errroresDatos.addElement("> Error:" + abcArray[3] + k + " el campo de Forma de Pago es incorrecto");
                     }
                    if (!HerramientasVarias.esPorcentaje(campos[3]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[4] + k + " el campo de Monto no es numérico o es incorrecto");
                    }
                    // <editor-fold defaultstate="collapsed" desc="Fecha">
//                    if (NegValidacion.validaFecha(campos[6]))
//                    {
//                        errroresDatos.addElement("> Error:" + abcArray[7] + k + " la fecha de Inicio Vigencia es incorrecta");
//                    }
//                    if (NegValidacion.validaFecha(campos[7]))
//                    {
//                        errroresDatos.addElement("> Error:" + abcArray[8] + k + " la fecha de Fin Vigencia es incorrecta");
//                    }
                        // </editor-fold>
                }
                else if (opcion.equals("4-2")) //Seguros - MODIFICAR
                {
                    int tokensFijos = 10;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        String cadena = campos[0].trim() + campos[8].trim() + campos[9].trim();
                        if(segurosExistentes.contains(cadena))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": el Número de Póliza y Aseguradora Nuevos ya existen en el archivo para este participante, estos datos no deben repetirse");
                        }
                        else
                        {
                            segurosExistentes.add(cadena);
                        }
                        if(!beanBeneficiarios.existeSeguro(idGrupo, campos[0].trim(), campos[4].trim(), campos[5].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe el seguro con esos datos, verifique la clave, el número de póliza, así como la aseguradora");
                        }
                    }
                    if ((campos[2].trim().toLowerCase().equals("mensual")) || (campos[2].trim().toLowerCase().equals("anual")))
                    {}else
                     {
                        errroresDatos.addElement("> Error:" + abcArray[3] + k + " el campo de Forma de Pago es incorrecto");
                     }
                    if (!HerramientasVarias.esPorcentaje(campos[3]))
                    {
                        errroresDatos.addElement("> Error:" + abcArray[4] + k + " el campo de Monto no es numérico o es incorrecto");
                    }
                    // <editor-fold defaultstate="collapsed" desc="Fecha">
//                    if (NegValidacion.validaFecha(campos[6]))
//                    {
//                        errroresDatos.addElement("> Error:" + abcArray[7] + k + " la fecha de Inicio Vigencia es incorrecta");
//                    }
//                    if (NegValidacion.validaFecha(campos[7]))
//                    {
//                        errroresDatos.addElement("> Error:" + abcArray[8] + k + " la fecha de Fin Vigencia es incorrecta");
//                    }
                        // </editor-fold>
                }
                else if (opcion.equals("4-3")) //Seguros - ELIMINAR
                {
                    int tokensFijos = 3;
                    String campos[] = s4.split(",");
                    if (campos.length != tokensFijos)
                    {
                        errroresDatos.addElement("> Linea " + k + ": El numero de campos es erroneo, se necesitan " + tokensFijos + " y hay " + campos.length);
                        break;
                    }
                    if (!clavesActivas.contains(campos[0]))
                    {
                        errroresDatos.addElement("> Linea " + k + ": La clave " + campos[0] + " no existe entre los participantes Activos ");
                    }
                    else
                    {
                        if(!beanBeneficiarios.existeSeguro(idGrupo, campos[0].trim(), campos[1].trim(), campos[2].trim()))
                        {
                            errroresDatos.addElement("> Error en el registro " + k + ": No existe el seguro con esos datos, verifique la clave, el número de póliza, así como la aseguradora");
                        }
                    }
                }
            }
            bufferedreader.close();
            filereader.close();
        }
        catch (IOException ioexception)
        {
            ioexception.printStackTrace();
        }
        mensaje = muestraErrores();
        return mensaje;
    }

    private boolean verificaParticipanteJubilado(String idParticipante){
        boolean encontrado=false;

	if(!objParticipantesJubilados.isEmpty()){
            String estado= (String) objParticipantesJubilados.get(idParticipante);
            if(estado!=null){encontrado=true;}
        }
	return encontrado;
    }

	private void recuperaParticipantesJubilados(int idGrupo,int plan){
		try{
		objParticipantesJubilados= new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtenIdCuentasEstadoJubilado(312,idGrupo,plan);
		}catch(Exception e){
			e.printStackTrace();
		}

	}

	public double obtenTotal() {
		return total;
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

	private void verificaDatos3(String nombreArchivo,int idGrupo,String plan) throws
		NumberFormatException, SQLException, NamingException {//Monex
		int i = 0, renglon = 0;
		boolean flag = false;
		double apoEmpresa = 0;
		double apoEmpleado = 0;
		double apoVoluntaria = 0;

		String s1 = "";
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			BufferedReader bufferedreader = new BufferedReader(filereader);
			Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			String s4;
			while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				renglon++;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
					String s2 = stringtokenizer.nextToken();

					if(j==20) apoEmpresa = Double.parseDouble(s2);
					if(j==21) apoEmpleado = Double.parseDouble(s2);
					if(j==22) apoVoluntaria = Double.parseDouble(s2);

				if (!reglasCumplidas3(s2, j, idGrupo, plan)) {
					try {

						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
												 "\t" + nombreColumnas1[j] + "\tError : '" +
												 s2 + "'");
					} catch (ArrayIndexOutOfBoundsException e) {
						errroresDatos.addElement(">" + e.getMessage() +
							" Renglon con error en Numero de  campos ! ");
					}

					}
					if(j==21 & (((String)parametros.get("29")).equals("Si") || ((String)parametros.get("54")).equals("Si")) ){
						verificaMaximoAportar(apoEmpresa,apoEmpleado,parametros,renglon);
					}
					j++;
				}
				if (j != 27) {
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

		for (int k = 0; k < auxNombres.size(); k++) {
					String s3 = (String) auxNombres.elementAt(k);
					for (int i1 = 0; i1 < auxNombres.size(); i1++) {
						if (k != i1) {
							String s6 = (String) auxNombres.elementAt(i1);
							if (s3.equals(s6)) {
								String sw1 = "> " + abcArray[2] + " , " + (k + 1);
								String sw2 = "\tNombre repetido: '" + s3 + "'";
								errroresDatos.addElement(sw1 + sw2);
							}
						}
					}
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
	}

	private void verificaDatos2(String nombreArchivo,int idGrupo,String plan) throws
		NumberFormatException, SQLException, NamingException {//Con informacion de Salarios
		int i = 0, renglon = 0;
		boolean flag = false;
		double salarioBruto = 0;
		double salarioNeto = 0;
		double apoEmpresa = 0;
		double apoEmpleado = 0;

		String s1 = "";
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			BufferedReader bufferedreader = new BufferedReader(filereader);
			Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
			String[] mecanicaAportacionMax  =	{"Salario Neto","Salario Bruto"};

			String s4;
			while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				renglon++;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
					String s2 = stringtokenizer.nextToken();

					if(j==10) salarioBruto = Double.parseDouble(s2);
					if(j==11) salarioNeto = Double.parseDouble(s2);
					if(j==12) apoEmpresa = Double.parseDouble(s2);
					if(j==13) apoEmpleado = Double.parseDouble(s2);

					if (!reglasCumplidas2(s2, j,idGrupo,plan)) {
						try{
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas1[j] + "\tError : '" + 				 s2 + "'");
					}catch(ArrayIndexOutOfBoundsException e){
						errroresDatos.addElement(">"+e.getMessage()+" Renglon con error en Numero de  campos ! ");
					}
					}
					if(j==14 & (((String)parametros.get("29")).equals("Si") || ((String)parametros.get("54")).equals("Si")) ){
						verificaMaximoAportar(apoEmpresa,apoEmpleado,salarioBruto,salarioNeto,parametros,renglon,mecanicaAportacionMax);
					}
					j++;
				}
				if (j != 16) {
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
	}

    private void verificaDatos1(String nombreArchivo,int idGrupo,String plan) throws NumberFormatException, SQLException, NamingException {
		
        int i = 0, renglon = 0;
	boolean flag = false;
	double apoEmpresa = 0;
	double apoEmpleado = 0;

	String s1 = "";
	
        try{
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            String s4;
            while((s4 = bufferedreader.readLine()) != null){
                int j = 0;
                renglon++;
		
                if(errroresDatos.size()>20){break;}
                    for(StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
                        String s2 = stringtokenizer.nextToken();

			if (!reglasCumplidas1(s2, j,idGrupo,plan)) {
			try {
							errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" +
													 nombreColumnas1[j] + "\tError : '" + s2 + "'");
						} catch (ArrayIndexOutOfBoundsException e){
							errroresDatos.addElement("> "+e.getMessage());
						}
					}

					j++;
				}
				//if (j != 7) {//Originalmente eran 7 las columnas que revisaba. Ahora son 13
				if (j != 13) {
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

	}

    private void verificaDatInfonavit(String nombreArchivo,int idGrupo,String plan) throws NumberFormatException, SQLException, NamingException {//Sin informacion de Salarios
        int i = 0, renglon = 0, k = 0;
        

	try{
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);

            String s4;
            while((s4 = bufferedreader.readLine()) != null){
                int j = 0;
		renglon++;

		if(errroresDatos.size()>20){break;}
                
		for(StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
                    String s2 = stringtokenizer.nextToken();
                    if(!reglasInfonavit(s2,j,i,k,idGrupo,plan)){
                        try {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" +
                            columnasInfonavit[j] + "\tError : '" + s2 + "'");
                        }catch (ArrayIndexOutOfBoundsException e){
                            errroresDatos.addElement("> "+e.getMessage());
                        }
                    }
                    j++;
		}
                if(j != (columnasInfonavit.length)){
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos, deben ser " + columnasInfonavit.length + "!");
                }
		i++;
            }
            bufferedreader.close();
            filereader.close();
	}catch(IOException ioexception){
            ioexception.printStackTrace();
	}

    }

    public void verificaDatosAportacionSinInfSalarioPensiones(String nombreArchivo, int idGrupo, String plan) throws NumberFormatException, SQLException, NamingException//Alex Montoya   23/06/08
    {
        int renglon = 1;
        Set claves = new HashSet();

        FileReader filereader = null;
        BufferedReader bufferedreader = null;

        try // Verificando Datos en el Archivo
        {
            String lineaActual = null;

            File archivo = new File(nombreArchivo);
            FileInputStream fis = new FileInputStream(archivo);
            int longitud = (int) archivo.length();
            byte[] bytesArchivo = new byte[longitud];
            fis.read(bytesArchivo);

            StringTokenizer st = new StringTokenizer(new String(bytesArchivo), "\n");

            lineaActual = st.nextToken();//La primer linea es la cabecera del archivo
            lineaActual = (lineaActual.replaceAll(",,", "")).trim();
            if(lineaActual.endsWith(","))lineaActual = lineaActual.substring(0, lineaActual.length()-1);


            while (st.hasMoreTokens()) {
                lineaActual = st.nextToken();
                renglon++;

                String elementoActual = null;
                int numeroElementoActual = 0;


                for (StringTokenizer stringtokenizer = new StringTokenizer(lineaActual, ","); stringtokenizer.hasMoreTokens();numeroElementoActual++) {
                    elementoActual = stringtokenizer.nextToken();

                    if (numeroElementoActual == 0) {
                        if (!claves.add(elementoActual.trim())) {//Checar que la clave no este repetida
                            if (errroresDatos.size() >= sis.neg.NegConstantes.MAXIMO_ERRORES_EN_VISTA) {
                                errroresDatos.add(new String(">\t\tDEMASIADOS ERRORES PARA MOSTRARSE..."));
                                return;
                            }
                            errroresDatos.add("Fila #" + renglon + " : La clave del participante no debe ser mayor de 19 caracteres.");
                        }
						if (elementoActual.length() > sis.neg.NegConstantes.MAX_LONGITUD_CLAVE_PARTICIPANTE)
                            errroresDatos.add("Fila #" + renglon + " : La clave del participante no debe ser mayor de " + sis.neg.NegConstantes.MAX_LONGITUD_CLAVE_PARTICIPANTE + " caracteres.");

                    }

                    if (numeroElementoActual == 2) {
                     if (!rfcs.add(elementoActual.trim()))//Si el rfc ya se encontraba en el archivo
                        {
                            if (errroresDatos.size() >= sis.neg.NegConstantes.MAXIMO_ERRORES_EN_VISTA) {
                                errroresDatos.add(new String(">\t\tDEMASIADOS ERRORES PARA MOSTRARSE..."));
                                return;
                            }
                            errroresDatos.add("Fila #" + renglon + " : RFC repetido.");
                        }
                    }


                    if (!reglasCumplidasAportacionSinInfSalarioPensiones(elementoActual.trim(), numeroElementoActual, idGrupo, plan, renglon)) {

                        if (errroresDatos.size() >= sis.neg.NegConstantes.MAXIMO_ERRORES_EN_VISTA) {
                            errroresDatos.add(new String(">\t\tDEMASIADOS ERRORES PARA MOSTRARSE..."));
                            return;
                        }

                        errroresDatos.addElement("> " + nombreColumnasAportacionPensiones[numeroElementoActual] + ", " + (renglon) + "\t" + nombreColumnasAportacionPensiones[numeroElementoActual] + "\tError : '" + elementoActual + "'");
                    }
                }
                if (numeroElementoActual < 9)//Checar la longitud de los campos
                {
                    errroresColumnas.add("Error en número de columnas, verificar.");
                }
            }



        } catch (IOException ioexception) {
        } finally {
            try {
                if (bufferedreader != null) {
                    bufferedreader.close();
                }
                if (filereader != null) {
                    filereader.close();
                }
            } catch (Exception e) {
            }
        }
    }

    public boolean reglasCumplidasAportacionSinInfSalarioPensiones(String dato, int i, int idGrupo, String plan, int fila) {
        try {
            switch (i) {
                case 0://ID
                    break;
                case 1: //Nombre
                    if (!(dato.trim().length() >= 2 && dato.trim().length() <= sis.neg.NegConstantes.LongitudesCampos.NOMBRE)) {
                        errroresDatos.add("Fila #" + fila + ": El Nombre debe tener m&iacute;nimo 2 y como m&aacute;ximo " + sis.neg.NegConstantes.LongitudesCampos.NOMBRE + " caracteres.");
                    }
                    break;
                case 3://FECHA
                    if (!HerramientasVarias.validaFecha2(dato.trim())) {
                        errroresDatos.add("Fila #" + fila + " : La fecha es inválida.");
                    }
                    break;
                case 4://Aportacion Empresa Basica
                    if (HerramientasVarias.esNumero(dato)) {
                    } else {
                        errroresDatos.add("Fila #" + fila + " : La Aportación de Empresa Básica no debe de tener caracteres especiales.");
                    }
                    if(dato.length() > sis.neg.NegConstantes.MAX_LONGITUD_MONTO){
                            errroresDatos.add("Fila #" + (fila) + " : La Aportación de Empresa Básica no debe ser mayor a " + sis.neg.NegConstantes.MAX_LONGITUD_MONTO + " caracteres.");
                        }
                    break;

                case 5://Aportacion Empresa Adicional
                    if (HerramientasVarias.esNumero(dato)) {
                    } else {
                        errroresDatos.add("Fila #" + fila + " : La Aportación de Empresa Adicional no debe de tener caracteres especiales.");
                    }
                    if(dato.length() > sis.neg.NegConstantes.MAX_LONGITUD_MONTO){
                            errroresDatos.add("Fila #" + (fila) + " : La Aportación de Empresa Adicional no debe ser mayor a " + sis.neg.NegConstantes.MAX_LONGITUD_MONTO + " caracteres.");
                        }
                    break;

                case 6://Aportacion Empleado Basica
                    if (HerramientasVarias.esNumero(dato)) {
                    } else {
                        errroresDatos.add("Fila #" + fila + " : La Aportación de Empleado Básica no debe de tener caracteres especiales.");
                    }
                    if(dato.length() > sis.neg.NegConstantes.MAX_LONGITUD_MONTO){
                            errroresDatos.add("Fila #" + (fila) + " : La Aportación de Empleado Básica no debe ser mayor a " + sis.neg.NegConstantes.MAX_LONGITUD_MONTO + " caracteres.");
                        }
                    break;

                case 7://Aportacion Empleado Voluntaria
                    if (HerramientasVarias.esNumero(dato)) {
                    } else {
                        errroresDatos.add("Fila #" + fila + " : La Aportación de Empleado Adicional no debe de tener caracteres especiales.");
                    }
                    if(dato.length() > sis.neg.NegConstantes.MAX_LONGITUD_MONTO){
                            errroresDatos.add("Fila #" + (fila) + " : La Aportación de Empleado Adicional no debe ser mayor a " + sis.neg.NegConstantes.MAX_LONGITUD_MONTO + " caracteres.");
                        }
                    break;

                case 8://Aportacion Empleado Complementaria
                    if (HerramientasVarias.esNumero(dato)) {
                    } else {
                        errroresDatos.add("Fila #" + fila + " : La Aportación de Empleado Complementaria no debe de tener caracteres especiales.");
                    }
                    if(dato.length() > sis.neg.NegConstantes.MAX_LONGITUD_MONTO){
                            errroresDatos.add("Fila #" + (fila) + " : La Aportación de Empleado Complementaria no debe ser mayor a " + sis.neg.NegConstantes.MAX_LONGITUD_MONTO + " caracteres.");
                        }
                    break;
                default:
                    break;
            }
        } catch (Exception e) {
            return false;
        }
        return dato.indexOf("'") <= -1;
    }


	public void verificaNombre(String nombre)throws Exception {
                //System.out.println("Nombre: " + nombre);
                //System.out.println("Nombre2: " + sis.neg.Neg.formaUTF8(nombre));
                //System.out.println("Nombre3: " + nombre.getBytes("ISO-8859-1"));
		if (nombre!=null){
		auxNombres.addElement(nombre);

            if (!(sis.neg.NegValidacion.validarNombre(nombre)).equals("")) {
			errroresDatos.addElement("El nombre: '" + nombre + "' tiene caracteres invalidos.");
            }

		}else{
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
        
    public void verificaRFCSet(String s) throws Exception {
        if(!hashRfc.add(s)){
            errroresDatos.addElement("\n\tPARTICIPANTE REPETIDO repetido: '" + s + "'");
        }
    }                

	public void verificaCLABE(String s) throws Exception {
		if (s.length()<18) {
			errroresDatos.addElement("La CLABE debe ser de 18 digitos.");
		}
	}
        
    public void verificaCLABEDeposito(String s) throws Exception {
                
        try{
            Long.parseLong(s);
        }catch(Exception e){
            errroresDatos.addElement("La CLABE debe ser numérica.");
        }
                
	if(s.length()>18){
            errroresDatos.addElement("La CLABE debe ser menor de 19 dígitos.");
        }
                
        if (s.length()<16) {
            errroresDatos.addElement("La CLABE debe ser de 16 o 18 dígitos.");
        }
    }
    
    public void verificaCuentaDeposito(String s) throws Exception {
                
        try{
            Long.parseLong(s);
        }catch(Exception e){
            errroresDatos.addElement("La Cuenta debe ser numérica.");
        }
                
	if(s.length()>18){
            errroresDatos.addElement("La Cuenta debe ser menor de 19 dígitos.");
        }
                
        if (s.length()<16) {
            errroresDatos.addElement("La Cuenta debe ser de 16 o 18 dígitos.");
        }
    }    
    

	public void verificaTipo(String s) throws Exception {
		if (!(s.equals("B") || s.equals("C") || s.equals("D") || s.equals("N"))) {
			errroresDatos.addElement(s +": No es un tipo valido debe ser B,C,D o F.");
		}
	}

	public void verificaBeneficiarioSeguro(String s) throws Exception {
		if (!(s.equals("1") || s.equals("2"))) {
			errroresDatos.addElement(s +": Los tipos de beneficiarios validos deben ser 1 o 2, se coloco: " + s + ".");
		}
	}

	public boolean verificaTipoBeneficiarioSeguro(String s) throws Exception {
		boolean verificacion = true;
		if (!(s.equals("1") || s.equals("2"))) { // El tipo 1 es Beneficiario, y el tipo 2 es seguro
			errroresDatos.addElement("Los tipos validos son: 1 y 2, se coloco: " + s + ".");
			verificacion = false;
		}
		return verificacion;
	}

	public boolean verificaTipoTipoBeneficiarioSeguro(String s, String tipo) throws Exception { // El tipo indica si es un Beneficiario o un seguro
		boolean verificacion = true;
		if(tipo.equals("1")){
			if (!(s.equals("1") || s.equals("2") || s.equals("3"))) { // Para Beneficiario hay opciones 1 (Beneficiario Estudiante), 2 (Beneficiario Seguro de Vida), 3 BeneficiarioAportaciones
													 // Para Seguro hay una opcion, que es 1
				errroresDatos.addElement("Los tipos validos para Beneficiario son: 1,2 y 3 se coloco: " + s + ".");
				verificacion = false;
			}
		}else if(tipo.equals("2")){
			if (!(s.equals("1"))) { //Solo existe un tipo de Seguro Valido
									// Para Seguro hay una opcion, que es 1
				errroresDatos.addElement("El tipo de Seguro valido es 1, se coloco: " + s + ".");
				verificacion = false;
			}
		}
		return verificacion;
	}


        public static String validaPorcentaje(double porcentaje) {
		String valido = "";

		if (porcentaje < 0.0 || porcentaje > 100.0) {
			valido = "El valor porcentaje es incorrecto.\n";
		}
		return valido;
	}

	public static String verificaEdadActual(String s) throws Exception {
                String valido = "";
		try{
			if (Integer.parseInt(s) < 0 || Integer.parseInt(s) > 99) { //
				valido = s + " No es una edad valida, verificar\n";
			}
		}catch(Exception e){
			valido = s + " No es una edad valida, verificar\n";
		}
                return valido;
	}

	public void verificaMaximoAportar(double apoEmpresa, double apoEmpleado, double salarioBruto, double salarioNeto, Hashtable parametros, int renglon, String [] mecanicaAportacionMaxima) {
		double limite = 0, minimo = 0;

		if(((String)parametros.get("29")).equals("Si")){
			if(((String)parametros.get("52")).equals("Porcentaje")){
				if( mecanicaAportacionMaxima[Integer.parseInt((String)parametros.get("51"))].equals("Salario Neto")){
					limite = salarioNeto * (Double.parseDouble((String)parametros.get("50"))/100);
				} else {
					limite = salarioBruto * (Double.parseDouble((String) parametros.get("50")) / 100);
				}
			}else{
				limite = Double.parseDouble((String)parametros.get("53"));
			}
			if((apoEmpresa+apoEmpleado)>limite) errroresDatos.addElement("El monto de aportacion " + sis.neg.HerramientasFormato.formatoNumero(apoEmpresa+apoEmpleado) +  " es mayor al permitido -> " + sis.neg.HerramientasFormato.formatoNumero(limite) + " en el renglon " + renglon + ".");
		}

		if(((String)parametros.get("54")).equals("Si")){
			if(((String)parametros.get("55")).equals("Porcentaje")){
				if (mecanicaAportacionMaxima[Integer.parseInt((String) parametros.get("56"))].equals("Salario Neto")) {
					minimo = salarioNeto * (Double.parseDouble((String) parametros.get("57")) / 100);
				} else {
					minimo = salarioBruto * (Double.parseDouble((String) parametros.get("57")) / 100);
				}
			}else{
				minimo = Double.parseDouble((String)parametros.get("58"));
			}
			if((apoEmpresa+apoEmpleado)<minimo) errroresDatos.addElement("El monto de aportacion " + sis.neg.HerramientasFormato.formatoNumero(apoEmpresa+apoEmpleado) +  " es menor al permitido -> " + sis.neg.HerramientasFormato.formatoNumero(minimo) + " en el renglon " + renglon + ".");
		}
	}

	public void verificaMaximoAportar(double apoEmpresa, double apoEmpleado, Hashtable parametros, int renglon) {
		double limite = 0, minimo = 0;

		if(((String)parametros.get("29")).equals("Si")){
			limite = Double.parseDouble((String)parametros.get("53"));
			if((apoEmpresa+apoEmpleado)>limite) errroresDatos.addElement("El monto de aportacion " + sis.neg.HerramientasFormato.formatoNumero(apoEmpresa+apoEmpleado) +  " es mayor al permitido -> " + sis.neg.HerramientasFormato.formatoNumero(limite) + " en el renglon " + renglon + ".");
		}

		if(((String)parametros.get("54")).equals("Si")){
				minimo = Double.parseDouble((String)parametros.get("58"));
				if((apoEmpresa+apoEmpleado)<minimo) errroresDatos.addElement("El monto de aportacion " + sis.neg.HerramientasFormato.formatoNumero(apoEmpresa+apoEmpleado) +  " es menor al permitido -> " + sis.neg.HerramientasFormato.formatoNumero(minimo) + " en el renglon " + renglon + ".");
			}
		}

		public boolean reglasCumplidas3(String s, int i, int idGrupo, String plan) {//Monex
			try {
				switch (i) {
				case 1:
					verificaNombre(s);
					break; // '\002'
				case 2:
				verificaRFC(s);
				break; // '\002'
				case 5:
					verificaNumeroMaximo(s,3);
					break; // Cesar 280607
				case 6:
					verificaNumeroMaximo(s,4);
					break; // Cesar 280607
				case 7:
					verificaNumeroMaximo(s,2);
					break; // Cesar 280607
				case 8:
					verificaNumeroMaximo(s,7);
					break; // Cesar 280607
				case 20:
					new Float(s).doubleValue();
					break;
				case 21:
					new Float(s).doubleValue();
					break;
				case 22:
					new Float(s).doubleValue();
					break; // '\n'
				default:
					break;
				}
			} catch (Exception e) {
				return false;
			}
			return s.indexOf("'") <= -1;
		}

	public boolean verificaDouble(String s) {
		try {
				new Float(s).doubleValue();
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

	public boolean reglasCumplidas2(String s, int i, int idGrupo, String plan) {//Con informacion de Salarios
		try {
			switch (i) {
			case 1:
				verificaNombre(s); // Agrega un elemento al vector nombres donde posteriormente se revisara si hay duplicado
				break;
			case 2:
				verificaRFC(s);
				break; // '\002'
	case 5:
		verificaNumeroMaximo(s,3);
		break; // Cesar 280607
	case 6:
		verificaNumeroMaximo(s,4);
		break; // Cesar 280607
	case 7:
		verificaNumeroMaximo(s,2);
		break; // Cesar 280607
	case 8:
		verificaNumeroMaximo(s,7);
		break; // Cesar 280607

			case 10:
				new Float(s).doubleValue();
				break;
			case 11:
				new Float(s).doubleValue();
				break;
			case 12:
				total += new Float(s).doubleValue();
				break; // '\004'
			case 13:
				total += new Float(s).doubleValue();
				break; // '\t'
			case 14:
				total += new Float(s).doubleValue();
				break; // '\n'
			default:
				break;
			}
		} catch (Exception e) {
			return false;
		}
		return s.indexOf("'") <= -1;
	}

    public boolean reglasCumplidas1(String s, int i, int idGrupo, String plan) {//Sin informacion de Salarios

        try{
            switch (i) {
                        case 1:
                            verificaNombre(s);
                            break;
			case 2:
                            verificaRFC(s);
                            break;
                        case 5:
                            verificaNumeroMaximo(s,3);
                            break;
                        case 6:
                            verificaNumeroMaximo(s,4);
                            break;
                        case 7:
                            verificaNumeroMaximo(s,2);
                            break;
                        case 8:
                            verificaNumeroMaximo(s,7);
                            break;
			case 10:
				total+=new Float(s).doubleValue();
				break;
			case 11:
				total+=new Float(s).doubleValue();
				break;
			case 12:
				total+=new Float(s).doubleValue();
				break;
			default: break;
		}
	}
	catch (Exception e) {
		return false;
	}
	return s.indexOf("'") <= -1;
    }

    public boolean reglasEducacional(String s, int i, int idGrupo, String plan) {

        try{
            switch (i) {
                        case 1:
                            verificaNombre(s);
                            break;
			case 2:
                            verificaRFCSet(s);
                            break;
                        case 5:
                            verificaNumeroMaximo(s,3);
                            break;
                        case 6:
                            verificaNumeroMaximo(s,4);
                            break;
                        case 7:
                            verificaNumeroMaximo(s,2);
                            break;
                        case 8:
                            verificaNumeroMaximo(s,7);
                            break;
                        case 9:
                                verificaCuentaDeposito(s);
                                break;
                        case 10:
                                verificaCLABEDeposito(s);
                                break;
			case 11:
				total+=new Float(s).doubleValue();
				break;
			case 12:
				total+=new Float(s).doubleValue();
				break;
			case 13:
				total+=new Float(s).doubleValue();
				break;
			default: break;
		}
	}
	catch (Exception e) {
		return false;
	}
	return s.indexOf("'") <= -1;
    }    
    
    public boolean reglasSinInfDeSalarioConFechaNac(String s, int i, int idGrupo, String plan) {

        try{
            switch (i) {
                        case 1:
                            verificaNombre(s);
                            break;
			case 2:
                            verificaRFCSet(s);
                            break;
                        case 5:
                            verificaNumeroMaximo(s,3);
                            break;
                        case 6:
                            verificaNumeroMaximo(s,4);
                            break;
                        case 7:
                            verificaNumeroMaximo(s,2);
                            break;
                        case 8:
                            verificaNumeroMaximo(s,7);
                            break;
                        case 9:
                            if(!HerramientasVarias.validaFecha2(s.trim())) {
                                errroresDatos.add("Fila #" + i + " : La fecha " + s + " no es correcta.");
                            }
                            break;
			case 10:
                            total+=new Float(s).doubleValue();
                            break;
			case 11:
                            total+=new Float(s).doubleValue();
                            break;
			case 12:
                            total+=new Float(s).doubleValue();
                            break;
			default: break;
		}
	}
	catch (Exception e) {
		return false;
	}
	return s.indexOf("'") <= -1;
    }    
    
    
    public boolean reglasInfonavit(String s,int i,int j,int k,int idGrupo,String plan) {
        try{
            switch(i){
                case 0:{
                        if(hashIdPrestamos.contains(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Repetido.");

                        }
                        hashIdPrestamos.add(s);
                        if (sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor Numérico.");
                        }
                        break;
                       }
                case 1:{
                        if(hashNumeroSeguridadSocial.contains(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Repetido.");
                        }
                        hashNumeroSeguridadSocial.add(s);
                        if (sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor Numérico.");
                        }
                        break;
                       }
                case 2:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 3:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 4:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 5:{
                        String error = verificaEdadActual(s);
                        if (!error.equals("")) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] "+error+".");
                        }
                        break;
                       }
                case 6:{
                        if(hashRfc.contains(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Repetido.");
                        }
                        hashRfc.add(s);
                        break;
                       }
                case 7:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 8:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 9:{
                        if (!HerramientasVarias.validaFecha2(s.trim())) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] La fecha es inválida.");
                        }
                        break;
                       }
                case 10:{
                        if(!(s.equals("1") | s.equals("2"))){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Masculino[1], Femenino[2].");
                        }
                        break;
                       }
                case 11:{
                        if(!(s.equals("1") | s.equals("2"))){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Casado[1], Soltero[2].");
                        }
                        break;
                       }
                case 12:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 13:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 14:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 15:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 16:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 17:{
                        if (sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor de tipo Numérico.");
                        }
                        break;
                       }
                case 18:{
                        if (sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor de tipo Numérico.");
                        }
                        break;
                       }
                case 19:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 20:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 21:{
                        if (NegValidacion.pruebaDeCadenaConAcentos(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Valor con caracteres invalidos.");
                        }
                        break;
                       }
                case 22:{
                        String error = NegValidacion.validaCorreoElectronico(s);
                        if (!error.equals("")) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] "+error+".");
                        }
                        break;
                       }
                case 23:{
                        if (!HerramientasVarias.validaFecha2(s.trim())) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] La fecha es inválida.");
                        }
                        break;
                       }
                case 24:{
                        if (!HerramientasVarias.validaFecha2(s.trim())) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] La fecha es inválida.");
                        }
                        break;
                       }
                case 25:{
                        if (sis.neg.NegValidacion.pruebaDeCadenaAlfaNumerica(s)) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] El valor no es Alfanumérico.");
                        }
                        break;
                       }
                case 26:{
                        if(sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor Numérico.");
                        }
                        break;
                       }
                case 27:{
                        if(!HerramientasVarias.esNumero(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] '"+s+"' Formato Incorrecto.");
                        }
                        break;
                       }
                case 28:{
                        if(!HerramientasVarias.esNumero(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] '"+s+"' Formato Incorrecto.");
                        }
                        break;
                       }
                case 29:{
                        if(!HerramientasVarias.esNumero(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] '"+s+"' Formato Incorrecto.");
                        }
                        break;
                       }
                case 30:{
                        if(sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor Numérico.");
                        }
                        break;
                       }
                case 31:{
                        String error = NegValidacion.validaPorcentaje(Double.parseDouble(s));
                        if (!error.equals("")) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] "+error+".");
                        }
                        break;
                       }
                case 32:{
                        String error = NegValidacion.validaPorcentaje(Double.parseDouble(s));
                        if (!error.equals("")) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] "+error+".");
                        }
                        break;
                       }
                case 33:{
                        if(!HerramientasVarias.esNumero(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] '"+s+"' Formato Incorrecto.");
                        }
                        break;
                       }
                case 34:{
                        if(sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor Numérico.");
                        }
                        break;
                       }
                case 35:{
                        if(sis.neg.NegValidacion.pruebaSoloNumeros(s)){
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] Datos Incorrectos, Valor Numérico.");
                        }
                        break;
                       }
                case 36:{
                        if (!HerramientasVarias.validaFecha2(s.trim())) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] La fecha es inválida.");
                        }
                        break;
                       }
                case 37:{
                        if (!HerramientasVarias.validaFecha2(s.trim())) {
                            errroresDatos.addElement("> " + abcArray[i + 1] + ", " + (j + 1) + "\t" + ": [" + columnasInfonavit[i] + "] La fecha es inválida.");
                        }
                        break;
                       }
		default: break;
            }
	}
	catch(Exception e){
            return false;
	}
	return s.indexOf("'") <= -1;
    }


	public boolean reglasCumplidasPensiones(String s, int i, int idGrupo, String plan) {//Pensiones
		try {
			switch (i) {
                case 1:
                    verificaNombre(s); // Agrega un elemento al vector nombres donde posteriormente se revisara si hay duplicado
                    break;
                case 2:
                    verificaRFC(s);
                    break;
                case 10:
                    total+=new Float(s).doubleValue();
                    break;
                case 11:
                    total+=new Float(s).doubleValue();
                    break;
                case 12:
                    total+=new Float(s).doubleValue();
                    break;
                default: break;
            }
        }catch (Exception e) {
            return false;
        }
        return s.indexOf("'") <= -1;
    }

   //Monex Multiplan
   private void verificaDatos4(String nombreArchivo,int idGrupo,String plan) throws NumberFormatException, SQLException, NamingException, Exception ,ArrayIndexOutOfBoundsException{//Monex Multiplan
	   int i = 0, renglon = 0;
	   boolean estadoControl=false;
	   String nombreParticipante="";
	   boolean esJubilado=false;
	   double apoEmpresa = 0;
	   double apoEmpleado = 0;
	   double apoVoluntaria = 0, sueldo = 0.0;
	   String claveParticipante = "";
	   Hashtable parametros =null;
	   Hashtable clavesParticipantes = null;
	   int tipoBeneficiarioSeguro = 0, tipoTipoBeneficiarioSeguro=0, tipoBeneficiarioAportacion =0;
	   int banderaTerminoBeneficiarioEstudiante = 0, banderaTerminoBeneficiarioSeguro = 0,banderaTerminoBeneficiarioAportacion = 0, banderaTerminoSeguro = 0;//5,3,4
	   int termino1aValidacion = 0, contadorCamposBeneficiarioSeguro = 0;

	   // recupera los participantes jubilados
	   recuperaParticipantesJubilados(idGrupo,Integer.parseInt(plan));

	   String s1 = "";
	   try { // Verificando Datos en el Archivo
		   FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
		   BufferedReader bufferedreader = new BufferedReader(filereader);
		   parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

           Hashtable parametrosEtiquetas = null;
            if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);
            }

		   clavesParticipantes = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().obtenerClavesParticipantesConBeneficiariosSeguros(idGrupo,plan);
		   String s4;
		   int k = 0;
		   int indexNombre=0;
		   double minimo=Double.parseDouble((String)parametros.get("112"));

		   while((s4 = bufferedreader.readLine()) != null) {
			     k++;
				 int tokensFijos = 16;
				 String campos[] = s4.split(",",tokensFijos+1);
				 if(campos.length < tokensFijos){
					 errroresDatos.addElement("> Linea "+k+": El numero de campos erroneo se necesitan al menos "+(tokensFijos+1)+" y hay "+campos.length);
					 continue;
				 }

				 for(int x = 0 ; x< campos.length ; x++)
				 {
					 if (x < 10 && !reglasCumplidas4(campos[x], x, idGrupo, plan, parametros,parametrosEtiquetas, 0))
						errroresDatos.addElement("> " + abcArray[x+1] + ", " + k + "\t" + "\tError : '" + campos[x] + "'");
					 if (campos[x].equals(""))
						 errroresDatos.addElement("> No puede haber campos vacios, " + abcArray[x + 1] + k);
				 }
				 esJubilado = verificaParticipanteJubilado(campos[0]);

				 if (esJubilado) { // si es jubilado se agrega el error al vector de errores y se rompre el ciclo para revisar otros registros
					   errroresDatos.addElement("> El Participante." + campos[1] + " esta Jubilado y no puede aportar");
				   }
				if(campos[10].length() != 18){
					errroresDatos.addElement("> Error:"+ abcArray[11]+k+" el numero de cuenta debe contener 18 digitos");
				}

	            if(campos[11].length() != 18){
					errroresDatos.addElement("> Error:"+ abcArray[12]+k+" el numero de cuenta debe contener 18 digitos");
				}

				try{
					Double.parseDouble(campos[12]);
				}catch (Exception e)
				{
					errroresDatos.addElement("> Error: "+ abcArray[13]+k+ ","+campos[12]+" no es un numero valido.");

				}
				try{
					Double.parseDouble(campos[13]);
				}catch (Exception e)
				{
					errroresDatos.addElement("> Error: "+ abcArray[14]+k+","+campos[13]+" no es un numero valido.");

				}
				try{
					Double.parseDouble(campos[14]);
				}catch (Exception e)
				{
					errroresDatos.addElement("> Error: "+ abcArray[15]+k+","+campos[14]+" no es un numero valido.");

				}
				try{
					Double.parseDouble(campos[15]);
				}catch (Exception e)
				{
					errroresDatos.addElement("> Error: "+ abcArray[16]+k+","+campos[15]+" no es un numero valido.");

				}
// <editor-fold defaultstate="collapsed" desc="Beneficiarios">
//				String beneficiarios[];
//				if(campos.length > tokensFijos)
//					beneficiarios = campos[tokensFijos].split(",");
//				else
//					beneficiarios = new String[0];
//				boolean errorCol = false;
//				for(int x = tokensFijos; ((x-tokensFijos) < beneficiarios.length) && !errorCol; x++){
//						int ben_seg = 0;
//						int T_ben_seg = 0;
//						try {
//							ben_seg = Integer.parseInt(beneficiarios[x-tokensFijos]);
//						}catch (ArrayIndexOutOfBoundsException e) {
//											  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma.");
//						} catch (Exception e) {
//							errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] + " debe ser 1 o 2.");
//						}
//						try {
//							x++; //columna de tipo de beneficiario
//							T_ben_seg = Integer.parseInt(beneficiarios[x-tokensFijos]);
//						} catch (ArrayIndexOutOfBoundsException e) {
//							errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma.");
//						} catch (Exception e) {
//							errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] + " debe ser 1 o 2.");
//						}
//						String v = "";
//						switch (ben_seg) {
//						      case 1:
//								switch (T_ben_seg) {
//								          case 1:
//											  x++; //columna de nombre
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna de nombre.");
//											  }
//											  x++; //columna de parentesco
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", columna de parentesco.");
//											  }
//											  x++; //columna de edad
//											  try {
//												  int errores = errroresDatos.size();
//												  verificaEdadActual(beneficiarios[x - tokensFijos]);
//												  if (errroresDatos.size() > errores)
//													  errroresDatos.add("> Error: " + abcArray[x + 1] + k + ","+ ((String)errroresDatos.remove(errores)));
//											  }catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna de edad.");
//											  }
//											  x++; //columna de objetivo
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma de objetivo.");
//											  }
//
//											  x++; //columna ahorro mensual
//											  try {
//												  double ahorro = Double.parseDouble(beneficiarios[x-tokensFijos]);
//												  if(ahorro < minimo)
//													  errroresDatos.addElement("> Error: Se esta bajo el Minimo para Aportaciones Universitarias ($" +minimo + " Monto) con $" + ahorro);
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna ahorro mensual.");
//											  } catch (Exception e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] + " debe ser un numero con decimales.");
//											  }
//											  break;
//										  case 2:
//											  x++; //columna de nombre
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna de nombre.");
//											  }
//											  x++; //columna de parentesco
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna de parentesco.");
//											  }
//											  x++; //columna de porcentaje
//											  try {
//												  double ahorro = Double.parseDouble(beneficiarios[x-tokensFijos]);
//												  if(ahorro > 100)
//													  errroresDatos.addElement("> Error: "+ abcArray[x + 1] + k +" porcentaje invalido, "+ beneficiarios[x-tokensFijos]);
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna de porcentaje.");
//											  } catch (Exception e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] + " debe ser un numero con decimales.");
//											  }
//											  break;
//										  case 3:
//											  x++; //columna de nombre
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//										      } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", columna de nombre.");
//										      }
//											  x++; //columna de parentesco
//											  try{
//												  v+=beneficiarios[x-tokensFijos];
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", columna de parentesco.");
//											  }
//											  x++; //columna de porcentaje
//											  try {
//												  double ahorro = Double.parseDouble(beneficiarios[x-tokensFijos]);
//												  if(ahorro > 100)
//													  errroresDatos.addElement("> Error: "+ abcArray[x + 1] + k +" porcentaje invalido, "+ beneficiarios[x-tokensFijos]);
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna de porcentaje.");
//											  } catch (Exception e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] + " debe ser un numero con decimales.");
//											  }
//											  x++; //columna tipo de Aportacion
//											  try {
//												  int tipo = Integer.parseInt(beneficiarios[x-tokensFijos]);
//												  if(tipo > 4 || tipo <1)
//													  errroresDatos.addElement("> Error: "+ abcArray[x + 1] + k +" tipo invalido, "+ beneficiarios[x-tokensFijos] + ", 1)	Aportación " + (String)parametrosEtiquetas.get("1001") + ",2)	Aportación " +  (String)parametrosEtiquetas.get("1002")+ ", 3)	Aportación " + (String)parametrosEtiquetas.get("1003") + ", 4)	Aportación " + (String)parametrosEtiquetas.get("1026") );
//											  } catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna tipo de Aportacion.");
//											  } catch (Exception e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] + " debe ser un numero con decimales.");
//											  }
//											  break;
//										  default:
//											  try {
//												  errroresDatos.addElement("> Error: " +abcArray[x + 1] + k + "," + beneficiarios[x-tokensFijos] +" debe ser 1, 2 o 3.");
//										      }catch (ArrayIndexOutOfBoundsException e) {
//												  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma.");
//											  }
//
//											  errorCol = !errorCol;
//											  break;
//								}
//								break;
//							case 2:
//								if(T_ben_seg == 1){
//									x++; //columna Nombre aseguradora
//									try{
//										v+=beneficiarios[x-tokensFijos];
//									} catch (ArrayIndexOutOfBoundsException e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna nombre aseguradora.");
//									}
//									x++; //columna Poliza
//									try{
//										v+=beneficiarios[x-tokensFijos];
//									} catch (ArrayIndexOutOfBoundsException e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna Poliza.");
//									}
//									x++; //columna Descripcion
//									try{
//										v+=beneficiarios[x-tokensFijos];
//									} catch (ArrayIndexOutOfBoundsException e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", columna Descripcion.");
//									}
//									x++; //columna monto
//									try {
//										Double.parseDouble(beneficiarios[x - tokensFijos]);
//									} catch (ArrayIndexOutOfBoundsException e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna monto.");
//									} catch (Exception e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x - tokensFijos] + " debe ser un numero con decimales.");
//									}
//									x++; //columna Forma de pago
//									try {
//										if (!beneficiarios[x - tokensFijos].equals("1") && !beneficiarios[x - tokensFijos].equals("2")) {
//											errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x - tokensFijos] + " debe ser un numero entre 1 y 2.");
//										}
//									}catch (ArrayIndexOutOfBoundsException e) {
//											  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna Forma de pago.");
//									}
//
//									x++; //columna Fecha Inicio Vigencia
//									try {
//										HerramientasFecha.
//											convierteCadenaCortaALongReal(
//											beneficiarios[x - tokensFijos]);
//									}catch (ArrayIndexOutOfBoundsException e) {
//											  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la columna Fecha Inicio Vigencia.");
//									} catch (Exception e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x - tokensFijos] + " debe ser un una fecha con formato DD/MM/AAAA.");
//									}
//									x++; //Fecha Fin Vigencia
//									try {
//										HerramientasFecha.
//											convierteCadenaCortaALongReal(
//											beneficiarios[x - tokensFijos]);
//									}catch (ArrayIndexOutOfBoundsException e) {
//											  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma Fecha Fin Vigencia.");
//									} catch (Exception e) {
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x - tokensFijos] + " debe ser un una fecha con formato DD/MM/AAAA.");
//									}
//							    }
//								else {
//									try{
//										errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + "," + beneficiarios[x - tokensFijos] + " debe ser 1.");
//								    }catch (ArrayIndexOutOfBoundsException e) {
//										  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma.");
//									}
//								}
//								break;
//							default:
//								try {
//									errroresDatos.addElement("> Error: " +abcArray[x] + k + "," + beneficiarios[x-tokensFijos - 1] +" debe ser 1 o 2.");
//								}catch (ArrayIndexOutOfBoundsException e) {
//											  errroresDatos.addElement("> Error: " + abcArray[x + 1] + k + ", falta la colunma.");
//								}
//								errorCol = !errorCol;
//								break;
//							}
//				}
// </editor-fold>
			 }
		   bufferedreader.close();
		   filereader.close();
	   } catch (IOException ioexception) {
		   ioexception.printStackTrace();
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

} // fin de metodo

   
    private void verificaEducacional(String nombreArchivo,int idGrupo,String plan) throws NumberFormatException, SQLException, NamingException {

        int i = 0, renglon = 0;
	boolean flag = false;
	double apoEmpresa = 0;
	double apoEmpleado = 0;

	String s1 = "";
	
        try{
	
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            String s4;
	
            while((s4 = bufferedreader.readLine()) != null){
				
                int j = 0;
		renglon++;
		if(errroresDatos.size()>20){break;}
		for(StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
		
                    String s2 = stringtokenizer.nextToken();

                    if(!reglasEducacional(s2, j,idGrupo,plan)){
                        try{
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas1[j] + "\tError : '" + s2 + "'");
                        }catch (ArrayIndexOutOfBoundsException e){
                            errroresDatos.addElement("> "+e.getMessage());
			}
                    }
                    j++;
		}
		
		if(j != 14){
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de  campos !");
                }
		i++;
            }
	
            bufferedreader.close();
            filereader.close();
	
        }catch (IOException ioexception) {
            ioexception.printStackTrace();
	}

    }
    
    private void verificaSinInfDeSalarioConFechaNac(String nombreArchivo,int idGrupo,String plan) throws NumberFormatException, SQLException, NamingException {

        int i = 0, renglon = 0;
	boolean flag = false;
	double apoEmpresa = 0;
	double apoEmpleado = 0;

	String s1 = "";
	
        try{
	
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

            String s4;
	
            while((s4 = bufferedreader.readLine()) != null){
				
                int j = 0;
		renglon++;
		if(errroresDatos.size()>20){break;}
		for(StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
		
                    String s2 = stringtokenizer.nextToken();

                    if(!reglasSinInfDeSalarioConFechaNac(s2, j,idGrupo,plan)){
                        try{
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas1[j] + "\tError : '" + s2 + "'");
                        }catch (ArrayIndexOutOfBoundsException e){
                            errroresDatos.addElement("> "+e.getMessage());
			}
                    }
                    j++;
		}
		
		if(j != 13){
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglón con error en Número de  campos !");
                }
		i++;
            }
	
            bufferedreader.close();
            filereader.close();
	
        }catch (IOException ioexception) {
            ioexception.printStackTrace();
	}

    }    
    
    
    

	private void verificaDatos5(String nombreArchivo,int idGrupo,String plan) throws
		NumberFormatException, SQLException, NamingException { //Esto corresponde a Fonac
		int i = 0, renglon = 0;
		double apoEmpresa = 0;
		double apoEmpleado = 0;
		double apoVoluntaria = 0;
		double apoInicial = 0.0;
		String tipo = "";

		String s1 = "";
		try { // Verificando Datos en el Archivo
			FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
			BufferedReader bufferedreader = new BufferedReader(filereader);
			Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

			String s4;
			while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
				int j = 0;
				renglon++;
				if(errroresDatos.size()>20){break;}
				for (StringTokenizer stringtokenizer = new StringTokenizer(s4,","); stringtokenizer.hasMoreTokens();){
					String s2 = stringtokenizer.nextToken();

					if(j==11) apoEmpresa = Double.parseDouble(s2);
					if(j==12) apoEmpleado = Double.parseDouble(s2);
					if(j==13) apoVoluntaria = Double.parseDouble(s2);
					if(j==10) apoInicial = Double.parseDouble(s2);

					if( j == 10 & ((apoInicial>100.0) | apoInicial<100.0)) {
						if(apoInicial != 0.0 | apoInicial!=0){
						try{
							errroresDatos.addElement(" " + abcArray[j -5] + ", " + (i + 1) + "\t" + nombreColumnas4[j-6] + "\tError : La Aportacion inicial debe ser de $100.00");
						}catch(ArrayIndexOutOfBoundsException e){
							errroresDatos.addElement(">"+e.getMessage()+"\tError :Numero de columnas");
						}

						}
					}

					if (!reglasCumplidas5(s2, j,idGrupo,plan)) {
						try{
						errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) + "\t" + nombreColumnas4[j] + "\tError : '" + 				 s2 + "'");
						}catch(ArrayIndexOutOfBoundsException e){
						errroresDatos.addElement(">"+e.getMessage());
						}
						}
					j++;
				}
				if (j != 14) {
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
	}

	public boolean reglasCumplidas4(String s, int i, int idGrupo, String plan, Hashtable parametros,Hashtable parametrosEtiquetas, double salario) {//Monex Multiplan
	try {
		switch (i) {

		case 1:
			verificaNombre(s); // Agrega un elemento al vector nombres donde posteriormente se revisara si hay duplicado
			break;
		case 2:
			verificaRFC(s);
			break; // '\002'
		case 6:
			verificaNumeroMaximo(s,3);
			break; // Cesar 280607
		case 7:
			verificaNumeroMaximo(s,4);
			break; // Cesar 280607
		case 8:
			verificaNumeroMaximo(s,2);
			break; // Cesar 280607
		case 9:
			verificaNumeroMaximo(s,7);
			break; // Cesar 280607
		case 10:
			verificaCLABE(s);
			break; // '\n'
		case 12:			double ap = new Float(s).doubleValue();
			double minimopctj=0, maximopctj=0, minimo=0, maximo=0,inc=0;
			minimo=Double.parseDouble((String)parametros.get("103"));
			maximo=Double.parseDouble((String)parametros.get("101"));
			minimopctj= (Double.parseDouble((String)parametros.get("102"))/100)*salario;
			maximopctj = (Double.parseDouble((String)parametros.get("100"))/100)*salario;
			inc= (Double.parseDouble((String)parametros.get("104"))/100)*salario;
			if(salario!=0){
				if(ap>maximopctj) {
					errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String)(parametrosEtiquetas.get("1001")) + " ("+parametros.get("100")+"% del Salario) con $" +s);
					return false;
				}
				if(ap<minimopctj) {
					errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String)(parametrosEtiquetas.get("1001")) + " ("+parametros.get("102")+"% del Salario) con $" +s);
					return false;
				}
				if((ap-minimopctj)%inc!=0){
					errroresDatos.addElement("> La cantidad $"+s+" no cumple con los incrementos requeridos de Aportación " + (String)(parametrosEtiquetas.get("1001")) + " "+parametros.get("104")+"% del salario ($"+inc+")");
					return false;
				}
			}
			if(ap>maximo) {
				errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String)(parametrosEtiquetas.get("1001")) + " ($"+parametros.get("101")+" Monto) con $" +s);
				return false;
			}
			if(ap<minimo) {
				errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String)(parametrosEtiquetas.get("1001")) + " ($"+parametros.get("103")+" Monto) con $" +s);
				return false;
			}
			break;

		case 13:			ap = new Float(s).doubleValue();
			minimopctj=0;
			maximopctj=0;
			minimo=0;
			maximo=0;
			minimo=Double.parseDouble((String)parametros.get("108"));
			maximo=Double.parseDouble((String)parametros.get("106"));
			minimopctj= (Double.parseDouble((String)parametros.get("107"))/100)*salario;
			maximopctj = (Double.parseDouble((String)parametros.get("105"))/100)*salario;
			if(salario!=0){
				if(ap>maximopctj) {
					errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String)(parametrosEtiquetas.get("1002")) + " ("+parametros.get("105")+"% del Salario) con $" +s);
					return false;
				}
				if(ap<minimopctj) {
					errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String)(parametrosEtiquetas.get("1002")) + " ("+parametros.get("107")+"% del Salario) con $" +s);
					return false;
				}
			}
			if(ap>maximo) {
				errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String)(parametrosEtiquetas.get("1002")) + " ($"+parametros.get("106")+" Monto) con $" +s);
				return false;
			}
			if(ap<minimo) {
				errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String)(parametrosEtiquetas.get("1002")) + " ($"+parametros.get("108")+" Monto) con $" +s);
				return false;
			}
			break;

		case 14:			ap = new Float(s).doubleValue();
			minimopctj=0;
			maximopctj=0;
			minimo=0;
			maximo=0;
			minimo=Double.parseDouble((String)parametros.get("112"));
			maximo=Double.parseDouble((String)parametros.get("110"));
			minimopctj= (Double.parseDouble((String)parametros.get("111"))/100)*salario;
			maximopctj = (Double.parseDouble((String)parametros.get("109"))/100)*salario;
			if(salario!=0){
				if(ap>maximopctj) {
					errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String)(parametrosEtiquetas.get("1003")) + " ("+parametros.get("109")+"% del Salario) con $" +s);
					return false;
				}
				if(ap<minimopctj) {
					errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String)(parametrosEtiquetas.get("1003")) + " ("+parametros.get("111")+"% del Salario) con $" +s);
					return false;
				}
			}
			if(ap>maximo) {
				errroresDatos.addElement("> Se excede el Máximo para Aportación " + (String)(parametrosEtiquetas.get("1003")) + " ($"+parametros.get("110")+" Monto) con $" +s);
				return false;
			}

			 if(ap<minimo) {
				errroresDatos.addElement("> Se esta bajo el Mínimo para Aportación " + (String)(parametrosEtiquetas.get("1003")) + " ($"+parametros.get("112")+" Monto) con $" +s);
				return false;
			}


			break;
                case 15:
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

public boolean reglasCumplidas5(String s, int i, int idGrupo, String plan) {//Esto corresponde a Fonac
try {
	switch (i) {
	case 1:
		verificaNombre(s); // Agrega un elemento al vector nombres donde posteriormente se revisara si hay duplicado
		break;
	case 2:
		verificaRFC(s);
		break; // '\002'
	case 5:
		verificaNumeroMaximo(s,3);
		break; // Cesar 280607
	case 6:
		verificaNumeroMaximo(s,4);
		break; // Cesar 280607
	case 7:
		verificaNumeroMaximo(s,2);
		break; // Cesar 280607
	case 8:
		verificaNumeroMaximo(s,7);
		break; // Cesar 280607



	case 9:
		verificaTipo(s);
		break;
	case 11:
		new Float(s).doubleValue();
		break;
	case 12:
		new Float(s).doubleValue();
		break;
	case 13:
		new Float(s).doubleValue();
		break;
	default:
		break;
	}
} catch (Exception e) {
	return false;
}
return s.indexOf("'") <= -1;
}

	public void verificaNumeroMaximo(String s, int numMax) throws Exception {
		int num = new Integer(s).intValue();
		if (num>numMax) {
			errroresDatos.addElement(s +": En datos de la clasificacion, el numero debe de ser menor o igual a "+numMax);
		}else return;
	}

}
