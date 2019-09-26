<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*, java.util.*,java.text.*"%>

<%@ include file="../operacion/menu.jsp" %>
<%
String detalleFondo = request.getParameter("detalleFondo");
String detalleFondoAnterior = request.getParameter("detalleFondoAnterior");
int idFondo = Integer.parseInt((String)request.getParameter("idFondo"));
String mensajeFondo = "El fondo debe tener un nombre.";
if((!detalleFondo.equals(detalleFondoAnterior))&&(detalleFondo.length()>0))
{
	boolean exito= new sis.ejb.AccesoEJB().inicializaEjbFondos().modificarFondo(objGrupo.getIdGrupo(), idFondo, detalleFondo);
	String descripcion="El fondo con id "+idFondo+" fue modificado en su detalle de "+detalleFondoAnterior+" a "+detalleFondo;
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),17,1, objGrupo.getIdGrupo(), new Date().getTime(), -999,descripcion, new Date().getTime(), new Date().getTime(),plan);
%>
<jsp:forward page="../operacionFondos/fondos.jsp"></jsp:forward>
<%}else{%>
<jsp:forward page="../operacionFondos/modificarFondo.jsp">
<jsp:param name="mensajeFondo" value="<%=mensajeFondo%>"/>
</jsp:forward>
<%}%>

<%@ include file="../operacion/base.jsp" %>
