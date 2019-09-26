<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true"%>
<%@page import="java.util.*, sis.ejb.*, sis.obj.*"%>
<%
    String tipoDeDescarga = request.getParameter("descarga");
    if("xls".equals(tipoDeDescarga)){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(tipoDeDescarga)){
		response.setContentType("application/word");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}

	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

    String orden = "nombreParticipante ASC";
            
    if(request.getParameter("orden") != null){
        orden = request.getParameter("orden");
        if(orden.equals("nombre")){
            orden = "nombreParticipante ASC";
        }else if(orden.equals("clave")){
            orden = "claveParticipante ASC";
        }
    }
    
    String descripXMLExcel="";
    
    int idUsuario = 0;
if(request.getParameter("idUsuario") != null)
idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

      if(((String)request.getParameter("tipoUsuario"))!=null){

      int tipoUsuario = Integer.parseInt((String)request.getParameter("tipoUsuario"));

	  boolean isSolectron= false;
	  String strIdGrupo = request.getParameter("idGrupo");
	  String nombreSolectron=request.getParameter("nombreGrupo").toString();
	  nombreSolectron=nombreSolectron.trim();
	  nombreSolectron=nombreSolectron.toUpperCase();

	  int resultSolectron=nombreSolectron.indexOf("SOLECTRON");
      if(resultSolectron >= 0){ isSolectron=true;}

	  String plan = request.getParameter("plan");

	  String esParticipante = "false";
	  if((request.getParameter("esParticipante"))!=null)esParticipante=request.getParameter("esParticipante");

      String textoSaldo = "";
	  if(tipoUsuario==3 || tipoUsuario==4 || esParticipante.equals("true")){
		  textoSaldo = "SALDO DISPONIBLE";
	  }else{
		  textoSaldo = "SALDO A LIQUIDAR";
	  }
	  int idGrupo = Integer.parseInt(strIdGrupo);
	  Vector listaParticipantesYCuentas[]= new Vector[3] ;
	  int paginas = 0;
	  int tamanioPagina = 0;
	  /*Datos para aplicar filtro*/
	   String filtrar=request.getParameter("filtrar");

       ArrayList arrayIds = null;
       String queryEjecutar = "";
	   if(((String[])request.getParameterValues("idparticipantesFiltrados")) != null ){
            String []   SarrayIds =(String[])request.getParameterValues("idparticipantesFiltrados");
            arrayIds = new ArrayList(Arrays.asList(SarrayIds));
            queryEjecutar= (String)session.getAttribute("consultaParticipantesFiltrados");
       }else{
            arrayIds= (ArrayList)session.getAttribute("idparticipantesFiltrados");
            queryEjecutar= (String)session.getAttribute("consultaParticipantesFiltrados");
       }
           
        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

           
        if(request.getParameter("idsResultado") != null) {
           paginas = Integer.parseInt(request.getParameter("pagina"));
           tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
           String idsResultado = request.getParameter("idsResultado");
           listaParticipantesYCuentas  = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, (1 + ((paginas*tamanioPagina)-tamanioPagina)), (paginas*tamanioPagina), idsResultado,orden);
       } else {
           
       /*si tiene filtro */
	   if(filtrar!=null){
	   if(filtrar.equals("Filtrar")){
		    paginas = Integer.parseInt(request.getParameter("pagina"));
			tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
			listaParticipantesYCuentas  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),arrayIds,orden);
	   }
   }else{//sin filtro
	   	   if(request.getParameter("pagina") != null){
			   paginas = Integer.parseInt(request.getParameter("pagina"));
			   tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
			   listaParticipantesYCuentas  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupo_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),(String)session.getAttribute("PatronClasificacion"),orden);
		   }else{
			   listaParticipantesYCuentas  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion_Orden(idGrupo, plan, orden);
		   }
	   }
           
        }

    Hashtable parametrosEtiquetas = null;

	  int valorColspan = 1;
	  String patron = "$###,###,###,##0.00";
	  String cadCompletarRuta = "1\">";
	  String full = request.getParameter("full");
	  if (full != null) {
		  if (full.equals("1")) {
			  patron = "$###,###,###,##0.0000000000";
			  cadCompletarRuta = "0\">No ";
		  }
		  else {
			  patron = "$###,###,###,##0.00";
			  cadCompletarRuta = "1\">";
		  }
	  }
	  NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	  DecimalFormat df = (DecimalFormat) nf;
	  df.applyPattern("$###,###,###,##0.00");
	  NumberFormat nf1 = NumberFormat.getNumberInstance(Locale.ENGLISH);
	  DecimalFormat df1 = (DecimalFormat) nf1;
	  df1.applyPattern(patron);
	  Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	  ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
	  String dirWeb = texto.getString("dirWeb");
	  String dirInterno = texto.getString("dirInterno");
	  Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

      String valoresReporte  = (String)parametros.get("11");
	  String comentario=(String)parametros.get("91");
      String tipoArchivoAportacion = (String)parametros.get("59");

      String paramClasificacion = (String)parametros.get("93");

      boolean resultadoParam_93 = !"No".equals(paramClasificacion);

      String textoPlan = "";
			textoPlan=(String)parametros.get("99");
		if(plan.equals("1")){
		}
		else if(plan.equals("2"))textoPlan = "Pensiones";
		else if(plan.equals("3")||plan.equals("4")){
                parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);
		}
