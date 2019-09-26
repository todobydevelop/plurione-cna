<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  String numeroPoliza = request.getParameter("numeroPoliza");
  String idParticipante = request.getParameter("idParticipante");
  String aseguradora = request.getParameter("aseguradora");
  String mensaje = "";

  if (! new sis.ejb.AccesoEJB().inicializaEjbSeguros().eliminarSeguro(numeroPoliza,idParticipante,aseguradora)) {
    mensaje = "Ha ocurrido un error al eliminar al beneficiario<BR>";
  }
%>
<jsp:forward page="../operacionCambios/listaSeguros.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
	<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
