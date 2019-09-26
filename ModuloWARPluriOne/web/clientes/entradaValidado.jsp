<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../clientes/validaSession.jsp" %>
<%
if(session.getAttribute("procesoDispS") != null){
    session.removeAttribute("procesoDispS");
    Hashtable empEnCorporativoTemp = new sis.ejb.AccesoEJB().inicializaEjbRelacionCorporativos().obtenerEmpresasPorPlan(Integer.parseInt(((ObjUsuario)session.getAttribute("ObjUsuario")).getNombre()));
    session.setAttribute("empEnCorporativo", empEnCorporativoTemp);
}

%>
<%@ include file="menu.jsp" %>
<%@ include file="base.jsp" %>
