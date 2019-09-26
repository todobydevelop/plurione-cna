
<table border="0"  width="100%" cellspacing="0"  class="tabla_borde" >
<%
/*APORTACIONES*/
if(valoresReporte.charAt(0)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(2)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(4)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(6)=='1') {colSpanApo++;colSpanIngresos++;}
if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")) {colSpanApo++;colSpanIngresos++;}

/*INTERESES*/
if(valoresReporte.charAt(1)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(3)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(5)=='1') {colSpanInt++;colSpanIngresos++;}
if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")) {colSpanInt++;colSpanIngresos++;}
//if(valoresReporte.charAt(30)=='1') colSpanInt++;//
if(valoresReporte.charAt(31)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(7)=='1') {colSpanInt++;colSpanIngresos++;}

// para solectron
int resultSolectron=nombreSolectron.indexOf("SOLECTRON");
if(resultSolectron >= 0){ colSpanInt=1; isSolectron=true; }


/*TOTAL RECIBIDO*/
if(valoresReporte.charAt(21)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(19)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(20)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(26)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(27)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(38)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}//Premio al Ahorro

/*PRESTAMOS*/
if(valoresReporte.charAt(8)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(9)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(10)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(11)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(12)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(13)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(25)=='1') {colSpanPre++;colSpanEgresos++;}

/*PRIMA*/
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(34)=='1' && ((String)parametros.get("164")).equals("No")) {colSpanPrimas++;colSpanEgresos++;}

/*COMISIONES*/
if(valoresReporte.charAt(35)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(37)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(54)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(55)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(56)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(57)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(39)=='1') colSpanComisiones++;//
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(33)=='1' && ((String)parametros.get("164")).equals("No")) {colSpanComisiones++;colSpanEgresos++;}
//if(valoresReporte.charAt(34)=='1') {colSpanComisiones++;colSpanEgresos++;}

/*RETIROS*/
if(valoresReporte.charAt(14)=='1') {colSpanRet++;}
if(valoresReporte.charAt(15)=='1') {colSpanRet++;}
if(valoresReporte.charAt(22)=='1') {colSpanRet++;}
if(valoresReporte.charAt(43)=='1') {colSpanRet++;}

if(valoresReporte.charAt(47)=='1') colSpanRet++;
if(valoresReporte.charAt(48)=='1') colSpanRet++;
if(valoresReporte.charAt(49)=='1') colSpanRet++;
if(valoresReporte.charAt(50)=='1') colSpanRet++;
if(valoresReporte.charAt(51)=='1') colSpanRet++;
if(valoresReporte.charAt(52)=='1') colSpanRet++;
if(valoresReporte.charAt(53)=='1') colSpanRet++;

        boolean esCajaFlex = tipoArchivoAportacion.equals("3");

        boolean sePublicanExt = false;
        if(objUsuario.getTipo()==3 || objUsuario.getTipo()==4){
             if(((String)parametros.get("164")).equals("No")){//Si no hay confidencialidad
                sePublicanExt=true;
             }
        }else{
            sePublicanExt=true;
        }
