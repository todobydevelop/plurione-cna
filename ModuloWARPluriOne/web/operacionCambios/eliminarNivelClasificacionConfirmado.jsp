<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    int id = (request.getParameter("id")!=null?Integer.parseInt(request.getParameter("id")):0);
    int idUsuario = (request.getParameter("idUsuario")!=null?Integer.parseInt(request.getParameter("idUsuario")):0);

    boolean exito = false;
    exito = new sis.ejb.AccesoEJB().inicializaEjbGrupos().eliminarNivelClasificacion(objGrupo.getIdGrupo(), id, idUsuario, NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION);
    
    if (exito){
        NegGrupos negGrupos = new NegGrupos();
        negGrupos.eliminarSubNivelesClasificacion(objGrupo.getIdGrupo(), id, idUsuario, NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION);
    }
%>
<BR><BR>
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR NIVEL CLASIFICACION</B></TD></TR>
    <TR align="center">
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR align="center"><TD>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR align="center">
                        <TD CLASS="instruccion" BGCOLOR="#DDDDDD" align="center">Se ha Eliminado la Clasificación Exitosamente!</TD>
                    </TR>
                </TABLE>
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
<BR><BR>
<%@ include file="../operacion/base.jsp" %>
