<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String idCorporativo = request.getParameter("idCorporativo");
	String nombre = request.getParameter("nombre");
	String nombreAnterior = request.getParameter("nombreAnterior");

	if((!nombre.equals(nombreAnterior))&&(nombre.length()>0)){
		ObjCorporativo objCorporativo = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().buscaCorporativo(nombre);
		String descripcion = "El corporativo con id "+idCorporativo+" fue modificado del nombre "+nombreAnterior+" al nombre "+nombre;
		if(objCorporativo == null){
			new sis.ejb.AccesoEJB().inicializaEjbCorporativos().modificarCorporativo(idCorporativo,nombre);
			sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),41,1,-999, new Date().getTime(),-999,descripcion,new Date().getTime(),new Date().getTime(),"SP");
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
