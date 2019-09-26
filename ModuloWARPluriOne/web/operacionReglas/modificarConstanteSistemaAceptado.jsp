<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  String descripcion = request.getParameter("descripcion");
  String valor = request.getParameter("valor");
  String id = request.getParameter("id");
  new sis.ejb.AccesoEJB().inicializaEjbParametros().modificarConstante(Integer.parseInt(id),descripcion,valor);
%>
<jsp:forward page="../operacionReglas/definicionConstantesSistema.jsp"></jsp:forward>