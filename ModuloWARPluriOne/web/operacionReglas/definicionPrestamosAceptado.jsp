<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeTasa = "";
	String mensajeComision = "";
    String mensajeCorreo = "";
    String mensajeOpcionesCombo = "";

	String opcionPrestamo = null;
	String opcion = null;
     String quincenasCalculadoraEY[] = new String[21];
     
     
     //ARREGLO QUE GUARDARÁ LOS ELEMENTOS DE LA TABLA DE INICIO, FIN Y LIMITE 
     String inicioFinLimiteEY[] = new String [5];
     
	boolean verificaTasa = new NegValidacionPrestamo().verificaNumeroDouble(request.getParameter("tasa"));
	boolean verificaComision = new NegValidacionPrestamo().verificaNumeroDouble(request.getParameter("comision"));
    boolean verificaOpcionesCombo = true;

	if(!verificaTasa) mensajeTasa = "El parámetro tasa debe ser numérico";
	if(!verificaComision) mensajeComision = "El parámetro comisión debe ser numérico";

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	
    
	String mecanicaComision = request.getParameter("cobroIntereses");
        String prestamosentreplanes = request.getParameter("prestamosentreplanes"); // MONEXCAMBIOS8 ES EL NUVEO PARAMETRO PARA CONTEO DE PLANES, PATRAMETROS COMERCIALES NUMERO 264
        
	String mecanicaPrestamosMayores = ((String)request.getParameter("mecanicaPrestamosMayores")).trim();
	String descontarComision = (String)request.getParameter("descontarComision").trim();
	String descontarIntereses = (String)request.getParameter("descontarIntereses").trim();
	String porcentajeDeducciones = request.getParameter("porcentajeDeducciones");
	String porcentajeDeduccionesRespecto = request.getParameter("porcentajeDeduccionesRespecto");
	String prestamoAfectaIntFondo = request.getParameter("prestamoAfectaIntFondo");
	String periodicidad = (String)request.getParameter("periodicidad").trim();
	String dispersionPorIgual = (String)request.getParameter("dispersionPorIgual").trim();
	String repartirInteresesFinFondo = (String)request.getParameter("repartirInteresesFinFondo").trim();
	String considerarInteresesNegativos = (String)request.getParameter("considerarInteresesNegativos").trim();
	String mostrarComisionPrestamoEnComisiones = (String)request.getParameter("mostrarComisionPrestamoEnComisiones").trim();
	String distrIntSinTomarPrestamos = (String)request.getParameter("distrIntSinTomarPrestamos").trim();
	String repartirIntereses = (String)request.getParameter("repartirIntereses").trim();
    String dispersionPorIgualATodos = (String)request.getParameter("dispersionPorIgualATodos").trim();
    String intPrestAportPatrimoniales = null;
        if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")) {
            intPrestAportPatrimoniales = ((String)request.getParameter("intPrestAportPatrimoniales")).trim();
        }
    String listanombresPromotor[] = request.getParameterValues("textPromotor");
    String listaopcionesCombo[] = request.getParameterValues("textOpcion");
    String elm1 = (String)request.getParameter("elm1").trim();
    String mostrarMensaje = (String)request.getParameter("mostrarMensaje").trim();
    String fechamaximaPagoPrestamos = (String)request.getParameter("fechamaximaPagoPrestamos").trim();
    String fechainicialCalculadoraEY = (String)request.getParameter("fechainicial").trim();
  
    //REQUEST DE LOS CAMPOS DE INICIO,FIN Y LIMITE DE LA CALCULADORA EY, CADA UNO DE LOS 3 ELEMENTO REPRESENTA CADA LINEA DE LA TABLA, SE VAN AGREGANDO AL ARREHLO 
    //PRIMERA LINEA MONEXCAMBIOS8
    String MesInicial1 = (String)request.getParameter("MesInicial1").trim();
    String MesFinal1 = (String)request.getParameter("MesFinal1").trim();
    String LimitePrestamo1 = (String)request.getParameter("LimitePrestamo1").trim();
    
    String inicioFinLimiteEY1 = MesInicial1+"-"+MesFinal1+"_"+LimitePrestamo1;
    inicioFinLimiteEY[0] = inicioFinLimiteEY1;
    System.out.println("INICIO FIN LIMITE EY 0 "+inicioFinLimiteEY1);
    //SEGUNDA LINEA MONEXCAMBIOS8
   
    
    //TERCERA LINEA MONEXCAMBIOS8
    String MesInicial3 = (String)request.getParameter("MesInicial3").trim();
    String MesFinal3 = (String)request.getParameter("MesFinal3").trim();
    String LimitePrestamo3 = (String)request.getParameter("LimitePrestamo3").trim();
    
    String inicioFinLimiteEY3 = MesInicial3+"-"+MesFinal3+"_"+LimitePrestamo3;
    inicioFinLimiteEY[2] = inicioFinLimiteEY3;
    System.out.println("INICIO FIN LIMITE EY 0 "+inicioFinLimiteEY3);
    //CUARTA LINEA MONEXCAMBIOS8
    String MesInicial4 = (String)request.getParameter("MesInicial4").trim();
    String MesFinal4 = (String)request.getParameter("MesFinal4").trim();
    String LimitePrestamo4 = (String)request.getParameter("LimitePrestamo4").trim();
    
    String inicioFinLimiteEY4 = MesInicial4+"-"+MesFinal4+"_"+LimitePrestamo4;
    inicioFinLimiteEY[3] = inicioFinLimiteEY4;
    System.out.println("INICIO FIN LIMITE EY 0 "+inicioFinLimiteEY4);
    //QUINTA LINEA MONEXCAMBIOS8
    String MesInicial5 = (String)request.getParameter("MesInicial5").trim();
    
    String LimitePrestamo5 = (String)request.getParameter("LimitePrestamo5").trim();
    
    String inicioFinLimiteEY5 = MesInicial5+"-"+"*"+"_"+LimitePrestamo5;
    inicioFinLimiteEY[4] = inicioFinLimiteEY5;
    System.out.println("INICIO FIN LIMITE EY 0 "+inicioFinLimiteEY5);
     String MesInicial2 = (String)request.getParameter("MesInicial2").trim();
    String MesFinal2 = (String)request.getParameter("MesFinal2").trim();
    String LimitePrestamo2 = (String)request.getParameter("LimitePrestamo2").trim();
    
     String inicioFinLimiteEY2 = MesInicial2+"-"+MesFinal2+"_"+LimitePrestamo2;
    inicioFinLimiteEY[1] = inicioFinLimiteEY2;
    
     quincenasCalculadoraEY[0] = request.getParameter("quincenasCalculadoraEY1");
     quincenasCalculadoraEY[1] = request.getParameter("quincenasCalculadoraEY2");
     quincenasCalculadoraEY[2] = request.getParameter("quincenasCalculadoraEY3");
     quincenasCalculadoraEY[3] = request.getParameter("quincenasCalculadoraEY4");
     quincenasCalculadoraEY[4] = request.getParameter("quincenasCalculadoraEY5");
     
     quincenasCalculadoraEY[5] = request.getParameter("quincenasCalculadoraEY6");
     quincenasCalculadoraEY[6] = request.getParameter("quincenasCalculadoraEY7");
     quincenasCalculadoraEY[7] = request.getParameter("quincenasCalculadoraEY8");
     quincenasCalculadoraEY[8] = request.getParameter("quincenasCalculadoraEY9");
     quincenasCalculadoraEY[9] = request.getParameter("quincenasCalculadoraEY10");
     
     quincenasCalculadoraEY[10] = request.getParameter("quincenasCalculadoraEY11");
     quincenasCalculadoraEY[11] = request.getParameter("quincenasCalculadoraEY12");
     quincenasCalculadoraEY[12] = request.getParameter("quincenasCalculadoraEY13");
     quincenasCalculadoraEY[13] = request.getParameter("quincenasCalculadoraEY14");
     quincenasCalculadoraEY[14] = request.getParameter("quincenasCalculadoraEY15");
     
     quincenasCalculadoraEY[15] = request.getParameter("quincenasCalculadoraEY16");
     quincenasCalculadoraEY[16] = request.getParameter("quincenasCalculadoraEY17");
     quincenasCalculadoraEY[17] = request.getParameter("quincenasCalculadoraEY18");
     quincenasCalculadoraEY[18] = request.getParameter("quincenasCalculadoraEY19");
     quincenasCalculadoraEY[19] = request.getParameter("quincenasCalculadoraEY20");
     quincenasCalculadoraEY[20] = request.getParameter("quincenasCalculadoraEY21");
     
     
 
   // System.out.println("CONTEO DE LAS FECHAS: "+quincenasCalculadoraEY.length+",");
    String validarXPrestamo = (String)request.getParameter("validarXPrestamo").trim();
    String porcentajeIntRecPresFondoContingencia = (String)request.getParameter("porcentajeIntRecPresFondoContingencia").trim();
    String bloquePorcentajeCalculadoraEY = (String)request.getParameter("bloquePorcentajeCalculadoraEY").trim();
    String mostrarCentavos  = (String)request.getParameter("mostrarCentavos").trim();
    String segmentarPrestamos  = (String)request.getParameter("segmentarPrestamos").trim();
    String idPrestamoEmpresa  = (String)request.getParameter("idPrestamoEmpresa").trim();
    String elm2 = (String)request.getParameter("elm2").trim();
    String elm3 = (String)request.getParameter("elm3").trim();
    String cronogramaInfonavit = (String)request.getParameter("cronogramaInfonavit").trim();
    String modoDeCalculo = (String)request.getParameter("modoDeCalculo").trim();
    String historicosRetroactivos = (String)request.getParameter("historicosRetroactivos").trim();
    String participantePrestamos = (String)request.getParameter("participantePrestamos").trim();
    String capitalizarIntereses = (String)request.getParameter("capitalizarIntereses").trim();
    String conteoPrestamos = (String)request.getParameter("conteoPrestamos").trim();
    String idEnDolicitudes = (String)request.getParameter("idEnDolicitudes").trim();
    String autPrestamos = request.getParameter("autPrestamos").trim();

    //////nuevos parametros
    
    String maxGarantia = (String)request.getParameter("maxGarantia").trim();
    String maxOrdinarios = (String)request.getParameter("maxOrdinarios").trim();
    
    String tiempoEmpresa = (String)request.getParameter("tiempoEmpresa").trim();
    String tiempoCaja = (String)request.getParameter("tiempoCaja").trim();
    String msjSolicitudPrestamos = (String)request.getParameter("msjSolicitudPrestamos").trim();
   
   
    
	String valorComision = "0";
	String valorPrestamosMayores = "0";

	String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

	for(int i=0; i<mecanicaIntereses.length;i++){
		if(mecanicaComision.equals(mecanicaIntereses[i])){valorComision = "" + i; break;}
	}
        int contadorOpciones = 0;
        String textMensaje = "";
    	for (int i=0; i<sis.neg.NegConstantes.Prestamos.OPCIONES_PAGO_PRESTAMO_PARTICIPANTE; i++){
		if(request.getParameter("textMensaje"+i)!=null){
			textMensaje += "1";
            contadorOpciones++;
		}else{
			textMensaje += "0";
		}
	}

    if(contadorOpciones<1){
        verificaOpcionesCombo = false;
        mensajeOpcionesCombo = "Debe seleccionar al menos una opción de: Opciones de pago.";
    }

    for(int i=0; i<sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES.length;i++){
		if(mecanicaPrestamosMayores.equals(sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[i]))
		{
                     System.out.println("ENTRA A IF MECANICA DE PRESTAMOS MAYORES VALOR DE i: "+i);
                    
			valorPrestamosMayores = "" + i;
			if(i==0){
                             System.out.println("ENTRA A MAXIMO A PRESTAR OPCIÓN 48");
				opcionPrestamo = request.getParameter("opcionPrestamo43");
				opcion = "43";
			}else if(i==1){
                             System.out.println("ENTRA A MAXIMO A PRESTAR OPCIÓN 44");
				opcionPrestamo = request.getParameter("opcionPrestamo44");
				opcion = "44";
			}else if(i==2){
                             System.out.println("ENTRA A MAXIMO A PRESTAR OPCIÓN 45");
				opcionPrestamo = request.getParameter("opcionPrestamo45");
				opcion = "45";
			}else if(i==sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES.length-7){
                            System.out.println("ENTRA A MAXIMO A PRESTAR OPCIÓN 98");
				opcionPrestamo = request.getParameter("opcionPrestamo98");
				opcion = "98";
			}
			break;
		}
	}

    StringBuffer parametroNombresPromotor=new StringBuffer();
    if(listanombresPromotor!=null){
        for(int i=0;i<listanombresPromotor.length;i++){
            parametroNombresPromotor.append(listanombresPromotor[i]);
            if(listanombresPromotor[i].trim().length()>0){
                boolean validacionCorreo = sis.neg.NegValidacion.isEmail(listanombresPromotor[i]);
                if(!validacionCorreo){
                    mensajeCorreo += "<BR> Verificar correo : " + listanombresPromotor[i];
                }
            }
            if(i<listanombresPromotor.length-1){
    			parametroNombresPromotor.append(",");
        	}
        }
    }

    StringBuffer opcionesMensajeEnCombo=new StringBuffer();
    if(listaopcionesCombo!=null){
        for(int i=0;i<listaopcionesCombo.length;i++){
            opcionesMensajeEnCombo.append(listaopcionesCombo[i]);
            if(i<listaopcionesCombo.length-1){
    			opcionesMensajeEnCombo.append(",");
        	}
        }
    }

    if(verificaOpcionesCombo & verificaTasa & verificaComision & (mensajeCorreo.equals(""))){
        
        String[] periodic = {"Semanal","Quincenal","Mensual","Anual","Bimestral"};
        
        String admitePrestamos = (String)request.getParameter("admitePrestamos").trim();
        int aniosEmpresa = Integer.parseInt((String)request.getParameter("aniosEmpresa").trim());
        int mesesCapital = Integer.parseInt((String)request.getParameter("mesesCapital").trim());
        String fechamaximaPrestamos = (String)request.getParameter("fechamaximaPrestamos").trim();
        
        String fechamaximaPagoPrestamosL = fechamaximaPagoPrestamos;
        
        int maximoPrestamos = 0;
        int maximoPrestamosAnalista=0;
        int numeroPrestamos=0;
        int maximopPrestamosConteo=0;
        maximopPrestamosConteo = Integer.parseInt((String)request.getParameter("maximoPrestamosconteo").trim());
        
        if(((request.getParameter("maximoPrestamos"))!=null) && ((request.getParameter("maximoPrestamosAnalista"))!=null) && ((request.getParameter("numeroPrestamos"))!=null) ){
         maximoPrestamos = Integer.parseInt((String)request.getParameter("maximoPrestamos").trim());
         maximoPrestamosAnalista = Integer.parseInt((String)request.getParameter("maximoPrestamosAnalista").trim());
         numeroPrestamos = Integer.parseInt((String)request.getParameter("numeroPrestamos").trim());
        }else{
         maximoPrestamos = Integer.parseInt((String)parametros.get("42"));
         maximoPrestamosAnalista = Integer.parseInt((String)parametros.get("255"));
         numeroPrestamos=Integer.parseInt((String)parametros.get("39"));
        }
        
        String cobroIntereses = (String)request.getParameter("cobroIntereses").trim();
        String especificacionVariable = (String)request.getParameter("especificacionVariable").trim();
        double tasa = Double.parseDouble((String)request.getParameter("tasa").trim());
        double comision = Double.parseDouble((String)request.getParameter("comision").trim());
        String prestamosMayores = (String)request.getParameter("prestamosMayores").trim();
        String cumplirReglas = (String)request.getParameter("cumplirReglas").trim();
        String op1 = (String)request.getParameter("opcionPrestamo43").trim();
        String op2 = (String)request.getParameter("opcionPrestamo44").trim();
        String op3 = (String)request.getParameter("opcionPrestamo45").trim();
        String op4 = (String)request.getParameter("opcionPrestamo98").trim();
        
        
        
        String admitePrestamosP = ((String)parametros.get("10")).trim();
        String participantePrestamosP = ((String)parametros.get("190")).trim();
        int aniosEmpresaP = Integer.parseInt(((String)parametros.get("36")).trim());
        int mesesCapitalP = Integer.parseInt(((String)parametros.get("37")).trim());
        String fechamaximaPrestamosP = HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(((String)parametros.get("38")).trim()));
        String fechamaximaPagoPrestamosLP = HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(((String)parametros.get("134")).trim()));
        int maximoPrestamosP = Integer.parseInt(((String)parametros.get("42")).trim());
        int maximoPrestamosAnalistaP = Integer.parseInt(((String)parametros.get("255")).trim());
         int maximoPrestamosConteo = Integer.parseInt(((String)parametros.get("265")).trim());
        int numeroPrestamosP = Integer.parseInt(((String)parametros.get("39")).trim());
        String cobroInteresesP = mecanicaIntereses[Integer.parseInt(((String)parametros.get("34")).trim())];
        String especificacionVariableP = ((String)parametros.get("49")).trim();
        double tasaP = Double.parseDouble(((String)parametros.get("8")).trim());
        String periodicidadP = ((String)parametros.get("69")).trim();
        String capitalizarInteresesP = ((String)parametros.get("191")).trim();
        String conteoPrestamosP = ((String)parametros.get("245")).trim();
        String idEnDolicitudesP = ((String)parametros.get("246")).trim();
        String historicosRetroactivosP = ((String)parametros.get("184")).trim();
        String modoDeCalculoP = ((String)parametros.get("182")).trim();
        String cronogramaInfonavitP = ((String)parametros.get("177")).trim();
        String segmentarPrestamosP = ((String)parametros.get("168")).trim();
        String idPrestamoEmpresaP = ((String)parametros.get("254")).trim();
        
        double comisionP = Double.parseDouble(((String)parametros.get("9")).trim());
        String descontarInteresesP = ((String)parametros.get("27")).trim();
        String descontarComisionP = ((String)parametros.get("26")).trim();
        String repartirInteresesP = ((String)parametros.get("86")).trim();
        String distrIntSinTomarPrestamosP = ((String)parametros.get("76")).trim();
        String intPrestAportPatrimonialesP = null;
        if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")) {
            intPrestAportPatrimonialesP = (String)parametros.get("124");
        }
        String dispersionPorIgualP = ((String)parametros.get("71")).trim();
        String dispersionPorIgualATodosP = ((String)parametros.get("118")).trim();
        String repartirInteresesFinFondoP = ((String)parametros.get("72")).trim();
        String considerarInteresesNegativosP = ((String)parametros.get("73")).trim();
        String mostrarComisionPrestamoEnComisionesP = ((String)parametros.get("199")).trim();
        String porcentajeIntRecPresFondoContingenciaP = ((String)parametros.get("152")).trim();
       
        String elm1P = ((String)parametros.get("130")).trim();
        String mostrarMensajeP = ((String)parametros.get("131")).trim();
        String mostrarCentavosP = ((String)parametros.get("162")).trim();
        String textMensajeP = ((String)parametros.get("133")).trim();
        String elm2P = ((String)parametros.get("174")).trim();
        String elm3P = ((String)parametros.get("175")).trim();
        String textPromotorP = ((String)parametros.get("125")).trim();
        String prestamosMayoresP = ((String)parametros.get("41")).trim();
        int mecanicaPrestamosMayoresP = Integer.parseInt(((String)parametros.get("40")).trim());
        String validarXPrestamoP = ((String)parametros.get("136")).trim();
        String cumplirReglasP = ((String)parametros.get("60")).trim();
        String op1P = ((String)parametros.get("43")).trim();
        String op2P = ((String)parametros.get("44")).trim();
        String op3P = ((String)parametros.get("45")).trim();
        String op4P = ((String)parametros.get("98")).trim();
        
        
        String descripcionParametrosBitacora = "Parámetros Actualizados:\n\n";
        if(!admitePrestamos.equals(admitePrestamosP)) {
            descripcionParametrosBitacora += "Admite Prestamos: Valor anterior -> \"" + admitePrestamosP + "\" - Valor Actual -> \"" + admitePrestamos + "\"\n";
        }
        if(!participantePrestamos.equals(participantePrestamosP)) {
            descripcionParametrosBitacora += "Permite Solicitar Prestamos: Valor anterior -> \"" + participantePrestamosP + "\" - Valor Actual -> \"" + participantePrestamos + "\"\n";
        }
        if(aniosEmpresa != aniosEmpresaP) {
            descripcionParametrosBitacora += "Antigüedad de la Empresa (empleado): Valor anterior -> \"" + aniosEmpresaP + "\" - Valor Actual -> \"" + aniosEmpresa + "\"\n";
        }
        if(mesesCapital != mesesCapitalP) {
            descripcionParametrosBitacora += "Meses para acumular capital (empresa): Valor anterior -> \"" + mesesCapitalP + "\" - Valor Actual -> \"" + mesesCapital + "\"\n";
        }
        if(!fechamaximaPrestamos.equals(fechamaximaPrestamosP)) {
            descripcionParametrosBitacora += "Fecha máxima para solicitud préstamos: Valor anterior -> \"" + fechamaximaPrestamosP + "\" - Valor Actual -> \"" + fechamaximaPrestamos + "\"\n";
        }
        if(!fechamaximaPagoPrestamosL.equals(fechamaximaPagoPrestamosLP)) {
            descripcionParametrosBitacora += "Fecha máxima para pago de préstamos: Valor anterior -> \"" + fechamaximaPagoPrestamosLP + "\" - Valor Actual -> \"" + fechamaximaPagoPrestamosL + "\"\n";
        }
        if(maximoPrestamos != maximoPrestamosP) {
            descripcionParametrosBitacora += "Máximo de préstamos: Valor anterior -> \"" + maximoPrestamosP + "\" - Valor Actual -> \"" + maximoPrestamos + "\"\n";
        }
        if(maximoPrestamosAnalista != maximoPrestamosAnalistaP) {
            descripcionParametrosBitacora += "Máximo de préstamos analista: Valor anterior -> \"" + maximoPrestamosAnalistaP + "\" - Valor Actual -> \"" + maximoPrestamosAnalista + "\"\n";
        }
        if(numeroPrestamos != numeroPrestamosP) {
            descripcionParametrosBitacora += "Máximo de Préstamos Simultáneos: Valor anterior -> \"" + numeroPrestamosP + "\" - Valor Actual -> \"" + numeroPrestamos + "\"\n";
        }
        if(!cobroIntereses.equals(cobroInteresesP)) {
            descripcionParametrosBitacora += "Mecánica de cobro de intereses: Valor anterior -> \"" + cobroInteresesP + "\" - Valor Actual -> \"" + cobroIntereses + "\"\n";
        }
        if(!especificacionVariable.equals(especificacionVariableP)) {
            descripcionParametrosBitacora += "Especificacion Variable tasa: Valor anterior -> \"" + especificacionVariableP + "\" - Valor Actual -> \"" + especificacionVariable + "\"\n";
        }
        if(tasa != tasaP) {
            descripcionParametrosBitacora += "Tasa/Sobretasa: Valor anterior -> \"" + tasaP + "\" - Valor Actual -> \"" + tasa + "\"\n";
        }
        if(!periodicidad.equals(periodicidadP)) {
            descripcionParametrosBitacora += "Periodicidad: Valor anterior -> \"" + periodicidadP + "\" - Valor Actual -> \"" + periodicidad + "\"\n";
        }
        if(!capitalizarIntereses.equals(capitalizarInteresesP)) {
            descripcionParametrosBitacora += "Se capitalizarán intereses de préstamos: Valor anterior -> \"" + capitalizarInteresesP + "\" - Valor Actual -> \"" + capitalizarIntereses + "\"\n";
        }
        if(!conteoPrestamos.equals(conteoPrestamosP)) {
            descripcionParametrosBitacora += "Para conteo de préstamos considerar solicitudes de participantes: Valor anterior -> \"" + conteoPrestamosP + "\" - Valor Actual -> \"" + conteoPrestamos + "\"\n";
        }
        if(!idEnDolicitudes.equals(idEnDolicitudesP)) {
            descripcionParametrosBitacora += "Utilizar Id Préstamo en solicitudes: Valor anterior -> \"" + idEnDolicitudesP + "\" - Valor Actual -> \"" + idEnDolicitudes + "\"\n";
        }
        if(!historicosRetroactivos.equals(historicosRetroactivosP)) {
            descripcionParametrosBitacora += "Se guardaran Historicos de Movimientos de Intereses: Valor anterior -> \"" + historicosRetroactivosP + "\" - Valor Actual -> \"" + historicosRetroactivos + "\"\n";
        }
        if(!modoDeCalculo.equals(modoDeCalculoP)) {
            descripcionParametrosBitacora += "Modo de cálculo de diferencia de días: Valor anterior -> \"" + ((modoDeCalculoP.equals("0"))? "Modo Inicial" : "Modo Final") + "\" - Valor Actual -> \"" + ((modoDeCalculo.equals("0"))? "Modo Inicial" : "Modo Final") + "\"\n";
        }
        if(!cronogramaInfonavit.equals(cronogramaInfonavitP)) {
            descripcionParametrosBitacora += "Mostrar cronograma Tipo Infonavit: Valor anterior -> \"" + cronogramaInfonavitP + "\" - Valor Actual -> \"" + cronogramaInfonavit + "\"\n";
        }
        if(!segmentarPrestamos.equals(segmentarPrestamosP)) {
            descripcionParametrosBitacora += "Segmentar Préstamos de Tasa Fija Sobre Saldos Insolutos: Valor anterior -> \"" + segmentarPrestamosP + "\" - Valor Actual -> \"" + segmentarPrestamos + "\"\n";
        }
        if(!idPrestamoEmpresa.equals(idPrestamoEmpresaP)) {
            descripcionParametrosBitacora += "Se utilizara IdPrestamo empresa: Valor anterior -> \"" + idPrestamoEmpresaP + "\" - Valor Actual -> \"" + idPrestamoEmpresa + "\"\n";
        }
        if(comision != comisionP) {
            descripcionParametrosBitacora += "Comisión: Valor anterior -> \"" + comisionP + "\" - Valor Actual -> \"" + comision + "\"\n";
        }
        if(!descontarIntereses.equals(descontarInteresesP)) {
            descripcionParametrosBitacora += "Descontar Intereses del Monto Solicitado: Valor anterior -> \"" + descontarInteresesP + "\" - Valor Actual -> \"" + descontarIntereses + "\"\n";
        }
        if(!descontarComision.equals(descontarComisionP)) {
            descripcionParametrosBitacora += "Descontar Comisión del Monto Solicitado: Valor anterior -> \"" + descontarComisionP + "\" - Valor Actual -> \"" + descontarComision + "\"\n";
        }
        if(!repartirIntereses.equals(repartirInteresesP)) {
            descripcionParametrosBitacora += "Repartir Intereses por Anticipado: Valor anterior -> \"" + repartirInteresesP + "\" - Valor Actual -> \"" + repartirIntereses + "\"\n";
        }
        if(!distrIntSinTomarPrestamos.equals(distrIntSinTomarPrestamosP)) {
            descripcionParametrosBitacora += "Distribuir los intereses de los préstamos sin considerar los préstamos (Intereses Devengados por Préstamo - Saldos Brutos): Valor anterior -> \"" + distrIntSinTomarPrestamosP + "\" - Valor Actual -> \"" + distrIntSinTomarPrestamos + "\"\n";
        }
        if(intPrestAportPatrimonialesP != null) {
            if(!intPrestAportPatrimoniales.equals(intPrestAportPatrimonialesP)) {
                descripcionParametrosBitacora += "Repartir intereses de préstamo a participantes con Aportación: Valor anterior -> \"" + intPrestAportPatrimonialesP + "\" - Valor Actual -> \"" + intPrestAportPatrimoniales + "\"\n";
            }
        }
        if(!dispersionPorIgual.equals(dispersionPorIgualP)) {
            descripcionParametrosBitacora += "Dispersion de intereses de préstamos por igual: Valor anterior -> \"" + dispersionPorIgualP + "\" - Valor Actual -> \"" + dispersionPorIgual + "\"\n";
        }
        if(!dispersionPorIgualATodos.equals(dispersionPorIgualATodosP)) {
            descripcionParametrosBitacora += "Para el parámetro anterior considerar participantes sin saldo de aportaciones: Valor anterior -> \"" + dispersionPorIgualATodosP + "\" - Valor Actual -> \"" + dispersionPorIgualATodos + "\"\n";
        }
        if(!repartirInteresesFinFondo.equals(repartirInteresesFinFondoP)) {
            descripcionParametrosBitacora += "Repartir intereses al final del fondo: Valor anterior -> \"" + repartirInteresesFinFondoP + "\" - Valor Actual -> \"" + repartirInteresesFinFondo + "\"\n";
        }
        if(!considerarInteresesNegativos.equals(considerarInteresesNegativosP)) {
            descripcionParametrosBitacora += "Repartir intereses de prestamo a participantes con saldo negativo: Valor anterior -> \"" + considerarInteresesNegativosP + "\" - Valor Actual -> \"" + considerarInteresesNegativos + "\"\n";
        }
        if(!mostrarComisionPrestamoEnComisiones.equals(mostrarComisionPrestamoEnComisionesP)) {
            descripcionParametrosBitacora += "Se mostrará la comisión de préstamo en comisiones: Valor anterior -> \"" + mostrarComisionPrestamoEnComisionesP + "\" - Valor Actual -> \"" + mostrarComisionPrestamoEnComisiones + "\"\n";
        }
        if(!porcentajeIntRecPresFondoContingencia.equals(porcentajeIntRecPresFondoContingenciaP)) {
            descripcionParametrosBitacora += "Porcentaje de Intereses Recibidos por Préstamos a Cuenta de Reserva: Valor anterior -> \"" + porcentajeIntRecPresFondoContingenciaP + "\" - Valor Actual -> \"" + porcentajeIntRecPresFondoContingencia + "\"\n";
        }
        if(!elm1.equals(elm1P)) {
            descripcionParametrosBitacora += "Mensaje: Valor anterior -> " + elm1P + " - Valor Actual ->" + elm1 + "\n";
        }
        if(!mostrarMensaje.equals(mostrarMensajeP)) {
            descripcionParametrosBitacora += "Mostrar mensaje en sección participantes: Valor anterior -> \"" + mostrarMensajeP + "\" - Valor Actual -> \"" + mostrarMensaje + "\"\n";
        }
        if(!mostrarCentavos.equals(mostrarCentavosP)) {
            descripcionParametrosBitacora += "Mostrar el máximo a prestar con centavos: Valor anterior -> \"" + mostrarCentavosP + "\" - Valor Actual -> \"" + mostrarCentavos + "\"\n";
        }
        if(!textMensaje.equals(textMensajeP)) {
            descripcionParametrosBitacora += "Para el combo de opciones de pago cuando se accede como participante:\n";
            StringTokenizer listaDeOpciones = new StringTokenizer((String)parametros.get("132"), ",");
            descripcionParametrosBitacora += "-   Valor(es) Anterior(es) ->\n";
            int k=0;
            while(listaDeOpciones.hasMoreElements()) {
		String textOpcion =(String)listaDeOpciones.nextToken();
                if(textMensajeP.charAt(k) == '1') {
                    descripcionParametrosBitacora += ".      \"" + textOpcion + "\"\n";
                }
                k++;
            }
            StringTokenizer listaDeOpcionesActuales = new StringTokenizer((String)parametros.get("132"), ",");
            descripcionParametrosBitacora += "-   Valor(es) Actual(es) ->\n";
            int j=0;
            while(listaDeOpcionesActuales.hasMoreElements()) {
		String textOpcion =(String)listaDeOpcionesActuales.nextToken();
                if(textMensaje.charAt(j) == '1') {
                    descripcionParametrosBitacora += ".      \"" + textOpcion + "\"\n";
                }
                j++;
            }
        }
        if(!elm2.equals(elm2P)) {
            descripcionParametrosBitacora += "\n1a parte texto confirmación de envío de solicitud: Valor anterior -> " + elm2P + " - Valor Actual ->" + elm2 + "\n";
        }
        if(!elm3.equals(elm3P)) {
            descripcionParametrosBitacora += "2a parte texto confirmación de envío de solicitud: Valor anterior -> " + elm3P + " - Valor Actual ->" + elm3 + "\n";
        }
        String textPromotor = parametroNombresPromotor.toString();
        if(!textPromotor.equals(textPromotorP)) {
            descripcionParametrosBitacora += "Información para enviar correo de notificación de solicitudes de préstamos: Valor anterior -> \"" + textPromotorP + "\" - Valor Actual -> \"" + textPromotor + "\"\n";
        }
        if(!prestamosMayores.equals(prestamosMayoresP)) {
            descripcionParametrosBitacora += "Se validará una mecánica de límite de préstamos: Valor anterior -> \"" + prestamosMayoresP + "\" - Valor Actual -> \"" + prestamosMayores + "\"\n";
        }
        if(!(sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[mecanicaPrestamosMayoresP].trim()).equals(mecanicaPrestamosMayores)) {
            descripcionParametrosBitacora += "Mecánica de préstamos con límites: Valor anterior -> \"" + (sis.neg.NegConstantes.Prestamos.MECANICA_PRESTAMOS_MAYORES[mecanicaPrestamosMayoresP].trim()) + "\" - Valor Actual -> \"" + mecanicaPrestamosMayores + "\"\n";
        }
        if(!op1.equals(op1P)) {
            descripcionParametrosBitacora += "Porcentaje del Monto Ahorrado: Valor anterior -> \"" + op1P + "\" - Valor Actual -> \"" + op1 + "\"\n";
        }
        if(!op2.equals(op2P)) {
            descripcionParametrosBitacora += "Meses de Sueldo: Valor anterior -> \"" + op2P + "\" - Valor Actual -> \"" + op2 + "\"\n";
        }
        if(!op3.equals(op3P)) {
            descripcionParametrosBitacora += "Porcentaje del Monto que se ahorrará en el año: Valor anterior -> \"" + op3P + "\" - Valor Actual -> \"" + op3 + "\"\n";
        }
        if(!op4.equals(op4P)) {
            descripcionParametrosBitacora += "Monto Máximo: Valor anterior -> \"" + op4P + "\" - Valor Actual -> \"" + op4 + "\"\n";
        }
        if(!validarXPrestamo.equals(validarXPrestamoP)) {
            descripcionParametrosBitacora += "Los montos máximos se aplicarán por préstamos: Valor anterior -> \"" + validarXPrestamoP + "\" - Valor Actual -> \"" + validarXPrestamo + "\"\n";
        }
        if(!cumplirReglas.equals(cumplirReglasP)) {
            descripcionParametrosBitacora += "Se validarán las reglas de préstamos: Valor anterior -> \"" + cumplirReglasP + "\" - Valor Actual -> \"" + cumplirReglas + "\"\n";
        }
        //TODO: FALTA EL RADIO
	String mensajeParametros = "";
        	
        mensajeParametros = new NegParametros().modificaGrupoSeccionPrestamos(objGrupo.getIdGrupo(),request.getParameter("tasa"),request.getParameter("comision"),request.getParameter("admitePrestamos"),request.getParameter("aniosEmpresa"),request.getParameter("mesesCapital"),request.getParameter("fechamaximaPrestamos"),request.getParameter("numeroPrestamos"),request.getParameter("maximoPrestamos"),valorComision,request.getParameter("prestamosMayores"),valorPrestamosMayores,opcionPrestamo,opcion, descontarComision, descontarIntereses,request.getParameter("cumplirReglas"),porcentajeDeducciones,porcentajeDeduccionesRespecto,prestamoAfectaIntFondo,periodicidad,dispersionPorIgual,repartirInteresesFinFondo,considerarInteresesNegativos,distrIntSinTomarPrestamos,repartirIntereses,dispersionPorIgualATodos,intPrestAportPatrimoniales,parametroNombresPromotor.toString(),elm1.toString(),mostrarMensaje,opcionesMensajeEnCombo.toString(),textMensaje,fechamaximaPagoPrestamos,validarXPrestamo,porcentajeIntRecPresFondoContingencia,mostrarCentavos,segmentarPrestamos,elm2,elm3,cronogramaInfonavit,modoDeCalculo,historicosRetroactivos,participantePrestamos,capitalizarIntereses,mostrarComisionPrestamoEnComisiones,conteoPrestamos,idEnDolicitudes,request.getParameter("especificacionVariable"),idPrestamoEmpresa,autPrestamos,
                request.getParameter("maximoPrestamosAnalista"),maxGarantia,maxOrdinarios, tiempoEmpresa, tiempoCaja,msjSolicitudPrestamos,prestamosentreplanes,request.getParameter("maximoPrestamosconteo"),request.getParameter("bloquePorcentajeCalculadoraEY"),quincenasCalculadoraEY,request.getParameter("fechainicial"),inicioFinLimiteEY); // MONEXCAMBIOS8 SE AGREGÓ EL NUEVO PARAMETRO A LOS ATRIBUTOS DEL MÉTODO QUE ACTUALIZAN LAS REGLAS DE LOS PRESTAMOS

%>
<%if(mensajeParametros == null){
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 46, 1, objGrupo.getIdGrupo(),new Date().getTime(),-999,descripcionParametrosBitacora,-999,-999,plan);
	%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR PARAMETROS DE PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionReglas/menuReglas.jsp">Regresar</a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}}else{
        response.sendRedirect("../operacionReglas/definicionPrestamos.jsp?mensajeTasa="+mensajeTasa
                +"&mensajeComision="+mensajeComision
                +"&mensajeCorreo="+mensajeCorreo
                +"&mensajeOpcionesCombo="+mensajeOpcionesCombo);
}%>
<%@ include file="../operacion/base.jsp" %>