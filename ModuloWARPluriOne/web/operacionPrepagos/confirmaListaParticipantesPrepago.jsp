<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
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
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
String nombreArchivo = request.getParameter("nombreArchivo");
    Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
    long hi = new Date().getTime();

    int numeroParticipantesN = 0;
    int numeroParticipantesE = 0;
    int numeroParticipantesSP = 0;

    if (request.getParameter("numeroParticipantesN") != null) {
        numeroParticipantesN = Integer.parseInt(request.getParameter("numeroParticipantesN"));
    }
    if (request.getParameter("numeroParticipantesE") != null) {
        numeroParticipantesE = Integer.parseInt(request.getParameter("numeroParticipantesE"));
    }
    if (request.getParameter("numeroParticipantesSP") != null) {
        numeroParticipantesSP = Integer.parseInt(request.getParameter("numeroParticipantesSP"));
    }

    String descripcion = "";

    Vector participantesSP = new Vector();
    Vector participantesE = new Vector();
    Vector participantesN = new Vector();

    double prAc = 0;
    long fecha = 0;
    fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));
    for (int i = 0; i < numeroParticipantesSP; i++) {// SP SIGNIFICA SIN PRESTAMO
        String montoCapital = request.getParameter("montoSPCapital" + i);
        String montoIntereses = request.getParameter("montoSPIntereses" + i);
        String idCuenta = request.getParameter("idCuentaSP" + i);
        String idReferencia = request.getParameter("idReferenciaSP" + i);
        String saldoPrestamo = request.getParameter("saldoPrestamoSP" + i);
        if (montoCapital.equals("")) {
            montoCapital = "0.0";
        }
        if (montoIntereses.equals("")) {
            montoIntereses = "0.0";
        }

        ObjPrepago objPrepago = new ObjPrepago();
        objPrepago.setIdGrupo(objGrupo.getIdGrupo());
        objPrepago.setIdCuenta(Integer.parseInt(idCuenta));
        objPrepago.setFecha(fecha);
        objPrepago.setMontoCapital(Double.parseDouble(montoCapital));
        objPrepago.setMontoIntereses(Double.parseDouble(montoIntereses));
        objPrepago.setSaldoPrestamo(Double.parseDouble(saldoPrestamo));
        if (idReferencia != null) {
            objPrepago.setIdReferencia(Integer.parseInt(idReferencia));
        } else {
            objPrepago.setIdReferencia(0);
        }
        participantesSP.addElement(objPrepago);
        prAc += objPrepago.getMontoCapital() + objPrepago.getMontoIntereses();
        descripcion += "claveParticipante[" + objPrepago.getClaveParticipante() + "]=Monto Capital:" + objPrepago.getMontoCapital() + ",Monto Intereses:" + objPrepago.getMontoIntereses() + ", ";
    }

    for (int i = 0; i < numeroParticipantesE; i++) {// E SIGNIFICA PAGO EXCEDIDO
        String montoCapital = request.getParameter("montoECapital" + i);
        String montoIntereses = request.getParameter("montoEIntereses" + i);
        String idCuenta = request.getParameter("idCuentaE" + i);
        String idReferencia = request.getParameter("idReferenciaE" + i);
        String saldoPrestamo = request.getParameter("saldoPrestamoE" + i);
        if (montoCapital.equals("")) {
            montoCapital = "0.0";
        }
        if (montoIntereses.equals("")) {
            montoIntereses = "0.0";
        }

        ObjPrepago objPrepago = new ObjPrepago();
        objPrepago.setIdGrupo(objGrupo.getIdGrupo());
        objPrepago.setIdCuenta(Integer.parseInt(idCuenta));
        objPrepago.setFecha(fecha);
        objPrepago.setMontoCapital(Double.parseDouble(montoCapital));
        objPrepago.setMontoIntereses(Double.parseDouble(montoIntereses));
        objPrepago.setSaldoPrestamo(Double.parseDouble(saldoPrestamo));

        if (idReferencia != null) {
            objPrepago.setIdReferencia(Integer.parseInt(idReferencia));
        } else {
            objPrepago.setIdReferencia(0);
        }
        participantesE.addElement(objPrepago);
        prAc += objPrepago.getMontoCapital() + objPrepago.getMontoIntereses();
        descripcion += "claveParticipante[" + objPrepago.getClaveParticipante() + "]=Monto Capital:" + objPrepago.getMontoCapital() + ",Monto Intereses:" + objPrepago.getMontoIntereses() + ", ";
    }

    for (int i = 0; i < numeroParticipantesN; i++) { // N ES PAGO NORMAL
        String montoCapital = request.getParameter("montoNCapital" + i);
        String montoIntereses = request.getParameter("montoNIntereses" + i);
        String idCuenta = request.getParameter("idCuentaN" + i);
        String idReferencia = request.getParameter("idReferenciaN" + i);

        String saldoPrestamo = request.getParameter("saldoPrestamoN" + i);
        if (montoCapital.equals("")) {
            montoCapital = "0.0";
        }
        if (montoIntereses.equals("")) {
            montoIntereses = "0.0";
        }

        ObjPrepago objPrepago = new ObjPrepago();
        objPrepago.setIdGrupo(objGrupo.getIdGrupo());
        objPrepago.setIdCuenta(Integer.parseInt(idCuenta));
        objPrepago.setFecha(fecha);
        objPrepago.setMontoCapital(Double.parseDouble(montoCapital));
        objPrepago.setMontoIntereses(Double.parseDouble(montoIntereses));
        objPrepago.setSaldoPrestamo(Double.parseDouble(saldoPrestamo));
        if (idReferencia != null) {
            objPrepago.setIdReferencia(Integer.parseInt(idReferencia));
        } else {
            objPrepago.setIdReferencia(0);
        }
        participantesN.addElement(objPrepago);
        prAc += objPrepago.getMontoCapital() + objPrepago.getMontoIntereses();
        descripcion += "claveParticipante[" + objPrepago.getClaveParticipante() + "]=Monto Capital:" + objPrepago.getMontoCapital() + ",Monto Intereses:" + objPrepago.getMontoIntereses() + ", ";
    }

    if (numeroParticipantesSP > 0) {
        //System.out.println("1");
        new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosSinPrestamo(participantesSP, objGrupo.getIdGrupo(), plan);
        //MONEXCAMBIOS8 CONDICIÓN DONDE REVISA SI SE MANEJARÁN LOS PAGOS DE PRESTAMOS SEGMENTADOS       
       //MONEXCAMBIOS8 CONDICIÓN DONDE REVISA SI SE MANEJARÁN LOS PAGOS DE PRESTAMOS SEGMENTADOS       
         if (((String)(parametros.get("168"))).equals("Si")) {
            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosComoPagadosEnPrepago(participantesSP);
        } else {
            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosNoIdentificadosComoPagadosEnPrepago(participantesSP);

        }

    }

    if (numeroParticipantesN > 0) {
        //System.out.println("2");
        new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosExcedido(participantesN, objGrupo.getIdGrupo(), plan);
        //MONEXCAMBIOS8 CONDICIÓN DONDE REVISA SI SE MANEJARÁN LOS PAGOS DE PRESTAMOS SEGMENTADOS       
        if (((String)(parametros.get("168"))).equals("Si")) {
            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosComoPagadosEnPrepago(participantesSP);
        } else {
            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosNoIdentificadosComoPagadosEnPrepago(participantesSP);

        }
    }

    if (numeroParticipantesE > 0) {
        //System.out.println("3");
        new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosExcedido(participantesE, objGrupo.getIdGrupo(), plan);
        //MONEXCAMBIOS8 CONDICIÓN DONDE REVISA SI SE MANEJARÁN LOS PAGOS DE PRESTAMOS SEGMENTADOS       
        if (((String)(parametros.get("168"))).equals("Si")) {
            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosComoPagadosEnPrepago(participantesSP);
        } else {
            new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosNoIdentificadosComoPagadosEnPrepago(participantesSP);

        }
    }
    new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo, 1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
    <form name="listaPrestamos" method="post" action="../operacionPrepagos/">
        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PAGOS</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
            <CENTER>
                <%
                    long hf = new Date().getTime();
                    if ((nombreArchivo != null) && (!nombreArchivo.equals(""))) {
                        ///// File nuevoArchivo = new File(nombreArchivo);
                        ///// byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                        /////		  nuevoArchivo.delete();
                        //sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 78, 1, objGrupo.getIdGrupo(),hf, prAc, descripcion, fecha,hi,nuevoArchivo.getName(),archivoEnBytes,plan); //Tipo mov. 78 Operacion. Prepago por Archivo
                    } else {
                        //sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 77, 1, objGrupo.getIdGrupo(),hf, prAc, descripcion, fecha,hi,plan); //Tipo mov. 77 Operacion. Prepago
                    }
                %>
                <BR>
                <TABLE border="0" cellpadding="0" cellspacing="0" width="90%">
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Pago Registrado Correctamente</TD></TR>
                    <TR><TD align="center"><a href="../operacionPrepagos/menuPrepagos.jsp">Regresar</a></TD></TR>
                </TABLE>
            </CENTER>
            <BR>
            </TD>
            </TR>
        </TABLE>
    </form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
