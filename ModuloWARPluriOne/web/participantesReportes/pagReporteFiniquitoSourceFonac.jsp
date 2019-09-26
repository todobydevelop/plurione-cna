<html>
<body bgcolor="#ffffff">
<script language="Javascript">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>
<%
String tamfonac=(String)parametros.get("96");
String tabsExcel=request.getParameter("descarga");
%>
<!-- ESTILOS PARA MANDAR A IMPRIMIR y DOC's XLS -->
<style type="text/css" media="<%out.print((request.getParameter("descarga")!=null ? "all" :"print"));%>">
.imprimir_titulos {
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tamfonac%>px;
	/*padding: 0 4;*/
}
.imprimir_campos {
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
}
.imprimir_resultados{
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tamfonac%>px;
}
.imprimir_movimientos{
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
}
.imprimir_movimientos_negrita{
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
	padding: 0 3;
/*	border: 1px solid #00FF00;*/
}
.tabla_borde_marco{
	border: #999999 1px solid;
}
.tabla_borde{
	border-top: #999999 1px solid;
	border-left: #999999 1px solid;
}

.tabla_borde td{
	border-right: #999999 1px solid;
	border-bottom: #999999 1px solid;
}
</style>

<%if(request.getParameter("descarga")==null){ %>
	<style type="text/css" media="screen">
		<jsp:include flush="" page="../screen.css"></jsp:include>
	</style>
<%}%>
<table  width="100%" border="0">
	<TR>
		<TD align="left" width="33%">
			<IMG src="<%= imagenesurl + "logos/logoPluri.gif"%>"  alt="">
		</TD>
		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>");
				}
			}
		%>
		<TD width="33%" class="imprimir_movimientos_negrita" align="center">ESTADO DE CUENTA INDIVIDUAL<br>
					<%if(!"No".equals(paramClasificacion)){%>
						<%=clasificacionActual%><br>
					<%}%>
						<%=objParticipante.getNombre()%></TD>
		<TD width="33%" align="right">
			<IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt="">
		</TD>
	</TR>
	<%
if(tabsExcel!=null){
	if(request.getParameter("descarga").equals("xls")){
	out.print("<tr><td colspan='4'><br><br><br><br><br></td></tr>");
	}
}
%>
</table>
<table width="100%" border="0">
	<tr ><%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td >&nbsp;</td>");
				}
			}
		%>
		<td  colspan="5" align="right">
			<table class="tabla_borde_marco" cellspacing="0" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
				<tr>
					<td width="100%">
					<%if(!((String)parametros.get("59")).equals("4")){%>
						 <table border="0" cellspacing="0">
                                     <tr>
                                       <td  class="imprimir_movimientos">Numero de Empleado:</td>
                                       <td  align="right" class="imprimir_movimientos"><%=objParticipante.getIdParticipante()%></td>
                                     </tr>
                                     <tr>
                                       <td  class="imprimir_movimientos">Estatus:</td>
                                       <td  align="right" class="imprimir_movimientos"><%=estatus%></td>
                                     </tr>
                                     <tr>
                                       <td class="imprimir_movimientos">Fecha de inicio del Fondo de Ahorro:</td>
                                       <td align="right" class="imprimir_movimientos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></td>
                                     </tr>
                                     <tr>
                                       <%if(!sePublicanExt || esParticipante.equals("true") ){%>
                                          <td class="imprimir_movimientos">Saldo Disponible:</td>
                                       <%}else{%>
                                          <td class="imprimir_movimientos">Saldo Neto:</td>
                                       <%} %>

                                          <td align="right" class="imprimir_movimientos"><%=df.format(saldoRecuadro)%></td>
                                     </tr>
                                   </table>
						<%} else{%>
						 <table border="0" cellspacing="0" width="100%">
						 	<tr>
						    	<td width="62%" class="imprimir_movimientos">Numero de Empleado:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=objParticipante.getRfc()%></td>
							</tr>
							<tr>
								<td width="62%" class="imprimir_movimientos">Fecha de corte:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></td>
							</tr>
							<tr>
							<td width="62%" class="imprimir_movimientos">Saldo:</td>
								<%if(est==3 || est>300){%>
								<td width="38%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.liquidacion)%></td>
								<%}else{%>
								<td width="38%" align="right" class="imprimir_movimientos"><%=df.format(saldoRecuadro)%></td>
								<%}%>
							</tr>
						</table>

						<%}%>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<table  class="tabla_borde" width="100%" cellspacing="0"   >
