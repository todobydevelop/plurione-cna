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
  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, (String) session.getAttribute("plan"));
  String mensaje = "";
  String mecanica = request.getParameter("mecanica") == null ? "" : request.getParameter("mecanica");
  String formaPago = request.getParameter("formaPago") == null ? "" : request.getParameter("formaPago");
  String monto = request.getParameter("monto") == null ? "" : request.getParameter("monto");
  String numeroPoliza = request.getParameter("numeroPoliza") == null ? "" : request.getParameter("numeroPoliza");
  String numeroPolizaAnt = request.getParameter("numeroPolizaAnt") == null ? "" : request.getParameter("numeroPolizaAnt");
  String aseguradora = request.getParameter("aseguradora") == null ? "" : request.getParameter("aseguradora");
  String inicioVigencia = request.getParameter("inicioVigencia") == null ? "" : request.getParameter("inicioVigencia");
  String finVigencia = request.getParameter("finVigencia") == null ? "" : request.getParameter("finVigencia");


  String[] formaDePago  =	{"Mensual","Anual"};
  int forma = 0;

  for(int i=0; i<formaDePago.length; i++ ){
	  if(formaPago.equals(formaDePago[i])){
		  forma = i;
		  break;
	  }
  }

  forma++;

  ObjSeguro objSeguro = new ObjSeguro();
  objSeguro.setMecanica(mecanica);
  objSeguro.setFormaPago(""+forma);
  objSeguro.setMonto(Double.parseDouble(monto));
  objSeguro.setNumeroPoliza(numeroPoliza);
  objSeguro.setNumeroPolizaAnt(numeroPolizaAnt);
  objSeguro.setAseguradora(aseguradora);
  //System.out.println("aseguradora: " + aseguradora);
  objSeguro.setIdCuenta(idCuenta);
  objSeguro.setInicioVigencia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(inicioVigencia));
  objSeguro.setFinVigemcia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(finVigencia));


  mensaje = new sis.ejb.AccesoEJB().inicializaEjbSeguros().actualizaSeguroParticipante(objSeguro);

  if (mensaje.equals("")) {
%>
<jsp:forward page="../operacionCambios/listaSeguros.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
</jsp:forward>
<%} else {
%>
<jsp:forward page="../operacionCambios/modificarSegurosParticipante.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="mecanica" value="<%=mecanica%>"/>
	<jsp:param name="formaPago" value="<%=formaPago%>"/>
	<jsp:param name="monto" value="<%=monto%>"/>
	<jsp:param name="numeroPoliza" value="<%=numeroPoliza%>"/>
	<jsp:param name="numeroPolizaAnt" value="<%=numeroPolizaAnt%>"/>
	<jsp:param name="aseguradora" value="<%=aseguradora%>"/>
	<jsp:param name="inicioVigencia" value="<%=inicioVigencia%>"/>
	<jsp:param name="finVigencia" value="<%=finVigencia%>"/>
</jsp:forward>
<%}%>
<%@include file="../operacion/base.jsp"%>
