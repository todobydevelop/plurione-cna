
<%

    	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosFA totalesActivos = null;
	ObjSaldosMovimientosFA totalesInactivos = null;

        	Hashtable totalesParticipante = null;
        //sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
	totalesParticipante		= erfr.obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,"");
	cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
	cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
	totalesActivos			= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
	totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");
%>

<table class="tabla_borde" cellspacing="0" width="100%" >
<%
colSpanTotalRecibido = 1; //Empieza en 1 porque incluye la columna Liquidaciones no Reclamadas
if(valoresReporte.charAt(0)=='1') colSpanApo++;
if(valoresReporte.charAt(2)=='1') colSpanApo++;
if(valoresReporte.charAt(4)=='1') colSpanApo++;
if(valoresReporte.charAt(6)=='1') colSpanApo++;
if(valoresReporte.charAt(1)=='1') colSpanInt++;
if(valoresReporte.charAt(3)=='1') colSpanInt++;
if(valoresReporte.charAt(5)=='1') colSpanInt++;colSpanInt++;
if(valoresReporte.charAt(31)=='1') colSpanInt++;
if(valoresReporte.charAt(7)=='1') colSpanInt++;
if(valoresReporte.charAt(17)=='1') colSpanMovs++;
if(valoresReporte.charAt(18)=='1') colSpanMovs++;

//CAPITALIZABLES GOBIERNO FEDERAL
if(valoresReporte.charAt(21)=='1') colSpanTotalRecibido++;//Inicial
if(valoresReporte.charAt(19)=='1') colSpanTotalRecibido++;
if(valoresReporte.charAt(20)=='1') colSpanTotalRecibido++;
if(valoresReporte.charAt(26)=='1') colSpanTotalRecibido++;
if(valoresReporte.charAt(27)=='1') colSpanTotalRecibido++;
%>
	<tr>
		<td class="imprimir_titulos" rowspan="2" bgcolor="#1369A2" align="center" >PERIODO</td>
		<td class="imprimir_titulos" colspan="3"bgcolor="#1369A2"align="center">FONDO CAPITALIZABLE</td>
		<td class="imprimir_titulos" colspan="4" bgcolor="#1369A2" align="center">APORTACION PARTICIPANTES</td>
		<td class="imprimir_titulos" colspan="4" bgcolor="#1369A2" align="center">RENDIMIENTOS FINANCIEROS</td>
		<td class="imprimir_titulos" colspan="2" bgcolor="#1369A2" align="center">INCIDENCIAS</td>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Liquidaciones</td>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO</td>
	</tr>
	<tr>
		<%
		ap1="Trabajador";
		ap2="Sindicato";
		ap3="Gobierno";
		%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Ejercicios Anteriores</td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos">Ejercicio Actual</td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos">Depositos</td>
		<td  align="center"  bgcolor="#1369A2"  class="imprimir_titulos">Retiros</td>
	</tr>
	<%
        color="";
	borderColor = "";
	j=0;

	verificaPrimerMes = false;
	verificaSaldo = 0.0;
	liqTotal = 0.0;
        acumulado=0.0;

	for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) saldosPeriodos.elementAt(i);

		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){

		if(j%2==0){
                    color="bgcolor=\"#C9E0ED\"";
                    borderColor = "#C9E0ED";
		}else{
                    color="bgcolor=\"#FFFFFF\"";
                    borderColor = "#FFFFFF";
		}
		j++;
		liqTotal += osmfa.liquidacion;
	%>
	<tr>
		<td   <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=objPeriodo.getPeriodo()%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria+osmfa.pagoExcedido)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria)%></td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>">$0.00</td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>">$0.00</td>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%
		acumulado+=osmfa.aportacionExtraordinaria+osmfa.pagoExcedido+
		osmfa.apoEmpresa +
		osmfa.apoEmpleado +
		osmfa.apoVoluntaria+
		osmfa.intApoEmpresa+
		osmfa.intApoEmpleado+
		osmfa.intApoVoluntaria-osmfa.liquidacion;%>
		<td class="imprimir_campos" align="center"  <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(acumulado)%></td>
	</tr>
	<%}}%>
	<tr>
		<td   class="imprimir_resultados" align="left" bordercolor="#1369A2" bgcolor="#1369A2">Totales</td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.pagoExcedido)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria+totalesAcumulados.pagoExcedido)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpleado)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoVoluntaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa + totalesAcumulados.apoEmpleado + totalesAcumulados.apoVoluntaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpleado)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoVoluntaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa + totalesAcumulados.intApoEmpleado + totalesAcumulados.intApoVoluntaria + totalesAcumulados.intAportacionExtraordinaria+totalesAcumulados.intPagoExcedido)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2">$0.00</td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2">$0.00</td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(liqTotal)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoALiquidar)%></td>
	</tr>
