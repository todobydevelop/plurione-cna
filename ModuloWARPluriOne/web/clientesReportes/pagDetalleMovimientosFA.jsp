<%@ page language="java" import="sis.obj.*,sis.ejb.*,java.util.*,java.text.*,sis.neg.*" errorPage="" %>
<%

    ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    if(request.getParameter("idGrupo")!=null){
        objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }

    int idUsuario = 0;
    if(request.getParameter("idUsuario") != null)
    idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
    
    String plan = "";
    if(session.getAttribute("plan") != null){
        plan = (String) session.getAttribute("plan");
    }else{
        plan = (String) request.getParameter("plan");
    }

    String parametros185 = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(),185);
    
    if(null != session.getAttribute("PatronClasificacion")){ %>
        <jsp:forward page="../clientesReportes/pagDetalleMovimientosFA_norm.jsp"></jsp:forward>
    <%
    }else{
    if(parametros185.equals("Si")){
    %>
        <jsp:forward page="../clientesReportes/pagDetalleMovimientosFA_seg.jsp"></jsp:forward>
    <%}else{
    %>
        <jsp:forward page="../clientesReportes/pagDetalleMovimientosFA_norm.jsp"></jsp:forward>
    <%}}%>