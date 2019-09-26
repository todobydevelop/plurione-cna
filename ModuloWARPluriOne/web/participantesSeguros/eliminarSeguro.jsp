<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  int numeroPoliza = Integer.parseInt(request.getParameter("numeroPoliza"));
  String plan = (String) session.getAttribute("plan");
  String idParticipante = request.getParameter("idParticipante");
  String mensaje = "";

  if (! new sis.ejb.AccesoEJB().inicializaEjbSeguros().eliminarSeguro(numeroPoliza)) {
    mensaje = "Ha ocurrido un error al eliminar al beneficiario<BR>";
  }
%>
<jsp:forward page="../participantesSeguros/listaSeguros.jsp">
	<jsp:param name="plan" value="<%= plan %>"/>
	<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>

