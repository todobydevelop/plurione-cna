<table  class="tabla_borde" width="100%" cellspacing="0" >
<%
EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();

String segmentacionTemp2 = "";

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            segmentacionTemp2 = (String)session.getAttribute("PatronClasificacion");
        }


      	totalesParticipante		= erfr.obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,segmentacionTemp2);

            	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosFA totalesActivos = null;
	ObjSaldosMovimientosFA totalesInactivos = null;


	totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,segmentacionTemp2);
	cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
	cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
	totalesActivos			= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
	totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");



colSpanTotalRecibido = 1; //Empieza en 1 porque incluye la columna Liquidaciones no Reclamadas


if(valoresReporte.charAt(0)=='1') colSpanApo++;
if(valoresReporte.charAt(2)=='1') colSpanApo++;
if(valoresReporte.charAt(4)=='1') colSpanApo++;
if(valoresReporte.charAt(6)=='1') colSpanApo++;
if(valoresReporte.charAt(1)=='1') colSpanInt++;
if(valoresReporte.charAt(3)=='1') colSpanInt++;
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
		<td rowspan="2"   bgcolor="#1369A2" align="center"  class="imprimir_titulos">PERIODO</td>
		<td colspan="3" align="center" bgcolor="#0089CF" class="imprimir_titulos">FONDO CAPITALIZABLE</td>
		<td colspan="4" bgcolor="#1369A2" align="center"class="imprimir_titulos">APORTACION PARTICIPANTES</td>
		<td colspan="4" bgcolor="#1369A2" align="center"class="imprimir_titulos">RENDIMIENTOS FINANCIEROS</td>
		<td colspan="2" bgcolor="#1369A2" align="center"class="imprimir_titulos">INCIDENCIAS</td>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO</td>
		<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo total a liquidar </td>
		<%}else{%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo total a liquidar</td>
		<%}%>
	</tr>
	<tr>
		<%
		String ap1="Trabajador";
		String ap2="Sindicato";
		String ap3="Gobierno";
		%>
		<td  align="center"  bgcolor="#0089CF"class="imprimir_titulos">Ejercicios Anteriores</td>
		<td  align="center"  bgcolor="#0089CF"class="imprimir_titulos">Ejercicio Actual</td>
		<td  align="center"  bgcolor="#0089CF"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Depositos</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiros</td>
	</tr>
	<%String color="";
     String borderColor = "";
	 double liqTotal = 0.0,acumulado=0.0;
	int j=0;
	for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) saldosPeriodos.elementAt(i);
		if(osmfa.getSaldo() != 0.0 | osmfa.ahorroDeLiquidaciones != 0.0){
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
		<td   <%=color%> bordercolor="<%=borderColor%>" align="left"class="imprimir_campos"><%=objPeriodo.getPeriodo()%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria+osmfa.pagoExcedido)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria+osmfa.intAportacionExtraordinaria+osmfa.intPagoExcedido)%></td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos">$0.00</td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos">$0.00</td>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%
		acumulado+=osmfa.aportacionExtraordinaria+osmfa.pagoExcedido+
		osmfa.apoEmpresa +
		osmfa.apoEmpleado +
		osmfa.apoVoluntaria+
		osmfa.intApoEmpresa+
		osmfa.intApoEmpleado+
		osmfa.intApoVoluntaria-osmfa.liquidacion;%>
		<td  align="center"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=HerramientasFormato.formatoNumero(acumulado)%></td>
	</tr>
	<%}}%>
	<tr>
		<td   align="left" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">Totales</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.pagoExcedido)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.aportacionExtraordinaria+totalesAcumulados.pagoExcedido)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpleado)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.apoEmpresa + totalesAcumulados.apoEmpleado + totalesAcumulados.apoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpleado)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.intApoEmpresa + totalesAcumulados.intApoEmpleado + totalesAcumulados.intApoVoluntaria + totalesAcumulados.intAportacionExtraordinaria+totalesAcumulados.intPagoExcedido)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(liqTotal)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesAcumulados.saldoALiquidar)%></td>
	</tr>
