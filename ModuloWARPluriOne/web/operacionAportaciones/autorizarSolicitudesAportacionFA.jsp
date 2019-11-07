<%@page import="sis.ser.AportacionBatchListener"%>
<%@page import="sis.ser.AportacionBatchListenerPagos"%>
<%@page import="sis.ser.AportacionBatchListenerCargaInicial"%>
<%@page import="sis.neg.NegConstantes"%>
<%@page import="java.util.Date"%>
<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="sis.obj.ObjArchivoAportacion"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.ejb.EjbAportacionRemote"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page import="sis.obj.ObjGrupo"%>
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
<%    
    int idArchivo = Integer.parseInt(request.getParameter("idA"));
    long fechaAportacion = HerramientasFecha.convierteCadenaALong(request.getParameter("fechaAportacion"));

    String tipo = "aportacion";
    String textoTitulo = "APORTACION";
    String textoDescripcion = "las solicitudes de aportación";
    
    new sis.ejb.AccesoEJB().inicializaEjbAportacion().enviarSolicitudesAportacionAProcesamiento(objGrupo.getIdGrupo(), idArchivo, fechaAportacion);
    
    if(request.getParameter("tipoSolicitud")!=null){
        tipo = request.getParameter("tipoSolicitud");
            System.out.println("Autorizando solicitudes de aportacion, archivo: "+idArchivo+", tipo="+tipo+", fechaAportacion="+fechaAportacion);
        if(tipo.equals("carga_inicial")){
            textoTitulo = "CARGA INICIAL";
            textoDescripcion = "las solicitudes de carga inicial";
            AportacionBatchListenerCargaInicial ablci = new AportacionBatchListenerCargaInicial();
            Thread t = new Thread(ablci);
            t.start();
        }else if(tipo.equals("pagos")){
            textoTitulo = "PAGO";
            textoDescripcion = "las solicitudes de pago";
            AportacionBatchListenerPagos ablpi = new AportacionBatchListenerPagos();
            Thread t = new Thread(ablpi);
            t.start();
        } else {
             AportacionBatchListener ablai = new AportacionBatchListener();
            Thread t = new Thread(ablai);
            t.start();
        }
    }
%>
<BR><BR>
<CENTER>
        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AUTORIZAR SOLICITUDES DE <%=textoTitulo%></B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Se han autorizado <%=textoDescripcion%>.</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Durante las próximas horas se estará haciendo el análisis de la información.</TD>
                    </TR>
                    </TABLE>
                </CENTER>
                <BR>
                </TD>
                </TR>
            </TABLE>
    </CENTER>

    <%@ include file="../operacion/base.jsp" %>
