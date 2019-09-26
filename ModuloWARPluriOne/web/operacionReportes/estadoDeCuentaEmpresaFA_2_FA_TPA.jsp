	<tr>
        <%if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){%>
		<td   align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="<%=expande%>" class="imprimir_resultados">Total Regionales</td>
		<%}else{%>
        <td   align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="<%=expande%>" class="imprimir_resultados">Totales</td>
        <%}%>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoAportaciones())%></td>
		<%}%>
		 <% if (isSolectron){
		 interesSolectron=totalesActivos.getSaldoIntereses()-totalesActivos.intPrestamo;
		 %>
		 <td  align="center"  bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoIntereses())%></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getTotalRecibido())%></td>
		<%}%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoFondo() + totalesActivos.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrestamos()-totalesActivos.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoComisiones()+totalesActivos.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroPremioAlAhorro)%></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoRetiro())%></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.saldoEgresos)%></td>
		<%} if(valoresReporte.charAt(40)=='1'){%>
                <td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoFondo() + totalesActivos.getTotalRecibido() - totalesActivos.saldoEgresos)%></td>
		<%}%>
	</tr>
	<%int colspanExtra = valorColspan - 1; %>
	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
<tr>
		<td   align="left"  colspan="4" class="imprimir_movimientos"><BR>Fondo de Contingencia<BR>Comisiones por Dispersión<BR><%if(valoresReporte.charAt(38)=='1'){%>Premio al Ahorro<BR><%}%><HR>Total</td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(23)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(24)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" ></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" ></td>
                    <%}%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(33)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center" ></td>
                <%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" ></td>
                    <%}%>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(34)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(32)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" ></td>
		<%} if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center" ></td>
                <%}if(valoresReporte.charAt(41)=='1'){%>
                <td   align="center" class="imprimir_resultados"></td>
                <%}%>
		<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center" class="imprimir_movimientos"><B><BR><%=HerramientasFormato.formatoNumero(fondoDeContingencia)%><BR><%=HerramientasFormato.formatoNumero(comisionesDispersion)%><BR><%if(valoresReporte.charAt(38)=='1'){%><%=HerramientasFormato.formatoNumero(premioAlAhorro)%><BR><%}%><HR><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo() + fondoDeContingencia + comisionesDispersion + premioAlAhorro) %></B></td>
		<%}%>
	</tr>
	<%}%>
	<%if(((String)(parametros.get("153"))).equals("Si")){ %>
<tr style="border-color:white">
		<td align="left"  colspan="3" class="imprimir_movimientos" style="border-color:white"><BR>Cuenta Reserva<BR>Retiro Cta. Reserva<BR>Saldo Actual Cta. Reserva<BR><BR>Saldo a Liquidar<BR>&nbsp;<BR>&nbsp;</td>
        <td align="right" colspan="2" class="imprimir_movimientos" style="border-color:white"><BR><%=HerramientasFormato.formatoNumero(fondoDeContingenciaPositivo)%><BR><%=HerramientasFormato.formatoNumero(fondoDeContingenciaNegativo)%><BR><%=HerramientasFormato.formatoNumero(fondoDeContingencia)%><BR>_______________<BR><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo() + fondoDeContingencia)%><BR>________________<BR>________________</td>
		<%if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center" ></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center" ></td>
		<%}if(((tipoArchivoAportacion).equals("3")|(tipoArchivoAportacion).equals("6")) && valoresReporte.charAt(24)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" ></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" ></td>
                    <%}%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(33)=='1' & (((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center" ></td>
                <%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" ></td>
                    <%}%>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(34)=='1' & (((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(32)=='1' & (((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" >XX</td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" ></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center" class="imprimir_movimientos"><B></B></td>
		<%}%>
	</tr>
	<%}%>
<%

    if(mostrarComentario.equals("Si")){%>
        <tr><td style="border: 0px" colspan="<%=valorColspan%>">&nbsp;</td></tr>
        <tr><td style="border: 0px" colspan="<%=valorColspan%>">&nbsp;</td></tr>
        <tr>
            <td colspan="<%=valorColspan%>" style="border-top: #999999 1px solid"><span class="notaConfirmacion"><%if(!comentario.equals("0")){out.print(comentario);}%></span></td>
        </tr>
    <%}
    if(valoresReporte.charAt(36)=='1') colSpanComisiones++;
    %>