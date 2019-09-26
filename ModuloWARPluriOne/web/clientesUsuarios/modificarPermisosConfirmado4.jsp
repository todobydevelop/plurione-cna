<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../clientes/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
String descripcion="";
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
                                descripcion+="herramienta:"+objPermiso.getIdHerramienta()+",";
                              }
	}
	new sis.ejb.AccesoEJB().inicializaEjbPermisos().insertaPermisos(idUsuario,permisos);
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),34,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),"SP");
%>

<jsp:forward page="../clientesUsuarios/administracionUsuarios4.jsp"></jsp:forward>
<%}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
