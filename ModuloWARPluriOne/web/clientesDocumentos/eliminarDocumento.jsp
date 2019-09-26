<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp" %>
<%
    String idDocumento  = request.getParameter("idDocumento");
    String nombre       = request.getParameter("nombre");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DOCUMENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>

			<form method="POST" action="eliminarDocumentoConfirmado.jsp?idDocumento=<%=idDocumento+"&nombre="+nombre+"&plan="+plan%>">
			<p class="texto">Documento a eliminar: <%=nombre%></p>
			  <p><input type="image"  src="../imagenes/botonEliminar.gif" name="eliminar" onclick="submit"></p>
			</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
