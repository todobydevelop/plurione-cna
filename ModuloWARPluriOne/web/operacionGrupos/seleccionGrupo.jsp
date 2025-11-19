<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*" session="true" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String plan = (String)session.getAttribute("plan");
	int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
	ObjGrupo objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(idGrupo);
	session.setAttribute("ObjGrupo", objGrupo);
        session.removeAttribute("reporteDeRendimientos");
        System.out.println("selecccionando ini");
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
        System.out.println("selecccionando fin");
%>
<jsp:forward page="../operacion/entrada.jsp?ran=<%=java.lang.Math.random()%>" ></jsp:forward>
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
