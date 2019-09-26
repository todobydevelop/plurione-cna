<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%String txtEnc="";
if(((String) session.getAttribute("plan")).equals("1")) txtEnc="FONDO DE AHORRO";
else if(((String) session.getAttribute("plan")).equals("3")) txtEnc="CAJA DE AHORRO";
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES <%=txtEnc%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<%if(objGrupo == null){%>
			No se ha seleccionado empresa de trabajo...
			<%}else{%>
			<table border="0" cellpadding="0" cellspacing="0" width="60%">
                            <!--
                            <tr><td><a href="guardarHistoricoIntereses.jsp">Guardar Historico Intereses</a></td></tr>
                            <tr><td>&nbsp;</td></tr>
                            -->
                            <tr><td><a href="recalcularIntereses.jsp">Recalcular intereses</a></td></tr>
                            <tr><td><a href="recalcularInteresesPorDia.jsp">Recalcular intereses a una sola fecha</a></td></tr>
                            <tr><td><a href="calcularInteresesPrestamo.jsp">Dispersión de Intereses de Préstamo</a></td></tr>
			</table>
			<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
