<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "ventanaHerramienta") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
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
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%

String tipoPlan = request.getParameter("tipoPlan");
String idUsuario = request.getParameter("idUsuario");
String mecanicaIntereses = request.getParameter("mecanicaIntereses");
if(tipoPlan==null){
  tipoPlan="1";
}if(idUsuario==null){
  idUsuario="0";
}if(mecanicaIntereses==null){
  mecanicaIntereses="t";
}

String [] datosMecanicaIntereses = new String []{"Tasa variable por anticipado", "Tasa fija por anticipado", "Tasa fija por préstamo por anticipado", "Monto por préstamo por anticipado", "Tasa variable sobre saldos insolutos", "Tasa fija sobre saldos insolutos", "Tasa fija por préstamo sobre saldos insolutos", "Tasa fija por anticipado sobre saldos insolutos", "Tasa Lineal Global","Monto de Interes Acumulado", "No piden Prestamo"};

	String url = "traeDatosTermometro.jsp?plan_usuario="+tipoPlan+"_"+idUsuario+"!"+mecanicaIntereses;
    long diaActual = System.currentTimeMillis();
    HerramientasFecha herramientasFecha = new HerramientasFecha();
    Date fecha = new Date(diaActual);
    Date fechaDateAnterior = herramientasFecha.adicionaDiasAFecha(fecha,-30);
    String fechaActual = herramientasFecha.convierteFechaEspanol(fecha);
    String fechaAnterior = herramientasFecha.convierteFechaEspanol(fechaDateAnterior);
//    long diaAnterior = fechaDateAnterior

Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);

%>
<HTML>
<HEAD>
<TITLE>PluriOne Graphs</TITLE>
<LINK REL='stylesheet' HREF='style.css'>
</HEAD>
  <table>
	  <tr>
		  <td>
				<font face="Arial,Verdana" size="3"><b>Empresas con movimientos al dia: <%=fechaAnterior%></b></font>
		  </td>
	  </tr>
  </table>
<body bgcolor="#ffffff">
<table><tr><td>
<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="200" height="400" id="termometro" align="middle">
<param name="allowScriptAccess" value="sameDomain" />
<param name="movie" value="termometro.swf?url=<%=url%>" /><param name="quality" value="high" /><param name="bgcolor" value="#ffffff" /><embed src="termometro.swf?url=<%=url%>" quality="high" bgcolor="#ffffff" width="200" height="400" name="termometro" align="middle" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer"/>
</object></td><td><form action="muestraTermometro.jsp"><label>
<select name="tipoPlan" id="tipoPlan">
  <option value="1" <%if(tipoPlan.equals("1")){%>selected<%}%>>Fondo de Ahorro</option>
  <option value="2" <%if(tipoPlan.equals("2")){%>selected<%}%>>Plan de Pensiones</option>
  <option value="3" <%if(tipoPlan.equals("3")){%>selected<%}%>>Caja de Ahorro</option>
</select><br>
<select name="idUsuario" id="idUsuario">
  <option value="0" <%if(idUsuario.equals("0")){%>selected<%}%>>Todos los Ejecutivos de cuenta</option>
  <%for(int i=0; i<usuarios.size(); i++){
    ObjUsuario usuario = (ObjUsuario) usuarios.elementAt(i);%>
  <option value="<%=usuario.getIdUsuario()%>" <%if(idUsuario.equals(""+usuario.getIdUsuario())){%>selected<%}%>><%=usuario.getNombre()%></option>
  <%}%>
</select><br>
<select name="mecanicaIntereses" id="mecanicaIntereses">
  <option value="t" <%if(mecanicaIntereses.equals("t")){%>selected<%}%>>Todas las Mecánicas de intereses</option>
  <%for(int i=0; i<datosMecanicaIntereses.length; i++){%>
  <option value="<%=i%>" <%if(mecanicaIntereses.equals(""+i)){%>selected<%}%>><%=datosMecanicaIntereses[i]%></option>
  <%}%>
</select><br>
</label>
  <label>
  <input name="Graficar" type="submit" id="Graficar" value="Graficar">
  </label></form>
  </td></tr><tr><td></td></tr></table>
</html>
<%@include file="../operacion/base.jsp"%>
