<%@ page language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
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

    String orden = "nombreParticipante ASC";
            
    if(request.getParameter("orden") != null){
        orden = request.getParameter("orden");
        if(orden.equals("nombre")){
            orden = "nombreParticipante ASC";
        }else if(orden.equals("clave")){
            orden = "claveParticipante ASC";
        }
    }
    
    Hashtable parametrosEtiquetas = null;
    sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

	String strIdGrupo = request.getParameter("idGrupo");
	String plan = request.getParameter("plan");
	int idGrupo = Integer.parseInt(strIdGrupo);

        ObjCuenta objCuenta = new ObjCuenta();
        int est = 0;
        sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

    Vector [] listaParticipantes = null;
    int paginas = 0;
    int tamanioPagina = 0;
	  /*Datos para aplicar filtro*/
	   String filtrar=request.getParameter("filtrar");

	   //ArrayList arrayIds= (ArrayList)session.getAttribute("idparticipantesFiltrados");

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

       if(request.getParameter("idsResultado") != null) {
           paginas = Integer.parseInt(request.getParameter("pagina"));
           tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
           String idsResultado = request.getParameter("idsResultado");
           listaParticipantes  = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, (1 + ((paginas*tamanioPagina)-tamanioPagina)), (paginas*tamanioPagina), idsResultado,orden);
       } else {
	   if(filtrar!=null){
	   if(filtrar.equals("Filtrar")){
	   paginas = Integer.parseInt(request.getParameter("pagina"));
		// listaParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro(idGrupo, plan,arrayIds);
		tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
		listaParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),arrayIds,queryEjecutar,orden);

	   }
            }else{//sin filtro
                if(request.getParameter("pagina") != null){
                paginas = Integer.parseInt(request.getParameter("pagina"));
                tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                    listaParticipantes = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),(String)session.getAttribute("PatronClasificacion"),orden);
                }else{
                listaParticipantes = ejbParticipantes.traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan,orden);
                }
            }
        }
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

        String nombreEmpresa = request.getParameter("nombreGrupo");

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

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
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
{

    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividual(objParticipante.getIdGrupo(), plan, objParticipante.getIdParticipante(), tipoUsuario, fechaSeleccionada, esParticipante,"1");
    ArrayList movsSeccionIzq = (ArrayList)resultados.get("MovsIzq");
    ArrayList movsSeccionDer = (ArrayList)resultados.get("MovsDer");
    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)resultados.get("Osmfa");

    if(participanteActual==0){
       numeroFilas = Math.max(movsSeccionIzq.size(),movsSeccionDer.size());
    }

	acumEgresos = osmfa.getSaldoPrestamos() - osmfa.getSaldoExcedido() + osmfa.getSaldoComisiones() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() - osmfa.intRecPorDifLiquidacion - osmfa.intRecibidosPorPrestamo ;

        objCuenta = ecr.traerDatosDeCuenta(objParticipante.getIdParticipante(),plan);
        est = objCuenta.getEstatus();
        
        DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
        if(((String)parametros.get("59")).equals("6")){
            datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
        }
