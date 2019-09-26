<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  int idBeneficiario = Integer.parseInt(request.getParameter("idBeneficiario"));
  String idParticipante = request.getParameter("idParticipante");
  String mensaje = "";
  String plan = ((String) session.getAttribute("plan"));

  if (!new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().eliminarBeneficiario(idBeneficiario)) {
    mensaje = "Ha ocurrido un error al eliminar al beneficiario<BR>";
  }
%>
<jsp:forward page="../participantesBeneficiarios/listaBeneficiarios.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
	<jsp:param name="mensaje" value="<%= mensaje %>"/>
	<jsp:param name="plan" value="<%=plan %>"/>
</jsp:forward>
