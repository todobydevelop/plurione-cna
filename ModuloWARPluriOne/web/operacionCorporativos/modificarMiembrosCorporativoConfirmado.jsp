<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
if(objUsuario != null){
	String idCorporativo = request.getParameter("idCorporativo");
	Vector grupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerTodosLosGrupos();
	Vector permisos = new Vector();
String descripcion="idCorporativo:"+idCorporativo;
	for(int i=0;i<grupos.size();i++){
		ObjGrupo objGrupo = (ObjGrupo)grupos.elementAt(i);
		if(request.getParameter(""+objGrupo.getIdGrupo()) != null){
			ObjRelacionCorporativoGrupo objRelacionCorporativoGrupo = new ObjRelacionCorporativoGrupo();
			objRelacionCorporativoGrupo.setIdCorporativo(Integer.parseInt(idCorporativo));
			objRelacionCorporativoGrupo.setIdGrupo(objGrupo.getIdGrupo());
			permisos.add(objRelacionCorporativoGrupo);
            //System.out.println("objGrupo.getIdGrupo(): " + objGrupo.getIdGrupo());
			descripcion+="grupo:"+objGrupo.getNombre()+",";
		}
	}
	new sis.ejb.AccesoEJB().inicializaEjbRelacionCorporativos().insertaRelaciones(idCorporativo,permisos);
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),42,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),"SP");
%>

<jsp:forward page="../operacionCorporativos/listaCorporativos.jsp"></jsp:forward>
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
