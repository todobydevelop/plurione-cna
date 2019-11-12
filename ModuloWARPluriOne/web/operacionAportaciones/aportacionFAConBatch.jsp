<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%    String mensajeArchivo = request.getParameter("mensajeArchivo");
    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(), plan);
    if (fechaUltimoCalculoLong == 0) {
        fechaUltimoCalculoLong = new Date().getTime();
    }

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String tipoArchivo = (String) parametros.get("59");
    
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
    <form method="POST" action="subirArchivoAportacionFABatch.jsp" enctype="multipart/form-data" name="apo">

        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APORTAR</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <%if (mensajeArchivo != null) {%>
                    <TR>
                        <TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha Aportaci&oacute;n:</TD>
                        <TD BGCOLOR="#C9E0ED">
                            <INPUT type="hidden" value="<%=tipoArchivo%>" name="tipoArchivo">
                            <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaAportacion">
                            <SCRIPT type=""> <!--
                                if (!document.layers) {
                                document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, apo.fechaAportacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Aportaci&oacute;n:</TD>
                        <TD BGCOLOR="#C9E0ED">
                            <select name="tipoArchivoAportacion">
                                <option value="1" selected>Aportación</option>
                                <!--
                                <option value="2">Carga Inicial</option>
                                <option value="3">Pagos</option>
                                -->
                            </select>
                        </TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">Tipo de archivo de Aportaci&oacute;n:</TD>
                        <TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
                    </TR>
                    <%if (((String) parametros.get("165")).equals("Si")) {%>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2"><a href="movimientosInformativos.jsp">Movimientos Informativos</a></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD align="right" BGCOLOR="#C9E0ED"><input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2">&nbsp;</TD>
                    </TR>
                </TABLE>
            </CENTER>
            <BR>
            </TD>
            </TR>
        </TABLE>
    </form>
</CENTER>
<%
    ArrayList  listaAportaciones
            = new sis.ejb.AccesoEJB().inicializaEjbAportacion().traerSolicitudesAportacion(
                    objGrupo.getIdGrupo(),
                    HerramientasFecha.obtenFechaHaceNAnios(System.currentTimeMillis(), 1));
%>

<BR><BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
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
                
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo Total del Archivo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">&nbsp;</TD>
                </TR>
                <%
                     NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");
                    for (int i = 0; i< listaAportaciones.size(); i++) 
                    {
                       
                    ObjArchivoAportacion objArchivoAportacion = (ObjArchivoAportacion) listaAportaciones.get(i);  
                   ObjArchivoAportacion sumaElementos
                                = new sis.ejb.AccesoEJB().inicializaEjbAportacion().sumaTotalArchivoAportacion(objArchivoAportacion.getIdArchivo());
                      
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objArchivoAportacion.getNombreArchivo()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objArchivoAportacion.getNumRegistros()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=HerramientasFecha.convierteLongACadenaCorta(objArchivoAportacion.getFechaAplicacion())%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=NegConstantes.SolicitudAportacion.estatusArchivo[objArchivoAportacion.getEstatus()]%></A></TD>
                  
                      <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=df.format(sumaElementos.getSumaTotal())%></A></TD>
                   <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=NegConstantes.SolicitudAportacion.tiposDeArchivo[sumaElementos.getTipoArchivo()]%></A></TD>
                            <%if (sumaElementos.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_SOLICITUD_APORTACION) {%>
                    <TD BGCOLOR="#C9E0ED" >
                        <%if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE) {%>
                        <A CLASS="lista" HREF="revisarSolicitudesAportacion.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRevisar.gif"/></A>
                        <A CLASS="lista" HREF="rechazarSolicitudesAportacion.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRechazar.gif"/></A>

                        <%} else if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ERROR
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ENPROCESO) {%>
                        <A CLASS="lista" HREF="revisarSolicitudesAportacion.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRevisar.gif"/></A>
                        <%} else {%>&nbsp;<%}%>
                    </TD>
                    <%} else if (sumaElementos.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_CARGA_INICIAL) {%>
                    <TD BGCOLOR="#C9E0ED" >
                        <%if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE) {%>
                        <A CLASS="lista" HREF="revisarCargaInicial.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRevisar.gif"/></A>
                        <A CLASS="lista" HREF="rechazarCargaInicial.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRechazar.gif"/></A>

                        <%} else if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION // MONEXCAMBIOS8 SE AGREGÓ UN NUEVO ESTATUS DE PROCESO
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ERROR
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ENPROCESO ) {%>
                        <A CLASS="lista" HREF="revisarCargaInicial.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRevisar.gif"/></A>
                        <%} else {%>&nbsp;<%}%>
                    </TD>
                    <%} else if (sumaElementos.getTipoArchivo() == NegConstantes.SolicitudAportacion.TIPO_ARCHIVO_PAGOS) {%>
                    <TD BGCOLOR="#C9E0ED" >
                        <%if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_PENDIENTE) {%>
                        <A CLASS="lista" HREF="revisarArchivoPagos.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRevisar.gif"/></A>
                        <A CLASS="lista" HREF="rechazarArchivoPagos.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRechazar.gif"/></A>

                        <%} else if (objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_EN_REVISION
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_APORTADO
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ERROR
                                || objArchivoAportacion.getEstatus() == NegConstantes.SolicitudAportacion.ARCHIVO_ENPROCESO) {%>
                        <A CLASS="lista" HREF="revisarArchivoPagos.jsp?idA=<%=objArchivoAportacion.getIdArchivo()%>"><img src="../imagenes/botonRevisar.gif"/></A>
                        <%} else {%>&nbsp;<%}%>
                    </TD>
                    <%}%>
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
<%@ include file="../operacion/base.jsp" %>