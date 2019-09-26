<%@ page language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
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

    Hashtable parametrosEtiquetas = null;

	String strIdGrupo = request.getParameter("idGrupo");
	String plan = "";
	if(request.getParameter("plan")!=null) plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");
	int idGrupo = Integer.parseInt(strIdGrupo);

    Vector [] listaParticipantes = null;
    int paginas = 0;
    int tamanioPagina = 0;
	  /*Datos para aplicar filtro*/
	   String filtrar=request.getParameter("filtrar");
	   //ArrayList arrayIds= (ArrayList)session.getAttribute("idparticipantesFiltrados");

           
    String orden = "nombreParticipante ASC";
            
    if(request.getParameter("orden") != null){
        orden = request.getParameter("orden");
        if(orden.equals("nombre")){
            orden = "nombreParticipante ASC";
        }else if(orden.equals("clave")){
            orden = "claveParticipante ASC";
        }
    }
           
        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
           
       ArrayList arrayIds = null;
	   if(((String[])request.getParameterValues("idparticipantesFiltrados")) != null ){
            String []   SarrayIds =(String[])request.getParameterValues("idparticipantesFiltrados");
            arrayIds = new ArrayList(Arrays.asList(SarrayIds));
       }else{
            arrayIds= (ArrayList)session.getAttribute("idparticipantesFiltrados");
       }

        if(request.getParameter("idsResultado") != null) {
           paginas = Integer.parseInt(request.getParameter("pagina"));
           tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
           String idsResultado = request.getParameter("idsResultado");
           listaParticipantes  = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, (1 + ((paginas*tamanioPagina)-tamanioPagina)), (paginas*tamanioPagina), idsResultado,orden);
       }else{
           
           
	   /*si tiene filtro */
	   if(filtrar!=null){
	   if(filtrar.equals("Filtrar")){
	   paginas = Integer.parseInt(request.getParameter("pagina"));
		// listaParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro(idGrupo, plan,arrayIds);
		tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
		listaParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupoFiltro_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),arrayIds,orden);

	   }
   }else{//sin filtro
    if(request.getParameter("pagina") != null){
      paginas = Integer.parseInt(request.getParameter("pagina"));
      tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
	  listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerSeccionParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),(String)session.getAttribute("PatronClasificacion"),orden);
    }else{
      listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan,orden);
    }
   }
           }
        
        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
	//Vector listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo, plan);
	double acumEgresos=0;
	String esParticipante = "false";
	if((request.getParameter("esParticipante"))!=null){
		esParticipante=request.getParameter("esParticipante");}

    /*Esta Variable Sirve para guardar el Descriptor del archivo en Excel*/
    String descripXMLExcel="";
    /*Esta variable llevara el conteo de las filas dinamicas que se crren en el reporte*/
    int lineasBrake=0;

      if(((String)request.getParameter("idUsuario"))!=null){
      int tipoUsuario = 0;
      int idUsuario = 0;

	if(((String)request.getParameter("idUsuario"))!=null){
		idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	}else{
		tipoUsuario = 1;
	}

	long hi=new Date().getTime();
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
        
        
/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */


if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	} %>
	<head>
    <title>Estado de Cuenta Individual - Resumen</title>
	<%	if(request.getParameter("descarga")==null){ %>
	<script language="Javascript" type="">
		function imprSelec()
		{
			document.getElementById("panel").style.display = "none";
			document.getElementById("panel2").style.display = "none";
			window.print();
		}
	</script>
	<script src="../popcalendar.js" ></script>
	<link rel="stylesheet" href="../general.css">
	<% }else{%>
	<style type="text/css">
		<jsp:include flush="true" page="../general.css"></jsp:include>
	</style>
	<%}%>
<%if(!("xls".equals(request.getParameter("descarga")) || "doc".equals(request.getParameter("descarga")))){ %>
<link rel="stylesheet" href="../screen.css">
<%}%>
</head>
<body>

