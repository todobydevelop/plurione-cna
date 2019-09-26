<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,java.io.*,com.oreilly.servlet.MultipartRequest" session="true"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp"%>
<%
	ResourceBundle texto	      = ResourceBundle.getBundle("sis.pro.rutas");
	String rutaDocumentosCliente  = texto.getString("rutaDocumentosCliente");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DOCUMENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<form method="POST" action="subirDocumentos.jsp?plan=<%=plan%>" enctype="multipart/form-data">
				<table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="30%">
			<TR>
				<TD CLASS="campo">Descripci&oacute;n:</TD>
				<TD>
					<input type="text" name="descripcion" maxlength="200" size="20">
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Archivo:</TD>
				<TD>
					<input type="file" name="archivoSeleccionado">
				</TD>
			</TR>
			<TR>
				<TD></TD>
				<TD><input type="image" src="../imagenes/botonEnviar.gif" VALUE="submit" name="B1"></TD>
			</TR>
				</table>
			</form>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
