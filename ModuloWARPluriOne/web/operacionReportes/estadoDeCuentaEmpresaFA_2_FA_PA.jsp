<%-- estadoDeCuentaEmpresaFA_2_FA_PA.jsp --%>
<%-- Incluido en estadoDeCuentaEmpresaFA_2_FA_1.jsp --%>
<%-- Variables esperadas del padre: osmfa, valoresReporte, parametros, tipoArchivoAportacion, isSolectron, 
     ap1_local, ap2_local, ap3_local, ap4_local, color, borderColor, totalesSubActivos, 
     acumulaRegion, totalesRegion, contadorParticipantes, HerramientasFormato, colSpanInt 
--%>
<tr <%=color%>>
<% 
    int totalErrorColspan = 60; // Ajusta si es necesario para abarcar todas las columnas
    String participanteIdDebug = "OSMFA_NULO_AL_INICIO_DE_PA_JSP";
    String participanteNombreDebug = "NombreNoDisponible";

    if (osmfa != null) {
        participanteIdDebug = osmfa.identificadorReporte != null ? osmfa.identificadorReporte : "ID_Reporte_NULO";
        participanteNombreDebug = osmfa.nombre != null ? osmfa.nombre : "Nombre_NULO";
        // System.out.println("\n--- _PA.JSP: INICIO FILA PARTICIPANTE ID: " + participanteIdDebug + ", Nombre: " + participanteNombreDebug + " ---");
    } else {
        System.out.println("\n--- _PA.JSP: INICIO FILA PARTICIPANTE - ERROR: osmfa ES NULL ---");
    }

    try {
        if (osmfa == null) {
            System.out.println("CRITICAL_ERROR en _PA.jsp: osmfa es NULL. No se pueden renderizar datos para esta fila.");
%>
            <td colspan="<%=totalErrorColspan%>" class="imprimir_campos" style="color:red; text-align:left; background-color:yellow;">
                Error Interno Crítico: Objeto de participante (osmfa) no disponible para esta fila. (ID: <%=participanteIdDebug%>)
            </td>
<%
        } else { // osmfa NO es null, proceder a renderizar
            String estatus_pa = ""; 
            if("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)){
                if(osmfa.estatus == 1){ estatus_pa = "Activo"; } 
                else if(osmfa.estatus == 312){ estatus_pa = "Jubilado"; } 
                else { estatus_pa = String.valueOf(osmfa.estatus); }
            }
%>
    <%if("Si".equals(parametros.get("143"))){%>
        <td bordercolor="<%=borderColor%>" class="imprimir_campos" align="center"><%=contadorParticipantes%></td>
    <%}%>
    <td bordercolor="<%=borderColor%>" class="imprimir_campos" align="left"><%=(osmfa.identificadorReporte != null ? osmfa.identificadorReporte : "&nbsp;")%></td>
    <td bordercolor="<%=borderColor%>" class="imprimir_campos" align="left"><%=(osmfa.nombre != null ? osmfa.nombre : "N/A")%></td>
    <%if("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)){%>
        <td bordercolor="<%=borderColor%>" class="imprimir_campos" align="center"><%=estatus_pa%></td>
    <%}%>

    <%-- DATOS PARA APORTACIONES --%>
    <% if(valoresReporte.length() > 0 && valoresReporte.charAt(0)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.apoEmpresa += osmfa.apoEmpresa; if(acumulaRegion)totalesRegion.apoEmpresa += osmfa.apoEmpresa; %><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td><% } %>
    <% if(valoresReporte.length() > 2 && valoresReporte.charAt(2)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.apoEmpleado += osmfa.apoEmpleado; if(acumulaRegion)totalesRegion.apoEmpleado += osmfa.apoEmpleado; %><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td><% } %>
    <% if(valoresReporte.length() > 4 && valoresReporte.charAt(4)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.apoVoluntaria += osmfa.apoVoluntaria; if(acumulaRegion)totalesRegion.apoVoluntaria += osmfa.apoVoluntaria; %><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td><% } %>
    <% if((("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 23 && valoresReporte.charAt(23)=='1') ){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.aportacionExtraordinaria += osmfa.aportacionExtraordinaria; if(acumulaRegion)totalesRegion.aportacionExtraordinaria += osmfa.aportacionExtraordinaria; %><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td><% } %>
    <% if(valoresReporte.length() > 6 && valoresReporte.charAt(6)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getSaldoAportaciones())%></b></td><% } %>

    <%-- DATOS PARA INTERESES --%>
    <% if (isSolectron){ 
        double interesSolectronData = osmfa.getSaldoIntereses() - osmfa.intPrestamo; 
    %>
        <td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(interesSolectronData)%></b></td>
        <% if(valoresReporte.length() > 31 && valoresReporte.charAt(31)=='1') { 
             if (colSpanInt == 2) { 
        %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP)%></b></td><%}
        } %>
    <%} else { // No Solectron %>
        <% if(valoresReporte.length() > 1 && valoresReporte.charAt(1)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intApoEmpresa += osmfa.intApoEmpresa; if(acumulaRegion)totalesRegion.intApoEmpresa += osmfa.intApoEmpresa; %><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td><% } %>
        <% if(valoresReporte.length() > 3 && valoresReporte.charAt(3)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intApoEmpleado += osmfa.intApoEmpleado; if(acumulaRegion)totalesRegion.intApoEmpleado += osmfa.intApoEmpleado; %><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td><% } %>
        <% if(valoresReporte.length() > 5 && valoresReporte.charAt(5)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intApoVoluntaria += osmfa.intApoVoluntaria; if(acumulaRegion)totalesRegion.intApoVoluntaria += osmfa.intApoVoluntaria; %><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td><% } %>
        <% if((("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 24 && valoresReporte.charAt(24)=='1') ){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria; if(acumulaRegion)totalesRegion.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria; %><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)%></td><% } %>
        <% if(valoresReporte.length() > 7 && valoresReporte.charAt(7)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getSaldoIntereses())%></b></td><% } %>
        <% if(valoresReporte.length() > 31 && valoresReporte.charAt(31)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP)%></b></td><% } %>
    <%}%>
    
    <%-- DATOS PARA TOTAL RECIBIDO --%>
    <% if(valoresReporte.length() > 21 && valoresReporte.charAt(21)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo; if(acumulaRegion)totalesRegion.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo; %><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)%></td><% } %>
    <% if(valoresReporte.length() > 19 && valoresReporte.charAt(19)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.pagoExcedido += osmfa.pagoExcedido; if(acumulaRegion)totalesRegion.pagoExcedido += osmfa.pagoExcedido; %><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td><% } %>
    <% if(valoresReporte.length() > 20 && valoresReporte.charAt(20)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intPagoExcedido += osmfa.intPagoExcedido; if(acumulaRegion)totalesRegion.intPagoExcedido += osmfa.intPagoExcedido; %><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)%></td><% } %>
    <% if(valoresReporte.length() > 26 && valoresReporte.charAt(26)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion; if(acumulaRegion)totalesRegion.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion; %><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)%></td><% } %>
    <% if(valoresReporte.length() > 38 && valoresReporte.charAt(38)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.premioAlAhorro += osmfa.premioAlAhorro; if(acumulaRegion)totalesRegion.premioAlAhorro += osmfa.premioAlAhorro; %><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro)%></td><% } %>
    <% if(valoresReporte.length() > 27 && valoresReporte.charAt(27)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido())%></b></td><% } %>

    <td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getSaldoFondo() + osmfa.getTotalRecibido())%></b></td>

    <%-- DATOS PARA PRESTAMOS --%>
    <% 
       String p_param199Local_PA_data_debug = (String)parametros.get("199"); 
       if (p_param199Local_PA_data_debug == null) p_param199Local_PA_data_debug = "No";
       boolean p_comisionPrestamoColVisible_PA_data_debug = (valoresReporte.length() > 10 && valoresReporte.charAt(10)=='1');
    %>
    <% if(valoresReporte.length() > 8 && valoresReporte.charAt(8)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.prestamo += osmfa.prestamo; if(acumulaRegion)totalesRegion.prestamo += osmfa.prestamo; %><%=HerramientasFormato.formatoNumero(osmfa.prestamo)%></td><% } %>
    <% if(valoresReporte.length() > 9 && valoresReporte.charAt(9)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intPrestamo += osmfa.intPrestamo; if(acumulaRegion)totalesRegion.intPrestamo += osmfa.intPrestamo; %><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td><% } %>
    <% if(p_comisionPrestamoColVisible_PA_data_debug && "No".equals(p_param199Local_PA_data_debug)){
        %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comision += osmfa.comision; if(acumulaRegion)totalesRegion.comision += osmfa.comision; %><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td><%
    } %>
    <% if(valoresReporte.length() > 11 && valoresReporte.charAt(11)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.prepagoCapital += osmfa.prepagoCapital; if(acumulaRegion)totalesRegion.prepagoCapital += osmfa.prepagoCapital; %><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td><% } %>
    <% if(valoresReporte.length() > 12 && valoresReporte.charAt(12)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.prepagoIntereses += osmfa.prepagoIntereses; if(acumulaRegion)totalesRegion.prepagoIntereses += osmfa.prepagoIntereses; %><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td><% } %>
    <% if(valoresReporte.length() > 13 && valoresReporte.charAt(13)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrepago())%></b></td><% } %>
    <% if(valoresReporte.length() > 25 && valoresReporte.charAt(25)=='1'){
        double saldoPrestamosMostrar_pa_debug = osmfa.getSaldoPrestamos();
        if ("Si".equals(p_param199Local_PA_data_debug) && p_comisionPrestamoColVisible_PA_data_debug) { 
            saldoPrestamosMostrar_pa_debug -= osmfa.comision;
        }
       %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(saldoPrestamosMostrar_pa_debug)%></b></td><%
    } %>
    
    <%-- DATOS PARA COMISIONES --%>
    <% if(valoresReporte.length() > 33 && valoresReporte.charAt(33)=='1' && (tipoArchivoAportacion.equals("3") || tipoArchivoAportacion.equals("6"))){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comisionDepositosExtr += osmfa.comisionDepositosExtr; if(acumulaRegion)totalesRegion.comisionDepositosExtr += osmfa.comisionDepositosExtr; %><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)%></td><% } %>
    <% if(valoresReporte.length() > 37 && valoresReporte.charAt(37)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comisionAdministracion += osmfa.comisionAdministracion; if(acumulaRegion)totalesRegion.comisionAdministracion += osmfa.comisionAdministracion; %><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)%></td><% } %>
    <% if(valoresReporte.length() > 54 && valoresReporte.charAt(54)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comision2 += osmfa.comision2; if(acumulaRegion)totalesRegion.comision2 += osmfa.comision2; %><%=HerramientasFormato.formatoNumero(osmfa.comision2)%></td><% } %>
    <% if(valoresReporte.length() > 55 && valoresReporte.charAt(55)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comision3 += osmfa.comision3; if(acumulaRegion)totalesRegion.comision3 += osmfa.comision3; %><%=HerramientasFormato.formatoNumero(osmfa.comision3)%></td><% } %>
    <% if(valoresReporte.length() > 56 && valoresReporte.charAt(56)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comision4 += osmfa.comision4; if(acumulaRegion)totalesRegion.comision4 += osmfa.comision4; %><%=HerramientasFormato.formatoNumero(osmfa.comision4)%></td><% } %>
    <% if(valoresReporte.length() > 57 && valoresReporte.charAt(57)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comision5 += osmfa.comision5; if(acumulaRegion)totalesRegion.comision5 += osmfa.comision5; %><%=HerramientasFormato.formatoNumero(osmfa.comision5)%></td><% } %>
    <% if(valoresReporte.length() > 39 && valoresReporte.charAt(39)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comisionRetiro += osmfa.comisionRetiro; if(acumulaRegion)totalesRegion.comisionRetiro += osmfa.comisionRetiro; %><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro)%></td><% } %>
    <% if(p_comisionPrestamoColVisible_PA_data_debug && "Si".equals(p_param199Local_PA_data_debug)){ 
        %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comision += osmfa.comision; if(acumulaRegion)totalesRegion.comision += osmfa.comision; %><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td><% 
    } %>
    <% if(valoresReporte.length() > 35 && valoresReporte.charAt(35)=='1'){
        double saldoComisionesMostrar_pa_debug = osmfa.getSaldoComisiones();
        if("Si".equals(p_param199Local_PA_data_debug) && p_comisionPrestamoColVisible_PA_data_debug){ 
            saldoComisionesMostrar_pa_debug += osmfa.comision;
        }
       %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(saldoComisionesMostrar_pa_debug)%></b></td><%
    } %>

    <%-- DATOS PARA PRIMA SEGURO DE VIDA --%>
    <% if(valoresReporte.length() > 34 && valoresReporte.charAt(34)=='1' && (tipoArchivoAportacion.equals("3") || tipoArchivoAportacion.equals("6"))){ %>
        <td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.comisionSeguro += osmfa.comisionSeguro; if(acumulaRegion)totalesRegion.comisionSeguro += osmfa.comisionSeguro; %><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro)%></td>
    <%} %>
        
    <%-- DATOS PARA RETIROS --%>
    <% if(valoresReporte.length() > 14 && valoresReporte.charAt(14)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroEmpresa += osmfa.retiroEmpresa; if(acumulaRegion)totalesRegion.retiroEmpresa += osmfa.retiroEmpresa; %><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)%></td><% } %>
    <% if(valoresReporte.length() > 15 && valoresReporte.charAt(15)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroParticipante += osmfa.retiroParticipante; if(acumulaRegion)totalesRegion.retiroParticipante += osmfa.retiroParticipante; %><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante)%></td><% } %>
    <% if(valoresReporte.length() > 22 && valoresReporte.charAt(22)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroParticipanteVol += osmfa.retiroParticipanteVol; if(acumulaRegion)totalesRegion.retiroParticipanteVol += osmfa.retiroParticipanteVol; %><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)%></td><% } %>
    <% if(valoresReporte.length() > 43 && valoresReporte.charAt(43)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroPagoExcedido += osmfa.retiroPagoExcedido; if(acumulaRegion)totalesRegion.retiroPagoExcedido += osmfa.retiroPagoExcedido; %><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido)%></td><% } %>
    <% if((("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 32 && valoresReporte.charAt(32)=='1') ){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroExtraordinarias += osmfa.retiroExtraordinarias; if(acumulaRegion)totalesRegion.retiroExtraordinarias += osmfa.retiroExtraordinarias; %><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)%></td><% } %>
    <% if(valoresReporte.length() > 47 && valoresReporte.charAt(47)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroIntEmpresa += osmfa.retiroIntEmpresa; if(acumulaRegion)totalesRegion.retiroIntEmpresa += osmfa.retiroIntEmpresa; %><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)%></td><% } %>
    <% if(valoresReporte.length() > 48 && valoresReporte.charAt(48)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroIntEmpleado += osmfa.retiroIntEmpleado; if(acumulaRegion)totalesRegion.retiroIntEmpleado += osmfa.retiroIntEmpleado; %><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)%></td><% } %>
    <% if(valoresReporte.length() > 49 && valoresReporte.charAt(49)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol; if(acumulaRegion)totalesRegion.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol; %><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)%></td><% } %>
    <% if(valoresReporte.length() > 50 && valoresReporte.charAt(50)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido; if(acumulaRegion)totalesRegion.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido; %><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)%></td><% } %>
    <% if(valoresReporte.length() > 51 && valoresReporte.charAt(51)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroIntRecXPres += osmfa.retiroIntRecXPres; if(acumulaRegion)totalesRegion.retiroIntRecXPres += osmfa.retiroIntRecXPres; %><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)%></td><% } %>
    <% if(valoresReporte.length() > 52 && valoresReporte.charAt(52)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroIntRecXLiq += osmfa.retiroIntRecXLiq; if(acumulaRegion)totalesRegion.retiroIntRecXLiq += osmfa.retiroIntRecXLiq; %><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)%></td><% } %>
    <% if(valoresReporte.length() > 53 && valoresReporte.charAt(53)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro; if(acumulaRegion)totalesRegion.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro; %><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)%></td><% } %>
    <% if(valoresReporte.length() > 16 && valoresReporte.charAt(16)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro())%></b></td><% } %>

    <%-- DATOS PARA COLUMNAS DE RECUPERACIÓN --%>
    <% if(valoresReporte.length() > 30 && valoresReporte.charAt(30)=='1'){%><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDePrestamosPorLiquidaciones)%></td><%} %>
    <% if(valoresReporte.length() > 44 && valoresReporte.charAt(44)=='1'){%><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeRetirosPorLiquidaciones)%></td><%} %>
    <% if(valoresReporte.length() > 45 && valoresReporte.charAt(45)=='1'){%><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeComisionPorAdministracion)%></td><%} %>
    <% if(valoresReporte.length() > 46 && valoresReporte.charAt(46)=='1'){%><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeComisionDeRetiro)%></td><%} %>

    <%-- DATOS PARA MOVIMIENTOS EN TRANSITO --%>
    <% if(valoresReporte.length() > 17 && valoresReporte.charAt(17)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.movTransito += osmfa.movTransito; if(acumulaRegion)totalesRegion.movTransito += osmfa.movTransito; %><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td><% } %>
    <% if(valoresReporte.length() > 18 && valoresReporte.charAt(18)=='1'){ %><td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><% totalesSubActivos.intMovTransito += osmfa.intMovTransito; if(acumulaRegion)totalesRegion.intMovTransito += osmfa.intMovTransito; %><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td><% } %>
    
    <%-- DATOS PARA SALDO FINAL EGRESOS --%>
    <% 
    boolean pa_mostrarSaldoFinalEgresosLocal_data_debug = (valoresReporte.length() > 8 && valoresReporte.charAt(8)=='1' || 
                                           (valoresReporte.length() > 11 && valoresReporte.charAt(11)=='1') || 
                                           (valoresReporte.length() > 12 && valoresReporte.charAt(12)=='1') || 
                                           (valoresReporte.length() > 14 && valoresReporte.charAt(14)=='1') || 
                                           (valoresReporte.length() > 15 && valoresReporte.charAt(15)=='1') || 
                                           (valoresReporte.length() > 22 && valoresReporte.charAt(22)=='1') || 
                                           (valoresReporte.length() > 43 && valoresReporte.charAt(43)=='1') || 
                                           (valoresReporte.length() > 16 && valoresReporte.charAt(16)=='1') || 
                                           (valoresReporte.length() > 17 && valoresReporte.charAt(17)=='1'));
    if(pa_mostrarSaldoFinalEgresosLocal_data_debug){
    %>
        <td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><% totalesSubActivos.saldoEgresos += osmfa.saldoEgresos; if(acumulaRegion)totalesRegion.saldoEgresos += osmfa.saldoEgresos; %><%=HerramientasFormato.formatoNumero(osmfa.saldoEgresos)%></b></td>
    <% } %>
    
    <%-- DATOS PARA SALDO --%>
    <% if(valoresReporte.length() > 40 && valoresReporte.charAt(40)=='1'){%>
        <td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><b><%=HerramientasFormato.formatoNumero(osmfa.getSaldoFondo() + osmfa.getTotalRecibido() - osmfa.saldoEgresos)%></b></td>
    <% } %>
    
    <%-- DATOS PARA PORCENTAJE DE INVERSION --%>
    <% 
    String pa_param155_local_data_pa_debug = (String)parametros.get("155"); 
    String pa_param178_local_data_pa_debug = (String)parametros.get("178"); 
    if(("1".equals(pa_param155_local_data_pa_debug) || "2".equals(pa_param155_local_data_pa_debug)) && "Si".equals(pa_param178_local_data_pa_debug) ){
    %>
        <td align="right" bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>
    <% } %>
