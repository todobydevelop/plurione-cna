<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.sql.*, java.util.*,java.text.*"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp" %>
<%

        int idMensaje = Integer.parseInt((String)request.getParameter("idMensaje"));
		String mensajeAnterior = request.getParameter("mensajeAnterior");
		String mensajeNuevo    = request.getParameter("mensajeNuevo");
		String descripcion     = request.getParameter("descripcion");
		long fechaInicio       = HerramientasFecha.obtenInicioDia(HerramientasFecha.convierteCadenaALong(request.getParameter("fechaInicio")));
		long fechaFin          = HerramientasFecha.obtenFinDia(HerramientasFecha.convierteCadenaALong(request.getParameter("fechaFin")));

		String mensajeInforme = "El mensaje debe tener una longitud.";
	    if(mensajeNuevo.length()>0){

		boolean exito= new sis.ejb.AccesoEJB().inicializaEjbMensajes().modificarMensaje(objGrupo.getIdGrupo(), idMensaje, mensajeNuevo,descripcion,fechaInicio,fechaFin);

%>
<jsp:forward page="../clientesMensajes/listaMensajes.jsp?plan=<%=plan%>"></jsp:forward>
<%}else{%>
<jsp:forward page="../clientesMensajes/modificarMensaje.jsp?plan=<%=plan%>">
<jsp:param name="idMensaje" value="<%=idMensaje%>"/>
<jsp:param name="mensajeInforme" value="<%=mensajeInforme%>"/>
<jsp:param name="mensaje" value="<%=mensajeAnterior%>"/>
<jsp:param name="mensajeNuevo" value="<%=mensajeNuevo%>"/>
<jsp:param name="descripcion" value="<%=descripcion%>"/>
<jsp:param name="fechaInicio" value="<%=request.getParameter("fechaInicio")%>"/>
<jsp:param name="fechaFin" value="<%=request.getParameter("fechaFin")%>"/>
</jsp:forward>
<%}%>

<%@ include file="../clientes/base.jsp" %>
