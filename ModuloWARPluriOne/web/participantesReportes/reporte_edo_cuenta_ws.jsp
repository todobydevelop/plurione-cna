<%@page import="sis.obj.ObjSaldosMovimientosFA"%>
<%@page import="sis.neg.HerramientasFormato,
        sis.obj.ObjBeneficioAdquirido,
        sis.obj.ObjGrupo,
        java.util.Locale,
        java.text.DecimalFormat,
        java.text.NumberFormat,
        sis.obj.ObjSaldosMovimientosPP,
        java.util.ArrayList,
        java.util.ResourceBundle,
        sis.obj.ObjPresentacionMovimiento,
        java.util.Date,io.jsonwebtoken.Claims,
        java.util.Enumeration,
        java.util.Hashtable,
        sis.neg.NegJWT,
        sis.obj.ObjParticipante"%><%@page contentType="application/json" session="true" %><%
    response.setContentType("application/json");
    response.setHeader("Content-Disposition", "inline");

    String token = request.getParameter("token");
    String plan = request.getParameter("plan");
    if(plan==null) plan="2";

    if (token != null) {
        long hi = new Date().getTime();
        ObjParticipante objParticipante = null;
        try{
            Claims respuesta = NegJWT.decodeJWT(token);
            objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(respuesta.getSubject(), respuesta.getId());
        }catch(io.jsonwebtoken.MalformedJwtException mje){
            System.out.println("Token inválido");
        }
        if (objParticipante != null) {
            Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerPlanesDeParticipante(objParticipante.getIdParticipante());
            
            ObjGrupo objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(objParticipante.getIdGrupo());
            Enumeration<String> e = permisosPlan.keys();
            String cadPermisos = "\"";
            while (e.hasMoreElements()) {
                cadPermisos += (String) e.nextElement() + ",";
            }
            if(cadPermisos.endsWith(",")){
                cadPermisos = cadPermisos.substring(0, cadPermisos.length()-1);
            }
            cadPermisos += "\"";
            
            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
            Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
            ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
            String dirInterno = texto.getString("dirInterno");

//            String dirWebCompletoImagenes = texto.getString("dirWebCompletoImagenes");
            String dirWebCompletoImagenes = texto.getString("dirInterno");
            String imagenesurl = dirWebCompletoImagenes;

            long fechaSeleccionada = System.currentTimeMillis();
            String esParticipante = "true";

            int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(), plan);
            long fechaUltimoMovimiento = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoParticipante(idCuenta);
            
            if(plan.equals("2")){
            Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividualPP(objParticipante.getIdGrupo(), plan, idCuenta, 1, fechaSeleccionada, esParticipante);
            ArrayList movsSeccionIzq = (ArrayList) resultados.get("MovsIzq");
            ArrayList movsSeccionDer = (ArrayList) resultados.get("MovsDer");
            ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP) resultados.get("Osmpp");
            int numeroFilas = Math.max(movsSeccionIzq.size(), movsSeccionDer.size());

            String logo = "logoPluri.gif";

            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            df.applyPattern("$###,###,###,##0.00");

            String valoresReporte = (String) parametros.get("11");
            while (valoresReporte.length() <= 44) {
                valoresReporte += "0";
            }

            long hf = new Date().getTime();
            String descripcion = "Se consulto el resumen de cuenta del participante en plan pensiones webservice " + objParticipante.getNombre();
            sis.neg.NegBitacora.insertaBitacora(0, 68, 1, objParticipante.getIdGrupo(), hi, -999, descripcion, hi, hf, plan);

%>{
"nombre":"<%=objParticipante.getNombre()%>", 
"numero_empleado":"<%=objParticipante.getClave()%>",
"permisos":{"plan":<%=cadPermisos%>},
"empresa":"<%=objGrupo.getNombre()%>",
"logo_app":"<%=imagenesurl + logo%>",
"logo_empresa":"<%=dirInterno + nombresImagenes.get("" + objParticipante.getIdGrupo())%>",
"fecha_ultimo_movimiento":"<%=fechaUltimoMovimiento%>",
<%for (int i = 0; i < numeroFilas; i++) {
        ObjPresentacionMovimiento objPreMovIzq = null;
        ObjPresentacionMovimiento objPreMovDer = null;

        try {
            objPreMovIzq = (ObjPresentacionMovimiento) movsSeccionIzq.get(i);
            objPreMovDer = (ObjPresentacionMovimiento) movsSeccionDer.get(i);
        } catch (Exception ex) {
        }
%><%if (objPreMovIzq != null) {
%>"<%=objPreMovIzq.getEtiqueta().replaceAll("                   "," ")%>":<%=objPreMovIzq.getMontoConFormato()%>,
<%}if (objPreMovDer != null) {
%>"<%=objPreMovDer.getEtiqueta().replaceAll("                   "," ")%>":<%=objPreMovDer.getMontoConFormato()%>,
<%}
}//Fin del for de filas
if(valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_APORTACIONES)=='1'){
%>"Total Aportaciones":<%=df.format(osmpp.getSaldoAportaciones())%>,<%}
if (valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_INTERESES) == '1') {
%>"Total Intereses":<%=df.format(osmpp.getSaldoIntereses())%>,
<%}
if (valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION) == '1') {
%>"Comisi&oacute;n por Administraci&oacute;n",<%=df.format(osmpp.comisionPorAdministracion)%>,
<%}
if (valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimiento.AHORRO_DE_LIQUIDACIONES) == '1') {
        double parametroDouble = ((((String) (parametros.get("35"))).equals("Si")) ? Double.parseDouble(((String) parametros.get("80"))) : 0.0);
        long fechaLiquidacion = System.currentTimeMillis();
        String textoLiquidacion = "";
        Hashtable BAs = (Hashtable) new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenBeneficiosAdquiridosParticipanteAfecha(objParticipante.getIdParticipante(), fechaLiquidacion);
        double porcentajeAEBL = 0;
        double porcentajeIAEBL = 0;
        double porcentajeAEAL = 0;
        double porcentajeIAEAL = 0;
        try {
            ObjBeneficioAdquirido baEmpresaBasica = (ObjBeneficioAdquirido) BAs.get(1);
            ObjBeneficioAdquirido baEmpresaAdicional = (ObjBeneficioAdquirido) BAs.get(2);
            porcentajeAEBL = osmpp.apoEmprBas * baEmpresaBasica.getPorcentajeMonto() / 100.0;
            porcentajeIAEBL = osmpp.intApoEmprBas * baEmpresaBasica.getPorcentajeIntereses() / 100.0;
            porcentajeAEAL = osmpp.apoEmprAdi * baEmpresaAdicional.getPorcentajeMonto() / 100.0;
            porcentajeIAEAL = osmpp.intApoEmprAdi * baEmpresaAdicional.getPorcentajeIntereses() / 100.0;
            double liquidacionEsperada = porcentajeAEBL + porcentajeAEAL + porcentajeIAEBL + porcentajeIAEAL + osmpp.getAportacionesEmpleado() + osmpp.getInteresesEmpleado() - parametroDouble;
            textoLiquidacion = HerramientasFormato.formatoNumero(liquidacionEsperada);
        } catch (NullPointerException ex) {
            textoLiquidacion = "No se han definido todos los beneficios Adquiridos";
        }
%>"Saldo determinado por Beneficios Adquiridos":"<%=textoLiquidacion%>",
<%}
if (valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_NETO) == '1') {
%>"Saldo Neto":<%=df.format(osmpp.getSaldoFondo())%>,
<%}
if (osmpp.getSaldoLiquidacion() > 0) {
if (valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.LIQUIDACION) == '1') {
%>"Liquidaci&oacute;n":<%=df.format(osmpp.getSaldoLiquidacion())%>,
<%}
if (valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_LIQUIDACION) == '1') {
%>"Comisi&oacute;n por Liquidaci&oacute;n":<%=df.format(osmpp.comisionPorLiquidacion)%>,
<%}
}//Fin de if osmpp.getSaldoLiquidacion() > 0
%>"hora_actual":"<%=System.currentTimeMillis()%>"
}
<%}else{//Para cajas y fondos<%
    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividual(objParticipante.getIdGrupo(), plan, objParticipante.getIdParticipante(), 1, fechaSeleccionada, esParticipante, "0");

//    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividual(objParticipante.getIdGrupo(), plan, objParticipante.getIdParticipante(), 1, fechaSeleccionada, esParticipante);
    ArrayList movsSeccionIzq = (ArrayList)resultados.get("MovsIzq");
    ArrayList movsSeccionDer = (ArrayList)resultados.get("MovsDer");
    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)resultados.get("Osmfa");
    int numeroFilas = Math.max(movsSeccionIzq.size(),movsSeccionDer.size());

       //acumEgresos = osmfa.getSaldoPrestamos() - osmfa.getSaldoExcedido()+ osmfa.getSaldoComisiones() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() - osmfa.intRecPorDifLiquidacion - osmfa.intRecibidosPorPrestamo ;
      double acumEgresos = osmfa.getSaldoPrestamos() + osmfa.getSaldoComisiones();

    Hashtable parametrosEtiquetas = null;
    if(plan.equals("3") & ((String)parametros.get("59")).equals("3")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());
    }
