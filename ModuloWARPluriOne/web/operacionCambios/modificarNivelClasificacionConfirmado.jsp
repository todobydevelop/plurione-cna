<%@page contentType="text/html;charset=iso-8859-1" import="sis.obj.*,sis.ejb.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    boolean exitoClasificacion = false;
    String codigo = request.getParameter("codigo");
    String descripcion = request.getParameter("descripcion");
    int id = Integer.parseInt(request.getParameter("id"));
    int idTipoClasificacion = Integer.parseInt(request.getParameter("idTipoClasificacion"));
    int idDependencia = Integer.parseInt(request.getParameter("idDependencia"));

    String validaciones = new sis.neg.NegValidacion().validaCamposClasificacion(codigo,descripcion);
    if(validaciones.equals("") || validaciones == null){
        String codigoTemp = session.getAttribute("codigoTemp").toString();
        if (codigoTemp.equals(codigo)){
            validaciones = "";
        }else{
            validaciones = ejbGruposRemote.verificaCodigoClasificacionXSegmento(objGrupo.getIdGrupo(),idTipoClasificacion,idDependencia,codigo);
        }
    if(validaciones.equals("") || validaciones == null){
        ObjClasificacion objClasificacionAux = new ObjClasificacion();
        objClasificacionAux.setId(id);
        objClasificacionAux.setCodigo(codigo);
        objClasificacionAux.setDescripcion(descripcion);
        exitoClasificacion = ejbGruposRemote.modificarClasificacion(objClasificacionAux);
%>
<BR><BR>
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR NIVEL CLASIFICACION</B></TD></TR>
    <TR align="center">
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR align="center"><TD>
            <%if (exitoClasificacion){%>
                <jsp:forward page="definirClasificacion.jsp"></jsp:forward>
            <%}else{%>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR align="center">
                        <TD CLASS="instruccion" BGCOLOR="#DDDDDD" align="center">NO se modifico la Clasificacion!</TD>
                    </TR>
                </TABLE>
            <%}%>
                </TD></TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD align="center"><A HREF="definirClasificacion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
    <%}else{%>
        <jsp:forward page="modificarNivelClasificacion.jsp"><jsp:param name="mensaje" value="<%=validaciones%>"/></jsp:forward>
    <%}}else{%>
        <jsp:forward page="modificarNivelClasificacion.jsp"><jsp:param name="mensaje" value="<%=validaciones%>"/></jsp:forward>
    <%}%>
<BR><BR>
<%@ include file="../operacion/base.jsp" %>
