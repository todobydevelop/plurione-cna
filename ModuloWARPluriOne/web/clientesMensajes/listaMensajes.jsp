<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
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

<%// request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf"); %>

<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp"%>
<%
 //   String plan = request.getParameter("plan");
    Vector mensajes = new sis.ejb.AccesoEJB().inicializaEjbMensajes().obtieneMensajesCliente(objGrupo.getIdGrupo(),Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MENSAJES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<TABLE border="0" width="80%">
					<TR>
						<TD align="center" class="texto" colspan="3">Mensajes en el Sitio:</TD>
					</TR>
						<TR>
							<TD class="texto">Mensaje</TD>
							<TD class="texto">Descripci&oacute;n</TD>
							<TD></TD>
						</TR>
					<%if(mensajes.size()>0){
						for(int i=0;i<mensajes.size();i++){
							ObjMensaje objMensaje = new ObjMensaje();
							objMensaje = (ObjMensaje)mensajes.elementAt(i);
						%>
						<TR>
							<TD class="texto"><%=objMensaje.getMensaje()%></TD>
							<TD class="texto"><%=objMensaje.getDescripcion()%></TD>
							<TD class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaInicio()))%></TD>
							<TD class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaFin()))%></TD>
							<TD><a href="eliminarMensaje.jsp?idMensaje=<%=objMensaje.getIdMensaje()+"&mensaje="+objMensaje.getMensaje()+"&plan="+plan%>"><img src="../imagenes/botonEliminar.gif" border="0" alt=""/></a>&nbsp;&nbsp;<a href="modificarMensaje.jsp?idMensaje=<%=objMensaje.getIdMensaje()+"&mensaje="+objMensaje.getMensaje()+"&descripcion="+objMensaje.getDescripcion()+"&fechaInicio="+HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaInicio()))+"&fechaFin="+HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaFin()))+"&plan="+plan%>"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></a></TD>
						</TR>
						<%}}%>
						<BR>
						<TR>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD><a href="agregarMensaje.jsp?plan=<%=plan%>"><img src="../imagenes/botonAgregar.gif" border="0" alt="Agregar Mensaje"/></a></TD>
						</TR>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
