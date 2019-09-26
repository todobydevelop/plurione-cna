<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%@ include file="../operacion/menu.jsp"%>
<%
	String consulta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);
%>
<%@ include file="../operacion/base.jsp" %>

