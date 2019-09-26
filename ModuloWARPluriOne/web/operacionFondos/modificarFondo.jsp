<%@ page contentType="text/html" language="java" import="sis.obj.*, java.sql.*, java.util.*,java.text.*"%>

<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		String idFondo = request.getParameter("idFondo");
		String detalleFondo = request.getParameter("detalleFondo");
		String mensajeFondo = request.getParameter("mensajeFondo");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>

			<BR><BR>
			<form method="POST" action="modificarFondoConfirmado.jsp?idFondo=<%=idFondo%>">
			<input type="hidden" name="detalleFondoAnterior" value="<%=detalleFondo%>"/>
			<%if(mensajeFondo!=null){%>
				<p align="left">&nbsp;&nbsp;&nbsp;<%=mensajeFondo%></p>
				<p>Nombre del Fondo <input type="text" name="fondo" size="20" value=""></p>
			<%}else{%>
				<p>Nombre del Fondo <input type="text" name="detalleFondo" size="20" value="<%=detalleFondo%>"></p>
			<%}%>
				<p><input type="image"  src="../imagenes/botonCambiar.gif" name="agregar" onclick="submit"></p>
			</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>

<%@ include file="../operacion/base.jsp" %>
