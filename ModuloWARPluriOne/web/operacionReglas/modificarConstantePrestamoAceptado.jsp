<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  String descripcion = request.getParameter("descripcion");
  String id = request.getParameter("id");
  new sis.ejb.AccesoEJB().inicializaEjbParametros().modificarTipoPrestamo(Integer.parseInt(id),descripcion);
%>
<jsp:forward page="../operacionReglas/definicionConstantes.jsp"></jsp:forward>