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
  String mensaje = "";
  String idParticipante = request.getParameter("idParticipante");

  double porcentajeTotal = 0;
  String[] nombres = request.getParameterValues("nombre");
  String[] descripciones = request.getParameterValues("descripcion");
  String[] porcentajes = request.getParameterValues("porcentaje");
  String[] idsBeneficiarios = request.getParameterValues("idBeneficiario");
  String[] objetivos = request.getParameterValues("objetivo");
  String[] fechasNacimiento = request.getParameterValues("fechaNacimiento");
  String[] fechasAlta = request.getParameterValues("fechaAlta");
  
  Vector listaBeneficiarios = new Vector();
  for (int i = 0; i < nombres.length; i++) {
    String nombre = nombres[i];
    String descripcion = descripciones[i];
//    int indice = porcentajes[i].indexOf("%") > -1 ? porcentajes[i].indexOf("%") : porcentajes[i].length();
    double porcentaje = Double.parseDouble(porcentajes[i]);
    porcentajeTotal += porcentaje;
    int idBeneficiario = Integer.parseInt(idsBeneficiarios[i]);
	String objetivo = objetivos[i];
    String fechaNacimiento = fechasNacimiento[i];
    String fechaAlta = fechasAlta[i];
    mensaje += NegValidacion.validaCamposDatosBeneficiarios(nombre, descripcion, 0.0);
    ObjBeneficiario objBeneficiario = new ObjBeneficiario();
    objBeneficiario.setNombre(nombre);
    objBeneficiario.setDescripcion(descripcion);
	objBeneficiario.setObjetivo(objetivo);
    objBeneficiario.setFechaNacimiento(sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaALong(fechaNacimiento)));
    objBeneficiario.setFechaAlta(sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaALong(fechaAlta)));
    objBeneficiario.setPorcentaje(porcentaje);
    objBeneficiario.setIdBeneficiario(idBeneficiario);
    listaBeneficiarios.add(objBeneficiario);
  }
  mensaje += new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().actualizaBeneficiarios(listaBeneficiarios);
%>
<jsp:forward page="../operacionCambios/listaBeneficiarios.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante%>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
</jsp:forward>
<%@include file="../operacion/base.jsp"%>
