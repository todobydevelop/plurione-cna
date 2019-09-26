<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String fondo = request.getParameter("fondo");
	String mensajeFondo = "El fondo debe tener un nombre.";
	if((fondo != null)&&(!fondo.equals(""))){
		boolean existeFondo = new sis.ejb.AccesoEJB().inicializaEjbFondos().buscaFondo(objGrupo.getIdGrupo(), fondo, plan);
		if(!existeFondo & fondo!= null){
			new sis.ejb.AccesoEJB().inicializaEjbFondos().insertaFondos(objGrupo.getIdGrupo(), fondo,plan);
			sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 16,1, objGrupo.getIdGrupo(), new Date().getTime(),-999, "fondo:"+fondo, -999,-999,plan); //tipo movimiento 16: Fondos. Agregar Fondo
		}
%>
<jsp:forward page="../operacionFondos/fondos.jsp"></jsp:forward>
<%}else{%>
<jsp:forward page="../operacionFondos/agregarFondo.jsp">
	<jsp:param name="mensajeFondo" value="<%=mensajeFondo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