%>
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
	<TR valign="top"><%lineasBrake++;%>
		<TD valign="top" colspan="3"><IMG src="<%= imagenesurl + "/logos/plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
	</TR>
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
					<td colspan="5" align="center"><font face="Arial" size="3"><b><%if(((String)parametros.get("173")).equals("Si")){%><%=nombreEmpresa%><%}%><br/>Estado de Cuenta Individual<br>Resumen</b></font></td>
				</tr>
				<tr><%lineasBrake++;
				if(resultadoParam_93){
				  String cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
				  if(!cadenaClasificacion.equals("")){
					  clasificacionActual ="Clasificación"+ cadenaClasificacion;
				  }
			  }
				  %>
					<td colspan="5" align="center"><font face="Arial" size="1"><%=clasificacionActual%></font></td>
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
                                
                                <%if(((String)parametros.get("59")).equals("6")){%>
                                <TR>
                                    <TD class="texto">Programa de inversión</TD>
                                    <TD class="texto" align="right"><%=(String)parametros.get("211")%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <TR>
                                    <TD class="texto">Tipo de plan:</TD>
                                    <TD class="texto" align="right"><%=datInformacionParticipante.getTipoDePlan()%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <TR>
                                    <TD class="texto">Contrato:</TD>
                                    <TD class="texto" align="right"><%=datInformacionParticipante.getContrato()%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <TR>
                                    <TD class="texto">Año de maduración:</TD>
                                    <TD class="texto" align="right"><%=datInformacionParticipante.getAnioDeMaduracion()%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <%}%>
                                
				</form>

				<%
                descripXMLExcel += "       <x:RowBreak>"+
                                     "        <x:Row>";
                if(!((String)parametros.get("59")).equals("4")){%>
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
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
					<TD width="22%" class="texto"><b>Total Ingresos</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoFondo())%></b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>Total Egresos</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(acumEgresos)%></b></TD>
				</TR>
				<TR><%lineasBrake++;%>
				  <TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
  					<TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">Saldo Neto</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldo())%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right"><b>&nbsp;</b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" style="border-top: solid 1px #000000; border-bottom: solid 1px #000000">&nbsp;</td>
                    <TD width="36%" class="texto">&nbsp;</TD>
                </tr>


                <%if(((String)parametros.get("186")).equals("Si") & est==1){%>
                <TR>
                    <TD width="100%" class="texto" colspan="5">&nbsp;</TD>
                </TR>
                <TR>
                    <TD width="48%" class="texto" colspan="3">&nbsp;</TD>
                    <TD width="26%" class="texto" ALIGN="left">Si desea retirar el total del saldo neto:</TD>
                    <TD width="26%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoTot())%></TD>
		</TR>
                <TR>
                    <TD width="48%" class="texto" colspan="3">&nbsp;</TD>
                    <TD width="26%" class="texto" ALIGN="left">Su pago menos la comisión:</TD>
                    <TD width="26%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble((String)parametros.get("80")))%></TD>
		</TR>
                <TR>
                    <TD width="48%" class="texto" colspan="3">&nbsp;</TD>
                    <TD width="26%" class="texto" ALIGN="left">Será de:</TD>
                    <TD width="26%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero((osmfa.getSaldoTot() - Double.parseDouble((String)parametros.get("80"))))%></TD>
		</TR>
                <%}%>


                <%if(((String)parametros.get("59")).equals("3") & ((String)parametros.get("183")).equals("Si")){%>
                <TR><%lineasBrake++;%>
					<TD class="texto" COLSPAN="5">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
                    <TD width="25%" class="texto"></TD>
					<TD width="50%" bgcolor="#527AAE" colspan="3" class="imprimir_titulos" align="center">Saldos Disponibles</TD>
                    <TD width="25%" class="texto"></TD>
                </TR>
				</TR>
                <TR><%lineasBrake++;%>
					<TD width="24%" class="texto">&nbsp;</TD>
					<TD width="24%" class="texto">En <%=(String)parametrosEtiquetas.get("1001")%></TD>
					<TD width="4%" class="texto">&nbsp;</TD>
                    <TD width="24%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa+osmfa.intApoEmpresa-osmfa.retiroEmpresa)%></TD>
					<TD width="24%" class="texto">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">En <%=(String)parametrosEtiquetas.get("1002")%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpleado+osmfa.intApoEmpleado-osmfa.retiroParticipante)%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">En <%=(String)parametrosEtiquetas.get("1003")%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoVoluntaria+osmfa.intApoVoluntaria-osmfa.retiroParticipanteVol)%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">En <%=(String)parametrosEtiquetas.get("1026")%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria+osmfa.intAportacionExtraordinaria-osmfa.retiroExtraordinarias-osmfa.comisionDepositosExtr)%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <%}%>

<%}else{%>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>AportaciónTrabajador</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.apoEmpresa)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Retiros</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(0.0)%></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Interés Aportación Trabajador</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intApoEmpresa)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right">&nbsp;</td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Aportación Sindicato</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.apoEmpleado)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right">&nbsp;</td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Interés Aportación Sindicato</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intApoEmpleado)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right">&nbsp;</td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right">&nbsp;</td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Aportación Gobierno Federal</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.apoVoluntaria)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right">&nbsp;</td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Interés Aportación Gobierno Federal</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intApoVoluntaria)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right">&nbsp;</td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right"><b>&nbsp;</b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right"><b>&nbsp;</b></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Total Ingresos</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria+osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Total Egresos</b></td>
					<td width="36%" class="texto" align="right"><b><%=df.format(0.0)%></b></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto" colspan="2"><b><HR><%lineasBrake++;%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto" colspan="2"><b><HR><%lineasBrake++;%></b></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Total de Aportaciones</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Saldo Disponible</b></td>
					<td width="36%" class="texto" align="right"><b><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria+osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></b></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>Total de Intereses</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="36%" class="texto" align="right" colspan="2"><b><HR><%lineasBrake++;%></b></td>
				</tr>
				<tr><%lineasBrake++;%>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right"><b>&nbsp;</b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="36%" class="texto" align="right" colspan="2"><b><HR><%lineasBrake++;%></b></td>
				</tr>
<%}%>
</table>
</TD></TR>
<TR><%lineasBrake++;%><TD>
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
}//fin del if
}//fin del for
%>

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
