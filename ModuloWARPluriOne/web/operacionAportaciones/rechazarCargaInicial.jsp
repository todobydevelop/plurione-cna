<%@page import="sis.obj.ObjElementoCargaInicial"%>
<%@page import="java.util.HashMap"%>
<%@page import="sis.neg.NegConstantes"%>
<%@page import="java.util.Date"%>
<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="sis.obj.ObjArchivoAportacion"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.ejb.EjbAportacionRemote"%>
<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" session="true" %>
<%
    if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")) {
        request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
    }
    if (((String) session.getAttribute("plan")).equals("2")) {
        request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
    }
%>
<%@ include file="../operacion/menu.jsp" %>
<%    int idArchivo = Integer.parseInt(request.getParameter("idA"));

    EjbAportacionRemote ear = new sis.ejb.AccesoEJB().inicializaEjbAportacion();

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String tipoArchivo = (String) parametros.get("59");

    ObjArchivoAportacion objArchivoAportacion = ear.traerSolicitudAportacion(objGrupo.getIdGrupo(), idArchivo);

%>
<BR><BR>
<CENTER>
    <form method="POST" action="rechazarSolicitudesAportacionDo.jsp" name="apo">

        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RECHAZAR SOLICITUDES DE APORTACION</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <%if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE) {

                    %>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Se rechazará la aportación de </TD>
                        <TD BGCOLOR="#C9E0ED"><%=objArchivoAportacion.getNumRegistros()%> registros</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD align="right" BGCOLOR="#C9E0ED">
                            <INPUT type="hidden" value="<%=idArchivo%>" name="idA">
                            <input type="image" VALUE="Rechazar Archivo" src="../imagenes/botonRechazar.png">
                        </TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD align="center"><A HREF="aportacionFA.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                    </TR>
                    <%}else{%>
                        <TR>
                            <TD CLASS="campo" colspan="2" BGCOLOR="#C9E0ED">Sólamente pueden rechazarse las aportaciones pendientes. Las que no han empezado a procesarse</TD>
                        </TR>
                    <%}%>
                </TABLE>
            </CENTER>
            <BR>
            </TD>
            </TR>
        </TABLE>
    </form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
