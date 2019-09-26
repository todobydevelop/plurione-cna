<%@page contentType="text/html" import="sis.neg.*,java.util.*" session="false"%>
<%
String idGrupo = request.getParameter("idGrupo");
String plan = request.getParameter("plan");

new sis.ejb.AccesoEJB().inicializaEjbIntereses().quitarInteresesDePrestamoYSusRecibidos(Integer.parseInt(idGrupo),plan);

%>
Información actualizada