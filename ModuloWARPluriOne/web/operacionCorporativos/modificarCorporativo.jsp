<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*"%>

<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeFondo = request.getParameter("mensajeFondo");
	String idCorporativo = request.getParameter("idCorporativo");
	String nombreActual = new sis.ejb.EjbCorporativos().obtenerNombreCorporativo(Integer.parseInt(idCorporativo));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR CORPORATIVO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<form method="POST" action="modificarCorporativoConfirmado.jsp">
			<input type="hidden" name="nombreAnterior" value="<%=nombreActual%>"/>
			<input name="idCorporativo" value="<%=idCorporativo%>" type="hidden"/>
				<%if(mensajeFondo!=null){%>
					<p align="CENTER"><%=mensajeFondo%></p>
				<%}%>
				<p>Nombre: <input type="text" name="nombre" size="20" value="<%=nombreActual%>"></p>
				<p><input type="image"  src="../imagenes/botonModificar.gif" name="agregar" onclick="submit">&nbsp;&nbsp;<a href="../operacionCorporativos/listaCorporativos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></p>
			</form>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