<%

int colSpanApo = 0;
int colSpanInt = 0;
int colSpanPre = 0;
int colSpanRet = 0;
int colSpanPagoExcedido = 0;
int colSpanMovs = 0;

if(valoresReporte.charAt(0)=='1') colSpanApo++;
if(valoresReporte.charAt(2)=='1') colSpanApo++;
if(valoresReporte.charAt(4)=='1') colSpanApo++;
if(esCajaFlex && valoresReporte.charAt(23)=='1') colSpanApo++;
if(valoresReporte.charAt(6)=='1') colSpanApo++;

if(valoresReporte.charAt(1)=='1') colSpanInt++;
if(valoresReporte.charAt(3)=='1') colSpanInt++;
if(valoresReporte.charAt(5)=='1') colSpanInt++;
if(valoresReporte.charAt(7)=='1') colSpanInt++;

if(esCajaFlex && valoresReporte.charAt(24)=='1') colSpanInt++;
if(valoresReporte.charAt(21)=='1') colSpanInt++;
if(valoresReporte.charAt(8)=='1') colSpanPre++;
if(valoresReporte.charAt(9)=='1') colSpanPre++;
if(valoresReporte.charAt(10)=='1') colSpanPre++;
if(valoresReporte.charAt(11)=='1') colSpanPre++;
if(valoresReporte.charAt(12)=='1') colSpanPre++;
if(valoresReporte.charAt(13)=='1') colSpanPre++;
if(valoresReporte.charAt(25)=='1') colSpanPre++;
if(valoresReporte.charAt(14)=='1') colSpanRet++;
if(valoresReporte.charAt(15)=='1') colSpanRet++;
if(valoresReporte.charAt(22)=='1') colSpanRet++;
if(valoresReporte.charAt(32)=='1') colSpanRet++;
if(valoresReporte.charAt(16)=='1') colSpanRet++;

if(valoresReporte.charAt(47)=='1') colSpanRet++;
if(valoresReporte.charAt(48)=='1') colSpanRet++;
if(valoresReporte.charAt(49)=='1') colSpanRet++;
if(valoresReporte.charAt(50)=='1') colSpanRet++;
if(valoresReporte.charAt(51)=='1') colSpanRet++;
if(valoresReporte.charAt(52)=='1') colSpanRet++;
if(valoresReporte.charAt(53)=='1') colSpanRet++;

if(valoresReporte.charAt(19)=='1') colSpanPagoExcedido++;  //En el otro es total recibido
if(valoresReporte.charAt(20)=='1') colSpanPagoExcedido++;  //En el otro es total recibido
if(valoresReporte.charAt(17)=='1') colSpanMovs++;
if(valoresReporte.charAt(18)=='1') colSpanMovs++;


