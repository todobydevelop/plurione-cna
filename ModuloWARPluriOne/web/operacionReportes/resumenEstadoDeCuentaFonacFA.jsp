<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
	if(objUsuario != null || objGrupo!= null){
	long hi=new Date().getTime();

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
	}

	int participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantes(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));

	long fechaActualLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	Date fechaActual = new Date(fechaActualLong);
	ObjSaldosMovimientosFA osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),0,fechaSeleccionada);

	double saldoLiquidados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoLiquidados(objGrupo.getIdGrupo(),1014,0,fechaSeleccionada);
	double saldoTransito   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoTodos(objGrupo.getIdGrupo(),1011,0,fechaSeleccionada);
	double cuentaVirtual = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),1);
	double interesesPorRepartirAlFinalDeFondo = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),2);

String movimientosExistentes = "";
%>
<script language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>
	<script src="../popcalendar.js" ></script>
	<link rel="stylesheet" href="../general.css">
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10"><SPAN class="texto">
	<TR valign="top">
		<TD valign="top" colspan="3"><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
	</TR>
		<TR><TD>
			<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
				<TR>
					<TD colspan="2"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
					<TD width="3%">&nbsp;</TD>
					<TD align="right" colspan="2"><IMG src="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" alt=""></TD>
				</TR>
				<tr>
					<td width="32%" class="texto"><SPAN class="texto">
						<B>N&uacute;mero de Empleados:</B></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><%=participantes%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><SPAN class="texto">
						<B>&nbsp;</B></td>
					<td width="36%" class="texto"><SPAN class="texto"></td>
				</tr>
				<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
				<tr>
					<td width="32%" class="texto"><SPAN class="texto">
						<B>Nombre:</B></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><%=objGrupo.getNombre()%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></td>
					<td width="36%" class="texto"><INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
						<SCRIPT> <!--
							if (!document.layers) {
								document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadoDeCuentaParticipanteFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
							}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit"></td>
				</tr>
				</form>
				<tr>
					<td width="32%" class="texto">&nbsp;</td>
					<td width="23%" class="texto">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<%
                String ap1="PARTICIPANTES: Aportación Trabajador";
                String ap2="PARTICIPANTES: Aportación Sindicato";
                String ap3="PARTICIPANTES: Aportación Gobierno";
                String tipoArchivoAportacion = (String)parametros.get("59");

				String text = "";
				String value = "";
				if(valoresReporte.charAt(0)=='1'){
					text = ap1;
					value = df.format(osmfa.apoEmpresa);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoEmpresa>0) movimientosExistentes+=ap1+":"+ df.format(osmfa.apoEmpresa)+", ";
				}
				%>
                <tr>
				<%if(valoresReporte.charAt(21)=='1'){%>
					<td width="16%" class="texto"><b>CAPITALIZABLES GOBIERNO FEDERAL: Inicial</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.intRecibidosPorPrestamo)%></td>
				<%}else{
					if(osmfa.intRecibidosPorPrestamo>0) movimientosExistentes+="Intereses Recibidos Por Pr&eacute;stamos:"+ df.format(osmfa.intRecibidosPorPrestamo)+", ";
				  }%>
                  <td width="3%" class="texto">&nbsp;</td>
					<td width="32%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(19)=='1'){%>
					<td width="16%" class="texto"><b>CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)</b></td>
					<td width="36%" class="texto" align="right"><SPAN class="texto"><%=df.format(osmfa.pagoExcedido)%></td>
				<%}else{
					if(osmfa.pagoExcedido>0) movimientosExistentes+="Pago Excedido:"+ df.format(osmfa.pagoExcedido)+", ";
				  }%>
                  <td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(2)=='1'){
					text = ap2;
					value = df.format(osmfa.apoEmpleado);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoEmpleado>0) movimientosExistentes+=ap2+":"+ df.format(osmfa.apoEmpleado)+", ";
				}%>
					<td width="32%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(20)=='1'){%>
					<td width="16%" class="texto"><b>CAPITALIZABLES GOBIERNO FEDERAL: Reembolso de Dividendos</b></td>
					<td width="36%" class="texto" align="right"><SPAN class="texto"><%=df.format(osmfa.intPagoExcedido) %></td>
				<%}else{
					if(osmfa.intPagoExcedido>0) movimientosExistentes+="Inter&eacute;s Pago Excedido:"+ df.format(osmfa.intPagoExcedido)+", ";
				  }%>
                  <td width="3%" class="texto">&nbsp;</td>
                  <%if(valoresReporte.charAt(4)=='1'){
					text = ap3;
					value = df.format(osmfa.apoVoluntaria);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoVoluntaria>0) movimientosExistentes+=ap3+":"+ df.format(osmfa.apoVoluntaria)+", ";
				}%>
					<td width="32%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>

				</tr>
				<tr>
				<%if(valoresReporte.charAt(26)=='1'){%>
					<td width="16%" class="texto"><b>CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.intRecPorDifLiquidacion)%></td>
				<%}else{
					//if(osmfa.getSaldoPrestamos()>0) movimientosExistentes+="Saldo de Pr&eacute;stamos:"+ df.format(osmfa.getSaldoPrestamos())+", ";
				  }%>
                  <td width="3%" class="texto">&nbsp;</td>
					<%if(valoresReporte.charAt(6)=='1'){%>
					<td width="32%" class="texto"><b>PARTICIPANTES: Total</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoAportaciones())%></b></td>
				<%}else{
					if(osmfa.getSaldoAportaciones()>0) movimientosExistentes+="Total de Aportaciones:"+ df.format(osmfa.getSaldoAportaciones())+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(26)=='1'){%>
					<td width="16%" class="texto"><b>CAPITALIZABLES GOBIERNO FEDERAL: Liquidaciones no reclamadas</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(0)%></td>
				<%}else{
					//if(osmfa.getSaldoPrestamos()>0) movimientosExistentes+="Saldo de Pr&eacute;stamos:"+ df.format(osmfa.getSaldoPrestamos())+", ";
				  }%>
                  <td width="3%" class="texto">&nbsp;</td>
					<%if(valoresReporte.charAt(1)=='1'){
					text = "INTERESES DEV - "+ap1;
					value = df.format(osmfa.intApoEmpresa);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoEmpresa>0) movimientosExistentes+="INTERESES DEV - "+ap1+":"+ df.format(osmfa.intApoEmpresa)+", ";
				}%>
					<td width="32%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(26)=='1'){%>
					<td width="16%" class="texto"><b>CAPITALIZABLES GOBIERNO FEDERAL: Total</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(0)%></td>
				<%}else{
					//if(osmfa.getSaldoPrestamos()>0) movimientosExistentes+="Saldo de Pr&eacute;stamos:"+ df.format(osmfa.getSaldoPrestamos())+", ";
				  }%>
                  <td width="3%" class="texto">&nbsp;</td>
					<%if(valoresReporte.charAt(3)=='1'){
					text = "INTERESES DEV - "+ap2;
					value = df.format(osmfa.intApoEmpleado);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoEmpleado>0) movimientosExistentes+="INTERESES DEV -  "+ap2+":"+ df.format(osmfa.intApoEmpleado)+", ";
				}%>
					<td width="32%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
				</tr>
				<tr>
                <td width="32%" class="texto">&nbsp;</td>
                <td width="23%" class="texto">&nbsp;</td>
                <td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(5)=='1'){
					text = "INTERESES DEV - "+ap3;
					value = df.format(osmfa.intApoVoluntaria);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoVoluntaria>0) movimientosExistentes+="INTERESES DEV -  "+ap3+":"+ df.format(osmfa.intApoVoluntaria)+", ";
				}%>
					<td width="16%" class="texto"><b><%=text%></b></td>
					<td width="36%" class="texto" align="right"><%=value%></td>
				</tr>
				<tr>
                  <td width="32%" class="texto">&nbsp;</td>
                  <td width="23%" class="texto">&nbsp;</td>
                  <td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>INTERESES DEV - PARTICIPANTES: Total</b></td>
					<td width="36%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoIntereses())%></b></td>
				</tr>
				<tr>
                  <td width="32%" class="texto">&nbsp;</td>
                  <td width="23%" class="texto">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Total de Liquidaciones</b></td>
					<td width="36%" class="texto" align="right"><b><%=df.format(saldoLiquidados)%></b></td>
				</tr>
				<tr>
					<td width="32%" class="texto"><b>Saldo Total</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoFondo())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Saldo en Tr&aacute;nsito</b></td>
					<td width="36%" class="texto" align="right"><b><%=df.format(saldoTransito)%></b></td>
				</tr>
				<tr>
                  <td width="32%" class="texto">&nbsp;</td>
                  <td width="23%" class="texto">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
                    <td width="16%" class="texto"><b>Saldo Disponible</b></td>
					<td width="36%" class="texto" align="right"><b><%=df.format(osmfa.getSaldo())%></b></td>
				</tr>
				</table>
</TD></TR>
<TR><TD>
	<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
	<tr>
			<td width="32%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV></td>
		</tr>
		<tr>
			<td width="32%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV></td>
		</tr>
	</table>
	</TD>
</TR>
<%if(movimientosExistentes.length()>0){%>
<tr>
	<td colspan="5" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="2">Nota: No se mostraron los siguientes movimientos:  <%=movimientosExistentes.substring(0,movimientosExistentes.length()-2)%>.</font></b></td>
</tr>
<%}%>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 65, 1, objGrupo.getIdGrupo(), hi, (String) session.getAttribute("plan"));
}
%>