<%
        // System.out.println("_PA.JSP ["+participanteIdDebug+"]: FIN FILA PARTICIPANTE PROCESADA CORRECTAMENTE.");
    } // Cierre del if (osmfa != null)
} catch (Exception e_pa_row) {
    // Imprimir al log del servidor SIEMPRE
    System.out.println("ERROR FATAL en _PA.jsp para participante: " + participanteIdDebug + " - " + e_pa_row.toString());
    e_pa_row.printStackTrace(); 
    
    // Intentar imprimir a la salida HTML del JSP
    try {
        out.println("");
        out.println("<td colspan=\"" + totalErrorColspan + "\" class=\"imprimir_campos\" style=\"color:red; text-align:left; background-color:yellow;\">");
        out.println("<b>Error al renderizar datos para participante: " + participanteIdDebug + "</b><br/>");
        out.println("Mensaje: " + e_pa_row.getMessage() + "<br/>");
        out.println("Tipo de Excepción: " + e_pa_row.getClass().getName() + "<br/>");
        out.println("Por favor, revise los logs del servidor (System.out o el .out del servidor WebLogic) para la traza de pila completa buscando \"ERROR FATAL en _PA.jsp\".");
        out.println("<pre style=\"text-align:left; white-space:pre-wrap;\">");
        // Imprimir la traza de pila al HTML de forma segura
        java.io.StringWriter sw = new java.io.StringWriter();
        e_pa_row.printStackTrace(new java.io.PrintWriter(sw));
        String stackTraceHtml = sw.toString();
        // Escapar caracteres HTML para evitar romper la página
        stackTraceHtml = stackTraceHtml.replaceAll("<", "&lt;").replaceAll(">", "&gt;");
        out.println(stackTraceHtml);
        out.println("</pre>");
        out.println("</td>");
    } catch (java.io.IOException ioe_catch) {
        // Si incluso imprimir el error al out del JSP falla, ya no hay mucho que hacer aquí.
        System.out.println("ERROR ADICIONAL en _PA.jsp: No se pudo escribir el mensaje de error al JspWriter: " + ioe_catch.toString());
    }
} // Cierre del try-catch
%>
</tr>
