<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  String descripcion = request.getParameter("descripcion");
  new sis.ejb.AccesoEJB().inicializaEjbParametros().agregarTipoPrestamo(descripcion);
%>
<jsp:forward page="../operacionReglas/definicionConstantes.jsp"></jsp:forward>