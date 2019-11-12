<%@page import="sis.ser.AportacionBatchListener"%>
<%@page import="sis.obj.ObjElementoArchivoAportacion"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="java.util.HashMap"%>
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
<%    int idArchivo = Integer.parseInt(request.getParameter("idA"));

    EjbAportacionRemote ear = new sis.ejb.AccesoEJB().inicializaEjbAportacion();

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String tipoArchivo = (String) parametros.get("59");

    ObjArchivoAportacion objArchivoAportacion = ear.traerSolicitudAportacion(objGrupo.getIdGrupo(), idArchivo);

    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
    <form method="POST" action="autorizarSolicitudesAportacionFA.jsp" name="apo">
        <INPUT type="hidden" value="aportacion" name="tipoSolicitud">
        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REVISAR SOLICITUDES DE APORTACION</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <%if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE) {
                            long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(), plan);
                            if (fechaUltimoCalculoLong == 0) {
                                fechaUltimoCalculoLong = new Date().getTime();
                            }
                    %>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Registros que se revisrán:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=objArchivoAportacion.getNumRegistros()%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha Aportaci&oacute;n:</TD>
                        <TD BGCOLOR="#C9E0ED">
                            <INPUT type="hidden" value="<%=idArchivo%>" name="idA">
                            <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaAportacion">
                            <SCRIPT type=""> <!--
                                if (!document.layers) {
                                document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, apo.fechaAportacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED" align="center" BGCOLOR="#C9E0ED">
                            <input type="image" VALUE="Revisar Archivo" src="../imagenes/botonAportar.png">
                            <A HREF="aportacionFAConBatch.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                        </TD>
                    </TR>
                    <%} else if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION) {
                        HashMap mapAportaciones = ear.traerSolicitudAportacionPorStatus(objGrupo.getIdGrupo(), idArchivo);
                        ObjArchivoAportacion aportacionesPendientes = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_PENDIENTE);
                        ObjArchivoAportacion aportacionesValidadas = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_VALIDADO);
                        ObjArchivoAportacion aportacionesRealizadas = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);
                        ObjArchivoAportacion aportacionesError = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_ERROR);

                        AportacionBatchListener ablai = new AportacionBatchListener();
                        Thread t = new Thread(ablai);
                        t.start();
                    %>
                    <TR>
                        <TD CLASS="campo" colspan="2" BGCOLOR="#C9E0ED">Estas aportaciones se encuentran en proceso.</TD>
                    </TR>
                    <%if (aportacionesPendientes != null && aportacionesPendientes.getNumRegistros() > 0) {

                            int[] elementosAportados = ear.contarElementosAportados(objGrupo.getIdGrupo(), idArchivo);
                            ObjArchivoAportacion sumaElementos = new sis.ejb.AccesoEJB().inicializaEjbAportacion().sumaTotalArchivoAportacion(objArchivoAportacion.getIdArchivo());
                    %>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Registros pendientes de revisión:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=aportacionesPendientes.getNumRegistros()%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes nuevos:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[0]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes que aportan normal:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[1]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes con reingreso:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[2]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes que no aportan:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[3]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Total de aportaciones:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=df.format(sumaElementos.getSumaTotal())%></TD>
                    </TR>
                    <%}%>
                    <%if (aportacionesValidadas != null && aportacionesValidadas.getNumRegistros() > 0) {%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Registros validados pendientes de aportación:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=aportacionesValidadas.getNumRegistros()%></TD>
                    </TR>
                    <%}%>
                    <%if (aportacionesRealizadas != null && aportacionesRealizadas.getNumRegistros() > 0) {%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Registros aportados correctamente:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=aportacionesRealizadas.getNumRegistros()%></TD>
                    </TR>
                    <%}%>
                    <%if (aportacionesError != null && aportacionesError.getNumRegistros() > 0) {%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Registros con error:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=aportacionesError.getNumRegistros()%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED" align="center"><A HREF="aportacionFAConBatch.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                    </TR>
                    <%} else if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO) {
                        HashMap mapAportaciones = ear.traerSolicitudAportacionPorStatus(objGrupo.getIdGrupo(), idArchivo);
                        //ObjArchivoAportacion aportacionesValidadas = new ObjArchivoAportacion();mapAportaciones.get(""+NegConstantes.SolicitudAportacion.ELEMENTO_VALIDADO);
                        ObjArchivoAportacion aportacionesRealizadas = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_APORTADO);
                        ObjArchivoAportacion aportacionesError = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_ERROR);
                    %>
                    <TR>
                        <TD CLASS="campo" colspan="2" BGCOLOR="#C9E0ED">Resultado del proceso de aportaci&oacute;n.</TD>
                    </TR>
                    <%if (aportacionesRealizadas != null && aportacionesRealizadas.getNumRegistros() > 0) {
                            int[] elementosAportados = ear.contarElementosAportadosAntesDeFecha(objGrupo.getIdGrupo(), idArchivo);
                            ObjArchivoAportacion sumaElementos = new sis.ejb.AccesoEJB().inicializaEjbAportacion().sumaTotalArchivoAportacion(objArchivoAportacion.getIdArchivo());
                    %>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes nuevos:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[0]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes que aportan normal:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[1]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes con reingreso:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[2]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Numero de participantes que no aportan:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=elementosAportados[3]%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Total de aportaciones:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=df.format(sumaElementos.getSumaTotal())%></TD>
                    </TR>
                    <%}%>
                    <%if (aportacionesError != null && aportacionesError.getNumRegistros() > 0) {%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Aportaciones con error:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=aportacionesError.getNumRegistros()%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED" align="center"><A HREF="aportacionFAConBatch.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                    </TR>
                    <%} else if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ERROR) {
                        HashMap mapAportaciones = ear.traerSolicitudAportacionPorStatus(objGrupo.getIdGrupo(), idArchivo);
                        ObjArchivoAportacion aportacionesError = (ObjArchivoAportacion) mapAportaciones.get("" + NegConstantes.SolicitudAportacion.ELEMENTO_ERROR);
                        ArrayList elementosConError = ear.traerElementosParaRevisionDeSolicitudAportacion(idArchivo, NegConstantes.SolicitudAportacion.ELEMENTO_ERROR);
                    %>
                    <TR>
                        <TD CLASS="campo" colspan="2" BGCOLOR="#C9E0ED">Resultado del proceso de aportaci&oacute;n.</TD>
                    </TR>
                    <%if (aportacionesError != null && aportacionesError.getNumRegistros() > 0) {%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Aportaciones con error:</TD>
                        <TD BGCOLOR="#C9E0ED"><%=aportacionesError.getNumRegistros()%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo" colspan="2" BGCOLOR="#C9E0ED">&nbsp;</TD>
                    </TR>
                    <%for (int i = 0; i < elementosConError.size(); i++) {
                            ObjElementoArchivoAportacion objElementoArchivoAportacion = (ObjElementoArchivoAportacion) elementosConError.get(i);%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED"><%=objElementoArchivoAportacion.getIdParticipante()%></TD>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED"><%=objElementoArchivoAportacion.getObservaciones()%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo" colspan="2" BGCOLOR="#C9E0ED">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED" align="center"><A HREF="aportacionFAConBatch.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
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
