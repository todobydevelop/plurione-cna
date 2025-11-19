<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<%! // JSP Declaration Block for helper class and methods
    // Helper class ParamParser moved here to be a top-level class for the JSP
    static class ParamParser {
        static int parseInt(String paramName, String paramValue, int defaultValue, JspWriter out) {
            if (paramValue == null || paramValue.trim().isEmpty()) {
                try { if(out != null) out.println(""); } catch (java.io.IOException ioe) {}
                return defaultValue;
            }
            try {
                return Integer.parseInt(paramValue.trim());
            } catch (NumberFormatException nfe) {
                try { if(out != null) out.println(""); } catch (java.io.IOException ioe) {}
                return defaultValue;
            }
        }
        static long parseLong(String paramName, String paramValue, long defaultValue, JspWriter out) {
            if (paramValue == null || paramValue.trim().isEmpty()) {
                 try { if(out != null) out.println(""); } catch (java.io.IOException ioe) {}
                return defaultValue;
            }
            try {
                return Long.parseLong(paramValue.trim());
            } catch (NumberFormatException nfe) {
                try { if(out != null) out.println(""); } catch (java.io.IOException ioe) {}
                return defaultValue;
            }
        }
         static boolean parseBoolean(String paramName, String paramValue, boolean defaultValue, JspWriter out) {
            if (paramValue == null || paramValue.trim().isEmpty()) {
                try { if(out != null) out.println(""); } catch (java.io.IOException ioe) {}
                return defaultValue;
            }
            return Boolean.parseBoolean(paramValue.trim());
        }
        static String getString(String paramName, String paramValue, String defaultValue, JspWriter out) {
            if (paramValue == null) { 
                try { if(out != null) out.println(""); } catch (java.io.IOException ioe) {}
                return defaultValue;
            }
            return paramValue;
        }
    }
