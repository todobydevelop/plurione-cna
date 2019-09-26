<%@page contentType="text/html;charset=utf-8" session="true" %>
<%
	session.invalidate();
	response.sendRedirect("../clientes/entradaUsuario.jsp");
%>
