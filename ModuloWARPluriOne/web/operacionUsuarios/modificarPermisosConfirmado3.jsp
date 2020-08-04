<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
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
		"107",
                "108",
                //"109",
                "110",
                "111",
                "112",
                "113",
                "114",
                "115",
                "116",
                "117",
                "118",
                "119",
                "120",
                "121",
                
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
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),30,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),"SP");
%>

<jsp:forward page="../operacionUsuarios/administracionUsuarios3.jsp"></jsp:forward>

<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
