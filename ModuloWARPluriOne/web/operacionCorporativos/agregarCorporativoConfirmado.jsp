<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String nombre = request.getParameter("nombre");
	if(nombre.length()>0){

		ObjCorporativo objCorporativo = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().buscaCorporativo(nombre);
		if(objCorporativo ==null){
			//new sis.ejb.AccesoEJB().inicializaEjbCorporativos().insertaCorporativo(nombre);
			new sis.neg.NegCorporativo().agregarCorporativo(nombre);

			sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 40, 1, 0, new Date().getTime(), -999, "Se agrego el corporativo "+nombre, new Date().getTime(), new Date().getTime(),"SP");
			%><jsp:forward page="../operacionCorporativos/listaCorporativos.jsp"></jsp:forward><%
		}else{
			%><jsp:forward page="../operacionCorporativos/agregarCorporativo.jsp">
				<jsp:param name="mensajeFondo" value="Ya existe un corporativo con este nombre."/>
			</jsp:forward><%
		}
	}
}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
