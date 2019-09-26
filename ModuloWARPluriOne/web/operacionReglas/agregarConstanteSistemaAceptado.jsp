<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  String descripcion = request.getParameter("descripcion");
  String valor = request.getParameter("valor");
  new sis.ejb.AccesoEJB().inicializaEjbParametros().agregarConstante(descripcion,valor);
%>
<jsp:forward page="../operacionReglas/definicionConstantesSistema.jsp"></jsp:forward>