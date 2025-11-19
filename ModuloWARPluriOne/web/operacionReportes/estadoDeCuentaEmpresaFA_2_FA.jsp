<%@page import="sis.neg.HerramientasFecha"%>
<table  class="tabla_borde" width="100%" border="0" cellspacing="0">
<%
// APORTACIONES
if(valoresReporte.charAt(0)=='1') colSpanApo++;
if(valoresReporte.charAt(2)=='1') colSpanApo++;
if(valoresReporte.charAt(4)=='1') colSpanApo++;
if( (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 23 && valoresReporte.charAt(23)=='1') ) colSpanApo++;
if(valoresReporte.charAt(6)=='1') colSpanApo++;

// INTERESES
isSolectron = (nombreSolectron != null && nombreSolectron.indexOf("SOLECTRON") >= 0);
if (isSolectron) {
    colSpanInt = 1; // Columna "Total"
    if (valoresReporte.length() > 31 && valoresReporte.charAt(31) == '1') { // Columna adicional "Total: P.A.L."
        colSpanInt++;
    }
} else {
    if(valoresReporte.charAt(1)=='1') colSpanInt++;
    if(valoresReporte.charAt(3)=='1') colSpanInt++;
    if(valoresReporte.charAt(5)=='1') colSpanInt++;
    if( (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 24 && valoresReporte.charAt(24)=='1') ) colSpanInt++;
    if(valoresReporte.charAt(7)=='1') colSpanInt++;
    if(valoresReporte.length() > 31 && valoresReporte.charAt(31)=='1') colSpanInt++; // "Total: P.A.L." para no Solectron
}


// TOTAL RECIBIDO
if(valoresReporte.length() > 21 && valoresReporte.charAt(21)=='1') colSpanTotalRecibido++;
if(valoresReporte.length() > 19 && valoresReporte.charAt(19)=='1') colSpanTotalRecibido++;
if(valoresReporte.length() > 20 && valoresReporte.charAt(20)=='1') colSpanTotalRecibido++;
if(valoresReporte.length() > 26 && valoresReporte.charAt(26)=='1') colSpanTotalRecibido++;
if(valoresReporte.length() > 38 && valoresReporte.charAt(38)=='1') colSpanTotalRecibido++;
if(valoresReporte.length() > 27 && valoresReporte.charAt(27)=='1') colSpanTotalRecibido++;


// PRESTAMOS (cálculo base)
if(valoresReporte.charAt(8)=='1') colSpanPre++;
if(valoresReporte.charAt(9)=='1') colSpanPre++;
if(valoresReporte.charAt(10)=='1') colSpanPre++; // Comisión de Préstamo (potencialmente se mueve)
if(valoresReporte.charAt(11)=='1') colSpanPre++;
if(valoresReporte.charAt(12)=='1') colSpanPre++;
if(valoresReporte.charAt(13)=='1') colSpanPre++;
if(valoresReporte.length() > 25 && valoresReporte.charAt(25)=='1') colSpanPre++;

// PRIMA
if(valoresReporte.length() > 34 && valoresReporte.charAt(34)=='1' && (tipoArchivoAportacion.equals("3") || tipoArchivoAportacion.equals("6"))) colSpanPrimas++;


// COMISIONES (cálculo base)
String param199 = (String)parametros.get("199");
if (param199 == null) param199 = "No"; // Valor por defecto

if(valoresReporte.length() > 33 && valoresReporte.charAt(33)=='1' && (tipoArchivoAportacion.equals("3") || tipoArchivoAportacion.equals("6"))) colSpanComisiones++;
if(valoresReporte.length() > 37 && valoresReporte.charAt(37)=='1') colSpanComisiones++;
if(valoresReporte.length() > 54 && valoresReporte.charAt(54)=='1') colSpanComisiones++;
if(valoresReporte.length() > 55 && valoresReporte.charAt(55)=='1') colSpanComisiones++;
if(valoresReporte.length() > 56 && valoresReporte.charAt(56)=='1') colSpanComisiones++;
if(valoresReporte.length() > 57 && valoresReporte.charAt(57)=='1') colSpanComisiones++;
if(valoresReporte.length() > 35 && valoresReporte.charAt(35)=='1') colSpanComisiones++;
if(valoresReporte.length() > 39 && valoresReporte.charAt(39)=='1') colSpanComisiones++;

