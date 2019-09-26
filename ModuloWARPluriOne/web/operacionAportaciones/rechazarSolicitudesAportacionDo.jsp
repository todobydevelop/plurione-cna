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
     ObjArchivoAportacion objArchivo = new ObjArchivoAportacion();
     
    new sis.ejb.AccesoEJB().inicializaEjbAportacion().actualizarSolicitudesAportacion(objGrupo.getIdGrupo(), idArchivo,NegConstantes.SolicitudAportacion.ARCHIVO_RECHAZADO);

%>
<BR><BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RECHAZAR SOLICITUDES DE APORTACION</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD CLASS="campo" BGCOLOR="#C9E0ED">Se han rechazado las aportaciones de la solicitud seleccionada.</TD>
                </TR>
            </TABLE>
        </CENTER>
        <BR>
        </TD>
        </TR>
    </TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>

