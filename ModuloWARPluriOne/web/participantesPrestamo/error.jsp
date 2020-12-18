<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@ page isErrorPage = "true"%>
<%@ include file="../participantes/menu.jsp" %>
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
<TR><td class="TextGral" align="center">
<% if (exception != null) {
    if(exception.getClass().equals(NumberFormatException.class)){%>
	<p>Ha ocurrido un error. Se esperaba un número, pero no llegó. Consulte con su webmaster para encontrar una solución.</p>
<%}else{%>
	<p>Ha ocurrido un error. Consulte con su webmaster para encontrar una solución.</p>
<%}%>
	<p>Message: <%=exception.getMessage()%></p>
	<p>Cause: <%=exception.getCause()%></p>
	<p>Descripci&oacute;n: <% exception.printStackTrace(response.getWriter()); %></p>
<%
    exception.printStackTrace();
} // del if%>
<p><a href="javascript:history.back();">Regresar</a></p>
<!--
Error: <%=exception.getMessage()%>

Cause: <%=exception.getCause()%>

URI: <%=request.getRequestURI()%>

<% exception.printStackTrace(response.getWriter()); %>
-->
</td></TR></TABLE>
<%@ include file="../participantes/base.jsp" %>