%>
<%
    ObjSaldosMovimientosFA osmfa = null;
    
    JspWriter _jsp_out = out; 

    System.out.println("EDO.CTA OK1:::estadoDeCuentaEmpresaFA_2_FA_1.jsp - INICIO");

    ObjGrupo objGrupo = null;
    ObjUsuario objUsuario = null;
    try {
        objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    } catch (Exception e_sess) {
        System.out.println("ERROR FA_1.jsp: Excepción obteniendo objGrupo o objUsuario de sesión: " + e_sess.toString());
    }

    if (objUsuario == null) {
        System.out.println("ERROR FATAL FA_1.jsp: objUsuario es NULL en sesión. No se puede continuar.");
        out.println("<p>Error: Usuario no encontrado en sesión. No se puede generar el reporte.</p>");
        return; 
    }
    if (objGrupo == null) {
        System.out.println("ERROR FATAL FA_1.jsp: objGrupo es NULL en sesión. No se puede continuar.");
        out.println("<p>Error: Grupo no encontrado en sesión. No se puede generar el reporte.</p>");
        return; 
    }

    Hashtable parametros = new Hashtable(); 
    String valoresReporte = "11111111111111111111111111111111111111111111111111111111111111111";
    valoresReporte = "1111111111011100011111011111111111101100111000000000000000111111";
    long idGrupoLong = 0; // Default a 0 si no se puede obtener

    try {
        idGrupoLong = objGrupo.getIdGrupo(); // Asumiendo que getIdGrupo() devuelve long o int
        if (idGrupoLong != 0) { 
            System.out.println("DEBUG FA_1.jsp: Obteniendo parámetros para grupo ID: " + idGrupoLong);
            // Cast a (int) si el método EJB espera int
            parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo((int)idGrupoLong); 
            if (parametros == null) {
                System.out.println("WARN FA_1.jsp: obtenerParametrosDeGrupo devolvió NULL. Usando Hashtable vacía.");
                parametros = new Hashtable();
            }
        } else {
            System.out.println("WARN FA_1.jsp: objGrupo.getIdGrupo() es 0. No se pueden obtener parámetros de grupo.");
        }
        
        if (valoresReporte == null) {
            System.out.println("WARN FA_1.jsp: 'valoresReporte' (param 11) es NULL. Usando cadena vacía.");
            valoresReporte = ""; 
        }
        int minLengthRequired = 60; 
        if (valoresReporte.length() < minLengthRequired) {
            System.out.println("WARN FA_1.jsp: valoresReporte es más corto que " + minLengthRequired + ". Rellenando con '0'. Original: '" + valoresReporte + "'");
            StringBuilder sb = new StringBuilder(valoresReporte);
            while (sb.length() < minLengthRequired) {
                sb.append('0');
            }
            valoresReporte = sb.toString();
        }
        System.out.println("DEBUG FA_1.jsp: valoresReporte local: " + valoresReporte);

    } catch (Exception e_params) {
        System.out.println("ERROR FATAL FA_1.jsp: Excepción obteniendo 'parametros' o 'valoresReporte': " + e_params.toString());
        e_params.printStackTrace();
        if (valoresReporte == null) valoresReporte = ""; 
        int minLengthRequired = 60; 
        if (valoresReporte.length() < minLengthRequired) {
            StringBuilder sb = new StringBuilder(valoresReporte);
            while (sb.length() < minLengthRequired) { sb.append('0');}
            valoresReporte = sb.toString();
        }
    }

    int colSpanApo = ParamParser.parseInt("colSpanApo", request.getParameter("colSpanApo"), 0, _jsp_out);
    String tipoArchivoAportacion = ParamParser.getString("tipoArchivoAportacion", request.getParameter("tipoArchivoAportacion"), (String)parametros.get("59"), _jsp_out);
    if (tipoArchivoAportacion == null) tipoArchivoAportacion = "0"; 

    int colSpanInt = ParamParser.parseInt("colSpanInt", request.getParameter("colSpanInt"), 0, _jsp_out);
    boolean isSolectron = ParamParser.parseBoolean("isSolectron", request.getParameter("isSolectron"), false, _jsp_out);
    int colSpanTotalRecibido = ParamParser.parseInt("colSpanTotalRecibido", request.getParameter("colSpanTotalRecibido"), 0, _jsp_out);
    int colSpanPre = ParamParser.parseInt("colSpanPre", request.getParameter("colSpanPre"), 0, _jsp_out);
    int colSpanComisiones = ParamParser.parseInt("colSpanComisiones", request.getParameter("colSpanComisiones"), 0, _jsp_out);
    int colSpanPrimas = ParamParser.parseInt("colSpanPrimas", request.getParameter("colSpanPrimas"), 0, _jsp_out);
    int colSpanRet = ParamParser.parseInt("colSpanRet", request.getParameter("colSpanRet"), 0, _jsp_out);
    int colSpanMovs = ParamParser.parseInt("colSpanMovs", request.getParameter("colSpanMovs"), 0, _jsp_out);
    int valorColspan = ParamParser.parseInt("valorColspan", request.getParameter("valorColspan"), 0, _jsp_out);

    long fechaSeleccionada = ParamParser.parseLong("fechaSeleccionada", request.getParameter("fechaSeleccionada"), 0L, _jsp_out);
    long fechaFinFondo = ParamParser.parseLong("fechaFinFondo", request.getParameter("fechaFinFondo"), 0L, _jsp_out);
    String origenFecha = ParamParser.getString("origenFecha", request.getParameter("origenFecha"), "", _jsp_out);
    String op = ParamParser.getString("op", request.getParameter("op"), "orig", _jsp_out); 
    String cadFechaInicio = ParamParser.getString("cadFechaInicio", request.getParameter("cadFechaInicio"), "", _jsp_out);
    String cadFechaFin = ParamParser.getString("cadFechaFin", request.getParameter("cadFechaFin"), "", _jsp_out);

    String ap1_local = ParamParser.getString("ap1", request.getParameter("ap1"), "Empresa", _jsp_out);
    String ap2_local = ParamParser.getString("ap2", request.getParameter("ap2"), "Participante", _jsp_out);
    String ap3_local = ParamParser.getString("ap3", request.getParameter("ap3"), "Voluntaria", _jsp_out);
    String ap4_local = ParamParser.getString("ap4", request.getParameter("ap4"), "Extraordinaria", _jsp_out);
    
    if (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion))) {
        Hashtable parametrosEtiquetasLocal = null;
        long idGrupoActual = objGrupo.getIdGrupo(); 
        if (idGrupoActual != 0 ) { 
            try {
                System.out.println("DEBUG FA_1.jsp: Intentando obtener parametrosEtiquetasLocal para grupo ID: " + idGrupoActual);
                // Cast a (int) si el método EJB espera int
                parametrosEtiquetasLocal = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas((int)idGrupoActual); 
                System.out.println("DEBUG FA_1.jsp: parametrosEtiquetasLocal obtenido: " + (parametrosEtiquetasLocal != null ? "No nulo, size=" + parametrosEtiquetasLocal.size() : "NULO"));

                if (parametrosEtiquetasLocal != null) {
                    String etq1001 = (String) parametrosEtiquetasLocal.get("1001");
                    String etq1002 = (String) parametrosEtiquetasLocal.get("1002");
                    String etq1003 = (String) parametrosEtiquetasLocal.get("1003");
                    String etq1026 = (String) parametrosEtiquetasLocal.get("1026");

                    if (etq1001 != null) ap1_local = etq1001;
                    if (etq1002 != null) ap2_local = etq1002;
                    if (etq1003 != null) ap3_local = etq1003;
                    if (etq1026 != null) ap4_local = etq1026;
                }
            } catch (Exception e_etl) {
                System.out.println("ERROR FA_1.jsp: Excepción al obtener u usar parametrosEtiquetasLocal: " + e_etl.toString());
                e_etl.printStackTrace();
            }
        } else {
            System.out.println("WARN FA_1.jsp: objGrupo.getIdGrupo() es 0, no se pueden obtener etiquetas. Usando ap_local defaults.");
        }
    }
    
    String paramClasificacion = (String)parametros.get("93");
    String clasificacionActual = ""; 
    String clasificacionPrevia = " "; 
    String clasificacionPrevia2 = " ";
    String clasificacionPrevia3 = " ";
    String cadenaClasificacion="";
    int contadorSubtotales = 0;

    sis.ejb.EjbCuentasRemote ecr = null;
    double fondoDeContingenciaPositivo = 0.0;
    double fondoDeContingenciaNegativo = 0.0;
    double fondoDeContingencia = 0.0;
    double comisionesDispersion = 0.0; 
    double premioAlAhorro = 0.0;
    long idGrupoActualParaEcr = objGrupo.getIdGrupo();

    if (idGrupoActualParaEcr != 0) {
        try {
            ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
            // Cast a (int) si el método EJB espera int
            fondoDeContingenciaPositivo  = ecr.obtenerMontoCuentaEmpresaPorPeriodo((int)idGrupoActualParaEcr,4,sis.neg.NegConstantes.DefinicionMovimientos.Positivo.getValor(),0L,fechaSeleccionada);
            fondoDeContingenciaNegativo  = Math.abs(ecr.obtenerMontoCuentaEmpresaPorPeriodo((int)idGrupoActualParaEcr,4,sis.neg.NegConstantes.DefinicionMovimientos.Negativo.getValor(),0L,fechaSeleccionada));
            fondoDeContingencia          = fondoDeContingenciaPositivo - fondoDeContingenciaNegativo;
            premioAlAhorro               = ecr.consultarCuentaEmpresa((int)idGrupoActualParaEcr,5);
        } catch (Exception e_ecr) {
            System.out.println("ERROR FA_1.jsp: Excepción con EjbCuentasRemote: " + e_ecr.toString());
            e_ecr.printStackTrace();
        }
    } else {
        System.out.println("WARN FA_1.jsp: objGrupo.getIdGrupo() es 0, no se pueden calcular fondoDeContingencia ni premioAlAhorro.");
    }
    
    double interesSolectron=0; 
    String color=""; 
    String borderColor = ""; 
    int j=0; 

    String mostrarComentario = (String)parametros.get("139");
    String comentario = (String)parametros.get("140");

    Vector cuentasActivas = new Vector(); 
    Vector cuentasActivasDiaDespues = new Vector(); 
    Vector cuentasInactivas = null; 
    ObjSaldosMovimientosFA totalesActivos = null; 
    ObjSaldosMovimientosFA totalesActivosDiaDespues = null; 
    ObjSaldosMovimientosFA totalesInactivos = null; 
    Hashtable totalesParticipante = new Hashtable(); 
    Hashtable totalesParticipanteDiaDespues = null; 

    try {
        EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();
        System.out.println("EDO.CTA OK1.2:::estadoDeCuentaEmpresaFA_2_FA_1.jsp");
        long idGrupoActualParaErfr = objGrupo.getIdGrupo();
        String planActualErfr = (String) session.getAttribute("plan");
        int tipoUsuario = objUsuario.getTipo(); // Asumiendo que getTipo() devuelve int

        // La condición objUsuario.getTipo() != null no es válida si getTipo() devuelve int.
        // Se asume que un tipo válido no será un valor default como 0 si eso es significativo.
        if (idGrupoActualParaErfr != 0 && tipoUsuario != 0 && planActualErfr != null) { 
            // Cast a (int) para idGrupo y tipoUsuario si el EJB espera int
            totalesParticipante = erfr.obtenSaldosParticipanteAFecha(sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada),(int)idGrupoActualParaErfr,planActualErfr,tipoUsuario,parametros,cadFechaInicio,cadFechaFin,"%");
        } else {
            System.out.println("WARN FA_1.jsp: Datos insuficientes para llamar a obtenSaldosParticipanteAFecha.");
        }
        System.out.println("EDO.CTA OK1.2.1:::estadoDeCuentaEmpresaFA_2_FA_1.jsp");

        if (totalesParticipante != null) {
            cuentasActivas = (Vector)totalesParticipante.get("cuentasActivas");
            cuentasInactivas = (Vector)totalesParticipante.get("cuentasInactivas");
            totalesActivos = (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
            totalesInactivos = (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");
            if (cuentasActivas == null) cuentasActivas = new Vector(); 
        }

        System.out.println("EDO.CTA OK1.3:::estadoDeCuentaEmpresaFA_2_FA_1.jsp");
        if(op != null && op.equals("real")){
            long fechaMasDesfase = (sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(fechaSeleccionada),1)).getTime();
            String cadFechaInicio1 = "" + sis.neg.HerramientasFecha.obtenInicioDia(fechaMasDesfase) + ",";
            String cadFechaInicio2 = "" + sis.neg.HerramientasFecha.obtenFinDia(fechaMasDesfase) + ",";
            System.out.println("EDO.CTA OK1.4:::estadoDeCuentaEmpresaFA_2_FA_1.jsp");
            if (idGrupoActualParaErfr != 0 && tipoUsuario != 0 && planActualErfr != null) {
                // Cast a (int) para idGrupo y tipoUsuario si el EJB espera int
                totalesParticipanteDiaDespues  = erfr.obtenSaldosParticipanteInfo(sis.neg.HerramientasFecha.obtenFinDia(fechaMasDesfase),sis.neg.HerramientasFecha.obtenInicioDia(fechaMasDesfase),(int)idGrupoActualParaErfr,planActualErfr,tipoUsuario,parametros,cadFechaInicio1,cadFechaInicio2);
                if (totalesParticipanteDiaDespues != null) {
                    cuentasActivasDiaDespues = (Vector)totalesParticipanteDiaDespues.get("cuentasActivas");
                    totalesActivosDiaDespues = (ObjSaldosMovimientosFA)totalesParticipanteDiaDespues.get("totalesActivos");
                    if (cuentasActivasDiaDespues == null) cuentasActivasDiaDespues = new Vector();
                    if (totalesActivosDiaDespues == null) totalesActivosDiaDespues = new ObjSaldosMovimientosFA(); 
                } else {
                    System.out.println("WARN FA_1.jsp: totalesParticipanteDiaDespues es NULL.");
                    cuentasActivasDiaDespues = new Vector();
                    totalesActivosDiaDespues = new ObjSaldosMovimientosFA();
                }
            } else {
                 System.out.println("WARN FA_1.jsp: Datos insuficientes para llamar a obtenSaldosParticipanteInfo.");
                 cuentasActivasDiaDespues = new Vector();
                 totalesActivosDiaDespues = new ObjSaldosMovimientosFA();
            }
            
            if (totalesActivos == null) totalesActivos = new ObjSaldosMovimientosFA();
            if (totalesActivosDiaDespues == null) totalesActivosDiaDespues = new ObjSaldosMovimientosFA();

            totalesActivos.intPrestamo += totalesActivosDiaDespues.intPrestamo;
            totalesActivos.saldoEgresos += totalesActivosDiaDespues.intPrestamo;
            totalesActivos.intApoEmpresa += totalesActivosDiaDespues.intApoEmpresa;
            totalesActivos.intApoEmpleado += totalesActivosDiaDespues.intApoEmpleado;
            totalesActivos.intApoVoluntaria += totalesActivosDiaDespues.intApoVoluntaria;
            totalesActivos.intAportacionExtraordinaria += totalesActivosDiaDespues.intAportacionExtraordinaria;
            totalesActivos.intRecibidosPorPrestamo += totalesActivosDiaDespues.intRecibidosPorPrestamo;
        }
    } catch (Exception e_erfr) {
        System.out.println("ERROR FATAL FA_1.jsp: Excepción con EjbReporteFiniquitoRemote: " + e_erfr.toString());
        e_erfr.printStackTrace();
        if (cuentasActivas == null) cuentasActivas = new Vector(); 
    }
    
    int expande = 0; // Declarar 'expande' aquí si se usa en los includes
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        expande = 3;
    }else{
        expande = 2;
    }
    // int colspanLiq = 2; // No parece usarse en los encabezados que me mostraste

    System.out.println("EDO.CTA OK2:::estadoDeCuentaEmpresaFA_2_FA_1.jsp - Fin de inicializaciones, antes de HTML de encabezados.");
