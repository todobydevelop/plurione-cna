<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	String idPermisos[] = new String[]{
		"1",
		"2",
		"3",
		"4",
		"5",
		"6",
		"7",
		"101",
		"102",
		"103",
		"104",
		"105",
		"106",
		"107"
	};
	Vector permisos = new Vector();
	for(int i=0;i<idPermisos.length;i++){
		if(request.getParameter(idPermisos[i]) != null){
			ObjPermiso objPermiso = new ObjPermiso();
				objPermiso.setIdAdministrador(idUsuario);
				objPermiso.setIdHerramienta(Integer.parseInt(idPermisos[i]));
				objPermiso.setTipo(1);
				permisos.add(objPermiso);
		}
	}
	new sis.ejb.AccesoEJB().inicializaEjbPermisos().insertaPermisos(idUsuario,permisos);
%>

<jsp:forward page="../usuarios/administracionUsuarios1.jsp"></jsp:forward>

<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
