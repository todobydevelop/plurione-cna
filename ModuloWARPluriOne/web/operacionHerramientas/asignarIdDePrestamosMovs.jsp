<%@page contentType="text/html" import="sis.neg.*,java.util.*" session="true"%>
<%
String idGrupo = request.getParameter("idGrupo");
String plan = request.getParameter("plan");

new sis.ejb.AccesoEJB().inicializaEjbPrestamos().asignarIdDePrestamosAMovs(Integer.parseInt(idGrupo),2,plan);

%>
Información actualizada