<%@page import="mx.com.plurione.neg.NegConstantes"%>
<%@page import="mx.com.plurione.neg.HerramientasFecha"%>
<%@page import="mx.com.plurione.obj.ObjArchivoAportacion"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" session="true"%>
<%
    String planUtilizado;
    planUtilizado = request.getParameter("plan");
    String parametrosFlash = (String) session.getAttribute("parametrosMenu");

    if (planUtilizado.equals("1")) {
        request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?" + parametrosFlash);
    } else if (planUtilizado.equals("3")) {
        request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?" + parametrosFlash);
    }
%>
<%@ include file="../clientes/menu.jsp" %>
<%    ArrayList<ObjArchivoAportacion> listaAportaciones = 
        new mx.com.plurione.ejb.AccesoEJB().inicializaEjbAportacion().traerSolicitudesAportacion(
                objGrupo.getIdGrupo(),
                HerramientasFecha.obtenFechaHaceNAnios(System.currentTimeMillis(), 1));

%>
<BR><BR>
<CENTER>

    <TABLE width="80%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APORTACIONES SOLICITADAS</B></TD></TR>
        <TR>
            <TD colspan="2" BGCOLOR="#FFFFFF">
                <BR>
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <%if (listaAportaciones.size() > 0) {%>
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Archivo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Número de participantes</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de solicitud</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
                </TR>
                <%
                    for (ObjArchivoAportacion objArchivoAportacion : listaAportaciones) {
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objArchivoAportacion.getNombreArchivo()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objArchivoAportacion.getNumRegistros()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=HerramientasFecha.convierteLongACadenaCorta(objArchivoAportacion.getFechaAplicacion())%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=NegConstantes.SolicitudAportacion.estatusArchivo[objArchivoAportacion.getEstatus()]%></A></TD>
                </TR>

                <%}
                } else {%>
                <TR>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#">No hay ninguna solicitud de Aportaci&oacute;n</A></TD>
                </TR>
                <%}%>
            </TABLE>
        </CENTER>
        <BR>
        </TD>
        </TR>
    </TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
