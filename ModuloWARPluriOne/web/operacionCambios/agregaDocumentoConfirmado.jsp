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
  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String documento = request.getParameter("documento") == null ? "" : request.getParameter("documento");
  String entregado = request.getParameter("entregado") == null ? "false" : request.getParameter("entregado");
  if (mensaje.equals("")) {
    int idTipoDocumento = new sis.ejb.AccesoEJB().inicializaEjbTipoParametrosCuentas().obtenerIdTipoParametroCuenta("Documento");
    int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
    ObjDocumentoParticipante objDocumento = new ObjDocumentoParticipante();
    objDocumento.setIdCuenta(idCuenta);
    objDocumento.setDescripcion(documento);
	objDocumento.setIdParticipante(idParticipante);
    objDocumento.setEntregado(entregado.equals("true") ? true : false);
    int idDocumento = new sis.ejb.AccesoEJB().inicializaEjbDocumentosParticipantes().insertaDocumentoParticipante(objDocumento);
    ObjParametroCuenta objParametroCuenta = new ObjParametroCuenta();
    objParametroCuenta.setIdCuenta(idCuenta);
    objParametroCuenta.setIdParticipante(idParticipante);
    objParametroCuenta.setIdTipoParametroCuenta(idTipoDocumento);
    objParametroCuenta.setValor(String.valueOf(idDocumento));
    if (!new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().insertarParametroCuenta(objParametroCuenta)) {
      mensaje = "Ha ocurrido un error al agregar el documento<BR>";
    }
  }
  if (mensaje.equals("")) {
%>
<jsp:forward page="../operacionCambios/listaDocumentos.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
</jsp:forward>
<%} else {%>
<jsp:forward page="../operacionCambios/agregarDocumento.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante %>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
	<jsp:param name="nombre" value="<%=documento%>"/>
	<jsp:param name="descripcion" value="<%=entregado%>"/>
</jsp:forward>
<%}%>
<%@include file="../operacion/base.jsp"%>
