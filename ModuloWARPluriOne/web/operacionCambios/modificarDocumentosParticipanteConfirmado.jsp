<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  String mensaje = "";
  String idParticipante = request.getParameter("idParticipante");
  String[] documentos = request.getParameterValues("documento");
  String[] entregados = request.getParameterValues("entregado");
  String[] idsDocumentos = request.getParameterValues("idDocumento");
  Vector listaDocumentos = new Vector();
  Set setIdsDocumentos = new HashSet();
  if (entregados != null) {
    for (int i = 0; i < entregados.length; i++) {
      setIdsDocumentos.add(new Integer(entregados[i]));
    }
  }
  for (int i = 0; i < documentos.length; i++) {
    String documento = documentos[i];
    //String entregado = entregados[i];
    String idDocumento = idsDocumentos[i];
    mensaje += new sis.neg.NegValidacion().validaCadenaNoVacia(documento);
    ObjDocumentoParticipante objDocumento = new ObjDocumentoParticipante();
    objDocumento.setDescripcion(documentos[i]);
    objDocumento.setIdDocumento(Integer.parseInt(idDocumento));
    objDocumento.setEntregado(setIdsDocumentos.contains(new Integer(idDocumento)));
    listaDocumentos.add(objDocumento);
  }
  mensaje += new sis.ejb.AccesoEJB().inicializaEjbDocumentosParticipantes().actualizaDocumentosParticipante(listaDocumentos);
%>
<jsp:forward page="../operacionCambios/listaDocumentos.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante%>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
</jsp:forward>
<%@include file="../operacion/base.jsp"%>
