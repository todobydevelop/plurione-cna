<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");

    String plan = "";
    if (request.getParameter("plan") != null) {
        plan = request.getParameter("plan");
    } else {
        plan = (String) session.getAttribute("plan");
    }

    if (objUsuario != null) {
        ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
        if (request.getParameter("idGrupo") != null) {
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")));
        }
try{
        long fechaInicio = (sis.neg.HerramientasFecha.obtenPrimerDiaMes(new Date())).getTime();
        long fechaFin = (sis.neg.HerramientasFecha.obtenUltimoDiaMes(new Date())).getTime();

        if ((request.getParameter("fechaInicio")) != null) {
            fechaInicio = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaInicio"));
        }
        if ((request.getParameter("fechaFin")) != null) {
            fechaFin = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaFin"));
        }

        Vector listaParticipantes = null;
        ArrayList arrayIds = null;

        String filtroXEstatus = "" + sis.neg.NegConstantes.SolicitudPrestamos.PENDIENTE + "," + sis.neg.NegConstantes.SolicitudPrestamos.APROBADA + "," + sis.neg.NegConstantes.SolicitudPrestamos.RECHAZADA;
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        if (((String) parametros.get("40")).equals("10")) {
            listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerReporteDePrestamosDetalle(objGrupo.getIdGrupo(), fechaInicio, fechaFin, sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE, filtroXEstatus, (String) session.getAttribute("PatronClasificacion"));
        } else {
            if (((String[]) request.getParameterValues("idparticipantesFiltrados")) != null) {
                String[] SarrayIds = (String[]) request.getParameterValues("idparticipantesFiltrados");
                arrayIds = new ArrayList(Arrays.asList(SarrayIds));
                listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerReporteDePrestamos(objGrupo.getIdGrupo(), fechaInicio, fechaFin, sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE, filtroXEstatus, arrayIds, (String) session.getAttribute("PatronClasificacion"));
            } else {
                listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerReporteDePrestamos(objGrupo.getIdGrupo(), fechaInicio, fechaFin, sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE, filtroXEstatus, (String) session.getAttribute("PatronClasificacion"));
            }
        }

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"), url.length());
        url.delete(url.lastIndexOf("/"), url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex", "sistemaFondos");

        //Presentar la Clasificacion
        sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        Hashtable lista = epr.traeDatClasificacionParticipante(objGrupo);

        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbGruposRemote egr = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

        Hashtable codigos = new Hashtable();
        String segmentosS = "";

        int numeroSegmentosS = 0;

        if (!parametros.get("93").equals("No")) {
            segmentosS = (String) parametros.get("93");
            for (int g = 0; g < segmentosS.length(); g++) {
                if (segmentosS.charAt(g) == '1') {
                    numeroSegmentosS++;
                }
            }
        }

        if ("xls".equals(request.getParameter("descarga"))) {
            response.setContentType("application/vnd.ms-excel");
            response.setHeader("Content-Disposition", "attachment; filename=\"reporteDePrestamos.xls\"");
        } else {
            response.setContentType("text/html");
        }

%>
<%if (request.getParameter("descarga") == null) {%>
<link rel="stylesheet" href="../general.css">
<%}%>
<script src="../popcalendar.js" ></script>
<title>Reporte de Prestamos</title>
<%if (request.getParameter("descarga") == null) {%>
<table width="100%" height="1">
    <tr>
        <td>
            <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
        </td>
    </tr>
    <TR>
        <TD width="18%"><IMG src="<%=imagenesurl + "logoPluri.gif"%>"  alt=""></TD>
    </TR>
</table>
<%}%>
<CENTER>
    <BR>
    <form name="reporteDePrestamos" action="" method="POST">
        <%if (request.getParameter("descarga") == null) {%>
        <p class="lista"  style="text-align:center"> Fecha inicio
            <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicio)%>" name="fechaInicio" readonly="readonly" id="fechaInicio">
            <SCRIPT> <!--
                    if (!document.layers) {
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaInicio,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                    }//-->
	</SCRIPT>
	Fecha Fin
    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFin)%>" name="fechaFin" readonly="readonly" id="fechaFin">
                        <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                        }//-->
                        </SCRIPT>
                    </p><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar">
                    <%} else {%>
                    Fecha inicio: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicio)%>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Fecha Fin: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFin)%>
                    <%}%>
                </form>

                <%if (((String) parametros.get("40")).equals("10")) {%>
                <TABLE width="80%" BGCOLOR="#0089CF">
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PRESTAMOS - <%=objGrupo.getNombre()%></B></TD></TR>
                    <TR>
                        <TD BGCOLOR="#FFFFFF">
                    <CENTER>
                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <%if (listaParticipantes.size() > 0) {%>
                            <TR>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No. Folio</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No. de Empleado</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre del Empleado</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Por Nómina</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"># Pagos Nómina</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Liquidación</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
                                    <%if (((String) parametros.get("40")).equals("11")) { %>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de nomina</TD>
                                    <% } %>
                            </TR>
                            <%} else {%>
                            <BR>
                            <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No hay solicitudes de participantes de acuerdo a la Clasificación seleccionada</TD></TR>
                                    <%}%>
                                    <%for (int i = 0; i < listaParticipantes.size(); i++) {
                                            ObjReporteSolicitudesPrestamos orsp = (ObjReporteSolicitudesPrestamos) listaParticipantes.elementAt(i);
                                            ObjPrestamoComplemento oip = (ObjPrestamoComplemento) orsp.getObjPrestamoComplemento();
                                    %>
                            <tr>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i + 1%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(orsp.getFecha()))%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getFolio()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getIdPrestamo()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getClaveParticipante()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getNombreParticipante()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getPorNomina())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=oip.getNumPagosNomina()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getPorLiquidacion())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getEstatus()%></TD>
                                    <%  if (((String) parametros.get("40")).equals("11")) {
                                            int idNomina = 0;
                                            String descNomina = "";
                                            if (lista != null) {
                                                DatClasificacionParticipante idClasifica = null;
                                                idClasifica = (DatClasificacionParticipante) lista.get("" + orsp.getIdParticipante());
                                                if (idClasifica != null) {

                                                    idNomina = idClasifica.getTipoNomina();
                                                    if (idNomina == 1) {
                                                        descNomina = "Semanal";
                                                    } else if (idNomina == 2) {
                                                        descNomina = "Quincenal";
                                                    } else if (idNomina == 3) {
                                                        descNomina = "Mensual";
                                                    } else if (idNomina == 4) {
                                                        descNomina = "Catorcenal";
                                                    }
                                                } else {
                                                    descNomina = (String) parametros.get("5");
                                                }
                                            } else {
                                                descNomina = (String) parametros.get("5");
                                            }
                                            if (descNomina.equals("")) {
                                                descNomina = (String) parametros.get("5");
                                            }
                                            if (descNomina.equals("")) {
                                                descNomina = (String) parametros.get("5");
                                            }

                                    %>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descNomina%></TD>
                                    <% } %>
                            </tr>
                            <%}%>
                        </TABLE>
                    </CENTER>
                    <BR>
                    </TD>
                    </TR>
                </TABLE>
                <%} else {%>

                <TABLE width="80%" BGCOLOR="#0089CF">
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PRESTAMOS - <%=objGrupo.getNombre()%></B></TD></TR>
                    <TR>
                        <TD BGCOLOR="#FFFFFF">
                    <CENTER>
                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <%if (listaParticipantes.size() > 0) {%>
                            <TR>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No. Folio</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No. de Empleado</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre del Empleado</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de Pago</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Periodos</TD>
                                    <%if (((String) parametros.get("40")).equals("11")) { %>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de nomina</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                                    <% } %>
                                    <%if (!((String) parametros.get("93")).equals("No")) {%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Región</TD>
                                    <%if (numeroSegmentosS == 2) {%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Sucursal</TD>
                                    <%}
                            }%>
                            </TR>
                            <%} else {%>
                            <BR>
                            <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No hay solicitudes de participantes de acuerdo a la Clasificación seleccionada</TD></TR>
                                    <%}%>
                                    <%
                                        NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
                                        for (int i = 0; i < listaParticipantes.size(); i++) {
                                            ObjReporteSolicitudesPrestamos orsp = (ObjReporteSolicitudesPrestamos) listaParticipantes.elementAt(i);

                                            //Clasificacion
                                            ObjSaldosMovimientosFA osmfaST = new ObjSaldosMovimientosFA();
                                            osmfaST = new sis.neg.NegReporteFiniquito().obtenerInformacionClasificacion(parametros, objGrupo.getIdGrupo(), plan, orsp.getIdParticipante(), emr);

                                            if (((String) parametros.get("185")).equals("Si")) {
                                                codigos = egr.obtenerEtiquetasDeCodigo("", objGrupo.getIdGrupo(), numeroSegmentosS, osmfaST);
                                                osmfaST = (ObjSaldosMovimientosFA) codigos.get("osmfaFinal");
                                            }
                                    %>
                            <tr>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i + 1%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(orsp.getFecha()))%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getFolio()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getIdPrestamo()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getClaveParticipante()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getNombreParticipante()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orsp.getMonto())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getFormaDePago()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getEstatus()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orsp.getNumeroDePagos()%></TD>
                                    <%  if (((String) parametros.get("40")).equals("11")) {
                                            int idNomina = 0;
                                            String descNomina = "";
                                            if (lista != null) {
                                                DatClasificacionParticipante idClasifica = null;
                                                idClasifica = (DatClasificacionParticipante) lista.get("" + orsp.getIdParticipante());
                                                if (idClasifica != null) {
                                                    idNomina = idClasifica.getTipoNomina();
                                                    if (idNomina == 1) {
                                                        descNomina = "Semanal";
                                                    } else if (idNomina == 2) {
                                                        descNomina = "Quincenal";
                                                    } else if (idNomina == 3) {
                                                        descNomina = "Mensual";
                                                    } else if (idNomina == 4) {
                                                        descNomina = "Catorcenal";
                                                    }
                                                } else {
                                                    descNomina = (String) parametros.get("5");
                                                }
                                            } else {
                                                descNomina = (String) parametros.get("5");
                                            }
                                            if (descNomina.equals("")) {
                                                descNomina = (String) parametros.get("5");
                                            }
                                    %>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=descNomina%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=negPrestamos.obtenValorIdDescripcion(orsp.getIdDescripcion())%></TD>
                                    <% } %>
                                    <%if (!((String) parametros.get("93")).equals("No")) {%>
                                    <%if (osmfaST.region != null) {%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=osmfaST.getRegion()%></TD>
                                    <%} else {%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"></TD>
                                    <%}%>
                                    <%
                            if (numeroSegmentosS == 2) {
                                if (osmfaST.sucursal != null) {%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=osmfaST.getSucursal()%></TD>
                                    <%} else {%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"></TD>
                                    <%}
                                }
                            }%>
                            </tr>
                            <%}%>
                        </TABLE>
                    </CENTER>
                    <BR>
                    </TD>
                    </TR>
                </TABLE>
                <%}%>
            </CENTER>
            <%}catch(Exception e){
String mensajeDeError = "reporteDePrestamos.jsp";
mensajeDeError+=e.getMessage()+"\n";
StackTraceElement elements[] = e.getStackTrace();
for (int i=0; i<elements.length; i++ ){
    mensajeDeError+=elements[i]+"\n";
}

sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),106,1,objGrupo.getIdGrupo(), new Date().getTime(),-999,mensajeDeError,new Date().getTime(),new Date().getTime(),plan);
%>
    
<TABLE width="60%" BGCOLOR="#0089CF">
    
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE DE PRESTAMOS</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="textoMensaje"><p>Ocurrió un error al mostrar los filtros de clasificación.</p></TD>
                    <!--<%=e.getMessage()%>-->
		</TR>
            </TABLE>
            <BR>
	</TD>
    </TR>
</TABLE>
                <!--
                    <%
                    for (int i=0; i<elements.length; i++ ){
                        StackTraceElement element = elements[i];
                    %>
                    <%=element%>
                    <%}
}
    }//Fin del if de objUsuario%>