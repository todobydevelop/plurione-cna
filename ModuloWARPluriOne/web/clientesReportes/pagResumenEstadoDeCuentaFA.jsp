<%@ page language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}


	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
	ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);

	int idUsuario = 0;
	if(request.getParameter("idUsuario") != null)
	idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

	ObjUsuario objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);

	int tipoUsuario = objUsuario.getTipo();
	String plan = "";

	if(request.getParameter("plan")!=null) plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");


	long hi=new Date().getTime();
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);

	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
			fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
		}

	long fechaActualLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objParticipante.getIdGrupo(),plan);
	Date fechaActual = new Date(fechaActualLong);

	ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(objParticipante.getIdParticipante(),plan);
	ObjSaldosMovimientosFA osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA2(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),tipoUsuario,0,fechaSeleccionada,parametros);

	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
	String movimientosExistentes = "";
    Hashtable parametrosEtiquetas = null;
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
					<TD align="right" colspan="3"><IMG src="<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%>" alt=""></TD>
				</TR>
				<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
				<tr>
					<td width="22%" class="texto"><SPAN class="texto">
						<B>Nombre:</B></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><%=objParticipante.getNombre()%></td>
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
					<td width="22%" class="texto">&nbsp;</td>
					<td width="23%" class="texto">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
				<%
                String ap1="Aportaci&oacute;n Empresa";
                String ap2="Aportaci&oacute;n Empleado";
                String ap3="Aportaci&oacute;n Voluntaria";
                String ap4="Aportaci&oacute;n Extraordinaria";
                String tipoArchivoAportacion = (String)parametros.get("59");
                if((plan.equals("3") & tipoArchivoAportacion.equals("3")) | plan.equals("4")){
            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

			ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
			ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
			ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
            ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
                }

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
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(8)=='1'){%>
					<td width="16%" class="texto"><b>Pr&eacute;stamos</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.prestamo)%></td>
				<%}else{
					if(osmfa.prestamo>0) movimientosExistentes+="Pr&eacute;stamos:"+ df.format(osmfa.prestamo)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(1)=='1'){
					text = "Inter&eacute;s "+ap1;
					value = df.format(osmfa.intApoEmpresa);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoEmpresa>0) movimientosExistentes+="Inter&eacute;s "+ap1+":"+ df.format(osmfa.intApoEmpresa)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(9)=='1'){%>
					<td width="16%" class="texto"><b>Inter&eacute;s sobre Pr&eacute;stamos</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.intPrestamo)%></td>
				<%}else{
					if(osmfa.intPrestamo>0) movimientosExistentes+="Inter&eacute;s sobre Pr&eacute;stamos:"+ df.format(osmfa.intPrestamo)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(2)=='1'){
					text = ap2;
					value = df.format(osmfa.apoEmpleado);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoEmpleado>0) movimientosExistentes+=ap2+":"+ df.format(osmfa.apoEmpleado)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(10)=='1'){%>
					<td width="16%" class="texto"><b>Comisi&oacute;n</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.comision)%></td>
				<%}else{
					if(osmfa.comision>0) movimientosExistentes+="Comisi&oacute;n:"+ df.format(osmfa.comision)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(3)=='1'){
					text = "Inter&eacute;s "+ap2;
					value = df.format(osmfa.intApoEmpleado);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoEmpleado>0) movimientosExistentes+="Inter&eacute;s "+ap2+":"+ df.format(osmfa.intApoEmpleado)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(13)=='1'){%>
					<td width="16%" class="texto"><b>Recuperaci&oacute;n del Pr&eacute;stamo</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.getSaldoPrepago())%></td>
				<%}else{
					if(osmfa.getSaldoPrepago()>0) movimientosExistentes+="Recuperaci&oacute;n del Pr&eacute;stamo:"+ df.format(osmfa.getSaldoPrepago())+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(4)=='1'){
					text = ap3;
					value = df.format(osmfa.apoVoluntaria);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoVoluntaria>0) movimientosExistentes+=ap3+":"+ df.format(osmfa.apoVoluntaria)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(21)=='1'){%>
					<td width="16%" class="texto"><b>Intereses Recibidos Por Pr&eacute;stamos</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.intRecibidosPorPrestamo)%></td>
				<%}else{
					if(osmfa.intRecibidosPorPrestamo>0) movimientosExistentes+="Intereses Recibidos Por Pr&eacute;stamos:"+ df.format(osmfa.intRecibidosPorPrestamo)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(5)=='1'){
					text = "Inter&eacute;s "+ap3;
					value = df.format(osmfa.intApoVoluntaria);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoVoluntaria>0) movimientosExistentes+="Inter&eacute;s "+ap3+":"+ df.format(osmfa.intApoVoluntaria)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(26)=='1'){%>
					<td width="16%" class="texto"><b>Interés Recibido por Diferencia en Liquidación</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.intRecPorDifLiquidacion)%></td>
				<%}else{
					//if(osmfa.getSaldoPrestamos()>0) movimientosExistentes+="Saldo de Pr&eacute;stamos:"+ df.format(osmfa.getSaldoPrestamos())+", ";
				  }%>
				</tr>
				<tr>
				<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
					<td width="22%" class="texto"><b><%=ap4%></b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.aportacionExtraordinaria)%></td>
				<%}else{%>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}%>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(25)=='1'){%>
					<td width="16%" class="texto"><b>Total Prestamos</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.getSaldoPrestamos())%></td>
				<%}else{
					//if(osmfa.getSaldoRetiro()>0) movimientosExistentes+="Retiros:"+ df.format(osmfa.getSaldoRetiro())+", ";
				  }%>
				</tr>
				<tr>
				<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
					<td width="22%" class="texto"><b>Interes <%=ap4%></b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
				<%}else{%>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}%>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(16)=='1'){%>
					<td width="16%" class="texto"><b>Retiros</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(osmfa.getSaldoRetiro())%></td>
				<%}else{
					if(osmfa.getSaldoRetiro()>0) movimientosExistentes+="Retiros:"+ df.format(osmfa.getSaldoRetiro())+", ";
				  }%>
				</tr>
				<tr>
				<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}else{%>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}%>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(19)=='1'){%>
					<td width="16%" class="texto"><b>Pago Excedido</b></td>
					<td width="36%" class="texto" align="right"><SPAN class="texto"><%=df.format(osmfa.pagoExcedido)%></td>
				<%}else{
					if(osmfa.pagoExcedido>0) movimientosExistentes+="Pago Excedido:"+ df.format(osmfa.pagoExcedido)+", ";
				  }%>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(20)=='1'){%>
					<td width="16%" class="texto"><b>Inter&eacute;s Pago Excedido</b></td>
					<td width="36%" class="texto" align="right"><SPAN class="texto"><%=df.format(osmfa.intPagoExcedido) %></td>
				<%}else{
					if(osmfa.intPagoExcedido>0) movimientosExistentes+="Inter&eacute;s Pago Excedido:"+ df.format(osmfa.intPagoExcedido)+", ";
				  }%>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>&nbsp;</b></td>
					<td width="36%" class="texto" align="right"><SPAN class="texto">&nbsp;</td>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(6)=='1'){%>
					<td width="22%" class="texto"><b>Total de Aportaciones</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoAportaciones())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%}else{
					if(osmfa.getSaldoAportaciones()>0) movimientosExistentes+="Total de Aportaciones:"+ df.format(osmfa.getSaldoAportaciones())+", ";
				  }%>
					<td width="16%" class="texto"><b>Saldo Disponible</b></td>
					<td width="36%" class="texto" align="right"><b><%=df.format(osmfa.getSaldo())%></b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Total de Intereses</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoIntereses())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b></b></td>
					<td width="36%" class="texto" align="right"><b></b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Saldo Total</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoFondo())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b></b></td>
					<td width="36%" class="texto" align="right"><b></b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				</table>
</TD></TR>
<TR><TD>
	<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
	<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV></td>
		</tr>
		<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV></td>
		</tr>
	</table>
	</TD>
</TR>
<%
long hf=new Date().getTime();
String descripcion = "Se consulto el resumen de cuenta del participante "+objParticipante.getNombre();
sis.neg.NegBitacora.insertaBitacora(idUsuario, 68, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, hf,plan);

%>
