<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true" %>

<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>
<%@ include file="../participantes/menu.jsp" %>
<%
	long hi=new Date().getTime();

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
		while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";


	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
    String dirInterno 			= texto.getString("dirInterno");

	long fechaSeleccionada = new Date().getTime();

	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(fechaElegida!=null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaElegida);
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date());
	}

	Date fechaSeleccionadaDate = new Date(fechaSeleccionada);
	long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3));
	long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 2));
	Date fechaInicioFondoDate = new Date(fechaInicioFondo);

	String nombreEmpresa = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtieneNombreEmpresa(objParticipante.getIdGrupo());

	ObjSaldosMovimientosFA saldoMes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(),fechaSeleccionada);
	ObjSaldosMovimientosFA saldoAnio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada);
	ObjSaldosMovimientosFA saldoAcumulado = null;
	boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada),fechaInicioFondoDate);

	if(diferencia){
		saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),fechaInicioFondo,fechaSeleccionada);
	}else{
		saldoAcumulado = saldoAnio;
	}

	Vector movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaParticipante().obtenTotalesPorFechasEnPeriodoEspecifico((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(),fechaSeleccionada,objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan);
	ObjSaldosMovimientosFA saldoMesAnterior = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),(HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(),(HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime());

String movimientosExistentes = "";
String strong1 ="";
String strong2 ="";


		String textoPlan = "";
//		"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac"};
		if(plan.equals("1")){
			textoPlan = "del Fondos de Ahorro";
			if(((String)parametros.get("59")).equals("4")){
				textoPlan = "de Fonac";
			}
		}
		else if(plan.equals("2"))textoPlan = "de Pensiones";
		else if(plan.equals("3")){
			textoPlan = "de la Caja de Ahorro";
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "de la Caja de Ahorro Multiplan";
			}
		}else if(plan.equals("4")){
			textoPlan = "del Plan Educacional";
		}

        Hashtable parametrosEtiquetas = null;