<%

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


	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	long fechaActualLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(idGrupo,plan);
	/*clasificacion*/
    String paramClasificacion = (String)parametros.get("93");
    boolean resultadoParam_93 = !"No".equals(paramClasificacion);
	String clasificacionActual="";
    parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);

	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");
	String requestParametroFechaseleccionada=(String)request.getParameter("fechaSeleccionada");
	long fechaSeleccionada=HerramientasFecha.convierteCadenaALong(requestParametroFechaseleccionada);
	//long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
	String fechaBase=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));

	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
			fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
	}

    String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
	String movimientosExistentes = "";
    int numeroFilas = 0;

for(int participanteActual = 0; participanteActual < listaParticipantes[0].size(); participanteActual++)
{

	ObjParticipante  objParticipante = (ObjParticipante)listaParticipantes[0].get(participanteActual);

if(objParticipante != null)
{   int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(), plan);
    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividualPP(objParticipante.getIdGrupo(), plan, idCuenta, tipoUsuario, fechaSeleccionada, esParticipante);

    ArrayList movsSeccionIzq = (ArrayList)resultados.get("MovsIzq");
    ArrayList movsSeccionDer = (ArrayList)resultados.get("MovsDer");
    ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP)resultados.get("Osmpp");


    if(participanteActual==0){
       numeroFilas = Math.max(movsSeccionIzq.size(),movsSeccionDer.size());
    }

%>
<%
int recibosPorPagina = 1;
    int lineasInicial = lineasBrake;
for (int contRec=0;contRec<recibosPorPagina; contRec++){
    lineasBrake = lineasInicial;
    %>
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
		<TR><%lineasBrake++;%><TD>
			<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
				<TR><%lineasBrake++;%>
					<TD colspan="2" height="130">
						<IMG src="<%= imagenesurl + "/logos/logoPluri.gif"%>"  alt="">
					</TD>
					<TD width="3%">&nbsp;</TD>
					<TD align="right" colspan="2"><IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt=""></TD>
				</TR>
				<tr><%lineasBrake++;%>
					<td colspan="5" align="center"><font face="Arial" size="3"><b>Estado de Cuenta Individual<br>Resumen</b></font></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td colspan="5" align="center"><font face="Arial" size="3"><b>&nbsp;</b></font></td>
				</tr>
				<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
				<input type="hidden" id="fechaBase" value="<%=fechaBase%>"  />
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto">
						<B>Nombre:</B></td>
					<td width="23%" class="texto" align="right"><%=objParticipante.getNombre()%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></td>
					<td width="36%" class="texto" align="right">
						<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>
					</td>
				</tr>
                                <tr><%lineasBrake++;%>
					<td width="22%" class="texto">
						<B>N&uacute;mero de empleado:</B></td>
					<td width="23%" class="texto" align="right"><%=objParticipante.getClave()%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"></td>
					<td width="36%" class="texto" align="right"></td>
				</tr>
				</form>

				<%
                descripXMLExcel += "       <x:RowBreak>"+
                                     "        <x:Row>";
                %>
				<TR><%lineasBrake++;%>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <%for(int i=0; i<numeroFilas; i++){
                        ObjPresentacionMovimiento objPreMovIzq = null;
                        ObjPresentacionMovimiento objPreMovDer = null;

                        try{
                            objPreMovIzq = (ObjPresentacionMovimiento)movsSeccionIzq.get(i);
                        }catch(Exception e){
                        }
                        try{
                            objPreMovDer = (ObjPresentacionMovimiento)movsSeccionDer.get(i);
                        }catch(Exception e){
                        }
                   %>
                    <TR><%lineasBrake++;%>
                    <%if(objPreMovIzq != null){%>
					<TD width="22%" class="texto"><%=objPreMovIzq.getEtiqueta()%></TD>
					<TD width="23%" class="texto" ALIGN="right"><%=objPreMovIzq.getMontoConFormato()%></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
					<%if(objPreMovDer != null){%>
                    <TD width="16%" class="texto"><%=objPreMovDer.getEtiqueta()%></TD>
					<TD width="36%" class="texto" ALIGN="right"><%=objPreMovDer.getMontoConFormato()%></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <%}%>
                <TR><%lineasBrake++;%>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
				  <TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
  					<TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_APORTACIONES)=='1'){%>
					<TD width="22%" class="texto"><b>Total <%=txtAportaciones%></b></TD>
					<TD width="23%" class="texto" align="right"><b><%=df.format(osmpp.getSaldoAportaciones())%></b></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_INTERESES)=='1'){%>
					<TD width="16%" class="texto"><b>Total <%=txtIntereses%></b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.getSaldoIntereses())%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <TR><%lineasBrake++;%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_EN_TRANSITO)=='1'){%>
					<TD width="16%" class="texto"><b>Saldo en Tr&aacute;nsito</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.transito)%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <TR><%lineasBrake++;%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION)=='1'){%>
					<TD width="16%" class="texto"><b>Comisión por Administración</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.comisionPorAdministracion)%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <TR><%lineasBrake++;%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_NETO)=='1'){%>
					<TD width="16%" class="texto"><b>Saldo Neto</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.getSaldoFondo())%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <%if (osmpp.getSaldoLiquidacion()>0){%>
                <TR><%lineasBrake++;%>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.LIQUIDACION)=='1'){%>
					<TD width="22%" class="texto"><b>Liquidaci&oacute;n</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=df.format(osmpp.getSaldoLiquidacion())%></b></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_LIQUIDACION)=='1'){%>
					<TD width="16%" class="texto"><b>Comisi&oacute;n por Liquidaci&oacute;n</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.comisionPorLiquidacion)%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                                <%} else {

            //Publicacion de la Liquidacion en base a la tabla de beneficios adquiridos.
            long fechaLiquidacion = System.currentTimeMillis();
            ObjSaldosMovimientosPP ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipantePP(idCuenta);
            Hashtable BAs = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenBeneficiosAdquiridosParticipanteAfecha(objParticipante.getIdParticipante(), fechaLiquidacion);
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

%>
                                <TR><%lineasBrake++;%>
                                    <TD width="22%" class="texto">&nbsp;</TD>
                                    <TD width="23%" class="texto">&nbsp;</TD>
                                    <TD width="3%" class="texto">&nbsp;</TD>
                                    <TD width="16%" class="texto"><b>Liquidación en base a la Tabla de Beneficios Adquiridos:</b></TD>
                                    <TD width="36%" class="texto" align="right"><b><%=textoLiquidacion%></b></TD>
                                </TR>
                                <%}%>
                
				<tr><%lineasBrake++;%>
					<td colspan="5" style="border-top: dashed 1px #000000; border-bottom: dashed 1px #000000">&nbsp;</td>
				</tr>