String tamfonac=(String)parametros.get("96");

      String saldoDelPlan = "";
	  String textoRecuadro = "";
	  if(plan.equals("3")){ 
	    saldoDelPlan = " de la Caja de Ahorro";
		textoRecuadro = " de la Caja";
		if ((tipoArchivoAportacion).equals("3")){
		  textoRecuadro+=" de Ahorro";
		}
	  }else if(plan.equals("1")){
        saldoDelPlan = " del Fondo de Ahorro";
		textoRecuadro = " del Fondo de Ahorro";
	  }else if(plan.equals("4")){
            saldoDelPlan = " del Plan Educacional";
            textoRecuadro = " del Plan Educacional";
	  }

/* Sección ocultando las columnas que no deben de verse*/

String muestraApoEmprB = "";
String muestraApoEmprA = "";
String muestraApoEmplB = "";
String muestraApoEmplA = "";
String muestraApoEC = "";
String muestraApoECE = "";
String muestraApoTot = "";
String muestraIntEmprB = "";
String muestraIntEmprA = "";
String muestraIntEmplB = "";
String muestraIntEmplA = "";
String muestraIntEC = "";
String muestraIntECE = "";
String muestraIntTot = "";
String muestraComA = "";
String muestraComL = "";
String muestraLiq = "";
String muestraTot = "";

int colApo = 0;
int colInt = 0;
int colCom = 0;
int colTotal = 0;
          
boolean verApoEmprB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_BASICA)=='1';
boolean verApoEmprA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_ADICIONAL)=='1';
boolean verApoEmplB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_BASICA)=='1';
boolean verApoEmplA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_ADICIONAL)=='1';
boolean verApoEC = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA)=='1';
boolean verApoECE = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1';
boolean verApoTot = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_APORTACIONES)=='1';
boolean verIntEmprB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_BASICA)=='1';
boolean verIntEmprA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_ADICIONAL)=='1';
boolean verIntEmplB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_BASICA)=='1';
boolean verIntEmplA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_ADICIONAL)=='1';
boolean verIntEC = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA)=='1';
boolean verIntECE = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1';
boolean verIntTot = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_INTERESES)=='1';
boolean verComA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION)=='1';
boolean verComL = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_LIQUIDACION)=='1';
boolean verLiq = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.LIQUIDACION)=='1';
boolean verTot = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_NETO)=='1';

