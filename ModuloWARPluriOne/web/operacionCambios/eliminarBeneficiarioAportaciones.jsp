<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  String numeroPoliza = request.getParameter("numeroPoliza");
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String nombre = request.getParameter("nombre");

  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, (String)session.getAttribute("plan"));


  String mensaje = "";

  new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().eliminarBeneficiario(nombre, idParticipante,idCuenta, 4);

//  if (! new sis.ejb.AccesoEJB().inicializaEjbSeguros().eliminarSeguro(numeroPoliza,idParticipante)) {
//    mensaje = "Ha ocurrido un error al eliminar al beneficiario<BR>";
//  }
%>
<jsp:forward page="../operacionCambios/listaBeneficiariosAportaciones.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
	<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
