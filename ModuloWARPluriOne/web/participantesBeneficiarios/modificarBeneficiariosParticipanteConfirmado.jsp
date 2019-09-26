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
  String mensaje = "";
  String idParticipante = request.getParameter("idParticipante");
  String plan = ((String) session.getAttribute("plan"));

  int porcentajeTotal = 0;
  String[] nombres = request.getParameterValues("nombre");
  String[] descripciones = request.getParameterValues("descripcion");
  String[] porcentajes = request.getParameterValues("porcentaje");
  String[] idsBeneficiarios = request.getParameterValues("idBeneficiario");
  Vector listaBeneficiarios = new Vector();
  for (int i = 0; i < nombres.length; i++) {
    String nombre = nombres[i];
    String descripcion = descripciones[i];
    int indice = porcentajes[i].indexOf("%") > -1 ? porcentajes[i].indexOf("%") : porcentajes[i].length();
    int porcentaje = Integer.parseInt(porcentajes[i].substring(0, indice));
    porcentajeTotal += porcentaje;
    int idBeneficiario = Integer.parseInt(idsBeneficiarios[i]);
    mensaje += NegValidacion.validaCamposDatosBeneficiarios(nombre, descripcion, porcentaje);
    ObjBeneficiario objBeneficiario = new ObjBeneficiario();
    objBeneficiario.setNombre(nombre);
    objBeneficiario.setDescripcion(descripcion);
    objBeneficiario.setPorcentaje(porcentaje);
    objBeneficiario.setIdBeneficiario(idBeneficiario);
    listaBeneficiarios.add(objBeneficiario);
  }
  mensaje += NegValidacion.validoTotalPorcentajeVeneficiarios(porcentajeTotal);
  mensaje += new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().actualizaBeneficiarios(listaBeneficiarios);
%>
<jsp:forward page="../participantesBeneficiarios/listaBeneficiarios.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante%>"/>
	<jsp:param name="plan" value="<%=plan %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
</jsp:forward>
<%@include file="../participantes/base.jsp"%>
