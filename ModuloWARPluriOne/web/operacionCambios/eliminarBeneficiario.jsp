<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  int idBeneficiario = Integer.parseInt(request.getParameter("idBeneficiario"));
  String idParticipante = request.getParameter("idParticipante");
  int tipo = Integer.parseInt(request.getParameter("tipo"));
  String mensaje = "";

  if (!new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().eliminarBeneficiario(idBeneficiario,tipo)) {
    mensaje = "Ha ocurrido un error al eliminar al beneficiario<BR>";
    
    if(tipo == 5){
        mensaje = "Ha ocurrido un error al eliminar a la pensionada.<BR>";
    }
  
  }
%>
<%
if(tipo == 1){
%>
<jsp:forward page="../operacionCambios/listaBeneficiarios.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
		<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
<%}else if(tipo == 3){%>
<jsp:forward page="../operacionCambios/listaBeneficiariosSeguros.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
		<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
<%}else if(tipo == 4){%>
<jsp:forward page="../operacionCambios/listaBeneficiariosAportaciones.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
		<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
<%}else if(tipo == 5){%>
<jsp:forward page="../operacionCambios/listaPensionadas.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
		<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
<%}%>
