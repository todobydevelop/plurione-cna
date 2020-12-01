<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuPlandePensionParticipante_DoFSCommand(command, args) {
	var menuPlandePensionParticipanteObj = InternetExplorer ? menuPlandePensionParticipante : document.menuPlandePensionParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}


// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuPlandePensionParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuPlandePensionParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');


}
//-->
</SCRIPT>
<%

    
    session.setAttribute("planSeleccionado", "2");
    
Hashtable permisosPlanTemp =  (Hashtable)session.getAttribute("permisosPlan");
if(permisosPlanTemp.size()>1){
    
    int idParticipanteTemp = Integer.parseInt((String)permisosPlanTemp.get("2"));
    ObjParticipante objParticipanteT = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipanteTemp);
    session.setAttribute("ObjParticipante", objParticipanteT);
}
if((ObjParticipante)session.getAttribute("ObjParticipante")!=null){
Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
String requestTituloFondo=(String)parametrosB.get("99");
request.setAttribute("swf", "menuPlandePensionParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&idUsuario=1"+"&tasa="+(String)parametrosB.get("8")+"&solicitante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosB.get("2")))+
"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&requestTituloFondo="+requestTituloFondo);
}
%>
<%// request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf"); %>
<%@ include file="../participantes/menu.jsp" %>
    <!--
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PLAN DE PENSIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../participantesReportes/resumenEstadoDeCuentaPP.jsp">RESUMEN DE ESTADO DE CUENTA</A></TD></TR>
				<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../participantesReportes/estadoDeCuentaPP.jsp">ESTADO DE CUENTA</A></TD></TR>
				<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../participantesReportes/detalleDeMovimientosPP.jsp">DETALLE DE MOVIMIENTOS</A></TD></TR>
				<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../participantesReportes/pagCartaBienvenidaMenu.jsp">CARTA DE USUARIO</A></TD></TR>
				<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../participantesDocumentos/listaDocumentos.jsp?plan=2">DOCUMENTOS</A></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
-->
<%@ include file="../participantes/base.jsp" %>
