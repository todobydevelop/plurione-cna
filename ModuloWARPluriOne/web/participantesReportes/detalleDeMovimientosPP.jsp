<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<% request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf"); %>
<%@ include file="../participantes/menu.jsp" %>
<%
        long hi=new Date().getTime();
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

/* Publicando textos personalizados en los encabezados del Reporte */
Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportacion = encabezadoReporte[0];
String txtInteres = encabezadoReporte[1];
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
String txtEmpresa = encabezadoReporte[4];
String txtEmpleado = encabezadoReporte[5];
String txtBasica = encabezadoReporte[6];
String txtAdicional = encabezadoReporte[7];
String txtComplementaria = encabezadoReporte[8];
String txtComplementariaExcedida = encabezadoReporte[9];
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */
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
						movimiento = txtAportacion+" de la "+txtEmpresa+" "+txtBasica;
						else if(tipoMovimiento==2)
							movimiento = txtAportacion+" de la "+txtEmpresa+" "+txtAdicional;
							else if(tipoMovimiento==3)
								movimiento = txtAportacion+" del "+txtEmpleado+" "+txtBasica;
								else if(tipoMovimiento==4)
									movimiento = txtAportacion+" del "+txtEmpleado+" "+txtAdicional;
									else if(tipoMovimiento==5)
										movimiento = txtAportacion+" del "+txtEmpleado+" "+txtComplementaria;
										else if(tipoMovimiento==6)
											movimiento = txtInteres+" de la "+txtAportacion+" de la "+txtEmpresa+" "+txtBasica;
											else if(tipoMovimiento==7)
												movimiento = txtInteres+" de la "+txtAportacion+" de la "+txtEmpresa+" "+txtAdicional;
												else if(tipoMovimiento==8)
													movimiento = txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtBasica;
													else if(tipoMovimiento==9)
														movimiento = txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtAdicional;
														else if(tipoMovimiento==10)
															movimiento = txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtComplementaria;

			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=movimiento%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getMonto())%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objMovimiento.getSaldo())%></TD>
			</TR>
           <%}
                long hf=new Date().getTime();
				sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(), 56, 2, objParticipante.getIdGrupo(), hf, "2");
               // sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(),56,2,objParticipante.getIdGrupo(), hf,-999,"",hi,hi);
           %>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../participantes/base.jsp" %>