// Ajustar colSpanPre y colSpanComisiones para la primera fila de encabezados
int finalColSpanPre = colSpanPre;
int finalColSpanComisiones = colSpanComisiones;
boolean comisionPrestamoColVisible = (valoresReporte.length() > 10 && valoresReporte.charAt(10)=='1');

if (comisionPrestamoColVisible && "Si".equals(param199)) {
    finalColSpanPre = colSpanPre - 1; 
    finalColSpanComisiones = colSpanComisiones + 1; 
}


// RETIROS
if(valoresReporte.charAt(14)=='1') colSpanRet++;
if(valoresReporte.charAt(15)=='1') colSpanRet++;
if(valoresReporte.length() > 22 && valoresReporte.charAt(22)=='1') colSpanRet++;
if(valoresReporte.length() > 43 && valoresReporte.charAt(43)=='1') colSpanRet++;
if( (("3".equals(tipoArchivoAportacion) || "6".equals(tipoArchivoAportacion)) && valoresReporte.length() > 32 && valoresReporte.charAt(32)=='1') ) colSpanRet++;
if(valoresReporte.charAt(16)=='1') colSpanRet++;
if(valoresReporte.length() > 47 && valoresReporte.charAt(47)=='1') colSpanRet++;
if(valoresReporte.length() > 48 && valoresReporte.charAt(48)=='1') colSpanRet++;
if(valoresReporte.length() > 49 && valoresReporte.charAt(49)=='1') colSpanRet++;
if(valoresReporte.length() > 50 && valoresReporte.charAt(50)=='1') colSpanRet++;
if(valoresReporte.length() > 51 && valoresReporte.charAt(51)=='1') colSpanRet++;
if(valoresReporte.length() > 52 && valoresReporte.charAt(52)=='1') colSpanRet++;
if(valoresReporte.length() > 53 && valoresReporte.charAt(53)=='1') colSpanRet++;

