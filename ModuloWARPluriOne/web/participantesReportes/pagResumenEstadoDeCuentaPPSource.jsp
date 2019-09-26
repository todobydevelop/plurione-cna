<%@ page language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true" %>
<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/HTML");
	}

	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
	ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
	String esParticipante = "false";
	if((request.getParameter("esParticipante"))!=null)esParticipante=request.getParameter("esParticipante");
	int idUsuario = 0;
	int tipoUsuario = 0;
	ObjUsuario objUsuario = null;
	if(request.getParameter("idUsuario") != null){
		idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
		objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
		tipoUsuario = objUsuario.getTipo();
	}else{
		tipoUsuario = 1;
	}

	String plan = "";
	if(request.getParameter("plan")!=null) plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");
    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
	long hi=new Date().getTime();

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirInterno 			= texto.getString("dirInterno");
	long fechaSeleccionada =0;
	long parametroFechaFinDia=HerramientasFecha.convierteCadenaALong((String)parametros.get("92"));
	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	String ifparticipante=(String)request.getParameter("esParticipante");
	if(ifparticipante==null){
	ifparticipante="false";
	}

    if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){
		fechaSeleccionada =parametroFechaFinDia;
		}else{
			fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
	}
	if(fechaEnCalendario!=null) {
			if( HerramientasFecha.convierteCadenaALong(fechaEnCalendario)<=parametroFechaFinDia){
				fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
			}else{
				if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){
				fechaSeleccionada=parametroFechaFinDia;
				}
				fechaSeleccionada=HerramientasFecha.obtenFinDia((HerramientasFecha.convierteCadenaALong(fechaEnCalendario)));
			}
		}
	long fechaSeleccionadaCalendario=new Date(fechaSeleccionada).getTime();


	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
	String movimientosExistentes = "";

    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividualPP(objParticipante.getIdGrupo(), plan, idCuenta, tipoUsuario, fechaSeleccionada, esParticipante);
    ArrayList movsSeccionIzq = (ArrayList)resultados.get("MovsIzq");
    ArrayList movsSeccionDer = (ArrayList)resultados.get("MovsDer");
    ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP)resultados.get("Osmpp");
    int numeroFilas = Math.max(movsSeccionIzq.size(),movsSeccionDer.size());

/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */

