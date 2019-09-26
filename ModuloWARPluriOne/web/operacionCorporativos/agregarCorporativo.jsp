<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeFondo = request.getParameter("mensajeFondo");
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CORPORATIVOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<form method="POST" action="agregarCorporativoConfirmado.jsp">
				<%if(mensajeFondo!=null){%>
					<p align="CENTER"><%=mensajeFondo%></p>
				<%}%>
				<p>Nombre: <input type="text" name="nombre" size="20"></p>
				<p><input type="image"  src="../imagenes/botonAgregar.gif" name="agregar" onclick="submit">&nbsp;&nbsp;<a href="../operacionCorporativos/listaCorporativos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></p>
			</form>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