// TRANSITO
if(valoresReporte.charAt(17)=='1') colSpanMovs++;
if(valoresReporte.charAt(18)=='1') colSpanMovs++;
%>
	<tr>
		<td rowspan="2" class="imprimir_titulos"  bgcolor="#1369A2" align="center" >PERIODO</td>
		<%valorColspan++;%>
		<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" class="imprimir_titulos" bgcolor="#1369A2" align="center">APORTACIONES</td>
		<%}%>
		<%if(colSpanInt>0){%>
		 <% if (isSolectron){
			if(valoresReporte.charAt(31)=='1'){colSpanInt=2;}  %>
		 	<td colspan="<%=colSpanInt%>" class="imprimir_titulos" bgcolor="#1369A2" align="center">INTERESES</td>
		 <%colSpanInt=1; }else{%>
			<td colspan="<%=colSpanInt%>" class="imprimir_titulos" bgcolor="#1369A2" align="center">INTERESES DEVENGADOS</td>
		<%}%>

		<%}if(colSpanTotalRecibido>0){%>
		<td class="imprimir_titulos" colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center">TOTAL RECIBIDO</td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Ahorro de Liquidaciones</td>
		<%valorColspan++;%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Ahorro de Liquidaciones Acumulado</td>
		<%valorColspan++;%>
		<%}%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2" >SALDO FINAL INGRESOS</td>
		<%valorColspan++;%>
		<%if(colSpanPre>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_titulos" colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center">PRESTAMOS</td>
                    <%} else {%>
                        <td class="imprimir_titulos" colspan="<%=colSpanPre-1%>" bgcolor="#1369A2" align="center">PRESTAMOS</td>
                    <%}%>
		<%}%>
		<%if(colSpanComisiones>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_titulos" colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center">COMISIONES</td>
                    <%} else {%>
                        <td class="imprimir_titulos" colspan="<%=colSpanComisiones+1%>" bgcolor="#1369A2" align="center">COMISIONES</td>
                    <%}%>
		<%}if(colSpanPrimas>0){%>
		<td class="imprimir_titulos" colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center">PRIMA SEGURO DE VIDA</td>
		<%valorColspan++;}%>
		<%if(colSpanRet>0){%>
		<td class="imprimir_titulos" colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center">RETIROS</td>
		<%}%>
		<%if(valoresReporte.charAt(30)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Recuperaci&oacute;n de Pr&eacute;stamos por Liquidaciones</td>
		<%valorColspan++;}%>
        <%if(valoresReporte.charAt(44)=='1'){%>   
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Recuperaci&oacute;n de Retiros por Liquidaciones</td>
		<%valorColspan++;}%>
		
                <%if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Recuperaci&oacute;n de Comisión por Administración</td>
		<%valorColspan++;}%>
                <%
                if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Recuperaci&oacute;n de Comision de Retiro</td>
		<%valorColspan++;}%>
                <%if(colSpanMovs>0){%>
		<td class="imprimir_titulos" colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center">MOVIMIENTOS EN TRANSITO</td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO FINAL EGRESOS</td>
		<%valorColspan++;valorColspan++;%>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
                <td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO</td>
                <%}%>
                <%if( ((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){%>
                <td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">PORCENTAJE DE INVERSION</td>
                <%}%>
	</tr>
	<tr>
		<%
		ap1="Empresa";
		ap2="Participante";
		ap3="Voluntaria";
                ap4="Extraordinaria";
		if(tipoArchivoAportacion.equals("3") | tipoArchivoAportacion.equals("6")){

                parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

            ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
            ap2=ap2.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
            ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
            ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
		}

		if(valoresReporte.charAt(0)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; } if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }%>

		 <%if (isSolectron){ %>
 		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		 <%valorColspan++;}else{%>
		<% if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(24)=='1')){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; } if(valoresReporte.charAt(7)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total: Participantes Activos y Liquidados</td>
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses recibidos por Prestamos</td>
		<%valorColspan++; } if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés de Pago Excedido</td>
		<%valorColspan++; } if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por liquidaciones</td>
		<%valorColspan++; } if(valoresReporte.charAt(38)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Premio al Ahorro</td>
		<%valorColspan++; } if(valoresReporte.charAt(27)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }if(valoresReporte.charAt(8)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Prestamos</td>
		<%valorColspan++; } if(valoresReporte.charAt(9)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Interés sobre Prestamos</td>
		<%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión de Préstamo</td>
                    <%}%>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Intereses</td>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total Pagos</td>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total Prestamos Acumulado</td>
		<%valorColspan++; } if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depósito <%=ap4%></td>
		<%valorColspan++; } if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Retiro</td>
                <%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Préstamo</td>
                    <%}%>
		<%valorColspan++; } if(valoresReporte.charAt(35)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(15)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(22)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if(valoresReporte.charAt(43)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%valorColspan++; } if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; }
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap1%></td>
		<%valorColspan++; }if(valoresReporte.charAt(48)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap2%></td>
		<%valorColspan++; }if(valoresReporte.charAt(49)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap3%></td>
		<%valorColspan++; }if(valoresReporte.charAt(50)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Pago Excedido</td>
		<%valorColspan++; }if(valoresReporte.charAt(51)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Pr&eacute;stamos</td>
		<%valorColspan++; }if(valoresReporte.charAt(52)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Liquidaci&oacute;n</td>
		<%valorColspan++; }if(valoresReporte.charAt(53)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td>
		<%valorColspan++; }
                

                if(valoresReporte.charAt(16)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses</td>
		<%valorColspan++; }	%>
	</tr>
        
        <%
        ObjSaldosMovimientosFA osmfaInicio = new ObjSaldosMovimientosFA();
        double prestamoComisionAcumulada = 0.0;
        if(((String)(parametros.get("187"))).equals("Si")){
            long fechaAjustada = sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong((String)parametros.get("3"))),-1).getTime();
            osmfaInicio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosYL(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaAjustada), HerramientasFecha.obtenFinDia(fechaAjustada));
        %>
        <tr><td></td></tr>
	<tr>
		<td class="imprimir_resultados"  align="left" bordercolor="#1369A2" bgcolor="#1369A2">Saldos Iniciales</td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.apoEmpresa)%></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>
			<% if (isSolectron){%>
			<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.saldoIntereses-osmfaInicio.intRecibidosPorPrestamo)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intApoEmpresa)%></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.saldoInteresesTP)%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.liquidacion)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.liquidacion)%></td>
		<%}%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {
                        prestamoComisionAcumulada += osmfaInicio.comision;%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoPrestamos()-prestamoComisionAcumulada)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision)%></td>
                    <%}%>
		<%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoComisiones()+osmfaInicio.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}

                if(valoresReporte.charAt(16)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.recuperacionDeRetirosPorLiquidaciones)%></td>
		
                <%/*TODO esto es lo ultimo*/%>
                <%}
                if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>
		
                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>
                
                <%} if(valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoEgresos())%></td>
		<%} if(valoresReporte.charAt(40)=='1'){%>
                <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
	</tr>
        <tr><td></td></tr>
        <%}%>
        
	<%color="";
	borderColor = "";
	j=0;

	verificaPrimerMes = false;
	verificaSaldo = 0.0;
	ahorroLiqTot = 0.0;
        double comisionAnterior = 0, porcentajeIntTot = 0;

        Vector reporteDeRendimientos = new Vector();

	for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) saldosPeriodos.elementAt(i);
                double saldoFinal = 0;
                /*Adecuacion Infonavit*/
                if(op.equals("real")){
                if(i == (periodos.size()-1)){

                    osmfa.intApoEmpresa += objMovsDiaDespues.intApoEmpresa;
                    osmfa.intApoEmpleado += objMovsDiaDespues.intApoEmpleado;
                    osmfa.intApoVoluntaria += objMovsDiaDespues.intApoVoluntaria;
                    osmfa.intAportacionExtraordinaria += objMovsDiaDespues.intAportacionExtraordinaria;
                    osmfa.intRecibidosPorPrestamo += objMovsDiaDespues.intRecibidosPorPrestamo;

                    osmfa.intPrestamo += objMovsDiaDespues.intPrestamo;
                    osmfa.saldoEgresos += objMovsDiaDespues.intPrestamo;

                    osmfa.saldoTotalDelFondo += (objMovsDiaDespues.intApoEmpresa +
                    objMovsDiaDespues.intApoEmpleado +
                    objMovsDiaDespues.intApoVoluntaria +
                    objMovsDiaDespues.intAportacionExtraordinaria +
                    objMovsDiaDespues.intRecibidosPorPrestamo);
                }
                }

		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){

			if(j%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#dddddd\"";
				borderColor = "#dddddd";
			}
			ahorroLiqTot += osmfa.liquidacion;
			j++;//Utilizada debido a que puede haber meses intermedios sin movimitos que hagan que el color de 2 meses consecutivos pueda repetirse

                        osmfa.saldoTotalDelFondo += osmfaInicio.getSaldoIngresos();
                        osmfa.saldoEgresos += osmfaInicio.getSaldoEgresos();//NONONO - comisionAnterior;

                        porcentajeIntTot += osmfa.porcentajeInt;

                        if(((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")){
                            ObjReporteRendimiento objReporteRendimiento = new ObjReporteRendimiento();
                            objReporteRendimiento.setMes(objPeriodo.getPeriodo());
                            objReporteRendimiento.setAportaciones(osmfa.saldoAportaciones-osmfaInicio.getSaldoAportaciones());
                            objReporteRendimiento.setIntereses(osmfa.saldoIntereses-osmfaInicio.getSaldoIntereses());
                            objReporteRendimiento.setRetiros(osmfa.getSaldoRetiro()-osmfaInicio.getSaldoRetiro());
                            objReporteRendimiento.setLiquidaciones(osmfa.liquidacion);
                            objReporteRendimiento.setInteresMensual(osmfa.porcentajeInt);
                            reporteDeRendimientos.add(objReporteRendimiento);
                        }

	%>
        <%if(i==-1){%>
	<tr>
		<td   class="imprimir_campos" <%=color%> ><%=objPeriodo.getPeriodo()%></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa-osmfaInicio.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado-osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria-osmfaInicio.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria-osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoAportaciones-osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>

		<% if (isSolectron){
			 interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
			 %>
			 <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa-osmfaInicio.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado-osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria-osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria-osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoIntereses-osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(31)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP-osmfaInicio.saldoInteresesTP)%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo-osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido-osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido-osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion-osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro-osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido()-osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.ahorroDeLiquidaciones)%></td>
		<%}%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoTotalDelFondo-osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.prestamo-osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo-osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision-osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital-osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses-osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrepago-osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos-osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {
                        prestamoComisionAcumulada += (osmfa.comision-osmfaInicio.comision);%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero((osmfa.saldoPrestamos-osmfaInicio.getSaldoPrestamos())-(prestamoComisionAcumulada))%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr-osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion-osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision2-osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision3-osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision4-osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision5-osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro-osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision-osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones()-osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero((osmfa.getSaldoComisiones()-osmfaInicio.getSaldoComisiones())+(osmfa.comision-osmfaInicio.comision))%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro-osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa-osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante-osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol-osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido-osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias-osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa-osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado-osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol-osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido-osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres-osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq-osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro-osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}

                if(valoresReporte.charAt(16)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro()-osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeRetirosPorLiquidaciones)%></td>
                
                
                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(0)%></td>
                
                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(0)%></td>
                
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoEgresos-osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(saldoFinal)%></td>
                <%}%>
                <%if( ((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){%>
                <td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>
                <%}%>
	</tr>
        <%}else{%>
        <tr>
		<td   class="imprimir_campos" <%=color%> ><%=objPeriodo.getPeriodo()%></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoAportaciones)%></td>
		<%}%>

		<% if (isSolectron){
			 interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
			 %>
			 <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP)%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(31)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP)%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.ahorroDeLiquidaciones)%></td>
		<%}%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoTotalDelFondo)%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrepago)%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos)%></td>
                    <%} else {
                        prestamoComisionAcumulada += osmfa.comision;%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos-prestamoComisionAcumulada)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)%></td>
		<%}

                if(valoresReporte.charAt(16)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro() )%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeRetirosPorLiquidaciones)%></td>
         
                
                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeComisionPorAdministracion)%></td>
      
                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeComisionDeRetiro)%></td>

                <%}if(valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoEgresos)%></td>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){

               // osmfa.saldoEgresos += osmfa.comisionAdministracion;
                %>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.saldoTotalDelFondo - osmfa.saldoEgresos)%></td>
                <%}%>
                <%if( ((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){%>
                <td class="imprimir_campos" align="right" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>
                <%}%>
	</tr>
        <%}%>
	<%}}
        if(((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")){
            session.setAttribute("reporteDeRendimientos", reporteDeRendimientos);
        }
        %>

	<tr>
		<td class="imprimir_resultados"  align="left" bordercolor="#1369A2" bgcolor="#1369A2">Totales</td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>
			<% if (isSolectron){
				interesSolectron=totalesAcumulados.saldoIntereses-totalesAcumulados.intRecibidosPorPrestamo;
				%>
			<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoInteresesTP+osmfaInicio.getSaldoIntereses())%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoTotalDelFondo+osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prestamo+osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPrestamo+osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoCapital+osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoIntereses+osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrepago+osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero((totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())-(totalesAcumulados.comision+osmfaInicio.comision))%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionDepositosExtr+osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionAdministracion+osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision2+osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision3+osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision4+osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision5+osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionRetiro+osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero((totalesAcumulados.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(totalesAcumulados.comision+osmfaInicio.comision))%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionSeguro+osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroEmpresa+osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipante+osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipanteVol+osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPagoExcedido+osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroExtraordinarias+osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpresa+osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleado+osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleadoVol+osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntPagoExcedido+osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXPres+osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXLiq+osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPremioAlAhorro+osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoRetiro()+osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeRetirosPorLiquidaciones)%></td>
                
                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeComisionPorAdministracion)%></td>
                
                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeComisionDeRetiro)%></td>
              
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoEgresos+osmfaInicio.getSaldoEgresos())%></td>
		<%} if(valoresReporte.charAt(40)=='1'){%>
                <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero((totalesAcumulados.saldoTotalDelFondo - totalesAcumulados.saldoEgresos)+
                        osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos()
                        )%></td>
		<%}%>
                <%if( ((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){
                %>
                <td class="imprimir_resultados" align="right" bordercolor="#1369A2" bgcolor="#1369A2"> <a href="#" onclick="javascript:muestraDetalleRendimiento()"  ><%=HerramientasFormato.formatoNumeroS$((porcentajeIntTot/periodos.size())*12)%>%</a></td>
                <%}%>
	</tr>

        <%if(((String)(parametros.get("188"))).equals("Si")){%>
        <tr><td></td></tr>
	<tr>
		<td class="imprimir_resultados"  align="left" bordercolor="#1369A2" bgcolor="#1369A2">Saldos Finales</td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>
			<% if (isSolectron){
				interesSolectron=totalesAcumulados.saldoIntereses-totalesAcumulados.intRecibidosPorPrestamo;
				%>
			<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoInteresesTP+osmfaInicio.getSaldoIntereses())%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoTotalDelFondo+ osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prestamo+ osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPrestamo+ osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoCapital+ osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoIntereses+ osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrepago+ osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero((totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())-(totalesAcumulados.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionDepositosExtr+ osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionAdministracion+ osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision2+ osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision3+ osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision4+ osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision5+ osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionRetiro+ osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero((totalesAcumulados.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())+(totalesAcumulados.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionSeguro+ osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroEmpresa+ osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipante+ osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipanteVol+ osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPagoExcedido+ osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroExtraordinarias+ osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpresa+osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleado+osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleadoVol+osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntPagoExcedido+osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXPres+osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXLiq+osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPremioAlAhorro+osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}	

                if(valoresReporte.charAt(16)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoRetiro()+ osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeRetirosPorLiquidaciones)%></td>
		
                
                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>
                
                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>
              
                <%} if(valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.movTransito+ osmfaInicio.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intMovTransito+ osmfaInicio.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoEgresos + osmfaInicio.getSaldoEgresos())%></td>
		<%} if(valoresReporte.charAt(40)=='1'){%>
                <td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoTotalDelFondo - totalesAcumulados.saldoEgresos +
                        osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos()
                        )%></td>
		<%}%>
	</tr>
        <%}%>

</table>
<%valorColspan++;valorColspan++;valorColspan++;

System.out.println("colSpanApo = " + colSpanApo);
System.out.println("colSpanInt = " + colSpanInt);
System.out.println("isSolectron = " + isSolectron);
System.out.println("colSpanTotalRecibido = " + colSpanTotalRecibido);
System.out.println("colSpanPre = " + colSpanPre);
System.out.println("colSpanComisiones = " + colSpanComisiones);
System.out.println("colSpanPrimas = " + colSpanPrimas);
System.out.println("colSpanRet = " + colSpanRet);
System.out.println("colSpanMovs = " + colSpanMovs);
System.out.println("valorColspan = " + valorColspan);
System.out.println("fechaSeleccionada = " + fechaSeleccionada);
System.out.println("fechaFinFondo = " + fechaFinFondo);
System.out.println("ap1 = " + ap1);
System.out.println("ap2 = " + ap2);
System.out.println("ap3 = " + ap3);
System.out.println("ap4 = " + ap4);
System.out.println("cadFechaInicio = " + cadFechaInicio);
System.out.println("cadFechaFin = " + cadFechaFin);
System.out.println("op = " + op);
System.out.println("origenFecha = " + verif);
%>
<br><br><br>


<jsp:include page="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1.jsp" flush="true">
    <jsp:param name="colSpanApo" value="<%=colSpanApo%>" />
    <jsp:param name="colSpanInt" value="<%=colSpanInt%>" />
    <jsp:param name="isSolectron" value="<%=isSolectron%>" />
    <jsp:param name="colSpanTotalRecibido" value="<%=colSpanTotalRecibido%>" />
    <jsp:param name="colSpanPre" value="<%=colSpanPre%>" />
    <jsp:param name="colSpanComisiones" value="<%=colSpanComisiones%>" />
    <jsp:param name="colSpanPrimas" value="<%=colSpanPrimas%>" />
    <jsp:param name="colSpanRet" value="<%=colSpanRet%>" />
    <jsp:param name="colSpanMovs" value="<%=colSpanMovs%>" />
    <jsp:param name="valorColspan" value="<%=valorColspan%>" />
    <jsp:param name="fechaSeleccionada" value="<%=fechaSeleccionada%>" />
    <jsp:param name="fechaFinFondo" value="<%=fechaFinFondo%>" />
    <jsp:param name="ap1" value="<%=ap1%>" />
    <jsp:param name="ap2" value="<%=ap2%>" />
    <jsp:param name="ap3" value="<%=ap3%>" />
    <jsp:param name="ap4" value="<%=ap4%>" />
    <jsp:param name="cadFechaInicio" value="<%=cadFechaInicio%>" />
    <jsp:param name="cadFechaFin" value="<%=cadFechaFin%>" />
    <jsp:param name="op" value="<%=op%>" />
    <jsp:param name="origenFecha" value="<%=verif%>" />
    <jsp:param name="tipoArchivoAportacion" value="<%=tipoArchivoAportacion%>" />
    
</jsp:include>
<% if(request.getParameter("descarga")==null){ %>
	<table width="100%">
	<tr>
		<td class="texto"  align="center">
			<DIV id="panel" style ="display: block" align="center">
			<input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();">
			<br>
			Imprimir
			<%--br />
			<a href="estadoDeCuentaEmpresaFA_2.jsp?fechaElegida=<%//= fechaEnCalendario %>&descarga=yes">Descargar</a--%>
			</DIV>
		</td>
	</tr>
	</table>
<% } %>
</body>
</html>