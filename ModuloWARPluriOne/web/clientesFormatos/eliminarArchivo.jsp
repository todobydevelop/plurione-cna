<%@ page contentType="text/html;charset=ISO-8859-1" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*,sis.neg.*"%>
<%
String requestTituloFondo=(String)request.getParameter("requestTituloFondo");
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?requestTituloFondo="+requestTituloFondo);

String parametrosFlash=(String)session.getAttribute("parametrosMenu");
request.setAttribute("swf", "menuCajadeAhorroCliente.swf"+parametrosFlash); %>
<%@ include file="../clientes/menu.jsp" %>
<%
int id = Integer.parseInt((String)request.getParameter("identificador"));
new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().eliminarArchivo(id);
%>
<jsp:forward page="../clientesFormatos/menuFormatos.jsp"></jsp:forward>
<%@ include file="../clientes/base.jsp" %>