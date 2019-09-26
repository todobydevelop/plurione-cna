<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<% request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf"); %>

<%@ include file="../participantes/menu.jsp" %>
<%
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	int idCuenta = new MbdEstadoDeCuentaParticipante().obtieneIdCuenta(objParticipante.getIdParticipante(),"2");
	int tipoMovimiento;
    long fechaSeleccionada = new Date().getTime();

    String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
			fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
		}
	Vector movimientos = new Vector();
	movimientos 		= new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosParticipante().obtenMovimientosParticipante(idCuenta,fechaSeleccionada);

%>
<script src="../popcalendar.js" ></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RESUMEN DE MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <form name="reporteDeMovimientosPP" action="" method="POST">
			<TR>
                <td></td>
				<TD CLASS="lista" align="center">Mostrar al: <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly">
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
			</TR>
			<%for (int i=0; i<movimientos.size(); i++){
					String movimiento = "";
				    ObjMovimiento objMovimiento = new ObjMovimiento();
					objMovimiento = (ObjMovimiento)movimientos.elementAt(i);
					tipoMovimiento = objMovimiento.getTipo();
					if(tipoMovimiento==1)
						movimiento = "Aportacion de la Empresa Básica";
						else if(tipoMovimiento==2)
							movimiento = "Aportacion de la Empresa Adicional";
							else if(tipoMovimiento==3)
								movimiento = "Aportacion del Empleado Básica";
								else if(tipoMovimiento==4)
									movimiento = "Aportacion del Empleado Adicional";
									else if(tipoMovimiento==5)
										movimiento = "Aportacion del Empleado Complementaria";
										else if(tipoMovimiento==6)
											movimiento = "Interes de la Aportacion de la Empresa Básica";
											else if(tipoMovimiento==7)
												movimiento = "Interes de la Aportacion de la Empresa Adicional";
												else if(tipoMovimiento==8)
													movimiento = "Interes de la Aportacion del Empleado Básica";
													else if(tipoMovimiento==9)
														movimiento = "Interes de la Aportacion del Empleado Adicional";
														else if(tipoMovimiento==10)
															movimiento = "Interes de la Aportacion del Empleado Complementaria";

			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=movimiento%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getMonto())%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getSaldo())%></TD>
			</TR>
           <%}%>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../participantes/base.jsp" %>
