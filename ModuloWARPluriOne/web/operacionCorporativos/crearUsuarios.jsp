<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
int idGrupoT = Integer.parseInt(request.getParameter("idGrupoT"));
int planT = Integer.parseInt(request.getParameter("planT"));
new sis.neg.NegClasificacion().crearAccesoRegionesYSucursales(idGrupoT,planT);
%>
<jsp:forward page="../operacionCorporativos/accesoRegiones.jsp">
    <jsp:param name="idGrupoT" value="<%=idGrupoT%>"/>
</jsp:forward>
<%@ include file="../operacion/base.jsp" %>