if(verApoEmprB){ colApo++; colTotal++; } else { muestraApoEmprB="style=\"display:none\""; }
if(verApoEmprA){ colApo++; colTotal++; } else { muestraApoEmprA="style=\"display:none\""; }
if(verApoEmplB){ colApo++; colTotal++; } else { muestraApoEmplB="style=\"display:none\""; }
if(verApoEmplA){ colApo++; colTotal++; } else { muestraApoEmplA="style=\"display:none\""; }
if(verApoEC){ colApo++; colTotal++; } else { muestraApoEC="style=\"display:none\""; }
if(verApoECE){ colApo++; colTotal++; } else { muestraApoECE="style=\"display:none\""; }
if(verApoTot){ colApo++; colTotal++; } else { muestraApoTot="style=\"display:none\""; }
if(verIntEmprB){ colInt++; colTotal++; } else { muestraIntEmprB="style=\"display:none\""; }
if(verIntEmprA){ colInt++; colTotal++; } else { muestraIntEmprA="style=\"display:none\""; }
if(verIntEmplB){ colInt++; colTotal++; } else { muestraIntEmplB="style=\"display:none\""; }
if(verIntEmplA){ colInt++; colTotal++; } else { muestraIntEmplA="style=\"display:none\""; }
if(verIntEC){ colInt++; colTotal++; } else { muestraIntEC="style=\"display:none\""; }
if(verIntECE){ colInt++; colTotal++; } else { muestraIntECE="style=\"display:none\""; }
if(verIntTot){ colInt++; colTotal++; } else { muestraIntTot="style=\"display:none\""; }
if(verComA){ colCom++; colTotal++; } else { muestraComA="style=\"display:none\""; }
if(verComL){ colCom++; colTotal++; } else { muestraComL="style=\"display:none\""; }
if(verLiq){ colTotal++; } else { muestraLiq="style=\"display:none\""; }
if(verTot){ colTotal++; } else { muestraTot="style=\"display:none\""; }

String muestraApo = "colspan=\""+colApo+"\"";
String muestraInt = "colspan=\""+colInt+"\"";
String muestraCom = "colspan=\""+colCom+"\"";

if(colApo==0) muestraApo+=" style=\"display:none\"";
if(colInt==0) muestraInt+=" style=\"display:none\"";
if(colCom==0) muestraCom+=" style=\"display:none\"";          

/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportacion = encabezadoReporte[0];
String txtInteres = encabezadoReporte[1];
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
String txtAPORTACIONES = txtAportaciones.toUpperCase();
String txtINTERESES = txtIntereses.toUpperCase();
String txtEmpresa = encabezadoReporte[4];
String txtEmpleado = encabezadoReporte[5];
String txtBasica = encabezadoReporte[6];
String txtAdicional = encabezadoReporte[7];
String txtComplementaria = encabezadoReporte[8];
String txtComplementariaExcedida = encabezadoReporte[9];
String txtEmpresaBasica = txtEmpresa+" "+txtBasica;
String txtEmpresaAdicional = txtEmpresa+" "+txtAdicional;
String txtEmpleadoBasica = txtEmpleado+" "+txtBasica;
String txtEmpleadoAdicional = txtEmpleado+" "+txtAdicional;
String txtEmpleadoComplementaria = txtEmpleado+" "+txtComplementaria;
String txtEmpleadoComplementariaExcedida = txtEmpleado+" "+txtComplementariaExcedida;
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */
          
      if("xls".equals(tipoDeDescarga)){
      %>
      <html xmlns:v="urn:schemas-microsoft-com:vml"
      xmlns:o="urn:schemas-microsoft-com:office:office"
      xmlns:x="urn:schemas-microsoft-com:office:excel"
      xmlns="http://www.w3.org/TR/REC-html40">
      <%}else{ %>
      <html>
      <%} %>
<head><title>Estado de Cuenta</title>
<!-- ESTILOS PARA MANDAR A IMPRIMIR y DOC's XLS -->
<style type="text/css" media="<%out.print((request.getParameter("descarga")!=null ? "all" :"print"));%>">
.imprimir_titulos {
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tamfonac%>px;
	/*padding: 0 4;*/
}
.imprimir_campos {
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
}
.imprimir_resultados{
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tamfonac%>px;
}
.imprimir_movimientos{
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
}
.imprimir_movimientos_negrita{
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
	padding: 0 3;
/*	border: 1px solid #00FF00;*/
}
.tabla_borde_marco{
	border: #999999 1px solid;
}
.tabla_borde{
	border-top: #999999 1px solid;
	border-left: #999999 1px solid;
}

