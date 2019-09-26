<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		String idMensaje = request.getParameter("idMensaje");
		String mensaje = request.getParameter("mensaje");
		new sis.ejb.AccesoEJB().inicializaEjbMensajes().eliminarMensaje(idMensaje,mensaje);


%>
<jsp:forward page="../operacionReglas/listaMensajes.jsp?plan=<%=plan%>"></jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
