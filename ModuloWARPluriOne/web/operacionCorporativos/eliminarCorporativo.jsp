<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String plan	= (String)session.getAttribute("plan");
	String idCorporativo = request.getParameter("idCorporativo");
	String nombreCorporativo = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().obtenerNombreCorporativo(Integer.parseInt(idCorporativo));

	new sis.ejb.AccesoEJB().inicializaEjbCorporativos().eliminaCorporativo(idCorporativo);

	//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),43,1,Integer.parseInt(idCorporativo), new Date().getTime(),plan);
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 43, 1, -999, new Date().getTime(), -999, "Se elimino el corporativo "+nombreCorporativo,new Date().getTime(), new Date().getTime(),plan);
	%><jsp:forward page="../operacionCorporativos/listaCorporativos.jsp"></jsp:forward><%
}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
