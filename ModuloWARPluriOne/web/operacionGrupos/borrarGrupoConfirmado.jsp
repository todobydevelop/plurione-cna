<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
String plan			  = (String)session.getAttribute("plan");
if(objUsuario != null){
  if(objUsuario.getPasswordEliminarEmpresa().equals(request.getParameter("pswborrado"))){

    String idGrupo = request.getParameter("idGrupo");
	new sis.ejb.AccesoEJB().inicializaEjbGrupos().borrarGrupo(idGrupo);
	//new sis.ejb.AccesoEJB().inicializaEjbGrupos().borrarTablasNuevas(Integer.parseInt(idGrupo));
//A Bitacora
	//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 4,1,objUsuario.getIdUsuario(),new Date().getTime(),plan);
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 4,1,objUsuario.getIdUsuario(),new Date().getTime(), -999,"Se eliminó la empresa: "+idGrupo,-999,-999,plan); //Tipo mov. 4 Fondos. Empresas. Eliminar una Empresa
  }else{%>
  <jsp:forward page="../operacionGrupos/borrarGrupo.jsp">
  <jsp:param name="mensaje" value="Password Incorrecto"/>
  </jsp:forward>
  <%}%>

%>
<jsp:forward page="../operacionGrupos/listaGrupos.jsp"></jsp:forward>
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
