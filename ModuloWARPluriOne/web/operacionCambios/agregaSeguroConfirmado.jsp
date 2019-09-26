<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
	request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
}
if (((String) session.getAttribute("plan")).equals("2")) {
	request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);

  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String mecanica = request.getParameter("mecanica") == null ? "" : request.getParameter("mecanica");
  String formaPago = request.getParameter("formaPago") == null ? "" : request.getParameter("formaPago");
  String monto = request.getParameter("monto") == null ? "" : request.getParameter("monto");
  String numeroPoliza = request.getParameter("numeroPoliza") == null ? "" : request.getParameter("numeroPoliza");
  String aseguradora = request.getParameter("aseguradora") == null ? "" : request.getParameter("aseguradora");
  String inicioPoliza = request.getParameter("inicioPoliza") == null ? "" : request.getParameter("inicioPoliza");
  String finPoliza = request.getParameter("finPoliza") == null ? "" : request.getParameter("finPoliza");

  int formaDePago = 0;
  if(formaPago.equals("Mensual")){
	  formaDePago = 1;
  }else if(formaPago.equals("Anual")){
	  formaDePago = 2;
  }

  ObjSeguro objSeguro = new ObjSeguro();
  objSeguro.setMecanica(mecanica);
  objSeguro.setFormaPago(""+formaDePago);
  objSeguro.setMonto(Double.parseDouble(monto));
  objSeguro.setNumeroPoliza(""+numeroPoliza);
  objSeguro.setAseguradora(aseguradora);
  objSeguro.setIdCuenta(idCuenta);
  objSeguro.setIdParticipante(idParticipante);
  objSeguro.setInicioVigencia((sis.neg.HerramientasFecha.convierteCadenaADate(inicioPoliza)).getTime());
  objSeguro.setFinVigemcia((sis.neg.HerramientasFecha.convierteCadenaADate(finPoliza)).getTime());
  mensaje = new sis.ejb.AccesoEJB().inicializaEjbSeguros().insertaSeguro(objSeguro);
  if (mensaje.equals("")) {
%>
<jsp:forward page="../operacionCambios/listaSeguros.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
</jsp:forward>
<%} else {%>
<jsp:forward page="../operacionCambios/agregarSeguro.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="mecanica" value="<%=mecanica%>"/>
	<jsp:param name="formaPago" value="<%=formaPago%>"/>
	<jsp:param name="monto" value="<%=monto%>"/>
	<jsp:param name="numeroPoliza" value="<%=numeroPoliza%>"/>
	<jsp:param name="aseguradora" value="<%=aseguradora%>"/>
	<jsp:param name="inicioVigencia" value="<%=inicioPoliza%>"/>
	<jsp:param name="finVigencia" value="<%=finPoliza%>"/>
</jsp:forward>
<%}%>
<%@include file="../operacion/base.jsp"%>