%>
	<tr>
		<td rowspan="2" bgcolor="#1369A2" align="center"  valign="top" class="imprimir_titulos">PERIODO</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACIONES</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">RENDIMIENTOS</td>
		<td colspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">INCIDENCIAS</td>
		<td rowspan="2" align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL</td>
	</tr>

		<%
		String ap1="Trabajador";
		String ap2="Sindicato";
		String ap3="Gobierno";
		while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE)
		valoresReporte+="0";
		%>
	<tr>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depositos</td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Retiros</td>
	</tr>
	<%String color="";
	 String borderColor = "";
	 boolean verificaPrimerMes = false;
     if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
			osmfaST.intPrestamo = 0;
		}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
			osmfaST.intPrestamo = 0;
		}
    if(("Si").equalsIgnoreCase((String)parametros.get("123"))){
	for(int i=0;i<periodos.size();i++)
	{
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);
		if(i%2==0){
			color="bgcolor=\"#C9E0ED\"";
			borderColor = "#C9E0ED";
		}else{
			color="bgcolor=\"#FFFFFF\"";
			borderColor = "#FFFFFF";
		}

		if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
			osmfa.intPrestamo = 0;
			osmfaST.intPrestamo = 0;
		}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
			osmfa.intPrestamo = 0;
			osmfaST.intPrestamo = 0;
		}

		if(!verificaPrimerMes){
			if(osmfa.getSaldo() != 0)verificaPrimerMes = true;
		}
		if(verificaPrimerMes){
//		if(osmfa.getSaldo() != 0.0){ 258
	%>
	<tr>
		<td  <%=color%>  class="imprimir_campos"><%=objPeriodo.getPeriodo()%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.apoEmpresa)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.apoEmpleado)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.apoVoluntaria)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.saldoAportaciones)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoEmpresa)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoEmpleado)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoVoluntaria)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria+osmfa.intRecibidosPorPrestamo)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.getSaldo())%></td>
	</tr>
	<%}
	}}//for 426%>
	<tr>
		<td   align="left" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">Totales</td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa + osmfaST.intApoEmpleado + osmfaST.intApoVoluntaria + osmfaST.intRecibidosPorPrestamo)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">$0.00</td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">$0.00</td>
		<%if(est==3 || est>300){%>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
		<%}else{%>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldo())%></td>
		<%}%>
	</tr>
</table>
 <div align="center">
<br>
	<table border="0"  width="70%">
		<tr>
			<td bgcolor="#527AAE" colspan="5" class="imprimir_titulos" align="center">Resumen de Movimientos</td>
		</tr>
	</table>

 	<table border="0" cellspacing="0" width="86%" align="center">
		<tr>
            <td width="25%">&nbsp;</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total de Aportaciones:</td>
			<td width="10%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total de Intereses:</td>
			<td width="10%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total Depositos Incidencias:</td>
			<td width="10%" align="right" class="imprimir_movimientos">$0.00</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total Retiros Incidencias:</td>
			<td width="10%" align="right" class="imprimir_movimientos">$0.00</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="50%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos_negrita">Saldo:</td>
			<td width="10%" class="imprimir_movimientos_negrita" align="right"><%=df.format(osmfaST.getSaldoAportaciones() + osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></td>
            <td width="25%">&nbsp;</td>

		</tr>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%" style="border-top: 1px solid #000000; border-bottom: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
			<td width="25%">&nbsp;</td>

		</tr>
		<tr>
			<td colspan="5" class="imprimir_movimientos"><%if(!comentario.equals("0")){out.print(comentario);}%></td>
		</tr>
        <%if(("Si").equalsIgnoreCase((String)parametros.get("122"))){%>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        <%= objParticipante.getNombre() %>
                  </td>
            </tr>
            <tr>
                  <td>
                  &nbsp;
                  </td>
            </tr>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        ________________________________________________________
                  </td>
            </tr>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        Firma
                  </td>
            </tr>
        <%}
        %>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%">&nbsp;</td>
			<td width="25%">&nbsp;</td>
		</tr>
<% if(request.getParameter("descarga")==null){ %>
	<TR>
		<TABLE WIDTH="85%" align="center">
			<TR>
				<TD align="center"><DIV id="panel" style ="display: block"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" align="center" value="Imprimir" onClick="imprSelec();"> </DIV></TD>
			</TR>
			<TR>
				<TD align="center"><DIV id="panel2" style ="display: block"><font face="Arial" size="2">Imprimir</font></DIV></TD>
			</TR>
		</TABLE>
	</TR>
	<%}%>
	</table>
</div>
</body>
</html>