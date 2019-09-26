<%@page import="sis.ejb.EjbPrestamos"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.ejb.AccesoEJB" session="true"%>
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
<%    String fechaPrestamo = request.getParameter("fecha");

    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(), plan);
    if (fechaPrestamo == null) {
        fechaPrestamo = HerramientasFecha.convierteLongACadenaCorta(fechaUltimoCalculoLong);

    }
    long fecha = HerramientasFecha.convierteCadenaCortaALongReal(fechaPrestamo);
    if (fecha < fechaUltimoCalculoLong) {
        fecha = fechaUltimoCalculoLong;
    }
    String lista0[] = request.getParameterValues("lista");

    if (lista0 != null) {
        Vector aprobadas = new Vector();
        Vector rechazadas = new Vector();
        Vector participantesRechazadas = new Vector();
        Vector pendientes = new Vector();
        Vector participantesPendientes = new Vector();
        Vector idParticipantes = new Vector();
        for (int i = 0; i < lista0.length; i++) {
            int j = Integer.parseInt(lista0[i].split("_")[2]);
            int estatus = Integer.parseInt(request.getParameter("estatus" + j));

            ObjPrestamo prestamo = new ObjPrestamo();
            ObjParticipante objParticipante = new ObjParticipante();
            objParticipante.setClave(request.getParameter("clave" + j));
            objParticipante.setNombre(request.getParameter("nombre" + j));
            objParticipante.setIdParticipante(Integer.parseInt(request.getParameter("idParticipante" + j)));
            prestamo.setIdPrestamo(Integer.parseInt(request.getParameter("idPrestamo" + j)));
            prestamo.setFolio(Integer.parseInt(request.getParameter("folio" + j)));
            prestamo.setFecha(fecha + i);

            if (request.getParameter("motivos" + j) != null) {
                prestamo.setMotivo(request.getParameter("motivos" + j));
            }else{
               /* if(((request.getParameter("estatus" + j)).equals("3")))
                    prestamo.setMotivo("Rechazado");        */        
            }
            if (request.getParameter("descTipo" + j) != null) {
                prestamo.setIdDescripcion(Integer.parseInt(request.getParameter("descTipo" + j)));
            }
            if (request.getParameter("comision" + j) != null) {
                prestamo.setComision(Double.parseDouble(request.getParameter("comision" + j)));
            }
            if (request.getParameter("formaDeDeposito" + j) != null) {
                prestamo.setFormaDeposito(request.getParameter("formaDeDeposito" + j));
            }
            if (request.getParameter("fechaSolicitud" + j) != null) {
                prestamo.setFechaSolicitud(Long.parseLong(request.getParameter("fechaSolicitud" + j)));
            }
            if (request.getParameter("monto" + j) != null) {
                prestamo.setMonto(Double.parseDouble(request.getParameter("monto" + j)));
            }
            if (request.getParameter("tasa" + j) != null) {
                prestamo.setTasa(Double.parseDouble(request.getParameter("tasa" + j)));
            }
            if (request.getParameter("numeroDePagos" + j) != null) {
                prestamo.setNumeroDePagos(request.getParameter("numeroDePagos" + j));
            }
            if (request.getParameter("estatus" + j) != null) {
                prestamo.setEstatus(estatus);
            }
            prestamo.setFecha(Long.parseLong(lista0[i].split("_")[1]));
            prestamo.setIdCuenta(Integer.parseInt(lista0[i].split("_")[0]));

            if (estatus == NegConstantes.SolicitudPrestamos.APROBADA) {
                aprobadas.addElement(prestamo);
                idParticipantes.addElement("" + lista0[i].split("_")[0]);
            } else if (estatus == NegConstantes.SolicitudPrestamos.RECHAZADA) {//agregar aqui el motivo default
                if (request.getParameter("motivos" + j) == null) {
                prestamo.setMotivo("Rechazado");
                }
                rechazadas.addElement(prestamo);
                participantesRechazadas.addElement(objParticipante);
            } else if (estatus == NegConstantes.SolicitudPrestamos.PENDIENTE) {
                pendientes.addElement(prestamo);
                participantesPendientes.addElement(objParticipante);
            }

            //if(estatus == NegConstantes.SolicitudPrestamos.APROBADA||estatus == NegConstantes.SolicitudPrestamos.RECHAZADA){
            //ObjAutorizacionPrestamos objAutPrestamosAux = new ObjAutorizacionPrestamos();
            //objAutPrestamosAux.setIdPrestamo(prestamo.getIdPrestamo());
            //objAutPrestamosAux.setFecha(fecha);
            //objAutPrestamosAux.setIdUsuarioCliente(objUsuario.getIdUsuario());
            //objAutPrestamosAux.setMotivo(mot);
            //boolean datosInsertados=new sis.ejb.AccesoEJB().inicializaEjbPrestamos().insertarAutorizacionPrestamos(objAutPrestamosAux);
            //}
        }

        Vector partcicipantes = new Vector();
        List validos = new Vector();
        List noValidos = new Vector();

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String autorizar = (String) parametros.get("254");

        if (aprobadas != null && aprobadas.size() > 0) {
            NegPrestamos negPrestamos = new NegPrestamos();
            Map validaPrestamo = new Hashtable();

            partcicipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesSeleccionadaPorId(idParticipantes, objGrupo.getIdGrupo());

            validaPrestamo = negPrestamos.validaParticipantes(partcicipantes, objGrupo.getIdGrupo(), plan, fecha);
            validos = (List) validaPrestamo.get("validos");
            noValidos = (List) validaPrestamo.get("noValidos");
        }

        String cadTipo = null;
        String encabezado = "Tasa %";
        if (HerramientasStrings.contains(NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))], "fija")) {
            cadTipo = NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))] + " - " + (String) parametros.get("49");
            if ("Interés Diferente por Préstamo".equals((String) parametros.get("49"))) {
                encabezado = "Interés";
            }
        } else {
            cadTipo = NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))];
        }
        if (HerramientasStrings.contains(NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))], "Monto por préstamo por anticipado")) {
            encabezado = "Monto Interes";
        }
        int id = 0, numDePagos = 0;
        NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