</table>
<p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>
<table  class="tabla_borde" width="100%" cellspacing="0" >
	<tr>
		<td class="imprimir_titulos" rowspan="2"   bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">N&uacute;mero de Empleado </td>
		<td class="imprimir_titulos" rowspan="2" align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Nombre del Participante</td>
		<td class="imprimir_titulos" colspan="4" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">APORTACION PARTICIPANTES</td>
		<td class="imprimir_titulos" colspan="4" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">RENDIMIENTOS FINANCIEROS</td>
		<td class="imprimir_titulos" colspan="2" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">INCIDENCIAS</td>
		<td class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Saldo a liquidar</td>
	</tr>
	<tr>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2"><%=ap1%></td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2"><%=ap2%></td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2"><%=ap3%></td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2">Total</td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2"><%=ap1%></td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2"><%=ap2%></td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2"><%=ap3%></td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2">Total</td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2">Depositos</td>
		<td class="imprimir_titulos" align="center"  bgcolor="#1369A2">Retiros</td>

		<%valorColspan--;valorColspan--;%>
		<%valorColspan--; %>
	</tr>
	<%
	j=0;
	clasificacionPrevia = "";
	for(int i=0;i<cuentasActivas.size();i++){
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasActivas.elementAt(i);
		if(!osmfa.nombre.equals("PARTICIPANTE EMPRESA")){
			if(j%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#dddddd\"";
				borderColor = "#dddddd";
			}
			j++;
	%>
	<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
		cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
		clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia)){
			clasificacionPrevia = clasificacionActual;
		%>
			<tr>
				<td colspan="30" style="padding-left: 15px">
					<%=clasificacionActual%>
				</td>
			</tr>
	<%  }
	} %>
	<tr>
		<td class="imprimir_campos" <%=color%> bordercolor="<%=borderColor%>"><%=osmfa.identificadorReporte%></td>
		<td class="imprimir_campos" align="left"  <%=color%> bordercolor="<%=borderColor%>"><%=osmfa.nombre%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>">$0.00</td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>">$0.00</td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria + osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.movTransito + osmfa.intMovTransito + osmfa.intRecibidosPorPrestamo)%></td>
	</tr>
	<%}}%>
	<tr>
		<td   class="imprimir_resultados" align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2">Totales</td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpleado)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.apoVoluntaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa + totalesActivos.apoEmpleado + totalesActivos.apoVoluntaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpresa)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpleado)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoVoluntaria)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpresa + totalesActivos.intApoEmpleado + totalesActivos.intApoVoluntaria + totalesActivos.intRecibidosPorPrestamo)%></td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2">$0.00</td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2">$0.00</td>
		<td   class="imprimir_resultados" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa + totalesActivos.apoEmpleado + totalesActivos.apoVoluntaria + totalesActivos.intApoEmpresa + totalesActivos.intApoEmpleado + totalesActivos.intApoVoluntaria+totalesActivos.movTransito+totalesActivos.intMovTransito + totalesActivos.intRecibidosPorPrestamo)%></td>
	</tr>