String logo = "logoPluri.gif";

%>{
"nombre":"<%=objParticipante.getNombre()%>", 
"numero_empleado":"<%=objParticipante.getClave()%>",
"empresa":"<%=objGrupo.getNombre()%>",
"permisos":{"plan":<%=cadPermisos%>},
"logo_app":"<%=imagenesurl + "/logos/" + logo%>",
"logo_empresa":"<%=dirInterno + nombresImagenes.get("" + objParticipante.getIdGrupo())%>",
"fecha_ultimo_movimiento":"<%=fechaUltimoMovimiento%>",
<%if(((String)parametros.get("59")).equals("4")){%>
"AportaciónTrabajador":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%>",
"Retiros Incidencias":"<%=sis.neg.HerramientasFormato.formatoNumero(0.0)%>",
"Interés Aportación Trabajador":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%>",
"Aportación Sindicato":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%>",
"Interés Aportación Sindicato":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%>",
"Aportación Gobierno Federal":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%>",
"Interés Aportación Gobierno Federal":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%>",
"Depositos Incidencias":"<%="$0.00"%>",
"Total de Aportaciones":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%>",
"Total de Intereses":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%>",
"Saldo Total":"<%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria+osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%>,
<%}
%>"total_ingresos":{
    "total":"<%=osmfa.getSaldoIngresos()%>",
    "formula":"saldoFondo+totalRecibido",
    "apoEmpresa":"<%=osmfa.apoEmpresa%>",
    "intApoEmpresa":"<%=osmfa.intApoEmpresa%>",
    "apoEmpleado":"<%=osmfa.apoEmpleado%>",
    "intApoEmpleado":"<%=osmfa.intApoEmpleado%>",
    "apoVoluntaria":"<%=osmfa.apoVoluntaria%>",
    "intApoVoluntaria":"<%=osmfa.intApoVoluntaria%>",
    "aportacionExtraordinaria":"<%=osmfa.aportacionExtraordinaria%>",
    "intAportacionExtraordinaria":"<%=osmfa.intAportacionExtraordinaria%>",
    "intRecibidosPorPrestamo":"<%=osmfa.intRecibidosPorPrestamo%>",
    "intRecPorDifLiquidacion":"<%=osmfa.intRecPorDifLiquidacion%>",
    "premioAlAhorro":"<%=osmfa.premioAlAhorro%>",
    "pagoExcedido":"<%=osmfa.pagoExcedido%>",
    "intPagoExcedido":"<%=osmfa.intPagoExcedido%>"
},
"saldoFondo":{
    "total":"<%=osmfa.getSaldoFondo()%>",
    "formula":"saldoAportaciones+saldoIntereses",
    "apoEmpresa":"<%=osmfa.apoEmpresa%>",
    "intApoEmpresa":"<%=osmfa.intApoEmpresa%>",
    "apoEmpleado":"<%=osmfa.apoEmpleado%>",
    "intApoEmpleado":"<%=osmfa.intApoEmpleado%>",
    "apoVoluntaria":"<%=osmfa.apoVoluntaria%>",
    "intApoVoluntaria":"<%=osmfa.intApoVoluntaria%>",
    "aportacionExtraordinaria":"<%=osmfa.aportacionExtraordinaria%>",
    "intAportacionExtraordinaria":"<%=osmfa.intAportacionExtraordinaria%>"
},
"saldoAportaciones":{
    "total":"<%=osmfa.getSaldoAportaciones()%>",
    "formula":"apoEmpresa+apoEmpleado+apoVoluntaria+aportacionExtraordinaria",
    "apoEmpresa":"<%=osmfa.apoEmpresa%>",
    "apoEmpleado":"<%=osmfa.apoEmpleado%>",
    "apoVoluntaria":"<%=osmfa.apoVoluntaria%>",
    "aportacionExtraordinaria":"<%=osmfa.aportacionExtraordinaria%>"
},
"saldoIntereses":{
    "total":"<%=osmfa.getSaldoIntereses()%>",
    "formula":"intApoEmpresa+intApoEmpleado+intApoVoluntaria+intAportacionExtraordinaria",
    "intApoEmpresa":"<%=osmfa.intApoEmpresa%>",
    "intApoEmpleado":"<%=osmfa.intApoEmpleado%>",
    "intApoVoluntaria":"<%=osmfa.intApoVoluntaria%>",
    "intAportacionExtraordinaria":"<%=osmfa.intAportacionExtraordinaria%>"
},
"totalRecibido":{
    "total":"<%=osmfa.getTotalRecibido()%>",
    "formula":"intRecibidosPorPrestamo+saldoExcedido+intRecPorDifLiquidacion+premioAlAhorro",
    "intRecibidosPorPrestamo":"<%=osmfa.intRecibidosPorPrestamo%>",
    "intRecPorDifLiquidacion":"<%=osmfa.intRecPorDifLiquidacion%>",
    "premioAlAhorro":"<%=osmfa.premioAlAhorro%>",
    "pagoExcedido":"<%=osmfa.pagoExcedido%>",
    "intPagoExcedido":"<%=osmfa.intPagoExcedido%>"
},
"saldoExcedido":{
    "total":"<%=osmfa.getSaldoExcedido()%>",
    "formula":"pagoExcedido+intPagoExcedido",
    "pagoExcedido":"<%=osmfa.pagoExcedido%>",
    "intPagoExcedido":"<%=osmfa.intPagoExcedido%>"
},
"total_egresos":{
    "total":"<%=osmfa.getSaldoEgresos()%>",
    "formula":"saldoPrestamos+saldoComisiones+comisionSeguro+saldoRetiro",
    "prestamo":"<%=osmfa.prestamo%>",
    "intPrestamo":"<%=osmfa.intPrestamo%>",
    "comision":"<%=osmfa.comision%>",
    "prepagoCapital":"<%=osmfa.prepagoCapital%>",
    "prepagoIntereses":"<%=osmfa.prepagoIntereses%>",
    "comisionDepositosExtr":"<%=osmfa.comisionDepositosExtr%>",
    "comisionAdministracion":"<%=osmfa.comisionAdministracion%>",
    "comisionLiquidacion":"<%=osmfa.comisionLiquidacion%>",
    "comisionRetiro":"<%=osmfa.comisionRetiro%>",
    "retiroEmpresa":"<%=osmfa.retiroEmpresa%>",
    "intApoEmpresa":"<%=osmfa.intApoEmpresa%>",
    "comisionSeguro":"<%=osmfa.comisionSeguro%>",
    "retiroParticipante":"<%=osmfa.retiroParticipante%>",
    "retiroParticipanteVol":"<%=osmfa.retiroParticipanteVol%>",
    "retiroPagoExcedido":"<%=osmfa.retiroPagoExcedido%>",
    "retiroExtraordinarias":"<%=osmfa.retiroExtraordinarias%>"
},
"saldoPrestamos":{
    "total":"<%=osmfa.getSaldoPrestamos()%>",
    "formula":"prestamo+intPrestamo+comision-saldoPrepago",
    "prestamo":"<%=osmfa.prestamo%>",
    "intPrestamo":"<%=osmfa.intPrestamo%>",
    "comision":"<%=osmfa.comision%>",
    "prepagoCapital":"<%=osmfa.prepagoCapital%>",
    "prepagoIntereses":"<%=osmfa.prepagoIntereses%>"
},
"saldoPrepago":{
    "total":"<%=osmfa.getSaldoPrepago()%>",
    "formula":"prepagoCapital+prepagoIntereses",
    "prepagoCapital":"<%=osmfa.prepagoCapital%>",
    "prepagoIntereses":"<%=osmfa.prepagoIntereses%>"
},
"saldoComisiones":{
    "total":"<%=osmfa.getSaldoComisiones()%>",
    "formula":"comisionDepositosExtr+comisionAdministracion+comisionLiquidacion+comisionRetiro",
    "comisionDepositosExtr":"<%=osmfa.comisionDepositosExtr%>",
    "comisionAdministracion":"<%=osmfa.comisionAdministracion%>",
    "comisionLiquidacion":"<%=osmfa.comisionLiquidacion%>",
    "comisionRetiro":"<%=osmfa.comisionRetiro%>"
},
"saldoRetiro":{
    "total":"<%=osmfa.getSaldoRetiro()%>",
    "formula":"retiroEmpresa+retiroParticipante+retiroParticipanteVol+retiroPagoExcedido+retiroExtraordinarias",
    "retiroEmpresa":"<%=osmfa.retiroEmpresa%>",
    "retiroParticipante":"<%=osmfa.retiroParticipante%>",
    "retiroParticipanteVol":"<%=osmfa.retiroParticipanteVol%>",
    "retiroPagoExcedido":"<%=osmfa.retiroPagoExcedido%>",
    "retiroExtraordinarias":"<%=osmfa.retiroExtraordinarias%>"
},
"hora_actual":"<%=System.currentTimeMillis()%>"
}
<%
}//Fin del if para cajas y fondos
} else {%>
{
"respuesta":"token inválido",
"hora_actual":"<%=System.currentTimeMillis()%>"
}
<%}
}else {%>
{
"respuesta":"no hay token",
"hora_actual":"<%=System.currentTimeMillis()%>"
}
<%}%>