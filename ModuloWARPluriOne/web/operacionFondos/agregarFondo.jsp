<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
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
			<form method="POST" action="agregarFondoConfirmado.jsp">
				<%if(mensajeFondo!=null){%>
					<p align="left"><%=mensajeFondo%></p>
				<%}%>
				<p>Nombre del Fondo <input type="text" name="fondo" size="20"></p>
				<p><input type="image"  src="../imagenes/botonAgregar.gif" name="agregar" onclick="submit">&nbsp;&nbsp;<a href="../operacionFondos/fondos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></a></p>
			</form>
				</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
