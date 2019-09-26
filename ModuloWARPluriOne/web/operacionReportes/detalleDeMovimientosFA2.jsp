<%@ page contentType="charset=iso-8859-1" language="java" import="sis.ejb.*,sis.obj.*,java.util.*,java.text.*,sis.neg.*" errorPage="" %>
<%
    ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");

    if(objGrupo!=null&&objUsuario!=null){
        sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
	Hashtable parametros		= epr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        
        //Si la Empresa utiliza Clasificación
        if(((String)parametros.get("185")).equals("Si")){
%>
    <jsp:forward page="../operacionReportes/detalleDeMovimientosFA2_seg.jsp"></jsp:forward>
<%
}else{%>
    <jsp:forward page="../operacionReportes/detalleDeMovimientosFA2_comp.jsp"></jsp:forward>
<%}}%>
        