.tabla_borde td{
	border-right: #999999 1px solid;
	border-bottom: #999999 1px solid;
}
</style>
<!-- FIN ESTILOS PARA MANDAR A IMPRIMIR -->
<!-- ESTILOS PARA MANDAR HTML -->

    <%if(request.getParameter("descarga").equals("web")){ %>
	<style type="text/css" media="screen">
		<jsp:include flush="" page="../screen.css"></jsp:include>
        <jsp:include flush="" page="../general.css"></jsp:include>
	</style>
<%}%>
<!-- FIN ESTILOS PARA MANDAR HTML -->
</head>
	  <body bgcolor="#ffffff" style="margin: 0px">
	  <%
      //if("xls".equals(tipoDeDescarga)){
        descripXMLExcel += "<!--[if gte mso 9]>"+
             "<xml>"+
             " <x:ExcelWorkbook>"+
             "  <x:ExcelWorksheets>"+
             "   <x:ExcelWorksheet>"+
             "    <x:Name>reporte</x:Name>"+
             "     <x:WorksheetOptions>"+
             "      <x:DefaultColWidth>10</x:DefaultColWidth>"+
             "      <x:PageBreakZoom>60</x:PageBreakZoom>"+
             "      <x:Selected/>"+
             "      <x:DoNotDisplayGridlines/>"+
             "     </x:WorksheetOptions>"+
             "     <x:PageBreaks>"+
             "      <x:RowBreaks>";

	  //}


	  long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3));
      long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 2));
      ObjParticipante objParticipante;
	  String requestParametroFechaseleccionada=(String)request.getParameter("fechaSeleccionada");

      long fechaSeleccionada=HerramientasFecha.convierteCadenaALong(requestParametroFechaseleccionada);
	  String fechaElegida 		= request.getParameter("fechaElegida");
	  String fechaEnCalendario 	= request.getParameter("fechaElegida");

			  if(fechaElegida!=null){
				  fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
			  }

			  if(fechaEnCalendario==null){
				  fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
			  }

			  Date fechaInicioFondoDate = new Date(fechaInicioFondo);

      for (int participanteActual = 0; participanteActual < listaParticipantesYCuentas[0].size(); participanteActual++) {
		  objParticipante = (ObjParticipante) listaParticipantesYCuentas[0].elementAt(participanteActual);
		  int idParticipante = objParticipante.getIdParticipante();

		  if(objParticipante!=null){

            //Publicacion de la Liquidacion en base a la tabla de beneficios adquiridos.
            int idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante,plan);
            long fechaLiquidacion = System.currentTimeMillis();
            ObjSaldosMovimientosPP ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipantePP(idCuenta);
            Hashtable BAs = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenBeneficiosAdquiridosParticipanteAfecha(idParticipante, fechaLiquidacion);
            double porcentajeAEBL = 0;
                double porcentajeIAEBL= 0;
                double porcentajeAEAL= 0;
                double porcentajeIAEAL= 0;
                String textoLiquidacion = "";
            try {
                ObjBeneficioAdquirido baEmpresaBasica = (ObjBeneficioAdquirido) BAs.get(new Integer(1));
                ObjBeneficioAdquirido baEmpresaAdicional = (ObjBeneficioAdquirido) BAs.get(new Integer(2));
                porcentajeAEBL = ofa.apoEmprBas * baEmpresaBasica.getPorcentajeMonto() / 100.0;
                porcentajeIAEBL = ofa.intApoEmprBas * baEmpresaBasica.getPorcentajeIntereses() / 100.0;
                porcentajeAEAL = ofa.apoEmprAdi * baEmpresaAdicional.getPorcentajeMonto() / 100.0;
                porcentajeIAEAL = ofa.intApoEmprAdi * baEmpresaAdicional.getPorcentajeIntereses() / 100.0;
                double liquidacionEsperada = porcentajeAEBL+porcentajeAEAL+porcentajeIAEBL+porcentajeIAEAL+ofa.getAportacionesEmpleado()+ofa.getInteresesEmpleado()-((((String)(parametros.get("35"))).equals("Si"))?Double.parseDouble(((String)parametros.get("80"))):0.0);
                textoLiquidacion = HerramientasFormato.formatoNumero(liquidacionEsperada);
            } catch (NullPointerException e) {
                textoLiquidacion = "No se han definido todos los beneficios Adquiridos";
            }

	if(fechaElegida!=null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaElegida);
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date());
	}

	Date fechaSeleccionadaDate = new Date(fechaSeleccionada);




	ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(objParticipante.getIdParticipante(),plan);

		String nombreEmpresa = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtieneNombreEmpresa(objParticipante.getIdGrupo());

        ObjSaldosMovimientosPP saldoMes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(), fechaSeleccionada);
        ObjSaldosMovimientosPP saldoAnio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(), fechaSeleccionada);
        ObjSaldosMovimientosPP saldoAcumulado = null;
		boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada),fechaInicioFondoDate);

		if(diferencia){
              saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoPP(objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), fechaInicioFondo, fechaSeleccionada);
        }else{
			saldoAcumulado = saldoAnio;
		}
		Vector movimientoUltimoMes = new Vector();
		if(((String)(parametros.get("25"))).equals("Si"))
		{
			movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtenTotalesPorFechasEnPeriodoEspecifico((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(),fechaSeleccionada,objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan);
		}else{
			movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtenTotalesPorFechasEnPeriodoEspecifico2((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(),fechaSeleccionada,objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),tipoUsuario,plan);
		}

		ObjSaldosMovimientosFA saldoMesAnterior = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA2(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),tipoUsuario,(HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(),(HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime(),parametros);


        String movimientosExistentes = "";


        String planB = "";
if(session.getAttribute("plan")!=null){
	planB = (String) session.getAttribute("plan");
}else if(request.getParameter("plan") != null){
	planB = request.getParameter("plan");
}
		if(planB.equals("1")){
			textoPlan = "Fondos de Ahorro";
			if(planB.equals("4")){
				textoPlan = "Fonac";
			}
		}
		else if(planB.equals("2"))textoPlan = "Pensiones";
		else if(planB.equals("3")){
			textoPlan = "Caja de Ahorro";
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "Caja de Ahorro Multiplan";
			}
		}


%>
<script language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>
<script src="../popcalendar.js" type=""></script>

<body bgcolor="#FFFFFF">
<TABLE width="95%" border="0" cellspacing="0" cellpadding="0" align="center" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
    <TR>
		<TD><IMG src="<%=imagenesurl+"/logos/plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
	</TR>
	<TR>
		<TD align="center">
            <TABLE width="100%" border="0" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                <TR>
                    <TD width="100%" valign="top">
                        <TABLE width="100%" border="0" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                            <TR>
                                <TD height="130">
                                    <IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>"  alt="">
                                </TD>
                                <TD >&nbsp;</TD>
                                <TD align="right"><IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt=""></TD>
                            </TR>
							<TR>
								<TD width="200%" colspan="3">
                                    <FORM name="estadoDeCuentaEmpresaPensiones2" action="" method="POST">
                                        <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
                                        <input type="hidden" name="idUsuario" value="<%=idUsuario%>" />
                                        <input type="hidden" name="plan" value="<%=plan%>" />
									<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                        <TR>
                                            <TD width="15%" class="textoAzul"><DIV align="center">Nombre</DIV></TD>
											<TD width="60%" class="textoAzul" align="center"><%=objParticipante.getNombre()%></TD>
                                            <TD width="15%" class="textoAzul" align="center">Reporte al d&iacute;a <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaElegida" readonly="readonly">
											<SCRIPT type=""> <!--
                                                if (!document.layers) {
												document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuentaEmpresaPensiones2.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
												}//-->
											</SCRIPT></TD>
											<TD width="10%" class="textoAzul" align="center" ><INPUT type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onClick="submit"></TD>
										</TR>
										<TR>
                                            <TD height="30" colspan="4" class="textoAzul"> <DIV align="center">Saldos y Movimientos al Mes de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%></DIV></TD>
										</TR>
									</TABLE>
									</FORM>
								</TD>
							</TR>
							<TR>
                                <TD colspan="3">
                                    <TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                        <TR>
											<TD colspan="3" class="TitulosGris" bgcolor="#0089CF"><FONT size="2" color="#FFFFFF"><DIV align="center">Movimientos del 1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></DIV></FONT></TD>
										</TR>
										<TR>
											<TD colspan="3">
												<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
													<TR class="TituloAzul">
														<TD align=middle width="8%" rowSpan=2>Fecha</TD>
														<TD align=middle width="12%" rowSpan=2>Movimiento</TD>
														<TD colSpan=2 width="20%"><%=txtEmpresa%></TD>
														<TD colSpan=4 width="60%"><%=txtEmpleado%></TD>
													</TR>
													<TR class="TituloAzul">
														<TD align=middle width="10%"><%=txtBasica%></TD>
														<TD align=middle width="10%"><%=txtAdicional%></TD>
														<TD width="10%" align=middle><%=txtBasica%></TD>
														<TD width="10%" align=middle><%=txtAdicional%></TD>
														<TD width="10%" align=middle><%=txtComplementaria%></TD>
														<TD width="10%" align=middle><%=txtComplementariaExcedida%></TD>
													</TR>
                                                    <%
                                                    for(int i=0;i<movimientoUltimoMes.size();i++){
                                                        ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
                                                        objMovimientosPorPeriodoPP = (ObjMovimientosPorPeriodoPP)movimientoUltimoMes.elementAt(i);
                                                        if(((String)objMovimientosPorPeriodoPP.getMovimiento()).equals("Rendimientos") | ((String)objMovimientosPorPeriodoPP.getMovimiento()).equals("Aportacion") ){
                                                    %>
                                                    <TR class="Contenidos">
                                                        <TD><DIV align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoPP.getFecha())%></DIV></TD>
                                                        <TD><DIV align="center"><%=(String)objMovimientosPorPeriodoPP.getMovimiento()%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpresaBasica())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpresaAdicional())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoBasica())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoAdicional())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoComplementaria())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoComplementariaExcedida())%></DIV></TD>
                                                    </TR>
                                                    <%}else{%>
                                                    <TR class="Contenidos2">
                                                        <TD><DIV align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoPP.getFecha())%></DIV></TD>
                                                        <TD><DIV align="center"><%=(String)objMovimientosPorPeriodoPP.getMovimiento()%></DIV></TD>
                                                        <TD colspan="8"><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpresaBasica())%></DIV></TD>
                                                    </TR>
                                                    <%}
                                                    }%>
                                                    <TR>
                                                        <TD colspan="10">&nbsp;</TD>
                                                    </TR>
                                                    <TR>
                                                        <TD colspan="10">
                                                            <TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                                <TR>
                                                                    <TD colspan="4" class="TitulosGris" bgcolor="#0089CF"><FONT size="2" color="#FFFFFF"><DIV align="center">Estado de Cuenta al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></DIV></FONT></TD>
                                                                </TR>
                                                                <TR class="TituloAzul">
                                                                    <TD width="36%" align="center">&nbsp;</TD>
                                                                    <TD width="22%" align="center">Mes Actual</TD>
                                                                    <TD width="19%" align="center">Año Fiscal</TD>
                                                                    <TD width="23%" align="center">Acumulado</TD>
                                                                </TR>
                                                                <TR class="TituloAzul">
                                                                    <TD width="36%">&nbsp;</TD>
                                                                    <TD width="22%">1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
                                                                    <TD width="19%">Del 1 de Enero del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%> al   <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
                                                                    <TD width="23%">Acumulado del <%=HerramientasFecha.convierteFechaEspanol(fechaInicioFondoDate)%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
                                                                </TR>
                                                                <TR class="Contenidos">
                                                                    <TD>Saldo Anterior</TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMesAnterior.getSaldoFondo())%></DIV></TD>
                                                                    <TD width="19%"> <DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoFondo()-saldoAnio.getSaldoFondo())%></DIV></TD>
                                                                    <TD width="23%"> <DIV align="center"><%=HerramientasFormato.formatoNumero(0)%></DIV></TD>
                                                                </TR>
                                                                <TR class="textoAzul">
                                                                    <TD  class="texto" colspan="4"><FONT size="2" color="#000000"><DIV align="center">Detalle de las subcuentas</DIV></FONT></TD>
                                                                </TR>
                                                                <!-- Inician aportaciones -->
                                                                <TR <%=muestraApoEmprB%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED" ><strong><%=txtAportaciones%> <%=txtEmpresaBasica%></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmprBas)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEmprA%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED" ><strong><%=txtAportaciones%> <%=txtEmpresaAdicional%></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmprAdi)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEmplB%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoBasica%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplBas)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEmplA%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoAdicional%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplAdi)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEC%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoComplementaria%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplCom)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraApoECE%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoComplementariaExcedida%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplComExc)%></DIV></TD>
                                                                </TR>
                                                                <!-- Terminan aportaciones -->
                                                                <!-- Inician rendimientos -->
                                                                <TR <%=muestraIntEmprB%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong><%=txtIntereses%> por <%=txtEmpresaBasica%></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmprBas)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEmprA%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong><%=txtIntereses%> por <%=txtEmpresaAdicional%></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmprAdi)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEmplB%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoBasica%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplBas)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEmplA%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoAdicional%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplAdi)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEC%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoComplementaria%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplCom)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraIntECE%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoComplementariaExcedida%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplComExc)%></DIV></TD>
                                                                </TR>
                                                                <!-- Terminan rendimientos -->
                                                                <!-- Inician movimientos en tránsito
                                                                <TR class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong>Mov. en Tránsito</strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.transito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.transito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.transito)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong>Int. Mov. Tránsito</strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intTransito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intTransito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intTransito)%></DIV></strong></TD>
                                                                </TR>-->
                                                                <TR <%=muestraComA%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong>Comisión por Administración</strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.comisionPorAdministracion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.comisionPorAdministracion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.comisionPorAdministracion)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraComL%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong>Comisión por Liquidación</strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.comisionPorLiquidacion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.comisionPorLiquidacion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.comisionPorLiquidacion)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraLiq%> class="textoAzul">
                                                                    <TD bgcolor="#C9E0ED"><strong>Liquidación</strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.getSaldoLiquidacion())%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.getSaldoLiquidacion())%></DIV></strong></TD>
                                                                    <TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoLiquidacion())%></DIV></strong></TD>
                                                                </TR>
            							<TR <%=muestraTot%> class="Contenidos">
                        						<TD>Saldo Actual</TD>
                                    					<TD><DIV align="center"><strong><%=HerramientasFormato.formatoNumero(saldoMes.getSaldoFondo())%></strong></DIV></TD>
                                                			<TD width="19%"> <DIV align="center"><strong><%=HerramientasFormato.formatoNumero(saldoAnio.getSaldoFondo())%></strong></DIV></TD>
                                                            		<TD width="23%"> <DIV align="center"><strong><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoFondo())%></strong></DIV></TD>
                                                                </TR>
                                                                <TR>
                                                                    <TD bgcolor="#C9E0ED" colspan="6" class="Nota"><FONT color="#90A38A"><strong>NOTA:</strong></FONT>
                                                                    La Informaci&oacute;n desplegada no tiene validez oficial
                                                                    ni confiere derecho alguno al trabajador; se muestra &uacute;nicamente para
                                                                    fines informativos, sujeta a las reglas del Plan de Pensiones y
                                                                    lineamientos fiscales correspondientes.</TD>
                                                                </TR>
                                                            </TABLE>
                                                        </TD>
                                                    </TR>
                                                </TABLE>
                                            </TD>
                                            <TD width="13%" valign="top">
                                                <TABLE width="98%" border="0" align="right" cellpadding="0" cellspacing="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                    <TR>
                                                        <TD align="center">
                                                            <TABLE width="98%" border="1" cellspacing="2" cellpadding="2" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                                <TR>
                                                                    <TD height="42" valign="middle" bgcolor="#FFFFFF"><DIV align="center">
                                                                        <TABLE width="100%" border="1" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center">Fecha de Inicio del Fondo:</DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center"><FONT color="#90A38A"><%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaInicioFondo))%></FONT></DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center">N&uacute;mero de empleado:</DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center"><FONT color="#90A38A"><%=objParticipante.getClave()%></FONT></DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center">Fecha de Ingreso:</DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center"><FONT color="#90A38A"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objParticipante.getFechaIngreso()))%></FONT></DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center">Saldo Total:</DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center"><FONT color="#90A38A"><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoFondo())%></FONT></DIV></TD>
                                                                            </TR>
                                                                        </TABLE></DIV>
                                                                    </TD>
                                                                </TR>
                                                            </TABLE>
                                                            <br>
                                                            <div id="panel" style ="display: block" align="center">
                                                                <input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();">
                                                            </div>
                                                            <DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV>
                                                        </TD>
                                                    </TR>
                                                </TABLE>
                                            </TD>
                                        </TR>
                                    </TABLE>
                                </TD>
                            </TR>
                        </TABLE>
                    </TD>
                </TR>
            </TABLE>
        </TD>
    </TR>
</TABLE>
<%
}
%>
      <BR style="PAGE-BREAK-BEFORE: always; mso-special-character: line-break" clear=all>
<%}%>
    </body>
</html><%}%>