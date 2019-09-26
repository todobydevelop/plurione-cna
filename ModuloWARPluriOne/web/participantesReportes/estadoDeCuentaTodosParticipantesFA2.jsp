<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true"%>
<%@page import="java.util.*, sis.ejb.*, sis.obj.*"%>
r

<%
  String strIdGrupo = request.getParameter("idGrupo");
  String plan = request.getParameter("plan");
  int idGrupo = Integer.parseInt(strIdGrupo);
  Vector listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(idGrupo, plan);
  long hi = new Date().getTime();
  ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
  int idUsuario = objUsuario.getIdUsuario();
  NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
  DecimalFormat df = (DecimalFormat) nf;
  df.applyPattern("$###,###,###,##0.00");
  Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
  ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
  String dirWeb = texto.getString("dirWeb");
  String dirInterno = texto.getString("dirInterno");
  long fechaSeleccionada = new Date().getTime();
  String fechaElegida = request.getParameter("fechaElegida");
  String fechaEnCalendario = request.getParameter("fechaElegida");
  if (fechaElegida != null) {
    fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaElegida);
  }
  if (fechaEnCalendario == null) {
    fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date());
  }
  Date fechaSeleccionadaDate = new Date(fechaSeleccionada);
%>
<html>
<head>
<title>Estados de cuenta</title>
</head>
<script src="../popcalendar.js" ></script>

