<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String plan	= (String)session.getAttribute("plan");
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	new sis.ejb.AccesoEJB().inicializaEjbUsuarios().eliminaUsuario(idUsuario);

//	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 25, 1, idUsuario,new Date().getTime(),plan);
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 25, 1, idUsuario,new Date().getTime(), -999,"Se eliminó al usuario: "+idUsuario,-999,-999,plan); //Tipo mov. 25 Usuarios. Eliminacion de un Ejecutivo de Cuenta
%>

<jsp:forward page="../operacionUsuarios/administracionUsuarios2Ap.jsp"></jsp:forward>

<%}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
