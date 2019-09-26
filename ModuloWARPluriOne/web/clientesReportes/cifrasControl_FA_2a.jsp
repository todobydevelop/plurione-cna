	<tr><%if(((String)parametros.get("143")).equals("Si")){%>
            <td   align="center"   bgcolor="#C9E0ED" class="imprimir_resultadosSuc"><%=contadorParticipantes%></td>
	<%}%>
            <td   align="left"   bgcolor="#C9E0ED" colspan="<%=(colspanLiq)%>"class="imprimir_resultadosSuc"><%=totalesSubInactivos.sucursal%></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.apoVoluntaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoAportaciones()-totalesSubInactivos.aportacionExtraordinaria)%></td>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=totalesSubInactivos.getSaldoIntereses()-totalesSubInactivos.intPrestamo;
			 %>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intApoVoluntaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoIntereses()-totalesSubInactivos.intAportacionExtraordinaria)%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getTotalRecibido())%></td>
		<%}%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoFondo()-totalesSubInactivos.aportacionExtraordinaria-totalesSubInactivos.intAportacionExtraordinaria + totalesSubInactivos.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comision)%></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoPrestamos())%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(36)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comisionLiquidacion)%></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoComisiones())%></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldoRetiro()+totalesSubInactivos.retiroExtraordinarias)%></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.saldoPrestamos+totalesSubInactivos.getSaldoRetiro()+totalesSubInactivos.getSaldoTransito()-totalesSubInactivos.recuperacionDePrestamosPorLiquidaciones+totalesSubInactivos.getSaldoComisiones())%></td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.getSaldo()-totalesSubInactivos.aportacionExtraordinaria-totalesSubInactivos.intAportacionExtraordinaria+totalesSubInactivos.retiroExtraordinarias)%></td>
		<%}}%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED"class="imprimir_resultadosSuc"><%=HerramientasFormato.formatoNumero(totalesSubInactivos.liquidacion)%></td>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td   align="center"   bgcolor="#C9E0ED">&nbsp;</td>
		<%}%>
	</tr>
