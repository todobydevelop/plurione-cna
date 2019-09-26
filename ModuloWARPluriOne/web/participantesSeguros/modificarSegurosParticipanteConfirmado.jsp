<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
  }
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String plan = (String) session.getAttribute("plan");
  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String mecanica = request.getParameter("mecanica") == null ? "" : request.getParameter("mecanica");
  String formaPago = request.getParameter("formaPago") == null ? "" : request.getParameter("formaPago");
  String monto = request.getParameter("monto") == null ? "" : request.getParameter("monto");
  String numeroPoliza = request.getParameter("numeroPoliza") == null ? "" : request.getParameter("numeroPoliza");
  String aseguradora = request.getParameter("aseguradora") == null ? "" : request.getParameter("aseguradora");

  ObjSeguro objSeguro = new ObjSeguro();
  objSeguro.setMecanica(mecanica);
  objSeguro.setFormaPago(formaPago);
  objSeguro.setMonto(Double.parseDouble(monto));
  objSeguro.setNumeroPoliza(""+Integer.parseInt(numeroPoliza));
  objSeguro.setAseguradora(aseguradora);
  objSeguro.setIdCuenta(idCuenta);

  mensaje = new sis.ejb.AccesoEJB().inicializaEjbSeguros().actualizaSeguroParticipante(objSeguro);

  if (mensaje.equals("")) {
%>
<jsp:forward page="../participantesSeguros/listaSeguros.jsp">
	<jsp:param name="plan" value="<%=plan %>"/>
</jsp:forward>
<%} else {%>
<jsp:forward page="../participantesSeguros/modificarSegurosParticipante.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="mecanica" value="<%=mecanica%>"/>
	<jsp:param name="formaPago" value="<%=formaPago%>"/>
	<jsp:param name="monto" value="<%=monto%>"/>
	<jsp:param name="numeroPoliza" value="<%=numeroPoliza%>"/>
	<jsp:param name="aseguradora" value="<%=aseguradora%>"/>
</jsp:forward>
<%}%>
<%@include file="../participantes/base.jsp"%>