%>
<script src="../popcalendar.js" ></script>
<style type="text/css">
@media print {
    div,a {display:none}
    .ver {display:block}
    .nover {display:none}
}
</style>
<script>
function impre(num) {
    document.getElementById(num).className="ver";
    print();
    document.getElementById(num).className="nover";
}
</script>
<DIV id="uno">
<link rel="stylesheet" href="../general.css">
<table width="95%" border="0" cellspacing="0" cellpadding="0" align="center">
	<TR>
		<TD colspan="3"><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="800" height="38" alt=""></TD>
	</TR>
  <tr>
    <td align="center"><table width="100%" border="0" cellspacing="0" cellpadding="0">
      <tr>
        <td width="100%" valign="top"><table width="100%" border="0" cellspacing="1" cellpadding="0">
          <tr>
            <td width="200%" colspan="2"><table border="0" cellpadding="0" cellspacing="0" width="100%">
              <tr>
                <td width="18%"><img src="<%=dirWeb+"logoPluri.gif"%>"  alt="" /></td>
                <td class="Forma" width="25%">&nbsp;</td>
                <td width="13%"><img src="<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%>" alt="" /></td>
              </tr>
            </table></td>
          </tr>
          <tr>
            <td colspan="2" class="fondo" height="27"><p>&nbsp;</p>
                    <table width="100%" border="0">
                      <tr>
                        <td width="200%" colspan="2"><form name="estadoDeCuentaPP" action="" method="POST">
                            <table width="100%" border="0" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#295D94">
                              <tr>
                                <td width="15%" class="texto" align="center">Reporte al d&iacute;a
                                  <input size="10" value="<%=fechaEnCalendario%>" name="fechaElegida" />
                                    <script> <!--
																if (!document.layers) {
																	document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuentaPP.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
																}//-->
																</script>
                                </td>
                              </tr>
                              <tr>
                                <td width="10%" class="texto" align="center" ><input type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onclick="submit" /></td>
                              </tr>
                            </table>
                        </form></td>
                      </tr>
                      <tr>
                        <td width="50%"><table width="95%" border="1" cellspacing="0" bordercolor="#012A56">
                            <tr>
                              <td width="100" bgcolor="#1369A2" class="texto" align="left"><span class="style1">Fecha:</span></td>
                              <td  bgcolor="#CBDAEB" class="texto"><%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></td>
                            </tr>
                            <tr>
                              <td bgcolor="#1369A2" class="texto" align="left"><span class="style1">Empresa</span></td>
                              <td bgcolor="#CBDAEB" class="texto"><%=objParticipante.getNombre()%></td>
                            </tr>
                            <tr>
                              <td bgcolor="#1369A2" class="texto" align="left"><span class="style1">RFC:</span></td>
                              <td bgcolor="#CBDAEB" class="texto"><%=objParticipante.getRfc()%></td>
                            </tr>
                            <tr>
                              <td bgcolor="#1369A2" class="texto" align="left"><span class="style1">Clave:</span></td>
                              <td bgcolor="#CBDAEB" class="texto"><%=objParticipante.getClave()%></td>
                            </tr>
                        </table></td>
                        <td width="50%"><table width="95%" border="1" align="right" cellspacing="0" bordercolor="#012A56">
                            <tr>
                              <td width="100" bgcolor="#1369A2" class="texto" align="left"><span class="style1">Saldo Promedio: </span></td>
                              <td bgcolor="#CBDAEB" class="texto"><%=df.format(saldoAcumulado.getSaldoConLiquidacion()) %></td>
                            </tr>
                            <tr>
                              <td bgcolor="#1369A2" class="texto" align="left"><span class="style1">Rendimiento del Per&iacute;odo: </span></td>
                              <td bgcolor="#CBDAEB" class="texto">3.4806281500%</td>
                            </tr>
                            <tr>
                              <td bgcolor="#1369A2" class="texto" align="left"><span class="style1">Tasa Anual: </span></td>
                              <td bgcolor="#CBDAEB" class="texto">10.2707060164%</td>
                            </tr>
                            <tr>
                              <td bgcolor="#1369A2" class="texto" align="left"><span class="style1">Beneficios Adquiridos</span></td>
                              <td bgcolor="#CBDAEB" class="texto">$2,367.63</td>
                            </tr>
                        </table></td>
                      </tr>
                    </table>
              <p>&nbsp;</p></td>
          </tr>
          <tr>
            <td colspan="3"><table width="100%" border="1" cellspacing="0" cellpadding="0">
              <tr>
                <td class="texto" width="10%" align="center"><font size="2" color="#000099">Entidad</font></td>
                <td  colspan="3" class="texto" align="center"><font size="2" color="#000099"><%=nombreEmpresa%></font></td>
              </tr>
              <tr>
                <td colspan="4" class="texto" align="center"><font size="2" color="#000099">Saldos y Movimientos del Mes de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%></font></td>
              </tr>
              <tr>
                <td colspan="3" class="TitulosGris" bgcolor="#0089CF" align="center"><font size="2" color="#000099"><font size="2" color="#000099">Movimientos del 1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></font></font></td>
              </tr>
              <tr>
                <td colspan="3"><table width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                  <tr class="TituloAzul">
                    <td width="17%" rowspan="2" align="center">Fecha</td>
                    <td width="17%" rowspan="2" align="center">Movimiento</td>
                    <td rowspan="2">Empresa</td>
                    <td colspan="3">Empleado</td>
                  </tr>
                  <tr class="TituloAzul">
                    <td width="22%">Ordinaria</td>
                    <td width="22%">Voluntaria</td>
                  </tr>
                  <%
										for(int i=0;i<movimientoUltimoMes.size();i++){
											ObjMovimientosPorPeriodoFA objMovimientosPorPeriodoFA = new ObjMovimientosPorPeriodoFA();
											objMovimientosPorPeriodoFA = (ObjMovimientosPorPeriodoFA)movimientoUltimoMes.elementAt(i);
											if(((String)objMovimientosPorPeriodoFA.getMovimiento()).equals("Rendimientos") || ((String)objMovimientosPorPeriodoFA.getMovimiento()).equals("Aportación") || ((String)objMovimientosPorPeriodoFA.getMovimiento()).equals("Retiro") ){
											%>
                  <tr class="Contenidos">
                    <td align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoFA.getFecha())%></td>
                    <td align="center"><%=(String)objMovimientosPorPeriodoFA.getMovimiento()%></td>
                    <td align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpresa())%></td>
                    <td align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpleado())%></td>
                    <td align="center"><%=df.format(objMovimientosPorPeriodoFA.getVoluntaria())%></td>
                  </tr>
                  <%}else{%>
                  <tr class="Contenidos2">
                    <td align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoFA.getFecha())%></td>
                    <td align="center"><%=(String)objMovimientosPorPeriodoFA.getMovimiento()%></td>
                    <td colspan="3" align="center"><%=df.format(objMovimientosPorPeriodoFA.getEmpresa())%></td>
                  </tr>
                  <%}}%>
                  <tr>
                    <td colspan="7">&nbsp;</td>
                  </tr>
                  <tr>
                    <td colspan="7">&nbsp;</td>
                  </tr>
                  <tr>
                    <td colspan="7"><table width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                      <tr>
                        <td colspan="4" class="TitulosGris" bgcolor="#0089CF"><font size="2" color="#000099">
                          <div align="center">Estado de Cuenta al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></div>
                        </font></td>
                      </tr>
                      <tr class="TituloAzul">
                        <td width="36%" align="center">&nbsp;</td>
                        <td width="22%" align="center">Mes Actual</td>
                        <td width="19%" align="center">Año Fiscal</td>
                        <td width="23%" align="center">Acumulado</td>
                      </tr>
                      <tr class="TituloAzul">
                        <td width="36%">&nbsp;</td>
                        <td width="22%">1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></td>
                        <td width="19%">Del 1 de Enero del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></td>
                        <td width="23%">Acumulado del <%=HerramientasFecha.convierteFechaEspanol(fechaInicioFondoDate)%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></td>
                      </tr>
                      <tr class="Contenidos">
                        <td>Saldo Anterior</td>
                        <td><div align="center"><%=df.format(saldoMesAnterior.getSaldoConLiquidacion())%></div></td>
                        <td width="19%"><div align="center"><%=df.format(saldoAcumulado.getSaldoConLiquidacion()-saldoAnio.getSaldoConLiquidacion())%></div></td>
                        <td width="23%"><div align="center"><%=df.format(0)%></div></td>
                      </tr>
                      <tr class="textoAzul">
                        <td  class="texto" colspan="4"><font size="2" color="#000099">
                          <div align="center">Detalle de las subcuentas</div>
                        </font></td>
                      </tr>
                      <%
                String ap1="Aportaciones Empresa";
                String ap2="Aportaciones Empleado";
                String ap3="Aportaciones Voluntaria";
                String ap4="Aportaciones Extraordinaria";
                String tipoArchivoAportacion = (String)parametros.get("59");
                if((plan.equals("3") & tipoArchivoAportacion.equals("3")) | plan.equals("4")){
                  parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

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
														<TD><%=ap2%>
</TD>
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
														<TD><%=strong1%><%=ap1%> Voluntaria<%=strong2%></TD>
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
														strong1 ="";
														strong2 ="";}else{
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
                      <tr class="Contenidos">
                        <td>Saldo Actual</td>
                        <td><div align="center"><strong><%=df.format(saldoMes.getSaldoConLiquidacion())%></strong></div></td>
                        <td width="19%"><div align="center"><strong><%=df.format(saldoAnio.getSaldoConLiquidacion())%></strong></div></td>
                        <td width="23%"><div align="center"><strong><%=df.format(saldoAcumulado.getSaldoConLiquidacion())%></strong></div></td>
                      </tr>
                      <tr>
                        <td bgcolor="#C9E0ED" colspan="6" class="Nota"><font color="#90A38A"><strong>NOTA:</strong></font> La Informaci&oacute;n desplegada no tiene validez oficial
                          ni confiere derecho alguno al trabajador; se muestra &uacute;nicamente para
                          fines informativos, sujeta a las reglas del <%=textoPlan%> y
                          lineamientos fiscales correspondientes.</td>
                      </tr>
					<%if(movimientosExistentes.length()>0){%>
					<tr>
					<td width="30%" colspan="4" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="2">Nota: No se mostraron los siguientes movimientos:  <%=movimientosExistentes.substring(0,movimientosExistentes.length()-2)%>.</font></b></td>
					</tr>
					<%}%>
                    </table></td>
                  </tr>
                </table></td>
                <td width="13%" valign="top"><table width="98%" border="0" align="right" cellpadding="0" cellspacing="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                  <tr>
                    <td align="center"><table width="98%" border="1" cellspacing="2" cellpadding="2" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                      <tr>
                        <td height="42" valign="middle" bgcolor="#FFFFFF"><div align="center">
                          <table width="100%" border="1" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                            <tr class="textoAzul">
                              <td><div align="center">Fecha de Inicio del Fondo:</div></td>
                            </tr>
                            <tr class="textoAzul">
                              <td><div align="center"><font color="#90A38A"><%=HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)%></font></div></td>
                            </tr>
							<tr class="textoAzul">
                              <td><div align="center">Fecha de Fin del Fondo:</div></td>
                            </tr>
                            <tr class="textoAzul">
                              <td><div align="center"><font color="#90A38A"><%=HerramientasFecha.convierteLongACadenaCorta(fechaFinFondo)%></font></div></td>
                            </tr>
                            <tr class="textoAzul">
                              <td><div align="center">Saldo Total:</div></td>
                            </tr>
                            <tr class="textoAzul">
                              <td><div align="center"><font color="#90A38A"><%=df.format(saldoAcumulado.getSaldoConLiquidacion())%></font></div></td>
                            </tr>
                          </table>
                        </div></td>
                      </tr>
                    </table>
                                <br />
                                <div id="panel" style ="display: block" align="center">
                                  <input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();" />
                                </div>
                      <div id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></div>
                    </td>
                  </tr>
                </table></td>
              </tr>
            </table></td>
          </tr>
        </table>
	</td>
<%
long hf=new Date().getTime();
sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(), 58, 2, objParticipante.getIdGrupo(), hi, plan);
%>
<%@ include file="../participantes/base.jsp" %></td>

