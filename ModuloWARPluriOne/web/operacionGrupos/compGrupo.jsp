<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%String q = request.getParameter("q");
try{
boolean exito = new sis.ejb.AccesoEJB().inicializaEjbGrupos().existeGrupo(q,(String)session.getAttribute("plan"));
if(exito){
%>
Ya existe una empresa con ese nombre.
<%}else{%>
Nombre permitido.
<%}

}catch(Exception e){
e.printStackTrace();%>error<%
}%>
