        <tr>
            <%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                if(osmfa.estatus==1){
                    estatus = "Activo";
		}else if(osmfa.estatus==312){
                    estatus = "Jubilado";
		}

            }
        contadorParticipantes++;
        %>
            <%if(((String)parametros.get("143")).equals("Si")){%>
            <td   <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=contadorParticipantes%></td>
            <%}%>
            <td   <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmfa.identificadorReporte%></td>
            <td  align="left"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmfa.nombre%></td>
            <%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
            <td   <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=estatus%></td>
            <%}%>
            <%if(valoresReporte.charAt(0)=='1'){
            totalesSubActivos.apoEmpresa += osmfa.apoEmpresa;
            if(acumulaRegion)totalesRegion.apoEmpresa += osmfa.apoEmpresa;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){
            totalesSubActivos.apoEmpleado += osmfa.apoEmpleado;
            if(acumulaRegion)totalesRegion.apoEmpleado += osmfa.apoEmpleado;
                    ;%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){
            totalesSubActivos.apoVoluntaria += osmfa.apoVoluntaria;
            if(acumulaRegion)totalesRegion.apoVoluntaria += osmfa.apoVoluntaria;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){
            totalesSubActivos.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
            if(acumulaRegion)totalesRegion.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoAportaciones())%></td>
		<%}%>

		 <% if (isSolectron){
			 interesSolectron=osmfa.getSaldoIntereses()-osmfa.intPrestamo;
			 %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){
            totalesSubActivos.intApoEmpresa += osmfa.intApoEmpresa;
            if(acumulaRegion)totalesRegion.intApoEmpresa += osmfa.intApoEmpresa;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){
            totalesSubActivos.intApoEmpleado += osmfa.intApoEmpleado;
            if(acumulaRegion)totalesRegion.intApoEmpleado += osmfa.intApoEmpleado;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){
            totalesSubActivos.intApoVoluntaria += osmfa.intApoVoluntaria;
            if(acumulaRegion)totalesRegion.intApoVoluntaria += osmfa.intApoVoluntaria;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){
            totalesSubActivos.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
            if(acumulaRegion)totalesRegion.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoIntereses())%></td>
		<%}%>
		<%}%>


		<%if(valoresReporte.charAt(21)=='1'){
            totalesSubActivos.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            if(acumulaRegion)totalesRegion.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){
            totalesSubActivos.pagoExcedido += osmfa.pagoExcedido;
            if(acumulaRegion)totalesRegion.pagoExcedido += osmfa.pagoExcedido;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){
            totalesSubActivos.intPagoExcedido += osmfa.intPagoExcedido;
            if(acumulaRegion)totalesRegion.intPagoExcedido += osmfa.intPagoExcedido;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){
            totalesSubActivos.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            if(acumulaRegion)totalesRegion.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){
            totalesSubActivos.premioAlAhorro += osmfa.premioAlAhorro;
            if(acumulaRegion)totalesRegion.premioAlAhorro += osmfa.premioAlAhorro;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido())%></td>
		<%}%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoFondo() + osmfa.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){
            totalesSubActivos.prestamo += osmfa.prestamo;
            if(acumulaRegion)totalesRegion.prestamo += osmfa.prestamo;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){
            totalesSubActivos.intPrestamo += osmfa.intPrestamo;
            if(acumulaRegion)totalesRegion.intPrestamo += osmfa.intPrestamo;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){
                    totalesSubActivos.comision += osmfa.comision;
                    if(acumulaRegion)totalesRegion.comision += osmfa.comision;
                    if(((String)(parametros.get("199"))).equals("No")){
                    %>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
            <%}if(valoresReporte.charAt(11)=='1'){
            totalesSubActivos.prepagoCapital += osmfa.prepagoCapital;
            if(acumulaRegion)totalesRegion.prepagoCapital += osmfa.prepagoCapital;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){
            totalesSubActivos.prepagoIntereses += osmfa.prepagoIntereses;
            if(acumulaRegion)totalesRegion.prepagoIntereses += osmfa.prepagoIntereses;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){
            totalesSubActivos.comisionDepositosExtr += osmfa.comisionDepositosExtr;
            if(acumulaRegion)totalesRegion.comisionDepositosExtr += osmfa.comisionDepositosExtr;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){
            totalesSubActivos.comisionAdministracion += osmfa.comisionAdministracion;
            if(acumulaRegion)totalesRegion.comisionAdministracion += osmfa.comisionAdministracion;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){
            totalesSubActivos.comision2 += osmfa.comision2;
            if(acumulaRegion)totalesRegion.comision2 += osmfa.comision2;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){
            totalesSubActivos.comision3 += osmfa.comision3;
            if(acumulaRegion)totalesRegion.comision3 += osmfa.comision3;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){
            totalesSubActivos.comision4 += osmfa.comision4;
            if(acumulaRegion)totalesRegion.comision4 += osmfa.comision4;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){
            totalesSubActivos.comision5 += osmfa.comision5;
            if(acumulaRegion)totalesRegion.comision5 += osmfa.comision5;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){
            totalesSubActivos.comisionRetiro += osmfa.comisionRetiro;
            if(acumulaRegion)totalesRegion.comisionRetiro += osmfa.comisionRetiro;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){
            totalesSubActivos.comisionSeguro += osmfa.comisionSeguro;
            if(acumulaRegion)totalesRegion.comisionSeguro += osmfa.comisionSeguro;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){
            totalesSubActivos.retiroEmpresa += osmfa.retiroEmpresa;
            if(acumulaRegion)totalesRegion.retiroEmpresa += osmfa.retiroEmpresa;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){
            totalesSubActivos.retiroParticipante += osmfa.retiroParticipante;
            if(acumulaRegion)totalesRegion.retiroParticipante += osmfa.retiroParticipante;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){
            totalesSubActivos.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            if(acumulaRegion)totalesRegion.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){
            totalesSubActivos.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            if(acumulaRegion)totalesRegion.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido)%></td>
		<%}if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){
            totalesSubActivos.retiroExtraordinarias += osmfa.retiroExtraordinarias;
            if(acumulaRegion)totalesRegion.retiroExtraordinarias += osmfa.retiroExtraordinarias;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)%></td>
		<%}
                
            
                if(valoresReporte.charAt(47)=='1'){
                    totalesSubActivos.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                    if(acumulaRegion)totalesRegion.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)%></td>
		<%}
                if(valoresReporte.charAt(48)=='1'){
                    totalesSubActivos.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                    if(acumulaRegion)totalesRegion.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)%></td>
		<%}
                if(valoresReporte.charAt(49)=='1'){
                    totalesSubActivos.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                    if(acumulaRegion)totalesRegion.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)%></td>
		<%}
                if(valoresReporte.charAt(50)=='1'){
                    totalesSubActivos.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                    if(acumulaRegion)totalesRegion.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)%></td>
		<%}
                if(valoresReporte.charAt(51)=='1'){
                    totalesSubActivos.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                    if(acumulaRegion)totalesRegion.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)%></td>
		<%}
                if(valoresReporte.charAt(52)=='1'){
                    totalesSubActivos.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                    if(acumulaRegion)totalesRegion.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)%></td>
		<%}
                if(valoresReporte.charAt(53)=='1'){
                    totalesSubActivos.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                    if(acumulaRegion)totalesRegion.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)%></td>
		<%}


                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro())%></td>
		<%} if(valoresReporte.charAt(17)=='1'){
            totalesSubActivos.movTransito += osmfa.movTransito;
            if(acumulaRegion)totalesRegion.movTransito += osmfa.movTransito;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){
            totalesSubActivos.intMovTransito += osmfa.intMovTransito;
            if(acumulaRegion)totalesRegion.intMovTransito += osmfa.intMovTransito;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){
            totalesSubActivos.saldoEgresos += osmfa.saldoEgresos;
            if(acumulaRegion)totalesRegion.saldoEgresos += osmfa.saldoEgresos;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoEgresos)%></td>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoFondo() + osmfa.getTotalRecibido() - osmfa.saldoEgresos)%></td>

                <%}%>
                <%if(((String)parametros.get("155")).equals("1") & ((String)parametros.get("178")).equals("Si")){%>
                <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>

                <%}%>
	</tr>