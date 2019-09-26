<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  int idDocumento = Integer.parseInt(request.getParameter("idDocumento"));
  String idParticipante = request.getParameter("idParticipante");
  String mensaje = "";

  if (!new sis.ejb.AccesoEJB().inicializaEjbDocumentosParticipantes().eliminarDocumentoParticipante(idDocumento)) {
    mensaje = "Ha ocurrido un error al eliminar el documento<BR>";
  }
%>
<jsp:forward page="../operacionCambios/listaDocumentos.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
	<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
