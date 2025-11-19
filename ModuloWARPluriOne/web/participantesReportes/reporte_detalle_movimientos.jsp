<%@page import="
        sis.obj.ObjMovimiento,
        sis.obj.ObjTipoMovimiento,
        sis.neg.NegJWT,
        sis.obj.ObjParticipante,
        sis.neg.HerramientasFormato,
        java.util.Locale,
        java.text.DecimalFormat,
        java.text.NumberFormat,
        sis.neg.HerramientasFecha,
        java.util.Date,
        java.util.Vector,
        java.util.Hashtable,
        io.jsonwebtoken.Claims"%><%@page contentType="application/json" session="true" %>
{
<%
    response.setContentType("application/json");
    response.setHeader("Content-Disposition", "inline");

    String token = request.getParameter("token");
    String plan = request.getParameter("plan");
    if (plan == null) {
        plan = "2";
    }

    if (token != null) {
        long hi = new Date().getTime();

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");

        ObjParticipante objParticipante = null;
        try {
            Claims respuesta = NegJWT.decodeJWT(token);
            objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(respuesta.getSubject(), respuesta.getId());
        } catch (io.jsonwebtoken.MalformedJwtException mje) {
            System.out.println("Token inválido");
        }
        if (objParticipante != null) {
            long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(), plan);

            String fechaEnCalendario = request.getParameter("fechaSeleccionada");
            if (fechaEnCalendario != null) {
                fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            }
            Vector movimientos = new Vector();

            String fechaDesdeLaQueSeCalculanMovimientos = request.getParameter("fecha");
            if(fechaDesdeLaQueSeCalculanMovimientos!=null){
                movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosParticipante().obtenMovimientosParticipante(objParticipante.getIdParticipante(), HerramientasFecha.convierteCadenaALong(fechaDesdeLaQueSeCalculanMovimientos), fechaSeleccionada, plan, "true");
            }else{
                movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosParticipante().obtenMovimientosParticipante(objParticipante.getIdParticipante(), fechaSeleccionada, plan);
            }
            Hashtable tm = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento("1");
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
            String tipoArchivoAportacion = (String) parametros.get("59");
            /**
             * implementacion de multiplan*
             */
            double saldo = 0.0;
            Hashtable clasificacionTipoMovimiento = new Hashtable();
            if (!(plan.equals("2"))) {
                clasificacionTipoMovimiento.put("1001", "+");
                clasificacionTipoMovimiento.put("1002", "+");
                clasificacionTipoMovimiento.put("1003", "+");
                clasificacionTipoMovimiento.put("1005", "+");
                clasificacionTipoMovimiento.put("1006", "+");
                clasificacionTipoMovimiento.put("1007", "-");
                clasificacionTipoMovimiento.put("1008", "-");
                clasificacionTipoMovimiento.put("1009", "-");
                clasificacionTipoMovimiento.put("1011", "+");
                clasificacionTipoMovimiento.put("1012", "+");
                clasificacionTipoMovimiento.put("1014", "-");
                clasificacionTipoMovimiento.put("1016", "-");
                clasificacionTipoMovimiento.put("1017", "-");
                clasificacionTipoMovimiento.put("1018", "+");
                clasificacionTipoMovimiento.put("1019", "+");
                clasificacionTipoMovimiento.put("1020", "+");
                clasificacionTipoMovimiento.put("1021", "+");
                clasificacionTipoMovimiento.put("1022", "+");
                clasificacionTipoMovimiento.put("1023", "-");
                clasificacionTipoMovimiento.put("1024", "-");
                clasificacionTipoMovimiento.put("1030", "-");
                clasificacionTipoMovimiento.put("1031", "-");
                clasificacionTipoMovimiento.put("1032", "-");
                clasificacionTipoMovimiento.put("1033", "-");
                clasificacionTipoMovimiento.put("1034", "-");
                clasificacionTipoMovimiento.put("1029", "-");
                clasificacionTipoMovimiento.put("1025", "+");
                clasificacionTipoMovimiento.put("1026", "+");
                clasificacionTipoMovimiento.put("1027", "+");
                clasificacionTipoMovimiento.put("1028", "+");
            } else {
                clasificacionTipoMovimiento.put("1", "+");
                clasificacionTipoMovimiento.put("2", "+");
                clasificacionTipoMovimiento.put("3", "+");
                clasificacionTipoMovimiento.put("4", "+");
                clasificacionTipoMovimiento.put("5", "+");
                clasificacionTipoMovimiento.put("6", "+");
                clasificacionTipoMovimiento.put("7", "+");
                clasificacionTipoMovimiento.put("8", "+");
                clasificacionTipoMovimiento.put("9", "+");
                clasificacionTipoMovimiento.put("10", "+");
                clasificacionTipoMovimiento.put("13", "+");
                clasificacionTipoMovimiento.put("15", "+");

                clasificacionTipoMovimiento.put("17", "+");
                clasificacionTipoMovimiento.put("18", "+");

                clasificacionTipoMovimiento.put("19", "-");
                clasificacionTipoMovimiento.put("20", "-");
                clasificacionTipoMovimiento.put("21", "-");
                clasificacionTipoMovimiento.put("22", "-");
                clasificacionTipoMovimiento.put("23", "-");
                clasificacionTipoMovimiento.put("24", "-");
                clasificacionTipoMovimiento.put("25", "-");
            }
            
            Hashtable <Integer, String> variablesPorTipo = new Hashtable <Integer, String>();
            if (!(plan.equals("2"))) {
                variablesPorTipo.put(1001, "apoEmpresa");
                variablesPorTipo.put(1002, "apoEmpleado");
                variablesPorTipo.put(1003, "apoVoluntaria");
                variablesPorTipo.put(1004, "intApoEmpresa ");
                variablesPorTipo.put(1005, "intApoEmpleado");
                variablesPorTipo.put(1006, "intApoVoluntaria");
                variablesPorTipo.put(1007, "prestamo");
                variablesPorTipo.put(1008, "intPrestamo");
                variablesPorTipo.put(1009, "comision");
                variablesPorTipo.put(1011, "movTransito");
                variablesPorTipo.put(1012, "intMovTransito");
                variablesPorTipo.put(1014, "liquidacion");
                variablesPorTipo.put(1016, "retiroEmpresa");
                variablesPorTipo.put(1017, "retiroParticipante");
                variablesPorTipo.put(1018, "prepagoCapital");
                variablesPorTipo.put(1019, "prepagoIntereses");
                variablesPorTipo.put(1020, "pagoExcedido");
                variablesPorTipo.put(1021, "intPagoExcedido");
                variablesPorTipo.put(1022, "intRecibidosPorPrestamo");
                variablesPorTipo.put(1023, "retiroParticipanteVol");
                variablesPorTipo.put(1024, "retiroPagoExcedido");
                variablesPorTipo.put(1030, "comisionDepositosExtr");
                variablesPorTipo.put(1031, "comisionSeguro");
                variablesPorTipo.put(1032, "comisionAdministracion");
                variablesPorTipo.put(1033, "comisionLiquidacion");
                variablesPorTipo.put(1034, "comisionRetiro");
                variablesPorTipo.put(1029, "retiroExtraordinarias");
                variablesPorTipo.put(1025, "premioAlAhorro");
                variablesPorTipo.put(1026, "aportacionExtraordinaria");
                variablesPorTipo.put(1027, "intAportacionExtraordinaria");
                variablesPorTipo.put(1028, "intRecPorDifLiquidacion");
            } else {
                variablesPorTipo.put(1, "apoEmprBas");
                variablesPorTipo.put(2, "apoEmprAdi");
                variablesPorTipo.put(3, "apoEmplBas");
                variablesPorTipo.put(4, "apoEmplAdi");
                variablesPorTipo.put(5, "apoEmplCom");
                variablesPorTipo.put(13, "apoEmplComExc");
                variablesPorTipo.put(6, "intApoEmprBas");
                variablesPorTipo.put(7, "intApoEmprAdi");
                variablesPorTipo.put(8, "intApoEmplBas");
                variablesPorTipo.put(9, "intApoEmplAdi");
                variablesPorTipo.put(10, "intApoEmplCom");
                variablesPorTipo.put(15, "intApoEmplComExc");
                variablesPorTipo.put(17, "transito");
                variablesPorTipo.put(18, "intTransito");
                variablesPorTipo.put(19, "liquidacionEmpleado");
                variablesPorTipo.put(20, "liquidacionEmpresaBasica");
                variablesPorTipo.put(21, "liquidacionEmpresaAdicional");
                variablesPorTipo.put(22, "liquidacionEmpresaBasica");
                variablesPorTipo.put(23, "intliquidacionEmpresaAdicional");
                variablesPorTipo.put(24, "comisionPorLiquidacion");
                variablesPorTipo.put(25, "comisionPorAdministracion");
            }

            for (int i = 0; i < movimientos.size(); i++) {
                String movimiento = "";
                ObjMovimiento objMovimiento = new ObjMovimiento();
                objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
                int tipoMovimiento = objMovimiento.getTipo();
                ObjTipoMovimiento otm = (ObjTipoMovimiento) (tm.get("" + tipoMovimiento));
                movimiento = otm.getTipoMovimiento();
                if (plan.equals("3") & tipoArchivoAportacion.equals("3")) {
                    Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

                    movimiento = movimiento.replaceAll(" de la Empresa", (String) parametrosEtiquetas.get("1001"));
                    movimiento = movimiento.replaceAll(" del Empleado", (String) parametrosEtiquetas.get("1002"));
                    movimiento = movimiento.replaceAll("Voluntaria", (String) parametrosEtiquetas.get("1003"));
                    movimiento = movimiento.replaceAll("Extraordinaria", (String) parametrosEtiquetas.get("1026"));

                }
                if (tipoArchivoAportacion.equals("4")) {
                    movimiento = movimiento.replaceAll(" de la Empresa", " Trabajador");
                    movimiento = movimiento.replaceAll(" del Empleado", " Sindicato");
                    movimiento = movimiento.replaceAll("Voluntaria", "Gobierno");
                    movimiento = movimiento.replaceAll("Intereses Recibidos por Préstamos", "CAPITALIZABLES GOBIERNO FEDERAL: Inicial");
                    movimiento = movimiento.replaceAll("Interes Recibido por Diferencia en Liquidacion", "CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso");
                    movimiento = movimiento.replaceAll("Total recibido", "CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)");
                    movimiento = movimiento.replaceAll("Pago Excedido", "CAPITALIZABLES GOBIERNO FEDERAL: Reembolso de Dividendos");
                    movimiento = movimiento.replaceAll("Intereses Pago Excedido", "CAPITALIZABLES GOBIERNO FEDERAL: Total");
                }
                String signo = (String) clasificacionTipoMovimiento.get(String.valueOf(tipoMovimiento));
                if (signo.equals("+")) {
                    saldo += objMovimiento.getMonto();
                } else {
                    saldo -= objMovimiento.getMonto();
                }
%>"<%=tipoMovimiento%>_<%=objMovimiento.getFecha()%>":{"valor":"<%=df.format(objMovimiento.getMonto())%>","fecha":"<%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%>","fecha_long":"<%=objMovimiento.getFecha()%>","signo":"<%=signo%>","tipo":"<%=tipoMovimiento%>","saldo":"<%=saldo%>","nombre_original":"<%=otm.getTipoMovimiento()%>","nombre_etiqueta":"<%=movimiento%>","nombre_variable":"<%=variablesPorTipo.get(tipoMovimiento)%>"},
<%}
} else {
%>"respuesta":"token inválido",
<%}
} else {
%>"respuesta":"no hay token",
<%}
%>"hora_actual":"<%=System.currentTimeMillis()%>"
}