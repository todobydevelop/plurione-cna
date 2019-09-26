<%@ page contentType="text/html;charset=ISO-8859-1" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
int id = Integer.parseInt((String)request.getParameter("identificador"));
new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().eliminarArchivo(id);
%>
<jsp:forward page="../operacionFormatos/menuFormatos.jsp"></jsp:forward>
<%@ include file="../operacion/base.jsp" %>