%>
<%//**********************************************************************************************************************}%>
<p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>
<table class="tabla_borde" width="100%" cellspacing="0">
    <%-- PRIMERA FILA DE ENCABEZADOS - TABLA "RESUMEN POR EMPLEADO" --%>
    <tr>
        <%if("Si".equals(parametros.get("143"))){ %>
            <td rowspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">#</td>
        <%}%>
        <td rowspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado</td>
        <td rowspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">Nombre del Participante</td>
        <%if("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)){ %>
            <td rowspan="2" align="center" bgcolor="#1369A2" class="imprimir_titulos">Estatus</td>
        <%}%>
        
        <%if(colSpanApo > 0){ %>
            <td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACIONES</td>
        <%}%>
        
        <%if(colSpanInt > 0){ %>
            <td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" class="imprimir_titulos"><%=(isSolectron ? "INTERESES" : "INTERESES DEVENGADOS")%></td>
        <%}%>

        <%if(colSpanTotalRecibido > 0){ %>
            <td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">TOTAL RECIBIDO</td>
        <%}%>
        
        <td rowspan="2" align="center" bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL INGRESOS</td>
        
        <% 
           int p_effectiveColSpanPreParticipante = colSpanPre; 
           int p_effectiveColSpanComisionesParticipante = colSpanComisiones; 
           boolean p_comisionPrestamoColVisibleLocal = (valoresReporte.length() > 10 && valoresReporte.charAt(10)=='1');
           String p_param199Local = (String)parametros.get("199"); 
           if (p_param199Local == null) p_param199Local = "No";

           if (p_comisionPrestamoColVisibleLocal && "Si".equals(p_param199Local)) {
               if (p_effectiveColSpanPreParticipante > 0) p_effectiveColSpanPreParticipante--; 
               if (p_comisionPrestamoColVisibleLocal) { 
                    p_effectiveColSpanComisionesParticipante++; 
               }
           }
        %>
        <%if(p_effectiveColSpanPreParticipante > 0){%>
            <td colspan="<%=p_effectiveColSpanPreParticipante%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRESTAMOS</td>
        <%}%>
        
        <%if(p_effectiveColSpanComisionesParticipante > 0){%>
            <td colspan="<%=p_effectiveColSpanComisionesParticipante%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
        <%}%>
        
        <%if(colSpanPrimas > 0){ %>
            <td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
        <%}%>
        
        <%if(colSpanRet > 0){ %>
            <td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">RETIROS</td>
        <%}%>
        
        <% if(valoresReporte.length() > 30 && valoresReporte.charAt(30)=='1'){%><td class="imprimir_titulos" rowspan="2" align="center" bgcolor="#1369A2">Recuperaci&oacute;n de Pr&eacute;stamos por Liquidaciones</td><%}%>
        <% if(valoresReporte.length() > 44 && valoresReporte.charAt(44)=='1'){%><td class="imprimir_titulos" rowspan="2" align="center" bgcolor="#1369A2">Recuperaci&oacute;n de Retiros por Liquidaciones</td><%}%>
        <% if(valoresReporte.length() > 45 && valoresReporte.charAt(45)=='1'){%><td class="imprimir_titulos" rowspan="2" align="center" bgcolor="#1369A2">Recuperaci&oacute;n de Comisi&oacute;n por Administraci&oacute;n</td><%}%>
        <% if(valoresReporte.length() > 46 && valoresReporte.charAt(46)=='1'){%><td class="imprimir_titulos" rowspan="2" align="center" bgcolor="#1369A2">Recuperaci&oacute;n de Comision de Retiro</td><%}%>
        
        <%if(colSpanMovs > 0){ %>
            <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
        <%}%>
        
        <%
        boolean p_mostrarSaldoFinalEgresosLocal = (valoresReporte.length() > 8 && valoresReporte.charAt(8)=='1' || 
                                           (valoresReporte.length() > 11 && valoresReporte.charAt(11)=='1') || 
                                           (valoresReporte.length() > 12 && valoresReporte.charAt(12)=='1') || 
                                           (valoresReporte.length() > 14 && valoresReporte.charAt(14)=='1') || 
                                           (valoresReporte.length() > 15 && valoresReporte.charAt(15)=='1') || 
                                           (valoresReporte.length() > 22 && valoresReporte.charAt(22)=='1') || 
                                           (valoresReporte.length() > 43 && valoresReporte.charAt(43)=='1') || 
                                           (valoresReporte.length() > 16 && valoresReporte.charAt(16)=='1') || 
                                           (valoresReporte.length() > 17 && valoresReporte.charAt(17)=='1'));
        if(p_mostrarSaldoFinalEgresosLocal){
        %>
            <td rowspan="2" align="center" bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL EGRESOS</td>
        <%}%>
        
        <%if(valoresReporte.length() > 40 && valoresReporte.charAt(40)=='1'){%>
            <td rowspan="2" align="center" bgcolor="#1369A2" class="imprimir_titulos">SALDO</td>
        <%}%>
        
        <%
        String p_param155_local = (String)parametros.get("155"); 
        String p_param178_local = (String)parametros.get("178"); 
        if(("1".equals(p_param155_local) || "2".equals(p_param155_local)) && "Si".equals(p_param178_local) ){ 
        %>
            <td rowspan="2" align="center" bgcolor="#1369A2" class="imprimir_titulos">PORCENTAJE DE INVERSION</td>
        <%}%>
    </tr>
	
    <%-- SEGUNDA FILA DE ENCABEZADOS (SUBCOLUMNAS) - TABLA "RESUMEN POR EMPLEADO" --%>
	<tr>
		<%-- Sub-encabezados APORTACIONES --%>
		<% if(colSpanApo > 0) {
			if(valoresReporte.length() > 0 && valoresReporte.charAt(0)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap1_local%></td><%} 
			if(valoresReporte.length() > 2 && valoresReporte.charAt(2)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap2_local%></td><%} 
			if(valoresReporte.length() > 4 && valoresReporte.charAt(4)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap3_local%></td><%} 
			if( (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 23 && valoresReporte.charAt(23)=='1') ){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap4_local%></td><%} 
			if(valoresReporte.length() > 6 && valoresReporte.charAt(6)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total</td><%}
		} %>

		<%-- Sub-encabezados INTERESES --%>
		<% if(colSpanInt > 0) {
			if (isSolectron){ 
                %><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total</td><% 
                if(valoresReporte.length() > 31 && valoresReporte.charAt(31)=='1') { 
                    if (colSpanInt == 2) { 
                        %><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total: P.A.L.</td><% 
                    }
                }
            } else { // No Solectron
		        if(valoresReporte.length() > 1 && valoresReporte.charAt(1)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap1_local%></td><%} 
		        if(valoresReporte.length() > 3 && valoresReporte.charAt(3)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap2_local%></td><%} 
		        if(valoresReporte.length() > 5 && valoresReporte.charAt(5)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap3_local%></td><%} 
		        if( (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 24 && valoresReporte.charAt(24)=='1') ){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap4_local%></td><%} 
		        if(valoresReporte.length() > 7 && valoresReporte.charAt(7)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total</td><%}
                if(valoresReporte.length() > 31 && valoresReporte.charAt(31)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total: P.A.L.</td><%}
            }
		} %>

		<%-- Sub-encabezados TOTAL RECIBIDO --%>
		<% if(colSpanTotalRecibido > 0) { 
		    if(valoresReporte.length() > 21 && valoresReporte.charAt(21)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses recibidos por Prestamos</td><%} 
		    if(valoresReporte.length() > 19 && valoresReporte.charAt(19)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td><%} 
		    if(valoresReporte.length() > 20 && valoresReporte.charAt(20)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Inter&eacute;s de Pago Excedido</td><%} 
		    if(valoresReporte.length() > 26 && valoresReporte.charAt(26)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses recibidos por Liquidaciones</td><%} 
            if(valoresReporte.length() > 38 && valoresReporte.charAt(38)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td><%} 
		    if(valoresReporte.length() > 27 && valoresReporte.charAt(27)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total</td><%}
		} %>
		
		<%-- SALDO FINAL INGRESOS (rowspan) --%>

		<%-- Sub-encabezados PRESTAMOS --%>
		<% if(p_effectiveColSpanPreParticipante > 0) { 
            if(valoresReporte.length() > 8 && valoresReporte.charAt(8)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Prestamos</td><%} 
            if(valoresReporte.length() > 9 && valoresReporte.charAt(9)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Inter&eacute;s sobre Prestamos</td><%}
            if(p_comisionPrestamoColVisibleLocal && "No".equals(p_param199Local)){ 
                %><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Comisi&oacute;n de Pr&eacute;stamo</td><%
            }
            if(valoresReporte.length() > 11 && valoresReporte.charAt(11)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Pago Capital</td><%} 
            if(valoresReporte.length() > 12 && valoresReporte.charAt(12)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Pago Intereses</td><%} 
            if(valoresReporte.length() > 13 && valoresReporte.charAt(13)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total Pagos</td><%} 
            if(valoresReporte.length() > 25 && valoresReporte.charAt(25)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total Prestamos Acumulado</td><%}
		} %>
            
		<%-- Sub-encabezados COMISIONES --%>
		<% if(p_effectiveColSpanComisionesParticipante > 0) { 
            if(valoresReporte.length() > 33 && valoresReporte.charAt(33)=='1' && (tipoArchivoAportacion.equals("3") || tipoArchivoAportacion.equals("6"))){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Dep&oacute;sito <%=ap4_local%></td><%} 
            if(valoresReporte.length() > 37 && valoresReporte.charAt(37)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("206")%></td><%} 
            if(valoresReporte.length() > 54 && valoresReporte.charAt(54)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("207")%></td><%} 
            if(valoresReporte.length() > 55 && valoresReporte.charAt(55)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("208")%></td><%} 
            if(valoresReporte.length() > 56 && valoresReporte.charAt(56)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("209")%></td><%} 
            if(valoresReporte.length() > 57 && valoresReporte.charAt(57)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("210")%></td><%} 
            if(valoresReporte.length() > 39 && valoresReporte.charAt(39)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Comisi&oacute;n por Retiro</td><%}
            if(p_comisionPrestamoColVisibleLocal && "Si".equals(p_param199Local)){ 
                %><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Comisi&oacute;n de Pr&eacute;stamo</td><% 
            }
            if(valoresReporte.length() > 35 && valoresReporte.charAt(35)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total</td><%}
		} %>

		<%-- PRIMA SEGURO DE VIDA (rowspan) --%>
            
		<%-- Sub-encabezados RETIROS --%>
		<% if(colSpanRet > 0) { 
            if(valoresReporte.length() > 14 && valoresReporte.charAt(14)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap1_local%></td><%} 
            if(valoresReporte.length() > 15 && valoresReporte.charAt(15)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap2_local%></td><%} 
            if(valoresReporte.length() > 22 && valoresReporte.charAt(22)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap3_local%></td><%} 
            if(valoresReporte.length() > 43 && valoresReporte.charAt(43)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td><%} 
            if( (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 32 && valoresReporte.charAt(32)=='1') ){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos"><%=ap4_local%></td><%}
            if(valoresReporte.length() > 47 && valoresReporte.charAt(47)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap1_local%></td><%}
            if(valoresReporte.length() > 48 && valoresReporte.charAt(48)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap2_local%></td><%}
            if(valoresReporte.length() > 49 && valoresReporte.charAt(49)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap3_local%></td><%}
            if(valoresReporte.length() > 50 && valoresReporte.charAt(50)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses Pago Excedido</td><%}
            if(valoresReporte.length() > 51 && valoresReporte.charAt(51)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Pr&eacute;stamos</td><%}
            if(valoresReporte.length() > 52 && valoresReporte.charAt(52)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Liquidaci&oacute;n</td><%}
            if(valoresReporte.length() > 53 && valoresReporte.charAt(53)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td><%}
            if(valoresReporte.length() > 16 && valoresReporte.charAt(16)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Total</td><%}
		} %>

		<%-- Columnas de Recuperación (rowspan) --%>

		<%-- Sub-encabezados MOVIMIENTOS EN TRANSITO --%>
		<% if(colSpanMovs > 0) { 
            if(valoresReporte.length() > 17 && valoresReporte.charAt(17)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Capital</td><%} 
            if(valoresReporte.length() > 18 && valoresReporte.charAt(18)=='1'){%><td align="center" bgcolor="#1369A2" class="imprimir_titulos">Intereses</td><%}
		} %>
	</tr>
<%
System.out.println("EDO.CTA OK3:::estadoDeCuentaEmpresaFA_2_FA_1.jsp - Después de encabezados, antes del bucle for.");
    String estatus = "";
    clasificacionPrevia = " "; 
    clasificacionPrevia2 = " "; 
    clasificacionPrevia3 = " "; 

    ObjSaldosMovimientosFA totalesSubActivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSubInactivos = new ObjSaldosMovimientosFA(); 

    ObjSaldosMovimientosFA etiquetasTemp =  new ObjSaldosMovimientosFA(); 
    ObjSaldosMovimientosFA totalesRegion = new ObjSaldosMovimientosFA();
    boolean acumulaRegion = true; 
    
    int contadorParticipantes = 0; 
    String regionAnterior = ""; 

    String segmentosS = "";
    int numeroSegmentosS = 0;

    if(parametros.get("93") != null && !parametros.get("93").equals("No")){ 
        segmentosS = (String)parametros.get("93");
        for(int g_idx=0; g_idx<segmentosS.length(); g_idx++){ 
            if(segmentosS.charAt(g_idx) == '1'){
                numeroSegmentosS++;
            }
        }
    }
    System.out.println("EDO.CTA OK4:::estadoDeCuentaEmpresaFA_2_FA_1.jsp");
    int porcentaje=-1;

    if (cuentasActivas != null) {
        for(int i_loop=0; i_loop < cuentasActivas.size(); i_loop++){ 
            
            int porcentajeAux=(int)(((double)i_loop/cuentasActivas.size())*100);
            if(porcentaje !=porcentajeAux){
                System.out.println("Porc: "+porcentajeAux+"%\t"+i_loop+"/"+cuentasActivas.size());
                porcentaje=porcentajeAux;
            }
            osmfa = (ObjSaldosMovimientosFA)cuentasActivas.elementAt(i_loop);
            if (osmfa == null) {
                System.out.println("WARN FA_1.jsp: osmfa es NULL en cuentasActivas en el índice " + i_loop);
                continue; 
            }

            if(op != null && op.equals("real") ){
                if (cuentasActivasDiaDespues != null && i_loop < cuentasActivasDiaDespues.size()) {
                    ObjSaldosMovimientosFA osmfaDiaDespues =  (ObjSaldosMovimientosFA)cuentasActivasDiaDespues.elementAt(i_loop);
                    if (osmfaDiaDespues != null) {
                        osmfa.intApoEmpresa += osmfaDiaDespues.intApoEmpresa;
                        osmfa.intApoEmpleado += osmfaDiaDespues.intApoEmpleado;
                        osmfa.intApoVoluntaria += osmfaDiaDespues.intApoVoluntaria;
                        osmfa.intAportacionExtraordinaria += osmfaDiaDespues.intAportacionExtraordinaria;
                        osmfa.intRecibidosPorPrestamo += osmfaDiaDespues.intRecibidosPorPrestamo;
                        osmfa.saldoEgresos += osmfaDiaDespues.intPrestamo;
                        osmfa.intPrestamo += osmfaDiaDespues.intPrestamo;
                    } else {
                        System.out.println("WARN FA_1.jsp: osmfaDiaDespues es NULL en el índice " + i_loop);
                    }
                } else {
                     System.out.println("WARN FA_1.jsp: cuentasActivasDiaDespues es NULL o i_loop fuera de rango.");
                }
            }

            if(i_loop%2==0){ 
                color="bgcolor=\"#C9E0ED\"";
                borderColor = "#C9E0ED";
            }else{
                color="bgcolor=\"#dddddd\"";
                borderColor = "#dddddd";
            }
%>
<%
    if(paramClasificacion != null && !"No".equals(paramClasificacion)){
        clasificacionActual = " ";
        
        if(parametros.get("185") != null && ((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            if (objGrupo != null && objGrupo.getIdGrupo() != 0) {
                Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
                cadenaClasificacion = (String)rFinal.get("msgSegmento");
            } else {
                 cadenaClasificacion = "Error: Grupo no disponible para clasificación Seg.";
            }
        }
        if(cadenaClasificacion == null) cadenaClasificacion = "";
        clasificacionActual += cadenaClasificacion;

        if(!clasificacionActual.equals(clasificacionPrevia3)){
            osmfa = new sis.neg.NegClasificacion().completaClasificacionParticipante(osmfa); 
            clasificacionPrevia3 = clasificacionActual;
            contadorSubtotales++;
        }
    }
%>
<%if(contadorSubtotales>1 && parametros.get("141") != null && ((String)parametros.get("141")).equals("Si")){
    if(paramClasificacion != null && !"No".equals(paramClasificacion)){
        clasificacionActual = " "; 

        if(parametros.get("185") != null && ((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
             if (objGrupo != null && objGrupo.getIdGrupo() != 0) {
                Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
                cadenaClasificacion = (String)rFinal.get("msgSegmento");
             } else {
                 cadenaClasificacion = "Error: Grupo no disponible para clasificación Seg.";
             }
        }
        if(cadenaClasificacion == null) cadenaClasificacion = "";
        clasificacionActual += cadenaClasificacion;

        if(!clasificacionActual.equals(clasificacionPrevia2)){
            clasificacionPrevia2 = clasificacionActual;
%>
<%if(totalesSubActivos != null && totalesSubActivos.sucursal != null && !(totalesSubActivos.sucursal.equals("0"))){%>
<%//@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1a.jsp" %>
<%}%>
<%if(osmfa != null && osmfa.region != null && !regionAnterior.equals(osmfa.region)){%>
<%//@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1b.jsp" %>
<%}%>
<%}}}%>
<%
    if(paramClasificacion != null && !"No".equals(paramClasificacion)){
        clasificacionActual = " ";

        if(parametros.get("185") != null && ((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            if (objGrupo != null && objGrupo.getIdGrupo() != 0) {
                Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
                cadenaClasificacion = (String)rFinal.get("msgSegmento");
                etiquetasTemp = (ObjSaldosMovimientosFA)rFinal.get("osmfaFinal");
                if(etiquetasTemp == null) etiquetasTemp = new ObjSaldosMovimientosFA(); 
            } else {
                cadenaClasificacion = "Error: Grupo no disponible para clasificación Seg.";
                etiquetasTemp = new ObjSaldosMovimientosFA();
            }
        }
        if(cadenaClasificacion == null) cadenaClasificacion = "";
        clasificacionActual += cadenaClasificacion;

        if(!clasificacionActual.equals(clasificacionPrevia)){
            clasificacionPrevia = clasificacionActual;
            totalesSubActivos = new ObjSaldosMovimientosFA();
            contadorParticipantes = 0;

            if(osmfa != null && osmfa.region != null && !regionAnterior.equals(osmfa.region)){ 
                totalesRegion = new ObjSaldosMovimientosFA();
            }

            if (osmfa != null) regionAnterior = osmfa.region; 
            
            if(parametros.get("185") != null && ((String)parametros.get("185")).equals("No")){
                if (osmfa != null) totalesSubActivos.sucursal = osmfa.sucursal; 
                if (osmfa != null) totalesRegion.region =   osmfa.region; 
            }else{
                totalesSubActivos.sucursal = etiquetasTemp.sucursal;
                totalesRegion.region =   etiquetasTemp.region;
            }
%>
    <tr>
        <td colspan="30" style="padding-left: 15px"> <%-- Ajustar colspan según el número real de columnas finales --%>
            <%=clasificacionActual%>
        </td>
    </tr>
<%}}%>
<%
//En esta seccion del reporte se muestran los participantes
%>

<%
    // ... (dentro del bucle for, después de que osmfa se ha definido y verificado que no es null) ...

    // Debug: Forzar el uso de osmfa para que el compilador esté seguro de su existencia y tipo
    if (osmfa != null) {
        String testNombreParticipante = osmfa.nombre; // Solo para asegurar que el compilador "vea" osmfa
        System.out.println("DEBUG FA_1.jsp: Preparando para incluir _PA.jsp. Participante: " + testNombreParticipante);
    } else {
        System.out.println("ERROR FA_1.jsp: osmfa es NULL justo antes de incluir _PA.jsp. Saltando include.");
        // Podrías incluso no incluir el JSP si osmfa es null aquí:
        // continue; // o alguna otra lógica de manejo de error
    }
%>

<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_PA.jsp" %>
    <%}%> <%-- Cierre del if (cuentasActivas != null) y del bucle for --%>
<%
    if(paramClasificacion != null && !"No".equals(paramClasificacion) && parametros.get("141") != null && ((String)parametros.get("141")).equals("Si")){
%>
<%if(totalesSubActivos != null && totalesSubActivos.sucursal != null && !(totalesSubActivos.sucursal.equals("0"))){
%>
<%//@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1a.jsp" %>
<%}
%>
<%//@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1b.jsp" %>
<%}}%>
<%
//En esta seccion del reporte se muestran los TOTALES
%>
<%//@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_TPA.jsp" %>
</table>
<%--@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_2.jsp" --%>
