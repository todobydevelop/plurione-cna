<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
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
int idParticipante  = Integer.parseInt(request.getParameter("idParticipante"));
int idBeneficiario  = Integer.parseInt(request.getParameter("idBeneficiario"));

String nombre       = (String)request.getParameter("nombre");
String descripcion  = (String)request.getParameter("descripcion");
String porcentaje   = (String)request.getParameter("porcentaje");

ObjBeneficiario objBeneficiario = new ObjBeneficiario();
objBeneficiario.setNombre(nombre);
objBeneficiario.setDescripcion(descripcion);
objBeneficiario.setPorcentaje(Double.parseDouble(porcentaje));
objBeneficiario.setEdad(0);
objBeneficiario.setFechaNacimiento(0);
objBeneficiario.setFechaAlta(0);
objBeneficiario.setObjetivo("0");
objBeneficiario.setIdBeneficiario(idBeneficiario);

new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().actualizaBeneficiario(objBeneficiario);
%>
<jsp:forward page="../operacionCambios/listaBeneficiariosSeguros.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante%>"/>
</jsp:forward>
<%@include file="../operacion/base.jsp"%>