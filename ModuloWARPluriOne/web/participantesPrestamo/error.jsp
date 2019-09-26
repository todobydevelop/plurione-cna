<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@ include file="../participantes/menu.jsp" %>
<%@ page isErrorPage = "true"%>
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
<TR><td class="TextGral" align="center">
<% if (exception != null) {
    if(exception.getClass().equals(NumberFormatException.class)){%>
	<p>Ha ocurrido un error. Se esperaba un número, pero no llegó. Consulte con su webmaster para encontrar una solución.</p>
<%}else{%>
	<p>Ha ocurrido un error. Consulte con su webmaster para encontrar una solución.</p>
<%}
    exception.printStackTrace();
} // del if%>
<p><a href="javascript:history.back();">Regresar</a></p>
</td></TR></TABLE>
<%@ include file="../participantes/base.jsp" %>