<script>
function impre(num) {
    document.getElementById(num).className="ver";
    print();
    document.getElementById(num).className="nover";
}
</script>
<body>
<%
  for (int paticipanteActual = 0; paticipanteActual < listaParticipantes.size(); paticipanteActual++) {
    ObjParticipante objParticipante = (ObjParticipante) listaParticipantes.get(paticipanteActual);
    if (objParticipante != null) {
      int idParticipante = objParticipante.getIdParticipante();
      long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3));
      Date fechaInicioFondoDate = new Date(fechaInicioFondo);
      ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(objParticipante.getIdParticipante(), (String) session.getAttribute("plan"));
      Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
      //Nuevo
      String nombreEmpresa = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtieneNombreEmpresa(objParticipante.getIdGrupo());
      ObjSaldosMovimientosFA saldoMes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFAConEstatus(objParticipante.getIdParticipante(), objCuenta.getEstatus(),objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(), fechaSeleccionada, parametros);
      ObjSaldosMovimientosFA saldoAnio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFAConEstatus(objParticipante.getIdParticipante(), objCuenta.getEstatus(),objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(), fechaSeleccionada, parametros);
      ObjSaldosMovimientosFA saldoAcumulado = null;

      boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada), fechaInicioFondoDate);
      if (diferencia) {
        saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFAConEstatus(objParticipante.getIdParticipante(), objCuenta.getEstatus(),objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), fechaInicioFondo, fechaSeleccionada, parametros);
      }
      else {
        saldoAcumulado = saldoAnio;
      }
      Vector movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtenTotalesPorFechasEnPeriodoEspecifico((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(), fechaSeleccionada, objParticipante.getIdParticipante(), objParticipante.getIdGrupo(), (String) session.getAttribute("plan"));
      ObjSaldosMovimientosFA saldoMesAnterior = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFAConEstatus(objParticipante.getIdParticipante(), objCuenta.getEstatus(),objCuenta.getIdCuenta(), objParticipante.getIdGrupo(), (HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(), (HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime(), parametros);
      /*
         int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtieneIdCuenta(objParticipante.getIdParticipante(),(String) session.getAttribute("plan"));
         String nombreEmpresa = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtieneNombreEmpresa(objParticipante.getIdParticipante());
         ObjSaldosMovimientosFA saldoMes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(),fechaSeleccionada);
         ObjSaldosMovimientosFA saldoAnio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada);
         ObjSaldosMovimientosFA saldoAcumulado = null;
         boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada),fechaInicioFondoDate);
         if(diferencia){
       saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),fechaInicioFondo,fechaSeleccionada);
         }else{
       saldoAcumulado = saldoAnio;
         }
         Vector movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtenTotalesPorFechasEnPeriodoEspecificoFA((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(),fechaSeleccionada,objParticipante.getIdParticipante(),objParticipante.getIdGrupo());
         ObjSaldosMovimientosFA saldoMesAnterior = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),(HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(),(HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime());
       */
	   		String textoPlan = "";
//		"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac"};
		if(((String) session.getAttribute("plan")).equals("1")){
			textoPlan = "Fondos de Ahorro";
			if(((String)parametros.get("59")).equals("4")){
				textoPlan = "Fonac";
			}
		}
		else if(((String) session.getAttribute("plan")).equals("2"))textoPlan = "Pensiones";
		else if(((String) session.getAttribute("plan")).equals("3")){
			textoPlan = "Caja de Ahorro";
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "Caja de Ahorro Multiplan";
			}
		}


%>
<DIV id="uno" style="{page-break-after: always}">
	<link rel="stylesheet" href="../general.css">
	<TABLE width="95%" border="0" cellspacing="0" cellpadding="0" align="center">
		<TR>
			<TD>
				<IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="1024" height="38" alt="">
			</TD>
		</TR>
		<TR>
			<TD align="center">
				<TABLE width="100%" border="0" cellspacing="0" cellpadding="0">
					<TR>
						<TD width="100%" valign="top">
							<TABLE width="100%" border="0" cellspacing="1" cellpadding="0">
								<TR>
									<TD width="200%" colspan="2">
										<TABLE border="0" cellpadding="0" cellspacing="0" width="100%">
											<TR>
												<TD width="18%">
													<IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt="">
												</TD>
												<TD class="Forma" width="25%">&nbsp;</TD>
												<TD width="13%">
													<IMG src="<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%>" alt="">
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD colspan="2" class="fondo" height="27">
										<P>&nbsp;</P>
										<TABLE width="100%" border="0">
											<TR>
												<TD width="200%" colspan="2">
												<%if (paticipanteActual == 0) {												%>
													<FORM name="estadoDeCuentaPP" action="" method="POST">
													<TABLE width="100%" border="0" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#295D94">
														<TR>
															<TD width="15%" class="texto" align="center">																Reporte al d
																&iacute;
																a
																<INPUT size="10" value="<%=fechaEnCalendario%>" name="fechaElegida">
<SCRIPT> <!--
																			if (!document.layers) {
																				document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuentaPP.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
																			}//-->
																	</SCRIPT>
															</TD>
														</TR>
														<TR>
															<TD width="10%" class="texto" align="center">
																<input type="image" src="../imagenes/botonActualizar.gif" name="agregar" onClick="submit">
															</TD>
														</TR>
													</TABLE>
													</FORM>
												<%}												%>
												</TD>
											</TR>
											<TR>
												<TD width="50%">
													<TABLE width="95%" border="1" cellspacing="0" bordercolor="#012A56">
														<TR>
															<TD width="100" bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">Fecha:</SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto"><%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%>															</TD>
														</TR>
														<TR>
															<TD bgcolor="#1369A2" class="texto" align="left">
																<span class="style1">Empresa</SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto"><%=objParticipante.getNombre()%>															</TD>
														</TR>
														<TR>
															<TD bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">RFC:</SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto"><%=objParticipante.getRfc()%>															</TD>
														</TR>
														<TR>
															<TD bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">Clave:</SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto"><%=objParticipante.getClave()%>															</TD>
														</TR>
													</TABLE>
												</TD>
												<TD width="50%">
													<TABLE width="95%" border="1" align="right" cellspacing="0" bordercolor="#012A56">
														<TR>
															<TD width="100" bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">Saldo Promedio: </SPAN>
															</TD>
														<%if (objCuenta.getEstatus()==3 || objCuenta.getEstatus()>300) {														%>
															<TD bgcolor="#CBDAEB" class="texto"><%=df.format(saldoAcumulado.liquidacion) %>															</TD>
														<%} else {														%>
															<TD bgcolor="#CBDAEB" class="texto"><%=df.format(saldoAcumulado.getSaldoConLiquidacion()) %>															</TD>
														<%}														%>
														</TR>
														<TR>
															<TD bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">Rendimiento del Per&iacute;odo: </SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto">3.4806281500%</TD>
														</TR>
														<TR>
															<TD bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">Tasa Anual: </SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto">10.2707060164%</TD>
														</TR>
														<TR>
															<TD bgcolor="#1369A2" class="texto" align="left">
																<SPAN class="style1">Beneficios Adquiridos</SPAN>
															</TD>
															<TD bgcolor="#CBDAEB" class="texto">$2,367.63</TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
										</TABLE>
										<P>&nbsp;</P>
									</TD>
								</TR>
								<TR>
									<TD colspan="3">
										<TABLE width="100%" border="1" cellspacing="0" cellpadding="0">
											<TR>
												<TD class="texto" width="10%" align="center">
													<FONT size="2" color="#FFFFFF">Entidad
												</TD>
												<TD colspan="3" class="texto" align="center">
													<FONT size="2" color="#FFFFFF"><%=nombreEmpresa%>
												</TD>
											</TR>
											<TR>
												<TD colspan="4" class="texto" align="center">
													<FONT size="2" color="#FFFFFF">														Saldos y Movimientos del Mes de
<%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%>														del
<%=HerramientasFecha.obtenAnio(fechaSeleccionada)%>
												</TD>
											</TR>
											<TR>
												<TD colspan="3" class="TitulosGris" bgcolor="#0089CF" align="center">
													<FONT size="2" color="#FFFFFF">
														<FONT size="2" color="#FFFFFF">															Movimientos del 1 de
<%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%>															al
<%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%>

												</TD>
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
															<TD width="22%">																B
																&aacute;
																sica
															</TD>
															<TD width="22%">Voluntaria</TD>
														</TR>
													<%
													  for (int i = 0; i < movimientoUltimoMes.size(); i++) {
													    ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
													    objMovimientosPorPeriodoFA = (ObjMovimientosPorPeriodoFA) movimientoUltimoMes.elementAt(i);
													    if (((String) objMovimientosPorPeriodoFA.getMovimiento()).equals("Rendimientos") || ((String) objMovimientosPorPeriodoFA.getMovimiento()).equals("Aportación") || ((String) objMovimientosPorPeriodoFA.getMovimiento()).equals("Retiro")) {
													%>
														<TR class="Contenidos">
															<TD align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoFA.getFecha())%>															</TD>
															<TD align="center"><%=(String)objMovimientosPorPeriodoFA.getMovimiento()%>															</TD>
															<TD align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpresa())%>															</TD>
															<TD align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpleado())%>															</TD>
															<TD align="center"><%=df.format(objMovimientosPorPeriodoFA.getVoluntaria())%>															</TD>
														</TR>
													<%} else {													%>
														<TR class="Contenidos2">
															<TD align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoFA.getFecha())%>															</TD>
															<TD align="center"><%=(String)objMovimientosPorPeriodoFA.getMovimiento()%>															</TD>
															<TD colspan="3" align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpresa())%>															</TD>
														</TR>
													<%}}													%>
														<TR>
															<TD colspan="7">&nbsp;</TD>
														</TR>
														<TR>
															<TD colspan="7">&nbsp;</TD>
														</TR>
														<TR>
															<TD colspan="7">
																<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
																	<TR>
																		<TD colspan="4" class="TitulosGris" bgcolor="#0089CF">
																			<FONT size="2" color="#FFFFFF">
																				<DIV align="center">																					Estado de Cuenta al
