<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

    String idMensaje  = request.getParameter("idMensaje");
    String mensaje    = request.getParameter("mensaje");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DOCUMENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>

			<form method="POST" action="eliminarMensajeConfirmado.jsp?idMensaje=<%=idMensaje+"&mensaje="+mensaje+"&plan="+plan%>">
			<p class="texto">Mensaje a eliminar: <%=mensaje%></p>
			  <p><input type="image"  src="../imagenes/botonEliminar.gif" name="eliminar" onclick="submit"></p>
			</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
