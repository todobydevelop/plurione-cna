<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@ include file="../clientes/validaSession.jsp" %>
<%
if(session.getAttribute("empEnCorporativo") != null){
%>
<jsp:forward page="../clientesReportes/menuCorporativosCA.jsp"></jsp:forward>
<%}%>
<%
Hashtable parametros=null;

ObjGrupo objGrupoA=null; 
    
if(session.getAttribute("ObjGrupoSess") != null){
        objGrupoA = (ObjGrupo)session.getAttribute("ObjGrupoSess");
        parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupoA.getIdGrupo());
}else{
    objGrupoA=new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente((ObjUsuario)session.getAttribute("ObjUsuario"));
    parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupoA.getIdGrupo());
}
    session.setAttribute("plan", "3");
%>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuCajadeAhorroCliente_DoFSCommand(command, args) {
	var menuCajadeAhorroClienteObj = InternetExplorer ? menuCajadeAhorroCliente : document.menuCajadeAhorroCliente;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuCajadeAhorroCliente_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuCajadeAhorroCliente_DoFSCommand(command, args)\n');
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

<%String requestTituloFondo=(String)parametros.get("99");
request.setAttribute("swf", "menuCajadeAhorroCliente.swf?"+(String)session.getAttribute("parametrosMenu") );
/*"tasa=+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+
"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&requestTituloFondo="+requestTituloFondo); */
%>
<%@ include file="../clientes/menu.jsp" %>

<!--
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDO DE AHORRO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(permisos.get("101") != null){%><TR><TD>&nbsp;<A HREF="../clientesReportes/menuCajadeAhorroClienteFA.jsp?plan=1">REPORTES</A></TD></TR><%}%>
				<%if(permisos.get("109") == null){%><TR><TD>&nbsp;<A HREF="../clientesDocumentos/listaDocumentos.jsp?plan=1">DOCUMENTOS</A></TD></TR><%}%>
				<%if(permisos.get("110") == null){%><TR><TD>&nbsp;<A HREF="../clientesMensajes/listaMensajes.jsp?plan=1">MENSAJES</A></TD></TR><%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
-->
<%@ include file="../clientes/base.jsp" %>
