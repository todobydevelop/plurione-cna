<%@page import="sis.dat.DatDispersionPres"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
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
<%    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

    int numParticipantesAceptados = 0;
    int numParticipantesRechazados = 0;
    if (null != request.getParameter("numParticipantesAceptados")) {
        numParticipantesAceptados = Integer.parseInt(request.getParameter("numParticipantesAceptados"));
    }
    if (null != request.getParameter("numParticipantesRechazados")) {
        numParticipantesRechazados = Integer.parseInt(request.getParameter("numParticipantesRechazados"));
    }

    sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

    Hashtable cuentasEmpresa = ecr.traerDatosDeCuentas(objGrupo.getIdGrupo(), plan);

    Vector solicitudes = new Vector();
    Vector solicitudesR = new Vector();

    Vector listaClaves = new Vector();
    Hashtable tabla = new Hashtable();

    String tipoLiq = request.getParameter("tipoLiq");
    if (numParticipantesAceptados > 0) {
        if (numParticipantesAceptados > 0) {
            for (int i = 0; i < numParticipantesAceptados; i++) {
                DatDispersionPres datDispersionPres = new DatDispersionPres();
                Vector prestamos = new Vector();
                String monto = request.getParameter("monto" + i);
                String tasa = request.getParameter("tasa" + i);
                String comision = request.getParameter("comision" + i);
                String idParticipante = request.getParameter("idParticipante" + i);
                String idPrestamo = request.getParameter("idPrestamo" + i);
                String motivos = (request.getParameter("motivos" + i)) != null ? request.getParameter("motivos" + i) : "Aceptado";
                String fechaSolicitud = request.getParameter("fechaSolicitud" + i);

                listaClaves.add(request.getParameter("clave" + i));
                //String fechaHoy = request.getParameter("fecha"+i);
                datDispersionPres.setClaveParticipante(request.getParameter("clave" + i));
                datDispersionPres.setMonto(Double.parseDouble(monto));

                //En esta línea se agrega la información de los préstamos en sesión para dispersarlo más adelante en el proceso.
                //Si ya había un valor para ese participante lo acumula.
                if (tabla.get(datDispersionPres.getClaveParticipante()) != null) {
                    DatDispersionPres datDispersionTemp = (DatDispersionPres) tabla.get(datDispersionPres.getClaveParticipante());
                    datDispersionPres.setMonto(Double.parseDouble(monto) + datDispersionTemp.getMonto());
                }
                tabla.put(datDispersionPres.getClaveParticipante(), datDispersionPres);

                ObjPrestamo op = new ObjPrestamo();
                op.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha" + i)) + i);
                op.setFechaSolicitud(Long.parseLong(fechaSolicitud));
                op.setIdCuenta(((ObjCuenta) cuentasEmpresa.get(idParticipante)).getIdCuenta());
                op.setMonto(Double.parseDouble(monto));
                op.setComision(Double.parseDouble(comision));
                op.setTasa(Double.parseDouble(tasa));
                op.setIdPrestamo(Integer.parseInt(idPrestamo));
                prestamos.addElement(op);
                solicitudes.addElement(op);

                ObjAutorizacionPrestamos objAutPrestamosAux = new ObjAutorizacionPrestamos();
                objAutPrestamosAux.setIdPrestamo(Integer.parseInt(idPrestamo));
                objAutPrestamosAux.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha" + i)) + i);

                if (((String) parametros.get("254")).equals("Si")) {
                    boolean datosInsertados = false;
                    if (objUsuario.getNivel_autorizacion() == 1) {
                        objAutPrestamosAux.setIdUsuarioClienteN1(objUsuario.getIdUsuario());
                        objAutPrestamosAux.setEstatusPrestamoN1(1);
                        objAutPrestamosAux.setMotivoN1(motivos);
                        datosInsertados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().insertarAutorizacionPrestamos(objAutPrestamosAux);
                    } else if (objUsuario.getNivel_autorizacion() == 2) {
                        objAutPrestamosAux.setIdUsuarioClienteN2(objUsuario.getIdUsuario());
                        objAutPrestamosAux.setEstatusPrestamoN2(1);
                        objAutPrestamosAux.setMotivoN2(motivos);
                        datosInsertados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().actualizaAutorizacionPrestamosN2(objAutPrestamosAux);
                    } else if (objUsuario.getNivel_autorizacion() == 3) {
                        objAutPrestamosAux.setIdUsuarioClienteN3(objUsuario.getIdUsuario());
                        objAutPrestamosAux.setEstatusPrestamoN3(1);
                        objAutPrestamosAux.setMotivoN3(motivos);

                        datosInsertados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().actualizaAutorizacionPrestamosN3(objAutPrestamosAux);
                        //epr.insertarPrestamosEnMovimientos(prestamos,objGrupo.getIdGrupo(),op.getFecha(),""+plan);
                    }
                } else {
                    //epr.insertarPrestamosEnMovimientos(prestamos,objGrupo.getIdGrupo(),op.getFecha(),""+plan);
                }
            }

            if (((String) parametros.get("254")).equals("Si")) {
                if (objUsuario.getNivel_autorizacion() == 3) {
                    session.setAttribute("tabla", tabla);
                    session.setAttribute("solicitudes", solicitudes);
                    response.sendRedirect(request.getContextPath() + "/clientesReportes/menuCartasDispersionSP.jsp?plan=" + planUtilizado + "&operacion=0&tipoLiq=" + tipoLiq + "&tipo=1&formaIngreso=0&buscar=especifico&formaIngresoReal=1");

                    // Agregado el día 07/07/17
                    // Se deben de agregar los préstamos a movimientos después de terminar el proceso de dispersión, cuando estaba en el proceso de aprobación de préstamos
                    // if (((String) parametros.get("40")).equals("11")) {
                    //     if (solicitudes != null && solicitudes.size() > 0) {
                    //         for(int i=0; i<solicitudes.size(); i++){
                    //             ObjPrestamo objPrestamo = (ObjPrestamo)solicitudes.get(i);
                    //             System.out.println("ÏdPrestamo=" + objPrestamo.getIdPrestamo() + ", idCuenta=" + objPrestamo.getIdCuenta());
                    //         }
                    // Evitando que el préstamo se marque como autorizado. 
                    // TODO: En caso de que se requiera marcarlo como autorizado solamente se descomenta.
                    // long fechaHoy = System.currentTimeMillis();//TODO: Revisar para qué se usa exactamente esta fecha, porque normalmente la saca de uno de los préstamos, pero aquí no aplica.
                    // epr.insertarPrestamosEnMovimientos(solicitudes, objGrupo.getIdGrupo(), fechaHoy, "" + plan);
                    // epr.procesaSolicitudesDePrestamo(solicitudes, sis.neg.NegConstantes.SolicitudPrestamos.APROBADA);
                    //     }
                    // }
                }
            }// else {
            //  epr.procesaSolicitudesDePrestamo(solicitudes, sis.neg.NegConstantes.SolicitudPrestamos.APROBADA);
            //}
        }
    }

    if (numParticipantesRechazados > 0) {
        for (int i = 0; i < numParticipantesRechazados; i++) {
            String idParticipante = request.getParameter("idParticipanteR" + i);
            //String fechaHoy = request.getParameter("fechaR"+i);        
            String fechaSolicitud = request.getParameter("fechaSolicitudR" + i);

            String idPrestamo = request.getParameter("idPrestamoR" + i);

            String motivos = "Rechazado. " + (request.getParameter("MotivosR" + i)) != null ? request.getParameter("MotivosR" + i) : "";

            ObjAutorizacionPrestamos objAutPrestamosAux = new ObjAutorizacionPrestamos();
            objAutPrestamosAux.setIdPrestamo(Integer.parseInt(idPrestamo));
            objAutPrestamosAux.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaR" + i)) + i);
            objAutPrestamosAux.setIdUsuarioClienteN1(objUsuario.getIdUsuario());
            objAutPrestamosAux.setEstatusPrestamoN1(2);
            objAutPrestamosAux.setMotivoN1(motivos);

            ObjPrestamo op = new ObjPrestamo();
            op.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaR" + i)) + i);
            op.setFechaSolicitud(Long.parseLong(fechaSolicitud));
            op.setIdCuenta(((ObjCuenta) cuentasEmpresa.get(idParticipante)).getIdCuenta());
            solicitudesR.addElement(op);

            if (((String) parametros.get("254")).equals("Si")) {
                boolean datosInsertados = false;
                if (objUsuario.getNivel_autorizacion() == 1) {
                    objAutPrestamosAux.setIdUsuarioClienteN1(objUsuario.getIdUsuario());
                    objAutPrestamosAux.setEstatusPrestamoN1(2);
                    objAutPrestamosAux.setMotivoN1(motivos);
                    datosInsertados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().insertarAutorizacionPrestamos(objAutPrestamosAux);
                } else if (objUsuario.getNivel_autorizacion() == 2) {
                    objAutPrestamosAux.setIdUsuarioClienteN2(objUsuario.getIdUsuario());
                    objAutPrestamosAux.setEstatusPrestamoN2(2);
                    objAutPrestamosAux.setMotivoN2(motivos);
                    datosInsertados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().actualizaAutorizacionPrestamosN2(objAutPrestamosAux);
                } else if (objUsuario.getNivel_autorizacion() == 3) {
                    objAutPrestamosAux.setIdUsuarioClienteN3(objUsuario.getIdUsuario());
                    objAutPrestamosAux.setEstatusPrestamoN3(2);
                    objAutPrestamosAux.setMotivoN3(motivos);
                    datosInsertados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().actualizaAutorizacionPrestamosN3(objAutPrestamosAux);
                }
            }
        }
        epr.procesaSolicitudesDePrestamo(solicitudesR, sis.neg.NegConstantes.SolicitudPrestamos.RECHAZADA);
    }
    new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo, 1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
    <TABLE width="80%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITUD DE PRESTAMOS</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
                    <TR><TD class="texto" align="center">El pr&eacute;stamo fue procesado satisfactoriamente.</TD></TR>
                </TABLE>
            </TD>
        </TR>
    </TABLE>
    <BR><BR>
</CENTER>
<%@ include file="../clientes/base.jsp" %>