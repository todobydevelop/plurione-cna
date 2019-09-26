<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--Codigo para ejecutar los blanks de flash
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');

	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
if(grupo != null){
	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
	String tipoArchivoAportacion = (String)parametros.get("59");

	if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
	if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
}
%>
<%@ include file="../operacion/menu.jsp" %>

<BR><BR>
<script src="../popcalendar.js" type="text/javascript"></script>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	recurso += "?descarga=" + type;
	if(nFechas==2){
		recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
	}else{
		recurso += "&fechaSeleccionada=" + fecha;
        recurso += "&fechaElegida=" + fecha;
	}
//	alert(recurso);
	parent.location=recurso;
}
//-->
</script>
<%
//ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
%>

<TABLE width="50%" BGCOLOR="#0089CF" align="center">
	<TR><TD CLASS="Subseccion"><B>Descarga de Reportes</B></TD></TR>
	<tr>
		<td BGCOLOR="#FFFFFF" style="padding-left: 20px; padding-right: 20px">
		<br />
		<span class="lista">Fecha
		<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" id="fechaSeleccionada" name="fechaSeleccionada" readonly="readonly">
		<SCRIPT type="text/javascript">
		<!--
		if (!document.layers) {
			document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
		}
		//-->
		</SCRIPT>
		</span>
		<ul style="text-align: left">
		<li class="lista">
			Resumen de Estado de Cuenta
			<a href="javascript: generaDescarga('../operacionReportes/resumenEstadoDeCuentaEmpresaPP.jsp', 1, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
			<a href="javascript: generaDescarga('../operacionReportes/resumenEstadoDeCuentaEmpresaPP.jsp', 1, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
		</li>
		<li class="lista">
			Estado de Cuenta
			<a href="javascript: generaDescarga('../operacionReportes/estadoDeCuentaEmpresaPP2.jsp', 1, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
			<a href="javascript: generaDescarga('../operacionReportes/estadoDeCuentaEmpresaPP2.jsp', 1, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
		</li>
		<li class="lista">
			Estado de Cuenta 2
			<a href="javascript: generaDescarga('../operacionReportes/estadoDeCuentaEmpresaPP_2.jsp', 1, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
			<a href="javascript: generaDescarga('../operacionReportes/estadoDeCuentaEmpresaPP_2.jsp', 1, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
		</li>
		</ul>

		<hr size="1" style="color: #cccccc" />
		<br />
		<span class="lista">
			Inicio: <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" id="fechaSeleccionadam1" name="fechaSeleccionadam1" readonly="readonly" />
			<script type="text/javascript">
			<!--
			if (!document.layers) {
				document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam1\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}
			//-->
			</script>
			Fin:
			<input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" id="fechaSeleccionadam2" name="fechaSeleccionadam2" readonly="readonly" />
			<script type="text/javascript">
			<!--
			if (!document.layers) {
				document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam2\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}
			//-->
			</script>
		</span>
		<ul style="text-align: left">
			<li class="lista">
				Detalle de Movimientos
				<a href="javascript: generaDescarga('../operacionReportes/detalleDeMovimientosPP.jsp', 2, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
				<a href="javascript: generaDescarga('../operacionReportes/detalleDeMovimientosPP.jsp', 2, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
                        </li>
		</ul>
	</td>
</tr>
</table>
<%@ include file="../operacion/base.jsp" %>
