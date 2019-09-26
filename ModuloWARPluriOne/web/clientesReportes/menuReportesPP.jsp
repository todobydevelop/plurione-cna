<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String requestTituloFondo=(String)request.getParameter("requestTituloFondo");
request.setAttribute("swf", "../clientes/menuPlandePensionesCliente.swf?plan=2&requestTituloFondo="+requestTituloFondo); %>
<%@ include file="../clientes/menu.jsp" %>
<%
plan = request.getParameter("plan");
Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String parametroFechaFinDia=(String)parametros.get("92");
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
			if(fechaCampo<=fechaParametro){
			recurso += "&fechaSeleccionada=" + fecha;
			}else{
			recurso += "&fechaSeleccionada=" + hiddenfecha;
			document.getElementById("fechaSeleccionada").value=hiddenfecha;
			}
		}
	}
	//alert(recurso);
	parent.location=recurso;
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
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#C9E0ED" align="center">
						<span class="lista"><b>REPORTES EN LINEA</b></span>
					</TD>
					<TD BGCOLOR="#C9E0ED"  colspan="2" align="center">
						<span class="lista"><b>DESCARGA DE REPORTES</b></span>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">RESUMEN DE ESTADO DE CUENTA <A HREF="#" onclick="javascript:window.open('resumenEstadoDeCuentaEmpresaPP.jsp?plan=<%=plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" rowspan="3" align="center">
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
						<A CLASS="lista" HREF="javascript: generaDescarga('resumenEstadoDeCuentaEmpresaPP.jsp?plan=<%=plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('resumenEstadoDeCuentaEmpresaPP.jsp?plan=<%=plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">ESTADO DE CUENTA <A HREF="#" onclick="javascript:window.open('estadoDeCuentaEmpresaPP2.jsp?plan=<%=plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<A CLASS="lista" HREF="javascript: generaDescarga('estadoDeCuentaEmpresaPP2.jsp?plan=<%=plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('estadoDeCuentaEmpresaPP2.jsp?plan=<%=plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">ESTADO DE CUENTA 2 <A HREF="#" onclick="javascript:window.open('estadoDeCuentaEmpresaPP_2.jsp?plan=<%=plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<A CLASS="lista" HREF="javascript: generaDescarga('estadoDeCuentaEmpresaPP_2.jsp?plan=<%=plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('estadoDeCuentaEmpresaPP_2.jsp?plan=<%=plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >DETALLE DE MOVIMIENTOS <A HREF="#" onclick="javascript:window.open('pagDetalleMovimientosPP.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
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
						<A CLASS="lista" HREF="javascript: generaDescarga('pagDetalleMovimientosPP.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('pagDetalleMovimientosPP.jsp?plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTES INDIVIDUALES <A HREF="menuReportesParticipantesPP.jsp?plan=<%=plan%>"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span>
					</TD>
					<TD BGCOLOR="#C9E0ED" colspan="2">
						&nbsp;
					</TD>
				</TR>
			</TABLE>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
