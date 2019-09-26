<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String requestTituloFondo=(String)request.getParameter("requestTituloFondo");
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?requestTituloFondo="+requestTituloFondo); %>
<%@ include file="../clientes/menu.jsp" %>
<%
Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String parametroFechaFinDia=(String)parametros.get("92");
int rowspan1 = 2;
int rowspan2 = 1;
if(((String)parametros.get("144")).equals("Si")){
    rowspan1++;
}
if(((String)parametros.get("180")).equals("Si")){
    rowspan1++;
}
if(((String)parametros.get("40")).equals("10")){
    rowspan1++;
}

if(((String)parametros.get("142")).equals("Si")){
    rowspan2++;
}
if(((String)parametros.get("135")).equals("Si")){
    rowspan2++;
}
if(((String)parametros.get("214")).equals("Si")){
    rowspan2++;
}
if(((String)(parametros.get("168"))).equals("Si")){
    rowspan2++;
}

if(HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa variable sobre saldos insolutos")){
    if(((String) parametros.get("49")).equals(sis.neg.NegConstantes.INDICES_PARAMETROS[1])){
        rowspan2++;         
    }
}
%>

<script src="../popcalendar.js" type="text/javascript"></script>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	var hiddenfecha=document.getElementById("hiddenfechaSeleccionada").value;
	var fechaParametro = Date.parse(hiddenfecha);
	var fechaCampo=Date.parse(fecha);
	var fechaCampo2=Date.parse(fecha2);

	recurso += "&descarga=" + type;
	if(nFechas==2){
		if(fecha1!="" && fecha2!=""){
			if(fechaCampo<=fechaCampo2){
			recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
			}else{
			recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + hiddenfecha;
			document.getElementById("fechaSeleccionadam2").value=hiddenfecha;
			}
		}
	}else{
		if(fecha!=""){
			//if(fechaCampo<=fechaParametro){
			recurso += "&fechaSeleccionada=" + fecha;
			//}else{
			//recurso += "&fechaSeleccionada=" + hiddenfecha;
			//document.getElementById("fechaSeleccionada").value=hiddenfecha;
			//}
		}
	}
	parent.location=recurso;
}


function generaDescargaAltFechas(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	var hiddenfecha=document.getElementById("hiddenfechaSeleccionada").value;
	var fechaParametro = Date.parse(hiddenfecha);
	var fechaCampo=Date.parse(fecha);
	var fechaCampo2=Date.parse(fecha2);

	recurso += "&descarga=" + type;
	if(nFechas==2){
		if(fecha1!="" && fecha2!=""){
			if(fechaCampo<=fechaCampo2){
			recurso += "&fechaInicio=" + fecha1 + "&fechaFin=" + fecha2;
			}else{
			recurso += "&fechaInicio=" + fecha1 + "&fechaFin=" + hiddenfecha;
			document.getElementById("fechaSeleccionadam2").value=hiddenfecha;
			}
		}
	}else{
		if(fecha!=""){
			//if(fechaCampo<=fechaParametro){
			recurso += "&fechaInicio=" + fecha;
			//}else{
			//recurso += "&fechaSeleccionada=" + hiddenfecha;
			//document.getElementById("fechaSeleccionada").value=hiddenfecha;
			//}
		}
	}
	parent.location=recurso;
}

function generaDescargaAltFechas2(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	var hiddenfecha=document.getElementById("hiddenfechaSeleccionada").value;
	var fechaParametro = Date.parse(hiddenfecha);
	var fechaCampo=Date.parse(fecha);
	var fechaCampo2=Date.parse(fecha2);

	recurso += "&descarga=" + type;
	if(nFechas==2){
		if(fecha1!="" && fecha2!=""){
			if(fechaCampo<=fechaCampo2){
			recurso += "&fechaInicioL=" + fecha1 + "&fechaFinL=" + fecha2;
			}else{
			recurso += "&fechaInicioL=" + fecha1 + "&fechaFinL=" + hiddenfecha;
			document.getElementById("fechaSeleccionadam2").value=hiddenfecha;
			}
		}
	}else{
		if(fecha!=""){
			//if(fechaCampo<=fechaParametro){
			recurso += "&fechaInicioL=" + fecha;
			//}else{
			//recurso += "&fechaSeleccionada=" + hiddenfecha;
			//document.getElementById("fechaSeleccionada").value=hiddenfecha;
			//}
		}
	}
	parent.location=recurso;
}


function generaDescarga2(recurso, type){
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	recurso += "&descarga=" + type;
        recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
	parent.location=recurso;
}

function generaDescargaCSV(recurso, nFechas, type){
        var recursoInicial = recurso;
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	if(nFechas==2){
		recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
	}else{
		recurso += "&fechaSeleccionada=" + fecha;
        recurso += "&fechaElegida=" + fecha;
	}

        if(recursoInicial == '../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp'){
            recurso += "&op=orig";
        }
	parent.location=recurso;
}

