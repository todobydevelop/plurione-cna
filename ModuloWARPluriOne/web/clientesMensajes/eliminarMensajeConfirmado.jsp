<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*,java.io.*"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp" %>
<%
	if(objGrupo != null){
		String idMensaje = request.getParameter("idMensaje");
		String mensaje = request.getParameter("mensaje");
		new sis.ejb.AccesoEJB().inicializaEjbMensajes().eliminarMensaje(idMensaje,mensaje);


%>
<jsp:forward page="../clientesMensajes/listaMensajes.jsp?plan=<%=plan%>"></jsp:forward>
<%}%>
<%@ include file="../clientes/base.jsp" %>