</table>
</TD>
</TR>
</TABLE>

<!-- Salto de Pagina para word y HTML -->
<%if(!"xls".equals(request.getParameter("descarga"))){%>
<BR style="PAGE-BREAK-BEFORE: always; mso-special-character: line-break" clear=all>
<%}
descripXMLExcel += ""+lineasBrake+
                                     "</x:Row>"+
                                     "       </x:RowBreak>";
long hf=new Date().getTime();
String descripcion = "Se consulto el resumen de cuenta del participante "+objParticipante.getNombre();
sis.neg.NegBitacora.insertaBitacora(idUsuario, 68, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, hf,(String) session.getAttribute("plan"));
}//fin del if
}//fin del for
%>

<%}//Duplicando el Reporte%>

<% if(request.getParameter("descarga")==null){ %>
<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1" align="center">
<tr align="center">
		<td class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"></DIV></td>
	</tr>
	<tr align="center">
		<td class="texto"><DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV></td>
	</tr>
</table>
<% }
descripXMLExcel += "      </x:RowBreaks>"+
                         "     </x:PageBreaks>"+
                         "    </x:ExcelWorksheet>"+
                         "   </x:ExcelWorksheets>"+
                         "  </x:ExcelWorkbook>"+
                         " </xml>"+
                         "<![endif]-->";
if("xls".equals(request.getParameter("descarga"))){
      out.print(descripXMLExcel);
	}
}else{
	out.print("<script>window.close ();</script>");
}%>
</body>
</html>
