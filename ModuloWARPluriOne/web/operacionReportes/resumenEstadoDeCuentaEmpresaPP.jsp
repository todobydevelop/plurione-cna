<%@ page language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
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

	//Para Obtener la direccion absoluta de las imagenes
	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll("fondosDeAhorro","sistemaIndividualizador");

	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
	if(objUsuario != null || objGrupo!= null){
	long hi=new Date().getTime();

    String plan = "";

	if(request.getParameter("plan")!=null) plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

    	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
	}

	int participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantes(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));

	double saldoTransito   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoTodos(objGrupo.getIdGrupo(),1011,0,fechaSeleccionada);

    sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
    Hashtable saldosCuentaEmpresa = ecr.obtenerSaldosCuentasEmpresa(objGrupo.getIdGrupo());

    double cuentaVirtual                = 0;
    double fondoContingencia            = 0;
    double interesesCuentaVirtual       = 0;
    double interesesFondoContingencia   = 0;

    if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("1") != null){
        cuentaVirtual                = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),1);
    }
    if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4") != null){
        fondoContingencia            = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),4);
    }
    if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("6") != null){
        interesesCuentaVirtual       = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),6);
    }
    if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("7") != null){
        interesesFondoContingencia   = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),7);
    }

    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaPP(objGrupo.getIdGrupo(), plan, fechaSeleccionada);
    ArrayList movsSeccionIzq = (ArrayList)resultados.get("MovsIzq");
    ArrayList movsSeccionDer = (ArrayList)resultados.get("MovsDer");
    ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP)resultados.get("Osmpp");
    ObjSaldosMovimientosPP osmppLiq = (ObjSaldosMovimientosPP)resultados.get("OsmppLiq");
    int numeroFilas = Math.max(movsSeccionIzq.size(),movsSeccionDer.size());

/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */

%>
<HTML>
<HEAD>

<script language="Javascript" type="">
<!--    
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
-->
</script>
	<script src="../popcalendar.js" type="text/javascript"></script>
	<%	if(request.getParameter("descarga")!=null){	%>
	<style type="text/css">
	.texto {
		font-size : 10px;
		font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
		color: 000000;
		padding: 3px;
	}
	</style>
	<%}else{%>
	<link rel="stylesheet" href="../general.css">
	<%} %>
	</HEAD>
    <TITLE>Resumen de Estado de Cuenta</TITLE>
	<BODY>
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
    	<TR>
            <TD>
            	<TABLE border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
                	<TR>
                    	<TD colspan="3" height="130">
                        	<IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>"  alt="">
    					</TD>
                        <TD >&nbsp;</TD>
            			<TD align="right"><IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt=""></TD>
                    </TR>
                    <TR>
					<TD class="texto" colspan="5" align="center" size="3"><b>RESUMEN ESTADO DE CUENTA EMPRESA</b></TD>
                    </TR>
                    <TR>
					<TD class="texto" colspan="5" size="3">&nbsp;</TD>
                    </TR>
				<TR>
					<TD width="22%" class="texto">
						<B>N&uacute;mero de Empleados:</B></TD>
					<TD width="23%" class="texto" align="right"><%=participantes%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto">
						<B>&nbsp;</B></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><B>Nombre:</B></TD>
					<TD width="23%" class="texto" align="right"><%=objGrupo.getNombre()%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></TD>
					<%	if(request.getParameter("descarga")!=null){	%>
						<TD width="36%" class="texto">
						<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>
						</TD>
					<%} else {%>
					<TD width="36%" class="texto">
						<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
						<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
						<SCRIPT> <!--
							if (!document.layers) {
								document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadoDeCuentaParticipanteFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
							}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit">
						</form>
					</TD>
					<%} %>
				</TR>

				<TR>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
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
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_DE_CUENTA_VIRTUAL)=='1'){%>
					<TD width="22%" class="texto"><b>Saldo de <%=(String)parametros.get("156")%></b></TD>
					<TD width="23%" class="texto" align="right"><b><%=df.format(cuentaVirtual + interesesCuentaVirtual)%></b></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION)=='1'){%>
                <TR>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION)=='1'){%>
					<TD width="22%" class="texto"><b>Fondo de Contingencia</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=df.format(fondoContingencia + interesesFondoContingencia)%></b></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto"><b>Comisión por Administración</b></TD>
					<TD width="36%" class="texto" ALIGN="right"><b><%=df.format(osmpp.comisionPorAdministracion)%></b></TD>
				</TR>
                <%}%>
                <TR>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_CON_CUENTA_EMPRESA)=='1'){%>
					<TD width="22%" class="texto"><b>Saldo con Cuenta Empresa</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=df.format(cuentaVirtual + interesesCuentaVirtual + fondoContingencia + interesesFondoContingencia + osmpp.getSaldoFondo())%></b></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_NETO)=='1'){%>
					<TD width="16%" class="texto"><b>Saldo Neto</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmpp.getSaldoFondo())%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <TR>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.LIQUIDACION)=='1'){%>
					<TD width="22%" class="texto"><b>Liquidaci&oacute;n</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=df.format(osmppLiq.getSaldoLiquidacion())%></b></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <%if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_LIQUIDACION)=='1'){%>
					<TD width="16%" class="texto"><b>Comisi&oacute;n por Liquidaci&oacute;n</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=df.format(osmppLiq.comisionPorLiquidacion)%></b></TD>
                    <%}else{%>
                    <TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
            </TABLE>
            </TD>
        </TR>
        </TABLE>
</BODY>
</HTML>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 65, 1, objGrupo.getIdGrupo(), hi, (String) session.getAttribute("plan"));
}else{
	out.print("<script>window.close ();</script>");}
%>

