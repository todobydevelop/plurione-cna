<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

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

	int tipoMovimiento;
    long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);

    String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
			fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
		}
	Vector movimientos = new Vector();
	movimientos 		= new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosParticipante().obtenMovimientosParticipante(objParticipante.getIdParticipante(),fechaSeleccionada,plan);
%>
<script src="../popcalendar.js" ></script>
<link rel="stylesheet" href="../general.css">
<BR><BR>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RESUMEN DE MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<form name="reporteDeMovimientosPP" action="" method="POST">
			<TR>
				<td></td>
				<TD CLASS="lista" align="center">Mostrar al: <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
											<SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosPP.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT></TD>
						<TD width="10%" class="texto" align="left" ><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit"></TD>
			</TR>
				</form>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descripci&oacute;n</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo</TD>
			</TR><%
						Hashtable tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento("1");
						Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
						String tipoArchivoAportacion = (String)parametros.get("59");
				 /**implementacion de multiplan**/
					double saldo=0.0;
					Hashtable  clasificacionTipoMovimiento=new Hashtable();
        if(!(plan.equals("2"))){
			clasificacionTipoMovimiento.put("1001","+");
			clasificacionTipoMovimiento.put("1002","+");
			clasificacionTipoMovimiento.put("1003","+");
			clasificacionTipoMovimiento.put("1005","+");
			clasificacionTipoMovimiento.put("1006","+");
			clasificacionTipoMovimiento.put("1007","-");
			clasificacionTipoMovimiento.put("1008","-");
			clasificacionTipoMovimiento.put("1009","-");
			clasificacionTipoMovimiento.put("1011","+");
			clasificacionTipoMovimiento.put("1012","+");
			clasificacionTipoMovimiento.put("1014","-");
			clasificacionTipoMovimiento.put("1016","-");
			clasificacionTipoMovimiento.put("1017","-");
			clasificacionTipoMovimiento.put("1018","+");
			clasificacionTipoMovimiento.put("1019","+");
			clasificacionTipoMovimiento.put("1020","+");
			clasificacionTipoMovimiento.put("1021","+");
			clasificacionTipoMovimiento.put("1022","+");
			clasificacionTipoMovimiento.put("1023","-");
			clasificacionTipoMovimiento.put("1024","-");
			clasificacionTipoMovimiento.put("1030","-");
			clasificacionTipoMovimiento.put("1031","-");
			clasificacionTipoMovimiento.put("1032","-");
			clasificacionTipoMovimiento.put("1033","-");
			clasificacionTipoMovimiento.put("1034","-");
			clasificacionTipoMovimiento.put("1029","-");
			clasificacionTipoMovimiento.put("1025","+");
			clasificacionTipoMovimiento.put("1026","+");
			clasificacionTipoMovimiento.put("1027","+");
			clasificacionTipoMovimiento.put("1028","+");
        }else{
            clasificacionTipoMovimiento.put("1","+");
            clasificacionTipoMovimiento.put("2","+");
            clasificacionTipoMovimiento.put("3","+");
            clasificacionTipoMovimiento.put("4","+");
            clasificacionTipoMovimiento.put("5","+");
            clasificacionTipoMovimiento.put("6","+");
            clasificacionTipoMovimiento.put("7","+");
            clasificacionTipoMovimiento.put("8","+");
            clasificacionTipoMovimiento.put("9","+");
            clasificacionTipoMovimiento.put("10","+");
            clasificacionTipoMovimiento.put("13","+");
            clasificacionTipoMovimiento.put("15","+");

            clasificacionTipoMovimiento.put("17","+");
            clasificacionTipoMovimiento.put("18","+");

            clasificacionTipoMovimiento.put("19","-");
            clasificacionTipoMovimiento.put("20","-");
            clasificacionTipoMovimiento.put("21","-");
            clasificacionTipoMovimiento.put("22","-");
            clasificacionTipoMovimiento.put("23","-");
            clasificacionTipoMovimiento.put("24","-");
            clasificacionTipoMovimiento.put("25","-");
        }


						for (int i = 0; i < movimientos.size(); i++) {
							String movimiento = "";
							ObjMovimiento objMovimiento = new ObjMovimiento();
							objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
							tipoMovimiento = objMovimiento.getTipo();
							ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+tipoMovimiento));
							movimiento=otm.getTipoMovimiento();
							                if(((String)session.getAttribute("plan")).equals("3") & tipoArchivoAportacion.equals("3")){
                 Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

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
				if(tipoArchivoAportacion.equals("3")){
					String signo=(String)clasificacionTipoMovimiento.get(String.valueOf(tipoMovimiento));
					if(signo.equals("+")){
					saldo+=objMovimiento.getMonto();}else{
					saldo-=objMovimiento.getMonto();
					}%>
						<TR>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=movimiento%></TD>
							<%if(signo.equals("-")){%>
							      <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><font color="#FF0000"><%=df.format(objMovimiento.getMonto())%></font></TD>
							<%}else{%>
							      <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getMonto())%></TD>
							<%}%>
							<!--<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%//=df.format(objMovimiento.getSaldo())%></TD>-->
							<%if(saldo<0){%>
								<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><font color="#FF0000"><%=df.format(saldo)%></font></TD>
							<%}else{%>
								<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(saldo)%></TD>
						</TR>
							<%}
						}else{%>
						<TR>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=movimiento%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=df.format(objMovimiento.getMonto())%></TD>
							<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=df.format(objMovimiento.getSaldo())%></TD>
						</TR>
						<%}
					}%>
			</TABLE>
			<CENTER>
				<BR>
				<%if(tipoArchivoAportacion.equals("3")){%>
				<table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%" class="lista">
				  <tr>
					<td width="665" align="right" ><b>Saldo Disponible</b></td>
					<td width="130" align="center" BGCOLOR="#C9E0ED"><b><%=df.format(saldo)%></b></td>
				  </tr>
				</table>
				<BR>
				<%}%>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../participantes/base.jsp" %>
