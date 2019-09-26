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
Hashtable parametros = new Hashtable();
if(grupo != null){
	parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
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
        var recursoInicial = recurso;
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

        if(recursoInicial == '../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp'){
            recurso += "&op=orig";
        }
	parent.location=recurso;
}

function generaDescargaN(recurso, nFechas, type){
        var recursoInicial = recurso;
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	recurso += "&descarga=" + type;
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

function generaDescargaAltFechas(recurso, nFechas, type){
        var recursoInicial = recurso;
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	recurso += "?descarga=" + type;
	if(nFechas==2){
		recurso += "&fechaInicio=" + fecha1 + "&fechaFin=" + fecha2;
	}else{
		recurso += "&fechaInicio=" + fecha;
        recurso += "&fechaElegida=" + fecha;
	}

        if(recursoInicial == '../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp'){
            recurso += "&op=orig";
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

function generaDescarga2AltFechas(recurso, type){
    var fecha1 = document.getElementById("fechaSeleccionadam1").value;
    var fecha2 = document.getElementById("fechaSeleccionadam2").value;
    recurso += "&descarga=" + type;
    recurso += "&fechaInicioL=" + fecha1 + "&fechaFinL=" + fecha2;
    parent.location=recurso;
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
<%
//ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
%>

<TABLE width="50%" BGCOLOR="#0089CF" align="center">
	<TR><TD CLASS="Subseccion"><B>Descarga de Reportes</B></TD></TR>
	<tr>
            
                
		<td BGCOLOR="#FFFFFF" style="padding-left: 20px; padding-right: 20px">
                <br />
                <a HREF="#" CLASS="lista" onClick="javascript:generaDescargaReporte('xls','../participantesReportes/pagDatosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');">       Ver el estatus de todos los participantes   <img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a><br /><br />
                <a HREF="#" CLASS="lista" onClick="javascript:generaDescargaReporte('xls','../operacionReportes/pagDatosParticipantesIndividual.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');"> Ver Login y password participante           <img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a><br /><br />
                <%if(((String)parametros.get("248")).equals("Si")){%>
                <a HREF="#" CLASS="lista" onClick="javascript:generaDescargaReporte('xls','../operacionReportes/descuentosSolicitados.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');">           Reporte de solicitudes de Descuentos        <img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a><br /><br />
                <%}%>
                <%if(((String)parametros.get("40")).equals("10")){%>
                <A HREF="#" onClick="javascript:generaDescargaReporte('xls','../operacionReportes/reportePensionadas.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&descarga=xls');">                            Reporte de Pensionadas                      <img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></a>
                <%}%>
                <hr size="1" style="color: #cccccc" />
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
			<a href="javascript: generaDescarga('../operacionReportes/resumenEstadoDeCuentaEmpresaFA.jsp', 1, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
			<a href="javascript: generaDescarga('../operacionReportes/resumenEstadoDeCuentaEmpresaFA.jsp', 1, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
		</li>
		<li class="lista">
			Estado de Cuenta
			<a href="javascript: generaDescarga('../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp', 1, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
			<a href="javascript: generaDescarga('../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp', 1, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
		</li>
                <%if(((String)parametros.get("40")).equals("10")){%>
                <li class="lista">
			Descuentos Quincenales
			<a href="javascript: generaDescargaN('../operacionReportes/reporteDescuentos.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&idUsuario=<%=objUsuario.getIdUsuario()%>',1,'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
		</li>
                <%}%>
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
				<a href="javascript: generaDescarga('../operacionReportes/detalleDeMovimientosFA2.jsp', 2, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
				<a href="javascript: generaDescarga('../operacionReportes/detalleDeMovimientosFA2.jsp', 2, 'doc');"><img alt="Excel" src="../imagenes/doc_icon.gif"  border="0"/></a>
                        </li>
                        <li class="lista">
				Reporte de Préstamos
				<a href="javascript: generaDescargaAltFechas('../operacionReportes/reporteDePrestamos.jsp', 2, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
                        </li>
                        
                        <%if(((String)(parametros.get("168"))).equals("Si")){%>
                        <li class="lista">
				Información de Pr&eacute;stamos con Id
                                <a href="javascript: generaDescarga2('../operacionReportes/informacionDePrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>','xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
                        </li>
                        <%}%>
                        
                        
                        <li class="lista">
				Reporte de Préstamos Totales
				<a href="javascript: generaDescarga('../operacionReportes/reporteDePrestamos2.jsp', 2, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
                        </li>
                        
                        <%if(HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa variable sobre saldos insolutos")){
                            if(((String) parametros.get("49")).equals(sis.neg.NegConstantes.INDICES_PARAMETROS[1])){
                        %>
                        <li class="lista">
                            Reporte general para descuentos de pr&eacute;stamos solicitados
                            <a href="javascript: generaDescarga2AltFechas('../operacionReportes/reporteDescuentosTV.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>','xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
                        </li>
                        <%}}%>
                        
                        <li class="lista">
				Reporte Cifras Control
				<a href="javascript: generaDescarga('../operacionReportes/cifrasControl.jsp', 2, 'xls');"><img alt="Excel" src="../imagenes/xls_icon.gif"  border="0"/></a>
                        </li>
                        

                        
                        
                        <%if(((String)parametros.get("214")).equals("Si")){%>
                        <li>
                            <a href="javascript: generaDescarga('../operacionReportes/formatoPrestamosCSV.jsp', 2, 'xls');">Formato de Préstamos &nbsp;&nbsp; <img alt="CSV" src="../imagenes/csv_icon.gif"  border="0"/></a>
                        </li>
                        <%}%>
                        <%if(((String)parametros.get("217")).equals("Si")){ //El participante podrá solicitar retiros%>
                        <li CLASS="lista">Reporte de Solicitudes de Retiros 
                            <A CLASS="lista" HREF="javascript: generaDescarga2('../clientesReportes/reporteDeSolicitudDeRetiros.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>', 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
                        </li>
                        <%}%>
		</ul>
	</td>
</tr>
</table>
<%@ include file="../operacion/base.jsp" %>