%>
<br />
<br />
<form name="verificaSolicitudesParticipantes" id="verificaSolicitudesParticipantes" method="post" action="verificaPrestamosPorSolicitud.jsp?plan=<%=planUtilizado%>&autorizar=<%=autorizar%>" class="verificaListaParticipantesPrestamo" >
    <TABLE width="80%" BGCOLOR="#0089CF" >
        <TR><TD class="Subseccion" >&nbsp;&nbsp;<B>PRESTAMOS <%= cadTipo.toUpperCase()%></B></TD></TR>
        <TR>
            <TD ALIGN="center" >
                <TABLE  WIDTH="100%"BGCOLOR="#FFFFFF" >
                    <input type="hidden" name="fechaPrestamo" value="<%= HerramientasFecha.convierteLongACadenaCorta(fecha)%>">
                    <%if (validos.size() > 0) {%>
                    <TR>
                        <TD CLASS="titulonota" align="center" colspan="8">Participantes aceptados v&aacute;lidos</TD>
                    </TR>
                    <TR><TD COLSPAN="8">&nbsp;</TD></TR>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre participante ACEP</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Folio</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=encabezado%></TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                            <%if (((String) parametros.get("40")).equals("11")) {%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                            <%}%>
                    </TR>
                    <input type="hidden" value="<%=validos.size()%>" name="numParticipantesAceptados"/>
                    <%	boolean style = false;
                        for (int i = 0; i < validos.size(); i++) {
                            ObjParticipanteDescripcion objParticipanteDescripcion = (ObjParticipanteDescripcion) validos.get(i);
                            ObjParticipante objParticipante = objParticipanteDescripcion.getObjParticipante();
                            String estilo = ((style = !style) ? "tabla2textoa" : "tabla2textob");
                            ObjPrestamo prestamo = (ObjPrestamo) aprobadas.get(i);
                    %>
                    <TR CLASS="<%=estilo%>">
                        <TD><%=objParticipante.getNombre()%></TD>
                    <input type="hidden" value="<%=objParticipante.getIdParticipante()%>" name="idParticipante<%=i%>" />
                    <input type="hidden" value="<%=objParticipante.getClave()%>" name="clave<%=i%>" /> 
                    <input type="hidden" value="<%=prestamo.getIdPrestamo()%>" name="idPrestamo<%=i%>" />
                    <input type="hidden" value="<%=fechaPrestamo%>" name="fecha<%=i%>" />
                    <input type="hidden" name="fechaSolicitud<%=i%>" value="<%=prestamo.getFechaSolicitud()%>">
                    <input type="hidden" name="lista" value="<%=objParticipante.getIdParticipante() + "_" + prestamo.getFecha() + "_" + id%>"/>
                    <input type="hidden" value="<%= NegConstantes.SolicitudPrestamos.APROBADA%>" name="estatus<%=id%>" />
                    <td>
                        <%= HerramientasFecha.convierteLongACadenaCorta(fecha)%>
                    </td>
                    <TD><%=prestamo.getIdPrestamo()%></TD>
                    <TD><%=prestamo.getFolio()%></TD>
                    <td align="right">
                        <input type="hidden" id="monto<%=i%>" name="monto<%=i%>" value="<%= prestamo.getMonto()%>" />
                        <%= prestamo.getMonto()%>
                    </td>
                    <TD align="center">
                        <input type="hidden" id="tasa<%=i%>" name="tasa<%=i%>" value="<%= prestamo.getTasa()%>" />
                        <%= prestamo.getTasa()%>
                    </TD>
                    <TD align="center">
                        <input type="hidden" id="comision<%=i%>" name="comision<%=i%>" value="<%= prestamo.getComision()%>" />
                        <%= prestamo.getComision()%>
                    </TD>
                    <TD  align="center">
                        <%if (((String) parametros.get("40")).equals("10")) {

                                try {
                                    numDePagos = Integer.parseInt(prestamo.getNumeroDePagos());
                                    numDePagos--;
                                } catch (Exception e) {
                                    numDePagos = 0;
                                }
                        %>
                        <%=numDePagos%>
                        <%} else {%>
                        <%= prestamo.getNumeroDePagos()%>
                        <%}%>
                    </TD>
                    <TD align="center">
                        <%= prestamo.getFormaDeposito()%>
                    </TD>
                    <%if (((String) parametros.get("40")).equals("11")) {
                    %>
                    <TD align="center"><%=negPrestamos.obtenValorIdDescripcion(prestamo.getIdDescripcion())%></TD>
                        <%}%>

        </TR>
        <%
                }
            }
            if (noValidos.size() > 0) {
        %>

        <TR>
            <TD align="center" colspan="8">&nbsp;</TD>
        </TR>
        <TR>
            <TD CLASS="titulonota"  align="center" colspan="8">Participantes que no pueden solicitar pr&eacute;stamo.</TD>
        </TR>
        <TR><TD COLSPAN="8">&nbsp;</TD></TR>
        <TR>
            <TD align="center" colspan="2" class="Subseccion">Nombre participante</TD>
            <TD align="center" colspan="6" class="Subseccion">Causa</TD>
        </TR>
        <%	for (int i = 0; i < noValidos.size(); i++) {
                ObjParticipanteDescripcion objParticipanteDescripcion = (ObjParticipanteDescripcion) noValidos.get(i);
                ObjParticipante objParticipante = objParticipanteDescripcion.getObjParticipante();
                String estilo = i % 2 == 0 ? "tabla2textoa" : "tabla2textob";
        %>
        <TR CLASS="<%=estilo%>">
            <TD colspan="2"><%=objParticipante.getNombre()%></TD>
            <TD align="center" colspan="6" ><%=objParticipanteDescripcion.getDescripcion()%></TD>
        </TR>

        <%}
            }
            if (rechazadas.size() > 0) {
        %>  
        <input type="hidden" value="<%=rechazadas.size()%>" name="numParticipantesRechazados"/>
        <TR>
            <TD align="center" colspan="8">&nbsp;</TD>
        </TR>
        <TR>
            <TD CLASS="titulonota" align="center" colspan="8">Participantes a los que se les ha rechazado el pr&eacute;stamo.<BR>IMPORTANTE (Al aplicarse no se recuperan estas solicitudes.)</TD>
        </TR>
        <TR><TD COLSPAN="8">&nbsp;</TD></TR>
        <TR>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre participante RECH</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Folio</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=encabezado%></TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                <%if (((String) parametros.get("40")).equals("11")) {%>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                <%}%>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Motivo del rechazo</TD>
        </TR>
        <%	boolean style = false;

            for (int i = 0; i < rechazadas.size(); i++) {
                ObjParticipante objParticipante = (ObjParticipante) participantesRechazadas.get(i);
                id++;
                String estilo = ((style = !style) ? "tabla2textoa" : "tabla2textob");
                ObjPrestamo prestamo = (ObjPrestamo) rechazadas.get(i);
        %>
        <TR CLASS="<%=estilo%>">
        <input type="hidden" value="<%=objParticipante.getIdParticipante()%>" name="idParticipanteR<%=i%>" />
        <input type="hidden" name="fechaSolicitudR<%=i%>" value="<%=prestamo.getFechaSolicitud()%>">
        <input type="hidden" value="<%=fechaPrestamo%>" name="fechaR<%=i%>" />                                                      
        <TD><%=objParticipante.getNombre()%>

            <input type="hidden" value="<%= NegConstantes.SolicitudPrestamos.RECHAZADA%>" name="estatus<%=id%>" />
        </TD>
        <td>
            <%= HerramientasFecha.convierteLongACadenaCorta(fecha)%>
        </td>
        <TD>
            <input type="hidden" value="<%= prestamo.getIdPrestamo()%>" name="idPrestamoR<%=i%>"  />
            <%=prestamo.getIdPrestamo()%>
        </TD>
        <TD><%=prestamo.getFolio()%></TD>
        <td align="right">
            <%= prestamo.getMonto()%>
        </td>
        <TD align="center">
            <input type="hidden" id="tasa<%=id%>" name="tasa<%=id%>" value="<%= prestamo.getTasa()%>" />
            <%= prestamo.getTasa()%>
        </TD>
        <TD align="center">
            <%= prestamo.getComision()%>
        </TD>
        <TD  align="center">
            <%if (((String) parametros.get("40")).equals("10")) {

                    try {
                        numDePagos = Integer.parseInt(prestamo.getNumeroDePagos());
                        numDePagos--;
                    } catch (Exception e) {
                        numDePagos = 0;
                    }
            %>
            <%=numDePagos%>
            <%} else {%>
            <%= prestamo.getNumeroDePagos()%>
            <%}%>
        </TD>
        <TD align="center">
            <%= prestamo.getFormaDeposito()%>
        </TD>
        <%if (((String) parametros.get("40")).equals("11")) {
        %>

        <TD align="center"><%=negPrestamos.obtenValorIdDescripcion(prestamo.getIdDescripcion())%></TD>
            <%}%>
        <TD>
            <input type="hidden" value="<%= prestamo.getMotivo()%>" name="MotivosR<%=i%>" />
            <%= prestamo.getMotivo()%>
        </TD>

        </TR>
        <%
                }
            }
            if (pendientes.size() > 0) {
        %>
        <TR>
            <TD align="center" colspan="8">&nbsp;</TD>
        </TR>
        <TR>
            <TD CLASS="titulonota" align="center" colspan="8">Participantes a los que se les dejar&aacute; pendiente el pr&eacute;stamo.</TD>
        </TR>
        <TR><TD COLSPAN="8">&nbsp;</TD></TR>
        <TR>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante PENDI</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Folio</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=encabezado%></TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                <%if (((String) parametros.get("40")).equals("11")) {%>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                <%}%>
        </TR>
        <%	boolean style = false;
            for (int i = 0; i < pendientes.size(); i++) {
                String estilo = ((style = !style) ? "tabla2textoa" : "tabla2textob");
                ObjPrestamo prestamo = (ObjPrestamo) pendientes.get(i);
                ObjParticipante objParticipante = (ObjParticipante) participantesPendientes.get(i);
        %>
        <TR CLASS="<%=estilo%>">
            <TD><%=objParticipante.getNombre()%></TD>
            <td>
                <%= HerramientasFecha.convierteLongACadenaCorta(fecha)%>
            </td>
            <TD><%=prestamo.getIdPrestamo()%></TD>
            <TD><%=prestamo.getFolio()%></TD>
            <td align="right">
                <%= prestamo.getMonto()%>
            </td>
            <TD align="center">
                <%= prestamo.getTasa()%>
            </TD>
            <TD align="center">
                <%= prestamo.getComision()%></TD>
            <TD  align="center">
                <%if (((String) parametros.get("40")).equals("10")) {

                        try {
                            numDePagos = Integer.parseInt(prestamo.getNumeroDePagos());
                            numDePagos--;
                        } catch (Exception e) {
                            numDePagos = 0;
                        }
                %>
                <%=numDePagos%>
                <%} else {%>
                <%= prestamo.getNumeroDePagos()%>
                <%}%>
            </TD>
            <TD align="center">
                <%= prestamo.getFormaDeposito()%>
            </TD>
            <%if (((String) parametros.get("40")).equals("11")) {%>
            <TD align="center"><%=negPrestamos.obtenValorIdDescripcion(prestamo.getIdDescripcion())%></TD>
                <%}%>
                <%}%>
        </TR>
        <%
            }
        %>
        <TR>
            <TD COLSPAN="7" ALIGN="center">
                <%if (validos.size() > 0 || rechazadas.size() > 0) {%>
                <A HREF="javascript:document.verificaSolicitudesParticipantes.submit();"><img src="../imagenes/botonAplicar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
                    <%}%>
                <A HREF="solicitudesParticipantes.jsp?plan=<%=planUtilizado%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
            </TD>
        </TR>
    </TABLE>
</TD>
</TR>
</TABLE>
</form>
<%
    }%>
<%@ include file="../clientes/base.jsp" %>