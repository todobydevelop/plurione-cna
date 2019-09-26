<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String plan	= (String)session.getAttribute("plan");
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	new sis.ejb.AccesoEJB().inicializaEjbUsuarios().eliminaUsuario(idUsuario);

        //Al eliminar el usuario se eliminan los datos relacionados con el
        new sis.ejb.AccesoEJB().inicializaEjbUsuarios().eliminaInformacionUsuario(idUsuario);

	//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 29, 1, idUsuario,new Date().getTime(),plan);
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 29, 1, idUsuario,new Date().getTime(), -999,"Se eliminó al usuario: "+idUsuario,-999,-999,plan); //Tipo mov. 29 Usuarios. Eliminacion de un Cliente tipo A
%>

<jsp:forward page="../operacionUsuarios/administracionUsuarios3.jsp"></jsp:forward>

<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