function generaReportePrepagos(idGrupo,plan){
    parent.location='../operacionReportes/reporteDePrepagos.jsp?idGrupo='+idGrupo+'&plan='+plan;
}

function generaDescargaReporte(type,url){
    if(type=="web"){
        javascript:window.open(url,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location=url;
    }
    if(type=="doc"){
        parent.location=url;
    }
}

//-->
</script>

<BR><BR>
<CENTER>
<TABLE width="65%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="95%">
				<TR>
					<TD BGCOLOR="#C9E0ED" align="center">
						<span class="lista"><b>REPORTES EN LINEA</b></span>
					</TD>
					<TD BGCOLOR="#C9E0ED"  colspan="2" align="center">
						<span class="lista"><b>DESCARGA DE REPORTES</b></span>
					</TD>
				</TR>
                                
                                <!--REPORTES SIN FECHAS-->
                                
                                <%if(((String)parametros.get("248")).equals("Si")){%>
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">REPORTE DE INFORMACION PARTICIPANTES  
                                                    <A HREF="#" onClick="javascript:generaDescargaReporte('web','../operacionReportes/pagDatosParticipantesAdc.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></a>
                                                </span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED" align="center">
						<span class="lista"></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" align="left">
                                                <A HREF="#" onClick="javascript:generaDescargaReporte('xls','../operacionReportes/pagDatosParticipantesAdc.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');"><img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a>
					</TD>
				</TR>
                                <%}%>
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">REPORTE DE LOGIN Y PASSWORD <A HREF="#" onClick="javascript:generaDescargaReporte('web','../operacionReportes/pagDatosParticipantesIndividual.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></a></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED" align="center">
						<span class="lista"></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" align="left">
                                                <A HREF="#" onClick="javascript:generaDescargaReporte('xls','../operacionReportes/pagDatosParticipantesIndividual.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');"><img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a>
					</TD>
				</TR>
                                
                                <!--REPORTES CON UNA FECHA-->
                                
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">RESUMEN DE ESTADO DE CUENTA <A HREF="#" onclick="javascript:window.open('resumenEstadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" rowspan="<%=rowspan1%>" align="center">
						<INPUT value="<%=parametroFechaFinDia%>" id="hiddenfechaSeleccionada" name="hiddenfechaSeleccionada" type="hidden">
						<span class="lista">Fecha
						<INPUT size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionada" name="fechaSeleccionada" readonly="readonly"  type="text">
						<SCRIPT type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</SCRIPT>
						</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescarga('resumenEstadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A HREF="javascript: generaDescarga('resumenEstadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">ESTADO DE CUENTA <A HREF="#" onclick="javascript:window.open('estadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>&op=orig','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescarga('estadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>&op=orig', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A HREF="javascript: generaDescarga('estadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>&op=orig', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
				</TR>

                                <%if(((String)parametros.get("180")).equals("Si")){%>
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">ESTADO DE CUENTA REAL<A HREF="#" onclick="javascript:window.open('estadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>&op=real','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED"></TD>
				</TR>
                                <%}%>
                                <%if(((String)parametros.get("144")).equals("Si")){%>
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >CIFRAS CONTROL<A HREF="#" onclick="javascript:window.open('cifrasControl.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescarga('cifrasControl.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                </TR>
                                <%}%>
                                
                                <%if(((String)parametros.get("40")).equals("10")){%>
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >DESCUENTOS QUINCENALES<A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDescuentos.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A  HREF="javascript: generaDescarga('../operacionReportes/reporteDescuentos.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                </TR>
                                <%}%>
                                
                                <!--REPORTES CON DOS FECHAS-->
                                
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >DETALLE DE MOVIMIENTOS <A HREF="#" onclick="javascript:window.open('pagDetalleMovimientosFA.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
                                                
                                                
                                                
                                                <%if(((String)parametros.get("217")).equals("Si")){%>
                                                    <span CLASS="texto" ><br /><a HREF="#" onClick="javascript:window.open('../clientesReportes/reporteDeSolicitudDeRetiros.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');">REPORTE DE SOLICITUDES DE RETIROS <img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></a></span>
                                                <%}%>
                                                
					</TD>
                                        <TD BGCOLOR="#C9E0ED" align="center" rowspan="<%=rowspan2%>">
					<span class="lista">
						Inicio: <input size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionadam1" name="fechaSeleccionadam1"type="text"  readonly="readonly"/>
						<script type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam1\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</script>
						Fin:
						<input size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionadam2" name="fechaSeleccionadam2" readonly="readonly" />
						<script type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam2\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</script>
					</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescarga('pagDetalleMovimientosFA.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A HREF="javascript: generaDescarga('pagDetalleMovimientosFA.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
                                                
                                                <%if(((String)parametros.get("217")).equals("Si")){%>
                                                <br /><A HREF="javascript: generaDescarga2('../clientesReportes/reporteDeSolicitudDeRetiros.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>', 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
                                                <%}%>
					</TD>
				</TR>
                                    <%if(((String)parametros.get("142")).equals("Si")){%>
                                    <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE PRESTAMOS <A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDePrestamos2.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&requestTituloFondo=<%=requestTituloFondo%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescarga('../operacionReportes/reporteDePrestamos2.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                    </TR>
                                    <%}%>
                                    
                                    <%if(((String)parametros.get("135")).equals("Si")){%>
                                    <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE SOLICITUDES DE PRESTAMOS <A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDePrestamos.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&requestTituloFondo=<%=requestTituloFondo%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescargaAltFechas('../operacionReportes/reporteDePrestamos.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                    </TR>
                                    <%}%>
                                    
                                    <%if(((String)parametros.get("168")).equals("Si")){%>
                                    <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE PRESTAMOS CON ID <A HREF="#" onclick="javascript:window.open('../operacionReportes/informacionDePrestamos.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&requestTituloFondo=<%=requestTituloFondo%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescarga('../operacionReportes/informacionDePrestamos.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                    </TR>
                                    <%}%>
                                    
                                    <%if(HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa variable sobre saldos insolutos")){
                                        if(((String) parametros.get("49")).equals(sis.neg.NegConstantes.INDICES_PARAMETROS[1])){%>
                                    <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE GENERAL PARA DESCUENTOS DE PRESTAMOS SOLICITADOS<A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDescuentosTV.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&requestTituloFondo=<%=requestTituloFondo%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A HREF="javascript: generaDescargaAltFechas2('../operacionReportes/reporteDescuentosTV.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                    </TR>
                                    <%}}%>
                                    

                                    
                                    
                                    <!--REPORTES SIN FECHAS-->
                                    
                                    
                                    
                                    <%if(((String)parametros.get("214")).equals("Si")){
                                        
                                        String clasificacionReporte = "%";
                                    
                                        if(null != session.getAttribute("PatronClasificacion")){
                                            clasificacionReporte = ((String)session.getAttribute("PatronClasificacion")).replace('%', '0');
                                        }
                                    %>
                                        <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE SOLICITUDES DE PRESTAMOS (Con Clasificación)</span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
                                            <a href="javascript: generaDescarga('../operacionReportes/formatoPrestamosCSV.jsp?plan=<%=plan%>&patronClasificacion=<%=clasificacionReporte%>&etiqueta1=<%="a"%>&etiqueta2=<%="b"%>',2,'xls');">&nbsp; <img alt="CSV" src="../imagenes/csv_icon.gif"  border="0"/></a>
					</TD>
                                    </TR>
                                    <%}%>
                                    
                <%if(((String)parametros.get("40")).equals("10")){%>
                                 <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">REPORTE DE PENSIONADAS <A HREF="#" onClick="javascript:generaDescargaReporte('web','../operacionReportes/reportePensionadas.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></a></span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED" align="center">
						<span class="lista"></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" align="left">
                                                <A HREF="#" onClick="javascript:generaDescargaReporte('xls','../operacionReportes/reportePensionadas.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');"><img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a>
					</TD>
				</TR>
                <%}%>
                                    
                <%if(((String)parametros.get("129")).equals("Si")){%>
                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE ACUMULADOS </span>
					</TD>
					<TD BGCOLOR="#C9E0ED" colspan="2" ALIGN="center">
						<A HREF="../operacionReportes/reporteDeAcumulados.jsp" >Descargar</A>
					</TD>
				</TR>
                <%}%>

                <%if(((String)parametros.get("137")).equals("Si")){%>
                <TR>
					<TD BGCOLOR="#C9E0ED" align="center" COLSPAN="3">
						<span CLASS="lista" ><A HREF="#" onClick="generaReportePrepagos('<%=objGrupo.getIdGrupo()%>','<%=plan%>');return false">REPORTE DE PAGOS <img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A></span>
					</TD>
				</TR>
                <%}%>

                <%if(((String)parametros.get("248")).equals("Si")){%>
                <TR>
                    <TD BGCOLOR="#C9E0ED" align="right">
                        <span class="lista"><b>VERIFICAR SOLICITUDES DE PRESTAMOS  
                            <A HREF="#" onClick="javascript:generaDescargaReporte('web','../clientesReportes/solicitudesParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></a>
                            </b>
                        </span>
                    </TD>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <span class="lista"></span>
                    </TD>
                    <TD BGCOLOR="#C9E0ED" align="left">
                    </TD>
		</TR>
                <%}%>
                
                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTES INDIVIDUALES <A HREF="menuReportesParticipantes.jsp?plan=<%=plan%>"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" colspan="2">
						&nbsp;
					</TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