<%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%>																				</DIV>

																		</TD>
																	</TR>
																	<TR class="TituloAzul">
																		<TD width="36%" align="center">&nbsp;</TD>
																		<TD width="22%" align="center">Mes Actual</TD>
																		<TD width="19%" align="center">Año Fiscal</TD>
																		<TD width="23%" align="center">Acumulado</TD>
																	</TR>
																	<TR class="TituloAzul">
																		<TD width="36%">&nbsp;</TD>
																		<TD width="22%">																			1 de
<%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%>																			al
<%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%>																		</TD>
																		<TD width="19%">																			Del 1 de Enero del
<%=HerramientasFecha.obtenAnio(fechaSeleccionada)%>																			al
<%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%>																		</TD>
																		<TD width="23%">																			Acumulado del
<%=HerramientasFecha.convierteFechaEspanol(fechaInicioFondoDate)%>																			al
<%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%>																		</TD>
																	</TR>
																	<TR class="Contenidos">
																		<TD>Saldo Anterior</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMesAnterior.getSaldoConLiquidacion())%>																			</DIV>
																		</TD>
																		<TD width="19%">
																			<DIV align="center"><%=df.format(saldoAcumulado.getSaldoConLiquidacion()-saldoAnio.getSaldoConLiquidacion())%>																			</DIV>
																		</TD>
																		<TD width="23%">
																			<DIV align="center"><%=df.format(0)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD class="texto" colspan="4">
																			<FONT size="2" color="#000000">
																				<DIV align="center">Detalle de las subcuentas</DIV>

																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Aportaciones Empresa</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.apoEmpresa)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.apoEmpresa)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.apoEmpresa)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>
																			<strong>Aportaciones Empleado</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.apoEmpleado+saldoMes.apoVoluntaria)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.apoEmpleado+saldoAnio.apoVoluntaria)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.apoEmpleado+saldoAcumulado.apoVoluntaria)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>Aportaciones Empleado Basica</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMes.apoEmpleado)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAnio.apoEmpleado)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAcumulado.apoEmpleado)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>Aportaciones Empleado Voluntaria</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMes.apoVoluntaria)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAnio.apoVoluntaria)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAcumulado.apoVoluntaria)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Rendimientos por Empresa</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.intApoEmpresa)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.intApoEmpresa)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.intApoEmpresa)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>
																			<strong>Rendimientos por Empleado</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.intApoEmpleado+saldoMes.intApoVoluntaria)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.intApoEmpleado+saldoAnio.intApoVoluntaria)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.intApoEmpleado+saldoAcumulado.intApoVoluntaria)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>Rendimientos por Empleado Basica</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMes.intApoEmpleado)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAnio.intApoEmpleado)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAcumulado.intApoEmpleado)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>Rendimientos por Empleado Voluntaria</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMes.intApoVoluntaria)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAnio.intApoVoluntaria)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAcumulado.intApoVoluntaria)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>
																			<strong>Retiros Empleado</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.retiroParticipante+saldoMes.retiroParticipanteVol)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.retiroParticipante+saldoAnio.retiroParticipanteVol)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD>
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.retiroParticipante+saldoAcumulado.retiroParticipanteVol)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>Retiros Participante Basica</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMes.retiroParticipante)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAnio.retiroParticipante)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAcumulado.retiroParticipante)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD>Retiros Participante Voluntaria</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoMes.retiroParticipanteVol)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAnio.retiroParticipanteVol)%>																			</DIV>
																		</TD>
																		<TD>
																			<DIV align="center"><%=df.format(saldoAcumulado.retiroParticipanteVol)%>																			</DIV>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Préstamo</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.prestamo)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.prestamo)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.prestamo)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Int. de Préstamo</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.intPrestamo)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.intPrestamo)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.intPrestamo)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Int. Recibidos por Préstamos</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.intRecibidosPorPrestamo)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.intRecibidosPorPrestamo)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.intRecibidosPorPrestamo)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Comisión</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.comision)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.comision)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.comision)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Mov. en Tránsito</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.movTransito)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.movTransito)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.movTransito)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Int. Mov. Tránsito</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.intMovTransito)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.intMovTransito)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.intMovTransito)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Pago Capital</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.prepagoCapital)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.prepagoCapital)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.prepagoCapital)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Pago Intereses</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.prepagoIntereses)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.prepagoIntereses)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.prepagoIntereses)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Pago Excedido</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.pagoExcedido)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.pagoExcedido)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.pagoExcedido)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Interes Pago Excedido</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.intPagoExcedido)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.intPagoExcedido)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.intPagoExcedido)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="textoAzul">
																		<TD bgcolor="#C9E0ED">
																			<strong>Liquidación</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoMes.liquidacion)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAnio.liquidacion)%>																				</DIV>
																			</strong>
																		</TD>
																		<TD bgcolor="#C9E0ED">
																			<strong>
																				<DIV align="center"><%=df.format(saldoAcumulado.liquidacion)%>																				</DIV>
																			</strong>
																		</TD>
																	</TR>
																	<TR class="Contenidos">
																		<TD>Saldo Actual</TD>
																		<TD>
																			<DIV align="center">
																				<strong><%=df.format(saldoMes.getSaldoConLiquidacion())%>																				</strong>
																			</DIV>
																		</TD>
																		<TD width="19%">
																			<DIV align="center">
																				<strong><%=df.format(saldoAnio.getSaldoConLiquidacion())%>																				</strong>
																			</DIV>
																		</TD>
																		<TD width="23%">
																			<DIV align="center">
																				<strong><%=df.format(saldoAcumulado.getSaldoConLiquidacion())%>																				</strong>
																			</DIV>
																		</TD>
																	</TR>
																	<TR>
																		<TD bgcolor="#C9E0ED" colspan="6" class="Nota">
																			<FONT color="#90A38A">
																				<strong>NOTA:</strong>
																			</FONT>
																			La Informaci
																			&oacute;

																			n desplegada no tiene validez oficial
																			ni confiere derecho alguno al trabajador; se muestra
																			&uacute;

																			nicamente para
																			fines informativos, sujeta a las reglas del <%=textoPlan%> y
																			lineamientos fiscales correspondientes.
																		</TD>
																	</TR>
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
																		<TD height="42" valign="middle" bgcolor="#FFFFFF">
																			<DIV align="center">
																				<TABLE width="100%" border="1" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
																					<TR class="textoAzul">
																						<TD>
																							<DIV align="center">Fecha de Inicio del Fondo:</DIV>
																						</TD>
																					</TR>
																					<TR class="textoAzul">
																						<TD>
																							<DIV align="center">
																								<FONT color="#90A38A"><%=HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)%>																								</FONT>
																							</DIV>
																						</TD>
																					</TR>
																					<TR class="textoAzul">
																						<TD>
																							<DIV align="center">Saldo Total:</DIV>
																						</TD>
																					</TR>
																					<TR class="textoAzul">
																					<%if (objCuenta.getEstatus()==3 || objCuenta.getEstatus()>300) {																					%>
																						<TD>
																							<DIV align="center">
																								<FONT color="#90A38A"><%=df.format(saldoAcumulado.liquidacion)%>																								</FONT>
																							</DIV>
																						</TD>
																					<%} else {																					%>
																						<TD>
																							<DIV align="center">
																								<FONT color="#90A38A"><%=df.format(saldoAcumulado.getSaldoConLiquidacion())%>																								</FONT>
																							</DIV>
																						</TD>
																					<%}																					%>
																					</TR>
																				</TABLE>
																			</DIV>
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
						</TD>
					</TR>
				</TABLE>
				<BR>
			</td>
		</tr>
	</table>
</DIV>

<%
  //
  String descripcion = "Se consulto el estado de cuenta del participante " + objParticipante.getNombre();
  sis.neg.NegBitacora.insertaBitacora(idUsuario, 58, 1, objParticipante.getIdGrupo(), hi, -999, descripcion, hi, new Date().getTime(), (String) session.getAttribute("plan"));
  } //if(objParticipante!=null)}
      } //fin for
%>
<TABLE WIDTH="85%" align="center">
	<TR>
		<TD align="center">
			<DIV id="panel" style="display: block">
				<input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" align="center" value="Imprimir" onClick="imprSelec();">
			</DIV>
		</TD>
	</TR>
	<TR>
		<TD align="center">
			<DIV id="panel2" style="display: block">
				<font face="Arial" size="2">Imprimir</font>
			</DIV>
		</TD>
	</TR>
</TABLE>
</body>
</html>
