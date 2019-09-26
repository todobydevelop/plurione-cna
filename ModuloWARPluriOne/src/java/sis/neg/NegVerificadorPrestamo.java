package sis.neg;

import java.io.*;
import java.util.*;
import javax.naming.NamingException;
import java.sql.SQLException;
import java.rmi.RemoteException;
import sis.dat.DatDescripcion;
import sis.dat.DatInformacionPagos;
import sis.dat.DatInformacionTasa;

public class NegVerificadorPrestamo {

	Set idParticipantes = new HashSet();
        
	Vector errroresDatos;
	Vector errroresColumnas;
        
        Hashtable infoParticipantes;
        
        Hashtable idPrestamos;
        
	String mensaje = "";

	String nombreColumnas[] = {
		"IDPARTICIPANTE", "FECHA", "MONTO", "NUMERO DE PAGOS", "TIPO DE PAGO","TASA"};
        
        String nombreColumnas2[] = {
		"IDPARTICIPANTE", "FECHA", "MONTO", "NUMERO DE PAGOS", "TIPO DE PAGO","TASA","ID DESCRIPCION"};
        
	String[] abcArray = {
		"@", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N",
		"O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
	public double total = 0.0;

	public NegVerificadorPrestamo() {
		idParticipantes = new HashSet();
		errroresDatos = new Vector();
		errroresColumnas = new Vector();

	}

	public String verificarNumeroCampos(String nombreArchivo,int idGrupo,String plan) throws SQLException,
		NamingException,
		RemoteException {
		verificaDatos(nombreArchivo,idGrupo,plan);
		mensaje = muestraErrores();
		return mensaje;
	}
        
	public String verificarNumeroCampos2(String nombreArchivo,int idGrupo,String plan) throws SQLException,
		NamingException,
		RemoteException {
		verificaDatos2(nombreArchivo,idGrupo,plan);
		mensaje = muestraErrores();
		return mensaje;
	}
        
	public String verificarCompletarEY(String nombreArchivo,int idGrupo,String plan) throws SQLException, NamingException, RemoteException {
            verificaDatosCompletarEY(nombreArchivo,idGrupo,plan);
            mensaje = muestraErrores();
            return mensaje;
	}
        
        public String verificarModificarEY(String nombreArchivo,int idGrupo,String plan) throws SQLException, NamingException, RemoteException {
            verificaDatosModificarEY(nombreArchivo,idGrupo,plan);
            mensaje = muestraErrores();
            return mensaje;
	}

	public String muestraErrores() {
		String cad = "";
		if (errroresColumnas.size() > 0 || errroresDatos.size() > 0) {
			cad += "Errores en el Número de Columnas: " + errroresColumnas.size() + "\n";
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

    private void verificaDatos(String nombreArchivo,int idGrupo,String plan) throws NamingException, SQLException, RemoteException {
        int i = 0;
        boolean flag = false;
        String s1 = "";
        String identificador = "";
        idParticipantes = new HashSet();
                
        try{
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            identificador = (String)parametros.get("82");
            
            if(identificador.equals("idParticipante")){
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporId(idGrupo, plan);
            }else{
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);
            }

            while((s4 = bufferedreader.readLine()) != null){
                int j = 0;
                if(errroresDatos.size()>20){break;}
                for(StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if(!reglasCumplidas(s2, j,idGrupo,plan,identificador)){
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                        "\t" + nombreColumnas[j] + "\tError : '" +
                        s2 + "'");
                    }
                j++;
                }
                
                if(j != 6){
                    errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Número de campos !");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        }catch (IOException ioexception){
            ioexception.printStackTrace();
        }
    }
    
    private void verificaDatos2(String nombreArchivo,int idGrupo,String plan) throws NamingException, SQLException, RemoteException {
        int i = 0;
        boolean flag = false;
        String s1 = "";
        String identificador = "";
        idParticipantes = new HashSet();
                
        try{
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            sis.ejb.EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
            String s4;
            Hashtable parametros = ejbParametros.obtenerParametrosDeGrupo(idGrupo);
            identificador = (String)parametros.get("82");
            
            Hashtable referenciasPrestamos = ejbParametros.obtenerConstantesDePrestamosActivos();

            
            if(identificador.equals("idParticipante")){
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporId(idGrupo, plan);
            }else{
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);
            }

            while((s4 = bufferedreader.readLine()) != null){
                int j = 0;
                if(errroresDatos.size()>20){break;}
                for(StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if(!reglasCumplidas2(s2, j,idGrupo,plan,identificador,referenciasPrestamos)){
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                        "\t" + nombreColumnas2[j] + "\tError : '" +
                        s2 + "'");
                    }
                j++;
                }
                
                if(j != 7){
                    errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Número de campos !");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        }catch (IOException ioexception){
            ioexception.printStackTrace();
        }
    }

    private void verificaDatosCompletarEY(String nombreArchivo,int idGrupo,String plan) throws NamingException, SQLException {
        int i = 0;
        boolean flag = false;
        String s1 = "";
        String identificador = "";
        idParticipantes = new HashSet();
                
        try{
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            identificador = (String)parametros.get("82");
                    
            idPrestamos = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdentificadoresDePrestamos(idGrupo, plan);
            
            if(identificador.equals("idParticipante")){
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporId(idGrupo, plan);
            }else{
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);
            }

            while((s4 = bufferedreader.readLine()) != null){
                int j = 0;
                if(errroresDatos.size()>20){break;}
                for(StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if(!reglasCumplidasCompletarEY(s2, j,idGrupo,plan,identificador)){
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                        "\t" + nombreColumnas[j] + "\tError : '" +
                        s2 + "'");
                    }
                j++;
                }
                
                if(j != 5){
                    errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Número de campos !");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        }catch (IOException ioexception){
            ioexception.printStackTrace();
        }
    }

    private void verificaDatosModificarEY(String nombreArchivo,int idGrupo,String plan) throws NamingException, SQLException {
        int i = 0;
        boolean flag = false;
        String s1 = "";
        String identificador = "";
        idParticipantes = new HashSet();
                
        try{
            FileReader filereader = new FileReader(new File(nombreArchivo));
            BufferedReader bufferedreader = new BufferedReader(filereader);
            String s4;
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
            identificador = (String)parametros.get("82");
                    
            idPrestamos = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdentificadoresDePrestamos(idGrupo, plan);
            
            if(identificador.equals("idParticipante")){
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporId(idGrupo, plan);
            }else{
                infoParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesActivosporClave(idGrupo, plan);
            }

            while((s4 = bufferedreader.readLine()) != null){
                int j = 0;
                if(errroresDatos.size()>20){break;}
                for(StringTokenizer stringtokenizer = new StringTokenizer(s4, ",");
                    stringtokenizer.hasMoreTokens(); ) {
                    String s2 = stringtokenizer.nextToken();
                    if(!reglasCumplidasModificarEY(s2, j,idGrupo,plan,identificador)){
                        errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1) +
                        "\t" + nombreColumnas[j] + "\tError : '" +
                        s2 + "'");
                    }
                j++;
                }
                
                if(j != 3){
                    errroresColumnas.addElement("> " + (i + 1) +
						"\tRenglon con error en Número de campos !");
                }
                i++;
            }
            bufferedreader.close();
            filereader.close();
        }catch (IOException ioexception){
            ioexception.printStackTrace();
        }
    }
    
    public void verificaIdParticipante(String s) throws NamingException,SQLException, NumberFormatException, RemoteException {
        
        if(!idParticipantes.add(s)){
            errroresDatos.addElement("\n\tPARTICIPANTE REPETIDO repetido: '" + s + "'");
        }
        
        if(null == infoParticipantes.get(s)){
            errroresDatos.addElement("\n\tEl id: " + s + " no existe o no se encuentra activo.");
        }   
    }

    public void verificaClaveParticipante(String s) throws NamingException,SQLException, NumberFormatException, RemoteException {
        if(!idParticipantes.add(s)){
            errroresDatos.addElement("\n\tPARTICIPANTE REPETIDO repetido: '" + s + "'");
        }
        if(null == infoParticipantes.get(s)){
            errroresDatos.addElement("\n\tLa clave: " + s + " no existe o no se encuentra activa.");
        }
    }

    public void verificaTasa(String s) throws NamingException,SQLException {
        try{
            double monto = Double.parseDouble(s);
        }catch (Exception e){
            errroresDatos.addElement("La tasa: " + s + " no es correcta.");
        }
    }

    public void verificaMonto(String s) throws NamingException, SQLException{
        try{
            double monto = Double.parseDouble(s);
        }catch (Exception e){
            errroresDatos.addElement("El monto: " + s + " no es correcto.");
        }
    }
    
    public void verificaIdPrestamo(String s) throws NamingException, SQLException{

        if( idPrestamos.get(s) == null ){
            errroresDatos.addElement("El idPréstamo especificado: " + s + " no es correcto.");
        }

    }
    
    public void verificaFecha(String s) throws NamingException, SQLException{

        boolean validacion = sis.neg.HerramientasFecha.verificaFecha(s);
        
        if(!validacion){
            errroresDatos.addElement("La fecha: " + s + " no es correcto. Debe ser con formato DD/MM/YYYY");
        }

    }

    private void verificaNumeroPagos(String s) throws Exception {
        
        try{
            int num = Integer.parseInt(s);
            if(num>0){            
                return;
            }else{
                throw new Exception("Número de pago incorrecto: " + s);
            }
        }catch (Exception e){
            if(s.toUpperCase().equals("FIN DE FONDO")){
                return;
            }else{
                throw new Exception("Número de pago incorrecto: " + s);
            }
        }
    }

    private void verificaFormaPago(String s) throws Exception {
        if(s.toUpperCase().equals("CHEQUE") || s.toUpperCase().equals("DEPOSITO")){
            return;
        }else{
            throw new Exception("Forma de pago incorrecto: " + s);
        }
    }
    
    private void verificaTipo(String s, Hashtable referenciasPrestamos) throws Exception {

        if(referenciasPrestamos.containsKey(s)){
            return;
        }else{
            throw new Exception("No es un identificador válido: " + s);
        }
        
    }

    public double obtenTotal() {return total;
    }

    public boolean reglasCumplidas(String s, int i,int idGrupo,String plan, String identificador) {
        try{
            switch(i){
                case 0:
                    if(identificador.equals("idParticipante"))
                        verificaIdParticipante(s);
                    else
                        verificaClaveParticipante(s);
                    break;
                case 2:
                    verificaMonto(s);
                    break;
                case 3:
                    verificaNumeroPagos(s);
                    break;
                case 4:
                    verificaFormaPago(s);
                    break;
                case 5:
                    verificaTasa(s);
                    break;
                default:
                    break;
            }
        }catch(Exception e){
            return false;
        }
        return s.indexOf("'") <= -1;
    }
    
    public boolean reglasCumplidas2(String s, int i,int idGrupo,String plan, String identificador,Hashtable referenciasPrestamos) {
        try{
            switch(i){
                case 0:
                    if(identificador.equals("idParticipante"))
                        verificaIdParticipante(s);
                    else
                        verificaClaveParticipante(s);
                    break;
                case 2:
                    verificaMonto(s);
                    break;
                case 3:
                    verificaNumeroPagos(s);
                    break;
                case 4:
                    verificaFormaPago(s);
                    break;
                case 5:
                    verificaTasa(s);
                    break;
                case 6:
                    verificaTipo(s,referenciasPrestamos);
                    break;
                default:
                    break;
            }
        }catch(Exception e){
            return false;
        }
        return s.indexOf("'") <= -1;
    }
    
    public boolean reglasCumplidasCompletarEY(String s, int i,int idGrupo,String plan, String identificador) {
        try{
            switch(i){
                case 0:
                    if(identificador.equals("idParticipante"))
                        verificaIdParticipante(s);
                    else
                        verificaClaveParticipante(s);
                    break;
                case 1:
                    verificaIdPrestamo(s);//IdPrestamo
                    break;
                case 2:
                    verificaMonto(s);//Monto préstamo liquidación
                    break;
                case 3:
                    verificaMonto(s);//Monto préstamo nómina
                    break;
                case 4:
                    verificaNumeroPagos(s);
                    break;
                default:
                    break;
            }
        }catch(Exception e){
            return false;
        }
        return s.indexOf("'") <= -1;
    }
    
    public boolean reglasCumplidasModificarEY(String s, int i,int idGrupo,String plan, String identificador) {
        try{
            switch(i){
                case 0:
                    if(identificador.equals("idParticipante"))
                        verificaIdParticipante(s);
                    else
                        verificaClaveParticipante(s);
                    break;
                case 1:
                    verificaIdPrestamo(s);//IdPrestamo
                    break;
                case 2:
                    verificaNumeroPagos(s);
                    break;
                default:
                    break;
            }
        }catch(Exception e){
            return false;
        }
        return s.indexOf("'") <= -1;
    }  
    
    public String verificaDatosSobretasa(String nombreArchivo,int idGrupo, String plan) throws SQLException, NamingException {
		verificaSobretasa(nombreArchivo,idGrupo,plan);
		mensaje = muestraErrores();
		return mensaje;
	} 
    
    public String verificaDatosPagos(String nombreArchivo,int idGrupo, String plan) throws SQLException, NamingException {
		verificaPagos(nombreArchivo,idGrupo,plan);
		mensaje = muestraErrores();
		return mensaje;
	} 
    
    private void verificaSobretasa (String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
            int i= 0;
            try{
                FileReader filereader = new FileReader(new File(nombreArchivo)); //  nombreArchivo   archivo a explorar
                BufferedReader bufferedreader = new BufferedReader(filereader);
                String s4;
                int opcion = 0;
                String idPrestamo = "";
                String tasa = "";

                Hashtable prestamosActuales = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdentificadoresDePrestamosTodos(idGrupo, plan);
            
            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                //DatDescripcion    //datDescripcion = new DatDescripcion();
                DatInformacionTasa datInformacionTasa = new DatInformacionTasa();
                String campo = null;             
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (j == 0) {
                        try {
                            idPrestamo = campo;
                            Integer.parseInt(idPrestamo);
                            if (prestamosActuales.containsKey(idPrestamo) ) {
                                datInformacionTasa.setIdPrestamo(Integer.parseInt(idPrestamo));
                            } else {
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "No es un ID de préstamo de esta empresa.");
                            }
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es un ID de préstamo válido, son sólo números.");
                        }
                    }
                    if(j == 1){
                        try{
                            tasa = campo;
                            Double.parseDouble(tasa);
                            if(campo.length() > 7){
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "La tasa debe ser menor a 7 carácteres.");
                            }
                        }catch(Exception e){
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es una tasa válida, favor de ingresar solo números.");
                        }       
                    }
                    j++;
                }
                if (j != 2) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
                }
                i++;
            } 
            bufferedreader.close();
            filereader.close();
            }catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
    }
    
    private void verificaPagos (String nombreArchivo, int idGrupo, String plan) throws
            NamingException, SQLException {
            int i= 0;
            try{
                FileReader filereader = new FileReader(new File(nombreArchivo));
                BufferedReader bufferedreader = new BufferedReader(filereader);
                String s4;
                int opcion = 0;
                String idPrestamo = "";
                String numPagos = "";

                Hashtable prestamosActuales = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdentificadoresDePrestamosTodos(idGrupo, plan);
            
            while ((s4 = bufferedreader.readLine()) != null) { // s4  Toma el renglon completo
                int j = 0;
                //DatDescripcion    //datDescripcion = new DatDescripcion();
                DatInformacionPagos datInformacionPagos = new DatInformacionPagos();
                String campo = null;             
                for (StringTokenizer stringtokenizer = new StringTokenizer(s4, ","); stringtokenizer.hasMoreTokens();) {
                    campo = stringtokenizer.nextToken();
                    if (j == 0) {
                        try {
                            idPrestamo = campo;
                            Integer.parseInt(idPrestamo);
                            if (prestamosActuales.containsKey(idPrestamo) ) {
                                datInformacionPagos.setIdPrestamo(Integer.parseInt(idPrestamo));
                            } else {
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "No es un ID de préstamo de esta empresa.");
                            }
                        } catch (Exception e) {
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "No es un ID de préstamo válido, son sólo números.");
                        }
                    }
                    if(j == 1){
                        try{
                            numPagos = campo;
                            Integer.parseInt(numPagos);
                            if(campo.length() > 3){
                                errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                        + "\t" + "El número de pagos debe ser menor a 3 dígitos.");
                            }
                        }catch(Exception e){
                            errroresDatos.addElement("> " + abcArray[j + 1] + ", " + (i + 1)
                                    + "\t" + "El número de pagos no es válido, favor de ingresar solo números.");
                        }       
                    }
                    j++;
                }
                if (j != 2) {
                    errroresColumnas.addElement("> " + (i + 1) + "\tRenglon con error en Numero de  campos !");
                }
                i++;
            } 
            bufferedreader.close();
            filereader.close();
            }catch (IOException ioexception) {
            ioexception.printStackTrace();
        }
    }
    
}
