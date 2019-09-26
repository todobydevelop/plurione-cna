	<tr><%if(((String)parametros.get("143")).equals("Si")){%>
            <td   align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=contadorParticipantesRegiones%></td>
	<%}%>
            <td   align="left"   bgcolor="#1369A2" colspan="<%=(colspanLiq)%>"class="imprimir_resultados">Total Region</td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.apoVoluntaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoAportaciones()-totalesRegion.aportacionExtraordinaria)%></td>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=totalesRegion.getSaldoIntereses()-totalesRegion.intPrestamo;
			 %>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intApoVoluntaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoIntereses()-totalesRegion.intAportacionExtraordinaria)%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getTotalRecibido())%></td>
		<%}%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoFondo()-totalesRegion.aportacionExtraordinaria-totalesRegion.intAportacionExtraordinaria + totalesRegion.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comision)%></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoPrestamos())%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(36)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comisionLiquidacion)%></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoComisiones())%></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldoRetiro()+totalesRegion.retiroExtraordinarias)%></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.saldoPrestamos+totalesRegion.getSaldoRetiro()+totalesRegion.getSaldoTransito()-totalesRegion.recuperacionDePrestamosPorLiquidaciones+totalesRegion.getSaldoComisiones())%></td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.getSaldo()-totalesRegion.aportacionExtraordinaria-totalesRegion.intAportacionExtraordinaria+totalesRegion.retiroExtraordinarias)%></td>
		<%}}%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<td   align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesRegion.liquidacion)%></td>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td   align="center"   bgcolor="#1369A2">&nbsp;</td>
		<%}%>
	</tr>