%>
<HTML>
<HEAD>
<TITLE>Estado de Cuenta Individual - Resumen</TITLE>
<SCRIPT language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</SCRIPT>
<SCRIPT src="../popcalendar.js" ></SCRIPT>
<% if(request.getParameter("descarga")==null){ %>
<link rel="stylesheet" href="../general.css">
<% }else{ %>
<STYLE type="text/css">
	.texto {
		font-size : 10px;
		font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
		color: #000000;
		padding: 3px;
	}
</STYLE>
<%}%>
<%if(!("xls".equals(request.getParameter("descarga")) || "doc".equals(request.getParameter("descarga")))){ %>
<link rel="stylesheet" href="../screen.css">
<%}%>
</HEAD>
<body>
    <TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
		<TR>
            <TD>
                <TABLE border="0" cellpadding="0" cellspacing="0" STYLE="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
				<TR>
					<TD colspan="4" height="130">
						<IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt="">
					</TD>
					<TD align="right" ><IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt=""></TD>
				</TR>
				<TR>
					<TD colspan="5" align="center"><font face="Arial" size="3"><b>Estado de Cuenta Individual<br>Resumen</b></font></TD>
				</TR>
				<TR>
					<TD colspan="5" align="center"><font face="Arial" size="3"><b>&nbsp;</b></font></TD>
				</TR>
				<TR>
					<TD width="22%" class="texto">
						<B>Nombre:</B></TD>
					<TD width="23%" class="texto" align="right"><%=objParticipante.getNombre()%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></TD>
					<% if(request.getParameter("descarga")==null){ %>
					<TD width="36%" class="texto">
					<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
					<input type="hidden" name="esParticipante" value="<%=ifparticipante%>" />
                                        <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
                                        <input type="hidden" name="idUsuario" value="<%=idUsuario%>" />
                                        <input type="hidden" name="plan" value="<%=plan%>" />
					<%if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){%>
					<%if(fechaSeleccionadaCalendario<=parametroFechaFinDia){%>
						<INPUT id="fecha" size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
					<%}else{%>
						<INPUT id="fecha" size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(parametroFechaFinDia))%>" name="fechaSeleccionada">
					<%}}else{%>
					<INPUT id="fecha" size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
					<%}%>
						<SCRIPT type="text/javascript"> <!--
							if (!document.layers) {
								document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadoDeCuentaParticipanteFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' STYLE='font-size:11px' />")
							}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar">
					</form>
					</TD>
					<% } else { %>
					<TD width="36%" class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%></TD>
					<% } %>
				</TR>
                                <tr>
					<td width="22%" class="texto">
						<B>N&uacute;mero de empleado:</B></td>
					<td width="23%" class="texto" align="right"><%=objParticipante.getClave()%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"></td>
					<td width="36%" class="texto" align="right"></td>
				</tr>
				<TR>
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
                    <TR>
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
                <tr><td colspan="5">&nbsp;</td>
                </tr>
                <TR>
				  <TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
  					<TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
				</TR>
                <TR>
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
                <TR>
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
                <TR>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION)=='1'){%>
					<TD width="16%" class="texto"><b>Comisi&oacute;n por Administraci&oacute;n</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.comisionPorAdministracion)%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <TR>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_NETO)=='1'){%>
					<TD width="16%" class="texto"><b>Saldo Neto</b></TD>
                                        <%if(osmpp.getSaldoLiquidacion()>0){%>
                                        <TD width="36%" class="texto" align="right"><b>-</b></TD>
                                        <%}else{%>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.getSaldoFondo())%></b></TD>
                                        <%}%>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <%if (osmpp.getSaldoLiquidacion()>0){%>
                <TR>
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
                double liquidacionEsperada = porcentajeAEBL+porcentajeAEAL+porcentajeIAEBL+porcentajeIAEAL+ofa.getAportacionesEmpleado()+ofa.getInteresesEmpleado()-osmpp.comisionPorAdministracion-((((String)(parametros.get("35"))).equals("Si"))?Double.parseDouble(((String)parametros.get("80"))):0.0);
                textoLiquidacion = HerramientasFormato.formatoNumero(liquidacionEsperada);
            } catch (NullPointerException e) {
                textoLiquidacion = "No se han definido todos los beneficios Adquiridos";
            }

%>
                                <TR>
                                    <TD width="22%" class="texto">&nbsp;</TD>
                                    <TD width="23%" class="texto">&nbsp;</TD>
                                    <TD width="3%" class="texto">&nbsp;</TD>
                                    <TD width="16%" class="texto"><b>Liquidación en base a la Tabla de Beneficios Adquiridos:</b></TD>
                                    <TD width="36%" class="texto" align="right"><b><%=textoLiquidacion%></b></TD>
                                </TR>
                                <%}%>
                
				</TABLE>

</TD></TR>
<%if(request.getParameter("descarga")==null){%>
<TR>
  <TD>
	<TABLE border="0" cellpadding="0" cellspacing="0" STYLE="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
	<TR>
			<TD width="22%" class="texto">&nbsp;</TD>
			<TD width="23%" class="texto">&nbsp;</TD>
			<TD width="3%" class="texto">&nbsp;</TD>
			<TD width="43%" class="texto">&nbsp;</TD>
			<TD width="9%" class="texto"><DIV id="panel" STYLE ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV></TD>
		</TR>
		<TR>
			<TD width="22%" class="texto">&nbsp;</TD>
			<TD width="23%" class="texto">&nbsp;</TD>
			<TD width="3%" class="texto">&nbsp;</TD>
			<TD width="43%" class="texto">&nbsp;</TD>
			<TD width="9%" class="texto"><DIV id="panel2" STYLE ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV></TD>
		</TR>
	</TABLE>
	</TD>
</TR>
<%}%>
<%
long hf=new Date().getTime();
String descripcion = "Se consulto el resumen de cuenta del participante en plan pensiones "+objParticipante.getNombre();
sis.neg.NegBitacora.insertaBitacora(idUsuario, 68, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, hf,plan);
%>
</TABLE>
</body>
</HTML>