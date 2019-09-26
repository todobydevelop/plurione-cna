<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.Vector" session="true" %>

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
if(tipoPlan==null){
  tipoPlan="1";
}if(idUsuario==null){
  idUsuario="0";
}
	String url = "traeDatos.jsp?plan_usuario="+tipoPlan+"_"+idUsuario;
Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);

%>
<HTML>
<HEAD>
<TITLE>PluriOne Graphs</TITLE>
<LINK REL='stylesheet' HREF='style.css'>
<style type="text/css">
<!--
.Estilo1 {font-family: Arial, Helvetica, sans-serif}
-->
</style>
</HEAD>
<BODY bgcolor="#FFFFFF">
<CENTER>
  <table>
	  <tr>
		  <td>
				<font face="Arial,Verdana" size="3"><b>Estado Parametrizacion Monex</b></font>
		  </td>
	  </tr>
  </table>
  <table width="100%" border="0" cellspacing="0" cellpadding="2">
    <tr>
      <td>
        <div align="center">
			<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=6,0,0,0" width="700" height="500" id="Pie" align="middle">
            <param name=movie value="Pie3D.swf?IsLocal=1&dataURL=<%=url%>">
            <param name=quality value=high>
            <param name=bgcolor value=#FFFFFF>
            <embed src="Pie3D.swf?IsLocal=1&dataURL=<%=url%>" quality=high bgcolor=#FFFFFF width="700" height="500" name="Pie" align="middle" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer">
            </embed>
          </object></div>
      </td><td><form action="muestraGrafica.jsp"><label>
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
</label>
  <label>
  <input name="Graficar" type="submit" id="Graficar" value="Graficar">
  </label></form>
  </td>
    </tr>
  </table>
</CENTER>
</BODY>
</HTML>
<%@include file="../operacion/base.jsp"%>
