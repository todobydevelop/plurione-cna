<%@page contentType="text/html;charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String mensaje = (request.getParameter("mensaje")!=null?request.getParameter("mensaje"):"");
    int id = (request.getParameter("id")!=null?Integer.parseInt(request.getParameter("id")):0);
    ObjClasificacion objClasificacion = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaClasificacion(id);
    session.setAttribute("codigoTemp", objClasificacion.getCodigo());
%>
<BR><BR>
<CENTER>
<form method="POST" action="modificarNivelClasificacionConfirmado.jsp" name="definirNivelClasificacion">
<TABLE width="60%" bgcolor="#0089CF">
    <input type="hidden" name="id" value="<%=id%>">
    <input type="hidden" name="idTipoClasificacion" value="<%=objClasificacion.getIdTipoClasificacion()%>">
    <input type="hidden" name="idDependencia" value="<%=objClasificacion.getIdDependencia()%>">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR NIVEL CLASIFICACION</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR align="center">
                    <TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
                </TR>
                <TR><TD colspan="2">
                    <table border="0" width="50%" cellpadding="0" cellspacing="0" align="center">
                    <TR align="center">
                        <TD class="lista">CÓDIGO: </TD><TD><input type="text" name="codigo" value="<%=objClasificacion.getCodigo()%>"></TD>
                    </TR>
                    <TR align="center">
                        <TD class="lista">DESCRIPCIÓN: </TD><TD><input type="text" name="descripcion" value="<%=objClasificacion.getDescripcion()%>"></TD>
                    </TR>
                    </table>
                </TD></TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD colspan="2" align="center"><input type="image" src="../imagenes/botonAplicar.gif" value="aplicar"><A HREF="definirClasificacion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