</table>

<br><br><p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>

<table border="0" width="100%" cellspacing="0"  class="tabla_borde" >
	<tr>
	<td rowspan="2"   bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
	<td rowspan="2"   align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACION PARTICIPANTES</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">RENDIMIENTOS FINANCIEROS</td>
		<td colspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">INCIDENCIAS</td>
		<td rowspan="2" align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo a liquidar</td>

   	</tr>
	<tr>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Depositos</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiros</td>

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
	  	<td   <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos" > <%=osmfa.identificadorReporte%> </td>
		<td  align="left"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=osmfa.nombre%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria + osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.movTransito + osmfa.intMovTransito + osmfa.intRecibidosPorPrestamo)%></td>
	</tr>
	<%}}%>
	<tr>
		<td  align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2" class="imprimir_resultados">Totales</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpleado)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa + totalesActivos.apoEmpleado + totalesActivos.apoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpresa)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpleado)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpresa + totalesActivos.intApoEmpleado + totalesActivos.intApoVoluntaria + totalesActivos.intRecibidosPorPrestamo)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa + totalesActivos.apoEmpleado + totalesActivos.apoVoluntaria + totalesActivos.intApoEmpresa + totalesActivos.intApoEmpleado + totalesActivos.intApoVoluntaria+totalesActivos.movTransito+totalesActivos.intMovTransito + totalesActivos.intRecibidosPorPrestamo)%></td>
	</tr>

</table>
<%if(cuentasInactivas.size()>=1){
	valorColspan++;%>
<br><br><p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO LIQUIDADO</p>

<table border="0" width="100%" cellspacing="0"  class="tabla_borde" >
	<tr>
		<td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACION PARTICIPANTES</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">RENDIMIENTOS FINANCIEROS</td>
		<td colspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">INCIDENCIAS</td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO</td>
		<%}%>
		<%if(valoresReporte.charAt(41)=='1'){%>
		<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo total a liquidar </td>
		<%}else{%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Saldo total a liquidar</td>
		<%}}%>
		<%if(valoresReporte.charAt(42)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Fecha de Liquidacion</td>
	<%}%>
   	</tr>
	<tr>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Depositos</td>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiros</td>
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
		<td  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmfa.identificadorReporte%></td>
		<td  align="left"  <%=color%> bordercolor="<%=borderColor%>"class="imprimir_campos"><%=osmfa.nombre%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.intRecibidosPorPrestamo)%></td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria + osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.movTransito + osmfa.intMovTransito + osmfa.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.liquidacion)%></td>
		<%}if(valoresReporte.charAt(42)=='1'){%>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(osmfa.fechaLiqidacion)))%></td>
		<%}%>
	</tr>
	<%}%>
	<tr>
		<td   align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2"class="imprimir_resultados">Totales</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpleado)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa + totalesInactivos.apoEmpleado + totalesInactivos.apoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpresa)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpleado)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoVoluntaria)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.intApoEmpresa + totalesInactivos.intApoEmpleado + totalesInactivos.intApoVoluntaria + totalesInactivos.intRecibidosPorPrestamo)%></td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados">$0.00</td>
		<%if(valoresReporte.charAt(40)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.apoEmpresa + totalesInactivos.apoEmpleado + totalesInactivos.apoVoluntaria + totalesInactivos.intApoEmpresa + totalesInactivos.intApoEmpleado + totalesInactivos.intApoVoluntaria + totalesInactivos.movTransito + totalesInactivos.intMovTransito + totalesInactivos.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesInactivos.liquidacion)%></td>
		<%}if(valoresReporte.charAt(42)=='1'){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2">&nbsp;</td>
		<%}%>
	</tr>
</table>
<%}%>
<% if(request.getParameter("descarga")==null){ %>
<table width="100%" borde="0">
	<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td  class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"></DIV></td>
  </tr>
		<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td  class="texto"><DIV id="panel2" style ="display: block" align="center"class="imprimir_campos">Imprimir</DIV></td>
		</tr>
</table>
<% } %>
</body>
</html>