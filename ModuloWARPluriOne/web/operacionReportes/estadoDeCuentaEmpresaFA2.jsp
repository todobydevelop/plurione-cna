<%@ page contentType="text/html" language="java" import="sis.obj.*,java.awt.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	long hi=new Date().getTime();
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
	if(objUsuario != null || objGrupo!= null){

		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");

		Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
		String valoresReporte  = (String)parametros.get("11");
			while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";


		Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
		ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
		String dirWeb 			  = texto.getString("dirWeb");
		String dirInterno 		= texto.getString("dirInterno");

		long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
		String fechaElegida 		= request.getParameter("fechaElegida");
		String fechaEnCalendario 	= request.getParameter("fechaElegida");

		if(fechaElegida!=null) {
			fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaElegida);
		}

		if(fechaEnCalendario==null) {
			fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
		}

		Date fechaSeleccionadaDate = new Date(fechaSeleccionada);
		long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 3));
		long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 2));
		Date fechaInicioFondoDate = new Date(fechaInicioFondo);

		ObjSaldosMovimientosFA saldoMes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(),fechaSeleccionada);
		ObjSaldosMovimientosFA saldoAnio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada);
		ObjSaldosMovimientosFA saldoAcumulado = null;
		boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada),fechaInicioFondoDate);

		if(diferencia){
			saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),fechaInicioFondo,fechaSeleccionada);
		}else{
			saldoAcumulado = saldoAnio;
		}

		Vector movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente().obtenTotalesPorFechasEnPeriodoEspecifico((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(),fechaSeleccionada,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
		ObjSaldosMovimientosFA saldoMesAnterior = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),(HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(),(HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime());

        Hashtable parametrosEtiquetas = null;

String movimientosExistentes = "";
String strong1 ="";
String strong2 ="";
%>
<script language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>
<script src="../popcalendar.js" type=""></script>
<html><head><title>Estado de Cuenta</title>
<link rel="stylesheet" href="../general.css">
<style type="text/css">
<!--
.Estilo1 {color: #FF0000}
-->
</style>
</head>

<body bgcolor="#FFFFFF">
<TABLE width="95%" border="0" cellspacing="0" cellpadding="0" align="center" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
	<TR>
		<TD><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="1024" height="38" alt=""></TD>
	</TR>
	<TR>
		<TD align="center">
			<TABLE width="100%" border="0" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
				<TR>
					<TD width="100%" valign="top">
						<TABLE width="100%" border="0" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
							<TR>
								<TD width="18%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
									<TD class="Forma" width="25%">&nbsp;</TD>
									<TD width="13%"><IMG src="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" alt=""></TD>
							</TR>
							<TR>
								<TD width="200%" colspan="3">
									<FORM name="estadoDeCuentaEmpresaPensiones" action="" method="POST">
										<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
											<TR>
												<TD width="15%" class="textoAzul"><DIV align="center">Raz&oacute;n Social</DIV></TD>
												<TD width="60%" class="textoAzul" align="center"><%=objGrupo.getNombre()%></TD>
												<TD width="15%" class="textoAzul" align="center">Reporte al d&iacute;a <INPUT size="10" value="<%=fechaEnCalendario%>" name="fechaElegida" readonly="readonly">
													<SCRIPT type=""> <!--
													if (!document.layers) {
														document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuentaEmpresaPensiones.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
													}//-->
													</SCRIPT></TD>
													<TD width="10%" class="textoAzul" align="center" ><INPUT type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onClick="submit"></TD>
											</TR>
											<TR>
												<TD height="30" colspan="4" class="textoAzul"> <DIV align="center">Saldos y Movimientos del Mes de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%></DIV></TD>
											</TR>
										</TABLE>
									</FORM>
								</TD>
							</TR>
							<TR>
								<TD colspan="3">
									<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
										<TR>
											<TD colspan="3" class="TitulosGris" bgcolor="#0089CF"><FONT size="2" color="#FFFFFF"><DIV align="center">Movimientos del 1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></DIV></TD>
										</TR>
										<TR>
											<TD colspan="3">
												<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
													<TR class="TituloAzul">
														<TD width="17%" rowspan="2" align="center">Fecha</TD>
														<TD width="17%" rowspan="2" align="center">Movimiento</TD>
														<TD rowspan="2">Empresa</TD>
														<TD colspan="3">Empleado</TD>
													</TR>
													<TR class="TituloAzul">
											<TD width="22%">Ordinaria</TD>
											<TD width="22%">Voluntaria</TD>
										</TR>
										<%
										for(int i=0;i<movimientoUltimoMes.size();i++){
											ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
											objMovimientosPorPeriodoFA = (ObjMovimientosPorPeriodoFA)movimientoUltimoMes.elementAt(i);
											if(((String)objMovimientosPorPeriodoFA.getMovimiento()).equals("Rendimientos") || ((String)objMovimientosPorPeriodoFA.getMovimiento()).equals("Aportación") || ((String)objMovimientosPorPeriodoFA.getMovimiento()).equals("Retiro") ){
										%>
										<TR class="Contenidos">
											<TD><DIV align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoFA.getFecha())%></DIV></TD>
											<TD><DIV align="center"><%=(String)objMovimientosPorPeriodoFA.getMovimiento()%></DIV></TD>
											<TD><DIV align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpresa())%></DIV></TD>
											<TD><DIV align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpleado())%></DIV></TD>
											<TD><DIV align="center"><%=df.format(objMovimientosPorPeriodoFA.getVoluntaria())%></DIV></TD>
										</TR>
										<%}else{%>
										<TR class="Contenidos2">
											<TD><DIV align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoFA.getFecha())%></DIV></TD>
											<TD><DIV align="center"><%=(String)objMovimientosPorPeriodoFA.getMovimiento()%></DIV></TD>
											<TD colspan="3"><DIV align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpresa())%></DIV></TD>
										</TR>
										<%}}%>
										<TR>
											<TD colspan="7">&nbsp;</TD>
										</TR>
										<TR>
											<TD colspan="7">
												<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
													<TR>
														<TD colspan="4" class="TitulosGris" bgcolor="#0089CF"><FONT size="2" color="#FFFFFF"><DIV align="center">Estado de Cuenta al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></DIV></TD>
													</TR>
													<TR class="TituloAzul">
														<TD width="36%" align="center">&nbsp;</TD>
														<TD width="22%" align="center">Mes Actual</TD>
														<TD width="19%" align="center">Año Fiscal</TD>
														<TD width="23%" align="center">Acumulado</TD>
													</TR>
													<TR class="TituloAzul">
														<TD width="36%">&nbsp;</TD>
														<TD width="22%">1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
														<TD width="19%">Del 1 de Enero del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%> al   <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
														<TD width="23%">Acumulado del <%=HerramientasFecha.convierteFechaEspanol(fechaInicioFondoDate)%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
													</TR>
													<TR class="Contenidos">
														<TD>Saldo Anterior</TD>
														<TD><DIV align="center"><%=df.format(saldoMesAnterior.getSaldoConLiquidacion())%></DIV></TD>
														<TD width="19%"> <DIV align="center"><%=df.format(saldoAcumulado.getSaldoConLiquidacion()-saldoAnio.getSaldoConLiquidacion())%></DIV></TD>
														<TD width="23%"> <DIV align="center"><%=df.format(0)%></DIV></TD>
													</TR>
													<TR class="textoAzul">
														<TD  class="texto" colspan="4"><FONT size="2" color="#000000"><DIV align="center">Detalle de las subcuentas</DIV></TD>
													</TR>
													<%
                String ap1="Aportaciones Empresa";
                String ap2="Aportaciones Empleado";
                String ap3="Aportaciones Voluntaria";
                String ap4="Aportaciones Extraordinaria";
                String tipoArchivoAportacion = (String)parametros.get("59");
                if((((String) session.getAttribute("plan")).equals("3") & tipoArchivoAportacion.equals("3")) | ((String) session.getAttribute("plan")).equals("4")){

                  parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

                  ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
                  ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
                  ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
                }

                                                    if(valoresReporte.charAt(0)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED" ><strong><%=ap1%></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.apoEmpresa)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.apoEmpresa)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.apoEmpresa)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.apoEmpresa>0) movimientosExistentes+=ap1+":"+ df.format(saldoAcumulado.apoEmpresa)+", ";
													}if(valoresReporte.charAt(2)=='1'){%>
													<TR class="textoAzul">
														<TD><strong><%=ap2%></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoMes.apoEmpleado+saldoMes.apoVoluntaria)%></DIV></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoAnio.apoEmpleado+saldoAnio.apoVoluntaria)%></DIV></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoAcumulado.apoEmpleado+saldoAcumulado.apoVoluntaria)%></DIV></strong></TD>
													</TR>
													<TR class="textoAzul">
														<TD><%=ap2%> Ordinaria</TD>
														<TD><DIV align="center"><%=df.format(saldoMes.apoEmpleado)%></DIV></TD>
														<TD><DIV align="center"><%=df.format(saldoAnio.apoEmpleado)%></DIV></TD>
														<TD><DIV align="center"><%=df.format(saldoAcumulado.apoEmpleado)%></DIV></TD>
													</TR>
													<%
														strong1 ="";
														strong2 ="";
													}else{
														if(saldoAcumulado.apoEmpleado>0) movimientosExistentes+=ap2+":"+df.format(saldoAcumulado.apoEmpleado+saldoAcumulado.apoVoluntaria)+", ";
														strong1 ="<strong>";
														strong2 ="</strong>";
													}if(valoresReporte.charAt(4)=='1'){%>
													<TR class="textoAzul">
														<TD><%=strong1%><%=ap2%> Voluntaria<%=strong2%></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoMes.apoVoluntaria)%><%=strong2%></DIV></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoAnio.apoVoluntaria)%><%=strong2%></DIV></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoAcumulado.apoVoluntaria)%><%=strong2%></DIV></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.apoVoluntaria>0) movimientosExistentes+=ap2+" Voluntaria:"+df.format(saldoAcumulado.apoVoluntaria)+", ";
													}if(valoresReporte.charAt(1)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Rendimientos por Empresa</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.intApoEmpresa)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.intApoEmpresa)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.intApoEmpresa)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.intApoEmpresa>0) movimientosExistentes+="Rendimientos por Empresa:"+df.format(saldoAcumulado.intApoEmpresa)+", ";
													}if(valoresReporte.charAt(3)=='1'){%>
													<TR class="textoAzul">
														<TD><strong>Rendimientos por Empleado</strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoMes.intApoEmpleado+saldoMes.intApoVoluntaria)%></DIV></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoAnio.intApoEmpleado+saldoAnio.intApoVoluntaria)%></DIV></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoAcumulado.intApoEmpleado+saldoAcumulado.intApoVoluntaria)%></DIV></strong></TD>
													</TR>
													<TR class="textoAzul">
														<TD>Rendimientos por Empleado Ordinaria</TD>
														<TD><DIV align="center"><%=df.format(saldoMes.intApoEmpleado)%></DIV></TD>
														<TD><DIV align="center"><%=df.format(saldoAnio.intApoEmpleado)%></DIV></TD>
														<TD><DIV align="center"><%=df.format(saldoAcumulado.intApoEmpleado)%></DIV></TD>
													</TR>
													<%
														strong1 ="<strong>";
														strong2 ="</strong>";
													}else{
														if((saldoAcumulado.intApoEmpleado+saldoAcumulado.intApoVoluntaria)>0) movimientosExistentes+="Rendimientos por Empleado:"+df.format(saldoAcumulado.intApoEmpleado+saldoAcumulado.intApoVoluntaria)+", ";
														strong1 ="<strong>";
														strong2 ="</strong>";
													}if(valoresReporte.charAt(5)=='1'){%>
													<TR class="textoAzul">
														<TD><%=strong1%>Rendimientos por Empleado Voluntaria<%=strong2%></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoMes.intApoVoluntaria)%><%=strong2%></DIV></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoAnio.intApoVoluntaria)%><%=strong2%></DIV></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoAcumulado.intApoVoluntaria)%><%=strong2%></DIV></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.intApoVoluntaria>0) movimientosExistentes+="Rendimientos por Empleado Voluntaria:"+df.format(saldoAcumulado.intApoVoluntaria)+", ";
													}if(valoresReporte.charAt(14)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Retiros Empresa</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.retiroEmpresa)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.retiroEmpresa)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.retiroEmpresa)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.retiroEmpresa>0) movimientosExistentes+="Retiros Empresa:"+df.format(saldoAcumulado.retiroEmpresa)+", ";
													}if(valoresReporte.charAt(15)=='1'){%>
													<TR class="textoAzul">
														<TD><strong>Retiros Empleado</strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoMes.retiroParticipante+saldoMes.retiroParticipanteVol)%></DIV></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoAnio.retiroParticipante+saldoAnio.retiroParticipanteVol)%></DIV></strong></TD>
														<TD><strong><DIV align="center"><%=df.format(saldoAcumulado.retiroParticipante+saldoAcumulado.retiroParticipanteVol)%></DIV></strong></TD>
													</TR>
													<TR class="textoAzul">
														<TD>Retiros Participante Ordinaria</TD>
														<TD><DIV align="center"><%=df.format(saldoMes.retiroParticipante)%></DIV></TD>
														<TD><DIV align="center"><%=df.format(saldoAnio.retiroParticipante)%></DIV></TD>
														<TD><DIV align="center"><%=df.format(saldoAcumulado.retiroParticipante)%></DIV></TD>
													</TR>
													<%
														strong1 ="";
														strong2 ="";
													}else{
														if((saldoAcumulado.retiroParticipante+saldoAcumulado.retiroParticipanteVol)>0) movimientosExistentes+="Retiros Empleado:"+df.format(saldoAcumulado.retiroParticipante+saldoAcumulado.retiroParticipanteVol)+" ,";
														strong1 ="<strong>";
														strong2 ="</strong>";
													}if(valoresReporte.charAt(22)=='1'){%>
													<TR class="textoAzul">
														<TD><%=strong1%>Retiros Participante Voluntaria<%=strong2%></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoMes.retiroParticipanteVol)%><%=strong2%></DIV></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoAnio.retiroParticipanteVol)%><%=strong2%></DIV></TD>
														<TD><DIV align="center"><%=strong1%><%=df.format(saldoAcumulado.retiroParticipanteVol)%><%=strong2%></DIV></TD>
													</TR>
													<%}if(valoresReporte.charAt(8)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Préstamo</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.prestamo)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.prestamo)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.prestamo)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.prestamo>0) movimientosExistentes+="Prestamos:"+df.format(saldoAcumulado.prestamo)+" ,";
													}if(valoresReporte.charAt(9)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Int. de Préstamo</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.intPrestamo)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.intPrestamo)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.intPrestamo)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.intPrestamo>0) movimientosExistentes+="Int. de Préstamo:"+df.format(saldoAcumulado.intPrestamo)+" ,";
													}if(valoresReporte.charAt(21)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Int. Recibidos por Préstamos</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.intRecibidosPorPrestamo)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.intRecibidosPorPrestamo)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.intRecibidosPorPrestamo)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.intRecibidosPorPrestamo>0) movimientosExistentes+="Int. Recibidos por Préstamos:"+df.format(saldoAcumulado.intRecibidosPorPrestamo)+" ,";
													}if(valoresReporte.charAt(10)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Comisión</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.comision)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.comision)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.comision)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.comision>0) movimientosExistentes+="Comisión:"+df.format(saldoAcumulado.comision)+" ,";
													}if(valoresReporte.charAt(17)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Mov. en Tránsito</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.movTransito)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.movTransito)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.movTransito)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.movTransito>0) movimientosExistentes+="Mov. en Tránsito:"+df.format(saldoAcumulado.movTransito)+" ,";
													}if(valoresReporte.charAt(18)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Int. Mov. Tránsito</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.intMovTransito)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.intMovTransito)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.intMovTransito)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.intMovTransito>0) movimientosExistentes+="Int. Mov. Tránsito:"+df.format(saldoAcumulado.intMovTransito)+" ,";
													}if(valoresReporte.charAt(11)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Pago Capital</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.prepagoCapital)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.prepagoCapital)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.prepagoCapital)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.prepagoCapital>0) movimientosExistentes+="Pago Capital:"+df.format(saldoAcumulado.prepagoCapital)+" ,";
													}if(valoresReporte.charAt(12)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Pago Intereses</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.prepagoIntereses)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.prepagoIntereses)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.prepagoIntereses)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.prepagoIntereses>0) movimientosExistentes+="Pago Intereses:"+df.format(saldoAcumulado.prepagoIntereses)+" ,";
													}if(valoresReporte.charAt(19)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Pago Excedido</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.pagoExcedido)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.pagoExcedido)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.pagoExcedido)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.pagoExcedido>0) movimientosExistentes+="Pago Excedido:"+df.format(saldoAcumulado.pagoExcedido)+" ,";
													}if(valoresReporte.charAt(20)=='1'){%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Interes Pago Excedido</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.intPagoExcedido)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.intPagoExcedido)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.intPagoExcedido)%></DIV></strong></TD>
													</TR>
													<%}else{
														if(saldoAcumulado.intPagoExcedido>0) movimientosExistentes+="Interes Pago Excedido:"+df.format(saldoAcumulado.intPagoExcedido)+" ,";
													}%>
													<TR class="textoAzul">
														<TD bgcolor="#C9E0ED"><strong>Liquidación</strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoMes.liquidacion)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAnio.liquidacion)%></DIV></strong></TD>
														<TD bgcolor="#C9E0ED"><strong><DIV align="center"><%=df.format(saldoAcumulado.liquidacion)%></DIV></strong></TD>
													</TR>
													<TR class="Contenidos">
														<TD>Saldo Actual</TD>
														<TD><DIV align="center"><strong><%=df.format(saldoMes.getSaldoConLiquidacion())%></strong></DIV></TD>
														<TD width="19%"> <DIV align="center"><strong><%=df.format(saldoAnio.getSaldoConLiquidacion())%></strong></DIV></TD>
														<TD width="23%"> <DIV align="center"><strong><%=df.format(saldoAcumulado.getSaldoConLiquidacion())%></strong></DIV></TD>
													</TR>
													<TR>
														<TD bgcolor="#C9E0ED" colspan="6" class="Nota"><FONT color="#90A38A"><strong>NOTA:</strong></FONT>
														La Informaci&oacute;n desplegada no tiene validez oficial
														ni confiere derecho alguno al trabajador; se muestra &uacute;nicamente para
														fines informativos, sujeta a las reglas del Fondo de Ahorro y
														lineamientos fiscales correspondientes.</TD>
													</TR>
													<%if(movimientosExistentes.length()>0){%>
														<tr>
															<td width="30%" colspan="4" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="2">Nota: No se mostraron los siguientes movimientos:  <%=movimientosExistentes.substring(0,movimientosExistentes.length()-2)%>.</font></b></td>
														</tr>
													<%}%>
												</TABLE>
											</TD>
										</TR>
									</TABLE>
								</TD>
								<TD width="13%" valign="top">
									<TABLE width="98%" border="0" align="right" cellpadding="0" cellspacing="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
										<TR>
											<TD align="center">
												<TABLE width="98%" border="1" cellspacing="2" cellpadding="2" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
													<TR>
														<TD height="42" valign="middle" bgcolor="#FFFFFF"><DIV align="center">
															<TABLE width="100%" border="1" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
																<TR class="textoAzul">
																	<TD><DIV align="center">Fecha de Inicio del Fondo de Ahorro:</DIV></TD>
																</TR>
																<TR class="textoAzul">
																	<TD><DIV align="center"><FONT color="#90A38A"><%=HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)%></FONT></DIV></TD>
																</TR>
																<TR class="textoAzul">
																	<TD><DIV align="center">Fecha de Fin del Fondo de Ahorro:</DIV></TD>
																</TR>
																<TR class="textoAzul">
																	<TD><DIV align="center"><FONT color="#90A38A"><%=HerramientasFecha.convierteLongACadenaCorta(fechaFinFondo)%></FONT></DIV></TD>
																</TR>
																<TR class="textoAzul">
																	<TD><DIV align="center">Saldo Total:</DIV></TD>
																</TR>
																<TR class="textoAzul">
																	<TD><DIV align="center"><FONT color="#90A38A"><%=df.format(saldoAcumulado.getSaldoConLiquidacion())%></FONT></DIV></TD>
																</TR>
															</TABLE></DIV>
														</TD>
													</TR>
												</TABLE>
												<br>
												<div id="panel" style ="display: block" align="center">
													<input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();">
												</div>
												<DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV>
											</TD>
										</TR>
									</TABLE>
								</TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
			</TABLE>
		</TD>
	</TR>
</TABLE>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 66, 1, objGrupo.getIdGrupo(), hi, (String) session.getAttribute("plan"));
}else{
		out.print("<script>window.close ();</script>");
	%>
<%}%>
