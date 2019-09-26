<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String plan = request.getParameter("plan");
if(plan.equals("1")) request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf");
else if(plan.equals("3")||plan.equals("4")) request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf");
%>
<%@include file="../clientes/menu.jsp"%>
<%

  String planTipoMovimiento = plan;
    if(plan.equals("3")||plan.equals("4")){
	planTipoMovimiento = "1";
    }
	long hi=new Date().getTime();
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	int tipoMovimiento;
	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
	String fechaEnCalendario = request.getParameter("fechaSeleccionada");
	if (fechaEnCalendario != null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
	}
	Vector movimientos = new Vector();
	movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente().obtenMovimientosParticipante(objGrupo.getIdGrupo(), fechaSeleccionada,plan);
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
						Hashtable tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(planTipoMovimiento);
						for (int i = 0; i < movimientos.size(); i++) {
							String movimiento = "";
							ObjMovimiento objMovimiento = new ObjMovimiento();
							objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
							tipoMovimiento = objMovimiento.getTipo();
							ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+tipoMovimiento));
							movimiento=otm.getTipoMovimiento();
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
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 82, 1, objGrupo.getIdGrupo(), hi, plan);
%>
<%@include file="../clientes/base.jsp"%>
