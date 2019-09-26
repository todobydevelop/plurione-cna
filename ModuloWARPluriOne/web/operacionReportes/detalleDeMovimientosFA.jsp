<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "ventanaHerramienta") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');

	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
	long hi=new Date().getTime();
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	int tipoMovimiento;
	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	String fechaEnCalendario = request.getParameter("fechaSeleccionada");
	if (fechaEnCalendario != null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
	}
	Vector movimientos = new Vector();
	movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente().obtenMovimientosParticipante(objGrupo.getIdGrupo(), fechaSeleccionada,(String) session.getAttribute("plan"));
%>
<script src="../popcalendar.js"></script>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;<B>DETALLE DE MOVIMIENTOS</B></TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
					<form name="reporteDeMovimientosFA" action="" method="POST">
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">

						<TR>
							<td></td>
							<TD CLASS="lista" align="center">Mostrar al:
								<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly">
								<SCRIPT> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
							</TD>
							<TD width="10%" class="texto" align="left">
								<input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit">
							</TD>
						</TR>

						<TR>
							<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
							<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descripci&oacute;n</TD>
							<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
							<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo</TD>
						</TR>
					<%
                    Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String tipoArchivoAportacion = (String)parametros.get("59");
                    Hashtable tm= new Hashtable();
                    if(plan.equals("3")||plan.equals("4")){
                        tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento("1");
                    }else tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(plan);

						for (int i = 0; i < movimientos.size(); i++) {
							String movimiento = "";
							ObjMovimiento objMovimiento = new ObjMovimiento();
							objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
							tipoMovimiento = objMovimiento.getTipo();
							ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+tipoMovimiento));
							movimiento=otm.getTipoMovimiento();
                if((plan.equals("3") & tipoArchivoAportacion.equals("3"))|plan.equals("4")){
                 Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

                  movimiento=movimiento.replaceAll(" de la Empresa",(String)parametrosEtiquetas.get("1001"));
                  movimiento=movimiento.replaceAll(" del Empleado",(String)parametrosEtiquetas.get("1002"));
                  movimiento=movimiento.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  movimiento=movimiento.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));

                }
                if(tipoArchivoAportacion.equals("4")){
                      movimiento=movimiento.replaceAll(" de la Empresa"," Trabajador");
                      movimiento=movimiento.replaceAll(" del Empleado"," Sindicato");
                      movimiento=movimiento.replaceAll("Voluntaria","Gobierno");
                      movimiento=movimiento.replaceAll("Intereses Recibidos por Préstamos","CAPITALIZABLES GOBIERNO FEDERAL: Inicial");
                      movimiento=movimiento.replaceAll("Interes Recibido por Diferencia en Liquidacion","CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso");
                      movimiento=movimiento.replaceAll("Total recibido","CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)");
                      movimiento=movimiento.replaceAll("Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Reembolso de Dividendos");
                      movimiento=movimiento.replaceAll("Intereses Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Total");
                    }
					%>
						<TR>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=movimiento%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getMonto())%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getSaldo())%></TD>
						</TR>
					<%}%>
					</TABLE>
					</form>
					<CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 67, 1, objGrupo.getIdGrupo(), hi, plan);
%>
<%@include file="../operacion/base.jsp"%>
