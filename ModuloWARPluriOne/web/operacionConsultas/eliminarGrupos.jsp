<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
	int grupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().borrarGrupos();
%>
Se han eliminado <%=grupos%> grupos satisfactoriamente.