</table>
<%if(cuentasInactivas.size()>=1){
	valorColspan++;%>
<p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO LIQUIDADO</p>
<table  class="tabla_borde" width="100%" cellspacing="0"  bordercolor="#FFFFFF">
	<tr>
		<td rowspan="2" class="imprimir_titulos" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">N&uacute;mero de Empleado </td>
		<td rowspan="2" class="imprimir_titulos" align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Nombre del Participante</td>
		<td colspan="4" class="imprimir_titulos" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">APORTACION PARTICIPANTES</td>
		<td colspan="4" class="imprimir_titulos" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">RENDIMIENTOS FINANCIEROS</td>
		<td colspan="2" class="imprimir_titulos" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF">INCIDENCIAS</td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td rowspan="2" class="imprimir_titulos" align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Saldo</td>
		<%}%>
		<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2"  class="imprimir_titulos" align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Saldo Total a liquidar </td>
		<%}else{%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<td rowspan="2"  class="imprimir_titulos" align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Saldo Total a liquidar</td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td rowspan="2"  class="imprimir_titulos" align="center"  bgcolor="#1369A2" bordercolor="#FFFFFF">Fecha de Liquidacion</td>
		<%}%>
	</tr>
	<tr>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2"><%=ap1%></td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2"><%=ap2%></td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2"><%=ap3%></td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2">Total</td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2"><%=ap1%></td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2"><%=ap2%></td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2"><%=ap3%></td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2">Total</td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2">Depositos</td>
		<td  align="center" class="imprimir_titulos" bgcolor="#1369A2">Retiros</td>
	</tr>
	<%valorColspan++;%>
	<%
	clasificacionPrevia = "";
	for(int i=0;i<cuentasInactivas.size();i++){
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasInactivas.elementAt(i);
		if(i%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#dddddd\"";
				borderColor = "#dddddd";
			}
	%>
<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
		cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
		clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia)){
			clasificacionPrevia = clasificacionActual;
		%>
			<tr>
				<td colspan="30" style="padding-left: 15px">
					<%=clasificacionActual%>
				</td>
			</tr>
	<%  }
	} %>
	<tr>
		<td class="imprimir_campos"  <%=color%> bordercolor="<%=borderColor%>"><%=osmfa.identificadorReporte%></td>
		<td class="imprimir_campos" align="left"  <%=color%> bordercolor="<%=borderColor%>"><%=osmfa.nombre%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.intRecibidosPorPrestamo)%></td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" >$0.00</td>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" >$0.00</td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria + osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.movTransito + osmfa.intMovTransito + osmfa.intRecibidosPorPrestamo)%></td>
		<%}%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td class="imprimir_campos" align="center" <%=color%> bordercolor="<%=borderColor%>" ><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(osmfa.fechaLiqidacion)))%></td>
		<%}%>
	</tr>
	<%}%>
	<tr>
		<td class="imprimir_resultados"  align="left"  bgcolor="#1369A2" colspan="2">Totales</td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa)%></td>
		<td class="imprimir_resultados"  align="center"  bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpleado)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoVoluntaria)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa + totalesInactivos.apoEmpleado + totalesInactivos.apoVoluntaria)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpresa)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpleado)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoVoluntaria)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpresa + totalesInactivos.intApoEmpleado + totalesInactivos.intApoVoluntaria + totalesInactivos.intRecibidosPorPrestamo)%></td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2">$0.00</td>
		<td class="imprimir_resultados"  align="center" bgcolor="#1369A2">$0.00</td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa + totalesInactivos.apoEmpleado + totalesInactivos.apoVoluntaria + totalesInactivos.intApoEmpresa + totalesInactivos.intApoEmpleado + totalesInactivos.intApoVoluntaria + totalesInactivos.movTransito + totalesInactivos.intMovTransito + totalesInactivos.intRecibidosPorPrestamo)%></td>
		<%}%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2"><%=HerramientasFormato.formatoNumero(totalesInactivos.liquidacion)%></td>
		<%}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td class="imprimir_resultados"  align="center" bordercolor="#1369A2" bgcolor="#1369A2">&nbsp;</td>
		<%}%>
	</tr>
</table>
<%}%>
<% if(request.getParameter("descarga")==null){ %>
<table width="100%" border="0">
	<tr>
		<td  align="center" class="texto"><DIV id="panel" style ="display: block" align="center">
		<input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"><br>
		Imprimir
		</DIV>
		</td>
	</tr>
</table>
<% } %>