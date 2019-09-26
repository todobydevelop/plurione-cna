<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		String idFondo = request.getParameter("idFondo");
		String detalleFondo = new sis.ejb.AccesoEJB().inicializaEjbFondos().obtenDetalleFondo(Integer.parseInt(idFondo));
		new sis.ejb.AccesoEJB().inicializaEjbFondos().borrarFondo(Integer.parseInt(idFondo));
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 18, 1, objGrupo.getIdGrupo(), new Date().getTime(), -999, "Se elimino el fondo "+detalleFondo, new Date().getTime(), new Date().getTime(),plan);
%>
<jsp:forward page="../operacionFondos/fondos.jsp"></jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
