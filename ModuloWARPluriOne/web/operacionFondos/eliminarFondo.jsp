<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		String idFondo = request.getParameter("idFondo");
		String detalleFondo = request.getParameter("detalleFondo");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>

			<form method="POST" action="eliminarFondoConfirmado.jsp?idFondo=<%=idFondo%>">
			<p class="texto">Fondo a eliminar: <%=detalleFondo%></p>
			  <p><input type="image"  src="../imagenes/botonEliminar.gif" name="eliminar" onclick="submit"></p>
			</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%	}%>
<%@ include file="../operacion/base.jsp" %>