if(esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")) {colSpanRet++;}
if(valoresReporte.charAt(16)=='1'){ colSpanRet++;}

/*TRANSITO*/
if(valoresReporte.charAt(17)=='1') {colSpanMovs++;colSpanEgresos++;}
if(valoresReporte.charAt(18)=='1') {colSpanMovs++;colSpanEgresos++;}

colSpanApo2 = colSpanApo;
colSpanInt2 = colSpanInt;

		String ap1="Empresa";
		String ap2="Participante";
		String ap3="Voluntaria";
        String ap4="Extraordinaria";

%>

	<tr>
		<td rowspan="2"   bgcolor="#1369A2" align="center" class="imprimir_titulos">PERIODO</td>
		<%valorColspan++;%>
		<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">APORTACIONES</td>
		<%}%>
		<%if(colSpanInt>0){%>
		 <% if (isSolectron){
			if(valoresReporte.charAt(31)=='1'){colSpanInt=2;}  %>
		 	<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">INTERESES</td>
		 <% colSpanInt=1; }else{%>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">INTERESES DEVENGADOS</td>
		<%}%>

		<%}if(colSpanTotalRecibido>0){%>
		<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">TOTAL RECIBIDO</td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Liquidaciones</td>
		<%valorColspan++;%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Liquidaciones Acumulado</td>
		<%valorColspan++;%>
		<%}%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2"class="imprimir_titulos">SALDO FINAL INGRESOS</td>
		<%valorColspan++;%>
		<%if(colSpanPre>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">PRESTAMOS</td>
                    <%} else {%>
                        <td colspan="<%=colSpanPre-1%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">PRESTAMOS</td>
                    <%}%>
		<%}%>
		<%if(colSpanComisiones>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">COMISIONES</td>
                    <%} else {%>
                        <td colspan="<%=colSpanComisiones+1%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">COMISIONES</td>
                    <%}%>
		<%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center"class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
		<%valorColspan++;}%>
		<%
                if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">RETIROS</td>
		<%}%>
		<%if(valoresReporte.charAt(30)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Recuperaci&oacute;n de Pr&eacute;stamos por Liquidaciones</td>
		<%valorColspan++;}%>
        <%if(valoresReporte.charAt(44)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Recuperaci&oacute;n de Retiros por Liquidaciones</td>
		<%valorColspan++;}%>

                <%if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Recuperaci&oacute;n de Comisión por Administración</td>
		<%valorColspan++;}%>
                <%
                if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Recuperaci&oacute;n de Comision de Retiro</td>
		<%valorColspan++;}%>

		<%if(colSpanMovs>0){%>
		<td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2"class="imprimir_titulos">SALDO FINAL EGRESOS</td>
		<%valorColspan++;valorColspan++;%>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
                <td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO</td>
                <%}%>
                <%if( ((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){%>
                <td class="imprimir_titulos" rowspan="2"  align="right"  bgcolor="#1369A2">PORCENTAJE DE INVERSION</td>
                <%}%>
	</tr>
	<tr>
		<%

		if(tipoArchivoAportacion.equals("3") | tipoArchivoAportacion.equals("6")){
            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

			ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
			ap2=ap2.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
			ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
            ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
		}

		if(valoresReporte.charAt(0)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; } if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; } %>

		 <% if (isSolectron){ %>
 		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		 <%valorColspan++;}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; } if(valoresReporte.charAt(7)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; }%>
		<%}%>

		<% if(valoresReporte.charAt(31)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total: Participantes Activos y Liquidados</td>
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por Prestamos</td>
		<%valorColspan++; } if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Excedido</td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés de Pago Excedido</td>
		<%valorColspan++; } if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por liquidaciones</td>
		<%valorColspan++; } if(valoresReporte.charAt(38)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Premio al Ahorro</td>
		<%valorColspan++; } if(valoresReporte.charAt(27)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(8)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Prestamos</td>
		<%valorColspan++; } if(valoresReporte.charAt(9)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés sobre Prestamos</td>
		<%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Comisión de Préstamo</td>
                    <%}%>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Intereses</td>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total Pagos</td>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total Prestamos Acumulado</td>
		<%valorColspan++; } if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Depósito Extraordinario</td>
		<%valorColspan++; } if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiro</td>
                <%valorColspan++; } if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Préstamo</td>
                    <%}%>
		<%valorColspan++; }  if(valoresReporte.charAt(35)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(15)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(22)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if(valoresReporte.charAt(43)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%valorColspan++; } if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1'  && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap4%></td>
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
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses</td>
		<%valorColspan++; }	%>
	</tr>

        <%
        ObjSaldosMovimientosFA osmfaInicio = new ObjSaldosMovimientosFA();
        double prestamoComisionAcumulada = 0.0;
        if(((String)(parametros.get("187"))).equals("Si")){
            long fechaAjustada = sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong((String)parametros.get("3"))),-1).getTime();
            osmfaInicio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosYLSeg(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaAjustada), HerramientasFecha.obtenFinDia(fechaAjustada),segmentacion);
        %>
        <tr><td></td></tr>
        <tr>
		<td   align="left"    bgcolor="#1369A2"class="imprimir_resultados">Saldos Iniciales</td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.apoEmpresa)%></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.apoVoluntaria)%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>

			<% if (isSolectron){
				%>
			<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.saldoIntereses-osmfaInicio.intRecibidosPorPrestamo)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intApoEmpresa)%></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.saldoInteresesTP)%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.liquidacion)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.liquidacion)%></td>
		<%}%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {
                        prestamoComisionAcumulada += osmfaInicio.comision;%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoPrestamos()-prestamoComisionAcumulada)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoComisiones()+osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.retiroExtraordinarias)%></td>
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
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.recuperacionDeRetirosPorLiquidaciones)%></td>

                <%/*TODO esto es lo ultimo*/%>
                <%}
                if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>

                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>



                <%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoEgresos())%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
	</tr>
        <tr><td></td></tr>
        <%}%>

	<%String color="";
     String borderColor = "";
	int j=0;

	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
	double ahorroLiqTot = 0.0;
        double comisionAnterior = 0,porcentajeIntTot = 0;

        Vector reporteDeRendimientos = new Vector();

	for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) saldosPeriodos.elementAt(i);
                        
                osmfa.saldoTotalDelFondo += osmfaInicio.getSaldoIngresos();
                osmfa.saldoEgresos += osmfaInicio.getSaldoEgresos();// + comisionAnterior;
                //comisionAnterior += osmfa.comisionAdministracion;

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

			j++;//Utilizada debido a que puede haber meses intermedios sin movimitos que hagan que el color de 2 meses consecutivos pueda repetirse
	%>
	<tr>
		<td   <%=color%> ><p align="left"class="imprimir_campos"><%=objPeriodo.getPeriodo()%></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoAportaciones)%></td>
		<%}%>
		<% if (isSolectron){
			 interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
			 %>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<% if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP)%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(31)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoInteresesTP)%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td  align="center"  <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td  align="center"  <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.ahorroDeLiquidaciones)%></td>
		<%}%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoTotalDelFondo)%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrepago)%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos)%></td>
                    <%} else {
                        prestamoComisionAcumulada += osmfa.comision;%>
                        <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos-prestamoComisionAcumulada)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido)%></td>
		<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1'  && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_campos" align="center"  <%=color%> ><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)%></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeRetirosPorLiquidaciones)%></td>

                                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%>><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeComisionPorAdministracion)%></td>

                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_campos"align="center"  <%=color%>><%=HerramientasFormato.formatoNumero(osmfa.recuperacionDeComisionDeRetiro)%></td>
                

                <%}if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoEgresos)%></td>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
                <td  align="center"  <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoTotalDelFondo - osmfa.saldoEgresos)%></td>
                <%}%>
                <%if(((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){%>
                <td class="imprimir_campos" align="right" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>
                <%}%>
	</tr>
	<%}}
        if(((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")){
            session.setAttribute("reporteDeRendimientos", reporteDeRendimientos);
        }
        %>
	<tr>
		<td   align="left"    bgcolor="#1369A2"class="imprimir_resultados">Totales</td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>

			<% if (isSolectron){
				interesSolectron=totalesAcumulados.saldoIntereses-totalesAcumulados.intRecibidosPorPrestamo;
				%>
			<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoInteresesTP+osmfaInicio.getSaldoIntereses())%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoTotalDelFondo+osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prestamo+osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPrestamo+osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoCapital+osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoIntereses+osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrepago+osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero((totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())-(totalesAcumulados.comision+osmfaInicio.comision))%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionDepositosExtr+osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionAdministracion+osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision2+osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision3+osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision4+osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision5+osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionRetiro+osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero((totalesAcumulados.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(totalesAcumulados.comision+osmfaInicio.comision))%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionSeguro+osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroEmpresa+osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipante+osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipanteVol+osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPagoExcedido+osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroExtraordinarias+osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpresa+osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleado+osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleadoVol+osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntPagoExcedido+osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXPres+osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXLiq+osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPremioAlAhorro+osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoRetiro()+osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeRetirosPorLiquidaciones)%></td>

                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_resultados"align="center"  bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeComisionPorAdministracion)%></td>

                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_resultados"align="center"  bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeComisionDeRetiro)%></td>


                <%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoEgresos+osmfaInicio.getSaldoEgresos())%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero((totalesAcumulados.saldoTotalDelFondo - totalesAcumulados.saldoEgresos)+osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
                <%if(((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2") ){%>
                <td align="right" bgcolor="#1369A2"class="imprimir_resultados"><a href="#" onclick="javascript:muestraDetalleRendimiento()"  ><%=HerramientasFormato.formatoNumeroS$((porcentajeIntTot/periodos.size())*12)%>%</a></td>
                <%}%>
	</tr>

        <%if(((String)(parametros.get("188"))).equals("Si")){%>
        <tr><td></td></tr>
        <tr>
		<td   align="left"    bgcolor="#1369A2"class="imprimir_resultados">Saldos Finales</td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
		<%}if( ((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
		<%}%>

			<% if (isSolectron){
				interesSolectron=totalesAcumulados.saldoIntereses-totalesAcumulados.intRecibidosPorPrestamo;
				%>
			<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") | (tipoArchivoAportacion).equals("6"))  && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoInteresesTP+osmfaInicio.getSaldoIntereses())%></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(ahorroLiqTot)%></td>
		<%}%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoTotalDelFondo+ osmfaInicio.getSaldoIngresos())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prestamo+ osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intPrestamo+ osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoCapital+ osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.prepagoIntereses+ osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrepago+ osmfaInicio.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero((totalesAcumulados.saldoPrestamos+osmfaInicio.getSaldoPrestamos())-(totalesAcumulados.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionDepositosExtr+ osmfaInicio.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionAdministracion+ osmfaInicio.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision2+ osmfaInicio.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision3+ osmfaInicio.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision4+ osmfaInicio.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision5+ osmfaInicio.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionRetiro+ osmfaInicio.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero((totalesAcumulados.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())+(totalesAcumulados.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.comisionSeguro+ osmfaInicio.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroEmpresa+ osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipante+ osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroParticipanteVol+ osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPagoExcedido+ osmfaInicio.retiroPagoExcedido)%></td>
		<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroExtraordinarias+ osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpresa+osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleado+osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntEmpleadoVol+osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntPagoExcedido+osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXPres+osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroIntRecXLiq+osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td class="imprimir_resultados" align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.retiroPremioAlAhorro+osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.getSaldoRetiro()+ osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDePrestamosPorLiquidaciones)%></td>
		<%}if(valoresReporte.charAt(44)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.recuperacionDeRetirosPorLiquidaciones)%></td>

                <%}if(valoresReporte.charAt(45)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>

                <%}if(valoresReporte.charAt(46)=='1'){%>
		<td class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(0)%></td>


                <%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.movTransito+ osmfaInicio.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intMovTransito+ osmfaInicio.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoEgresos+ osmfaInicio.getSaldoEgresos())%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoTotalDelFondo - totalesAcumulados.saldoEgresos + osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
	</tr>
        <%}%>
</table>

<%valorColspan++;valorColspan++;valorColspan++;%>

<%

//if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No")) colSpanApo--;
//if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No")) colSpanInt--;
//if(!sePublicanExt) colSpanRet--;
//if(esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")) {colSpanRet--;}
//if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(33)=='1' && ((String)parametros.get("164")).equals("No")) colSpanComisiones--;
%>

<jsp:include page="../clientesReportes/estadoDeCuentaEmpresaFA_FA_1.jsp" flush="true">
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
    <jsp:param name="plan" value="<%=plan%>" />
    <jsp:param name="validacion" value="<%=validacion%>" />
    <jsp:param name="cadFechaInicio" value="<%=cadFechaInicio%>" />
    <jsp:param name="cadFechaFin" value="<%=cadFechaFin%>" />
    <jsp:param name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
    <jsp:param name="op" value="<%=op%>" />
    <jsp:param name="origenFecha" value="<%=verif%>" />
</jsp:include>
<% if(request.getParameter("descarga")==null){ %>
	<table style="width: 32cm">
	<tr>
		<td class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"></DIV></td>
	</tr>
	<tr>
		<td class="texto">
          <DIV id="panel2" style ="display: block" align="center">
            Imprimir
            <%--br />
			<a href="estadoDeCuentaEmpresaFA.jsp?plan=1&fechaElegida=<%= fechaEnCalendario %>&descarga=yes">Descargar</a--%>
          </DIV>
        </td>
	</tr>
	</table>
<%}%>
</body>
</html>