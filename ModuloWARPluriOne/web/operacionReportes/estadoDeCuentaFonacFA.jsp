<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>

<%
	long hi=new Date().getTime();
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
	if(objUsuario != null || objGrupo!= null){

	String patron = "$###,###,###,##0.00";
	String cadCompletarRuta = "1\">";
	String full = request.getParameter("full");
	if(full!=null){
		if(full.equals("1")){
			patron = "$###,###,###,##0.0000000000";
			cadCompletarRuta = "0\">No ";
		}
		else{
			patron = "$###,###,###,##0.00";
			cadCompletarRuta = "1\">";
		}
	}

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	NumberFormat nf1 = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df1 = (DecimalFormat) nf1;
	df1.applyPattern(patron);

	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
    while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

	Hashtable nombresImagenes	= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 				= texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

	NegReporteFiniquito negReporteFiniquito = new NegReporteFiniquito();

	double aportacionEmpresaTotal = 0, aportacionEmpleadoTotal = 0, aportacionVoluntariaTotal = 0, interesesAportacionEmpresaTotal = 0, interesesAportacionEmpleadoTotal = 0, interesesAportacionVoluntariaTotal = 0, prestamosTotal = 0, interesSobrePrestamosTotal = 0, comisionPrestamoTotal = 0, retiroEmpRTotal =0, retiroEmplTotal =0, retiroTotal = 0, pagoExcedidoTotal =0, intPagoExcedidoTotal = 0, movimientosEnTransitoTotal = 0, interesesMovimientosEnTransitoTotal = 0, prepagoTotal = 0;
	double montoTotalAportaciones = 0, montoTotalIntereses = 0;
	int valorColspan = 0;

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(fechaElegida!=null) {
		fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	}

	long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 3));
	Date fechaInicioFondoDate = new Date(fechaInicioFondo);

	Vector periodos = new Vector();
	if((parametros.get("70")!=null)&&((String)parametros.get("70")).equals("Quincenal"))
	{
		//Si el reporte es quincenal
		int numeroQuincenas = HerramientasFecha.calculaNumeroQuincenas(new Date(fechaInicioFondo),new Date(fechaSeleccionada));
		long fechaFinFondo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));

		for (int i=0; i<numeroQuincenas; i++){
			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime());
			objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaQuincena(fechaInicioFondoDate).getTime());
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaQuincenaSiguiente(fechaInicioFondoDate);
		}
	}
	else
	{
		//Si el reporte es mensual
		int numeroMeses = HerramientasFecha.calculaNumeroMeses(new Date(fechaInicioFondo),new Date(fechaSeleccionada));

		for (int i=0; i<=numeroMeses; i++){
			ObjPeriodo objPeriodo = new ObjPeriodo();

			objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
			if(i==numeroMeses){
				objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(fechaSeleccionada));
			}else{
				objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
			}
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}
	}



	Hashtable totales = negReporteFiniquito.obtenTotalesPorPeriodo2(periodos,objGrupo.getIdGrupo(),valoresReporte,(String) session.getAttribute("plan"));

	ObjSaldosMovimientosFA totalesAcumulados	= (ObjSaldosMovimientosFA)totales.get("totalesAcumulados");
	Vector saldosPeriodos						= (Vector)totales.get("saldosPeriodos");
	String movimientosExistentes				= (String)totales.get("movimientosExistentes");

	Hashtable totalesParticipante				= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),"");

	Vector cuentasActivas						= (Vector)totalesParticipante.get("cuentasActivas");
	Vector cuentasInactivas						= (Vector)totalesParticipante.get("cuentasInactivas");
	ObjSaldosMovimientosFA totalesActivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
	ObjSaldosMovimientosFA totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");

String sustituirPorLiquidacionesNoReclamadas = "$0.00";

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
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>
Estado de Cuenta Fonac
</title>
</head>
<body bgcolor="#ffffff">
<table width="100%" height="1">
	<TR>
		<TD colspan="3"><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
	</TR>
	<TR>
		<TD width="18%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
			<TD class="Forma" width="25%">&nbsp;</TD>
			<TD width="13%"><IMG src="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" alt=""></TD>
	</TR>
	<tr>
		<td width="100%" height="1" colspan="4" align="center">
			<p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b><%=(String)parametros.get("62")%></b></font></p>
			<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b><%=objGrupo.getNombre()%></b></font>
		</td>
	</tr>
	<tr>
		<td width="26%" height="86"></td>
		<td width="48%" height="86"><p align="center">&nbsp;</p><p></td>
		<td width="26%" height="86">
			<table border="1" cellspacing="0" width="98%" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
				<tr>
					<td width="100%">
						<table border="0" cellspacing="0" width="100%">
							<tr>
								<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha de inicio al Fondo:</font></td>
								<td width="38%" align="right"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)))%></font></b></td>
							</tr>
							<tr>
								<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo a Liquidar:</font></td>
								<td width="38%" align="right"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=df.format(totalesAcumulados.saldoALiquidar)%></font></b></td>
							</tr>
							<tr>
								<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">N&uacute;mero de participantes:</font></td>
								<td width="38%" align="right"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=cuentasActivas.size()%></font></b></td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<form name="estadoDeCuenta" action="" method="POST">
<table width="100%">
	<tr>
		<TD width="100%" class="texto" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">Reporte al d&iacute;a</font> <INPUT size="10" value="<%=fechaEnCalendario%>" name="fechaElegida" readonly="readonly">
			</TD>
	</tr>
	<tr>
		<TD width="100%" class="texto" align="center" ><SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuenta.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onClick="submit">
		</TD>
	</tr>
</table>
</form>
<table border="1" width="100%" cellspacing="0" height="107" bordercolor="#FFFFFF">
<%
int colSpanApo = 0;
int colSpanInt = 0;
int colSpanPre = 0;
int colSpanRet = 0;
int colSpanPagoExcedido = 0;
int colSpanMovs = 0;
int colSpanTotalRecibido = 1; //Empieza en 1 porque incluye la columna Liquidaciones no Reclamadas
String tipoArchivoAportacion = (String)parametros.get("59");

if(valoresReporte.charAt(0)=='1') colSpanApo++;//
if(valoresReporte.charAt(2)=='1') colSpanApo++;//
if(valoresReporte.charAt(4)=='1') colSpanApo++;//
if(valoresReporte.charAt(6)=='1') colSpanApo++;//
if(valoresReporte.charAt(1)=='1') colSpanInt++;//
if(valoresReporte.charAt(3)=='1') colSpanInt++;//
if(valoresReporte.charAt(5)=='1') colSpanInt++;//
//if(valoresReporte.charAt(30)=='1') colSpanInt++;//
if(valoresReporte.charAt(31)=='1') colSpanInt++;//
if(valoresReporte.charAt(7)=='1') colSpanInt++;//
if(valoresReporte.charAt(17)=='1') colSpanMovs++;//
if(valoresReporte.charAt(18)=='1') colSpanMovs++;//

//CAPITALIZABLES GOBIERNO FEDERAL
if(valoresReporte.charAt(21)=='1') colSpanTotalRecibido++;//Inicial
if(valoresReporte.charAt(19)=='1') colSpanTotalRecibido++;//
if(valoresReporte.charAt(20)=='1') colSpanTotalRecibido++;//
if(valoresReporte.charAt(26)=='1') colSpanTotalRecibido++;//
if(valoresReporte.charAt(27)=='1') colSpanTotalRecibido++;//

%>
	<tr>
		<td rowspan="2" width="8%" height="16" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PERIODO</font></b></td>
		<%valorColspan++;%>
		<%if(colSpanTotalRecibido>0){%>
		<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">CAPITALIZABLES GOBIERNO FEDERAL</font></b></td>
		<%}if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
		<%}%>
		<%if(colSpanInt>0){%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Ahorro de Liquidaciones</font></b></td>
		<%valorColspan++;%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Ahorro de Liquidaciones Acumulado</font></b></td>
		<%valorColspan++;%>
		<%}%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO TOTAL DEL FONDO ACUMULADO</font></b></td>
		<%valorColspan++;%>
		<%if(colSpanMovs>0){%>
		<td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
		<%}%>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO TOTAL A LIQUIDAR ACUMULADO</font></b></td>
		<%valorColspan++;%>
		<%}%>
	</tr>
	<tr>
		<%
		String ap1="Aportacion Trabajador";
		String ap2="Aportacion Sindicato";
		String ap3="Aportacion Gobierno";

		 if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Inicial </font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Quincenales (.25SN1)</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Reembolso de Dividendos</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Aportaciones en Exceso</font></b></td>
		<%valorColspan++; }%>
        <td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones no Reclamadas</font></b></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total: Participantes Activos y Liquidados</font></b></td>
		<%valorColspan++; }	if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<%valorColspan++; }	%>
	</tr>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan+1%>"><hr size="1" color="#000000"></td>
	</tr>
	<%String color="";
     String borderColor = "";
	int j=0;
	for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) saldosPeriodos.elementAt(i);
		if(osmfa.getSaldo() != 0.0 | osmfa.ahorroDeLiquidaciones != 0.0){
			if(j%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#FFFFFF\"";
				borderColor = "#FFFFFF";
			}
			j++;//Utilizada debido a que puede haber meses intermedios sin movimitos que hagan que el color de 2 meses consecutivos pueda repetirse
	%>
	<tr>
		<td width="8%" height="16" <%=color%> bordercolor="<%=borderColor%>"><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=objPeriodo.getPeriodo()%></font></td>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecPorDifLiquidacion)%></font></td>
		<%}%>
        <td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=sustituirPorLiquidacionesNoReclamadas%></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>" ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getTotalRecibido())%></font></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoAportaciones)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoIntereses)%></font></td>
		<%}if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoInteresesTP)%></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.liquidacion)%></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.ahorroDeLiquidaciones)%></font></td>
		<%}%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoTotalDelFondo)%></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.saldoALiquidar)%></font></td>
		<%}%>
	</tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
        <%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intRecibidosPorPrestamo)%></b></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intPagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intRecPorDifLiquidacion)%></b></font></td>
		<%}%>
        <td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=sustituirPorLiquidacionesNoReclamadas%></b></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.getTotalRecibido())%></b></font></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpresa)%></font></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoAportaciones)%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
        <td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpresa)%></b></font></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoIntereses)%></b></font></td>
		<%}if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoInteresesTP)%></b></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.liquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.ahorroDeLiquidaciones)%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoTotalDelFondo)%></b></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesAcumulados.saldoALiquidar)%></font></td>
		<%}%>
	</tr>
		<tr>
			<td width="91%" colspan="<%=valorColspan-1%>"></td>
			<td width="15%" align="right"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto"><a href="estadoDeCuentaEmpresaFA.jsp?<%if(fechaElegida!=null){%>fechaElegida=<%=fechaElegida%>&<%}%>full=<%=cadCompletarRuta%>Ver desglose de cifras</a></font></b></td>
		</tr>
</table>
<%valorColspan++;%>

<br><br><p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>RESUMEN POR EMPLEADO</b></font></p>

<table border="1" width="100%" cellspacing="0"  height="107" bordercolor="#FFFFFF">
	<tr>
	<td rowspan="2" width="5%" height="16" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">N&uacute;mero de Empleado </font></b></td>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Nombre del Participante</font></b></td>
    <%if(colSpanTotalRecibido>0){%>
	<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">CAPITALIZABLES GOBIERNO FEDERAL</font></b></td>
	<%}if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){if(valoresReporte.charAt(31)=='1'){colSpanInt--;}%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
    <%}%>
    <td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO TOTAL DEL FONDO</font></b></td>
    <%if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
    <%}	if(valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Total a Liquidar</font></b></td>
		<%}%>
   	</tr>
	<tr>
		<% if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Inicial</font></b></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Quincenales (.25SN1)</font></b></td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Reembolso de Dividendos</font></b></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Aportaciones en Exceso</font></b></td>
		<%}%>
        <td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones no Reclamadas</font></b></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}	if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<%} if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<%}%>
	</tr>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan%>"><hr size="1" color="#000000"></td>
	</tr>
	<%
	for(int i=0;i<cuentasActivas.size();i++){
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasActivas.elementAt(i);
		if(i%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#FFFFFF\"";
				borderColor = "#FFFFFF";
			}
	%>
	<tr>
		<td width="5%" height="16" <%=color%> bordercolor="<%=borderColor%>"><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.identificadorReporte%></font></td>
		<td width="25%" align="left" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.nombre%></font></td>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecPorDifLiquidacion)%></font></td>
		<%}%>
        <td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=sustituirPorLiquidacionesNoReclamadas%></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getTotalRecibido())%></font></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoAportaciones())%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoIntereses())%></font></td>
		<%}%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoFondo())%></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.getSaldo())%></font></td>
		<%}%>
	</tr>
	<%}%>
	<tr>
		<td width="8%" height="16" align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intPagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intRecPorDifLiquidacion)%></b></font></td>
		<%}%>
        <td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=sustituirPorLiquidacionesNoReclamadas%></b></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getTotalRecibido())%></b></font></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoAportaciones())%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoIntereses())%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoFondo())%></b></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesActivos.getSaldo())%></font></td>
		<%}%>
	</tr>
</table>
<%if(cuentasInactivas.size()>=1){
	valorColspan++;%>
<br><br><p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>RESUMEN POR EMPLEADO LIQUIDADO</b></font></p>

<table border="1" width="100%" cellspacing="0" height="107" bordercolor="#FFFFFF">
	<tr>
	<td rowspan="2" width="5%" height="16" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">N&uacute;mero de Empleado </font></b></td>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Nombre del Participante</font></b></td>
    <%if(colSpanTotalRecibido>0){%>
	<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">CAPITALIZABLES GOBIERNO FEDERAL</font></b></td>
	<%}if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
    <%}%>
    <td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO TOTAL DEL FONDO</font></b></td>
    <%if(colSpanPre>0){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRESTAMOS</font></b></td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">RETIROS</font></b></td>
    <%}if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
    <%}	if(valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Total a Liquidar</font></b></td>
		<%}%>
	<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidado sin inteses y con ajuste </font></b></td>
	<%}else{%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidado con intereses y con ajuste</font></b></td>
	<%}%>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha de Liquidacion</font></b></td>
   	</tr>
	<tr>
		<% if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Inicial</font></b></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Quincenales (.25SN1)</font></b></td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Reembolso de Dividendos</font></b></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Aportaciones en Exceso</font></b></td>
		<%}%>
        <td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones no Reclamadas</font></b></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<%} if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<%}%>
	</tr>
	<%valorColspan++;%>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan%>"><hr size="1" color="#000000"></td>
	</tr>
	<%
	for(int i=0;i<cuentasInactivas.size();i++){
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasInactivas.elementAt(i);
		if(i%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#FFFFFF\"";
				borderColor = "#FFFFFF";
			}
	%>
	<tr>
		<td width="5%" height="16" <%=color%> bordercolor="<%=borderColor%>"><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.identificadorReporte%></font></td>
		<td width="25%" align="left" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.nombre%></font></td>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecPorDifLiquidacion)%></font></td>
		<%}%>
        <td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=sustituirPorLiquidacionesNoReclamadas%></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getTotalRecibido())%></font></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoAportaciones())%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoIntereses())%></font></td>
		<%}%>
		<td width="8%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoFondo())%></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.getSaldo())%></font></td>
		<%}%>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.liquidacion)%></font></td>
		<td width="9%" height="16" align="center" <%=color%> bordercolor="<%=borderColor%>" bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().obtenFechaLiquidacion(osmfa.getIdCuenta()))))%></font></td>
	</tr>
	<%}%>
	<tr>
		<td width="8%" height="16" align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intPagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intRecPorDifLiquidacion)%></b></font></td>
		<%}%>
        <td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=sustituirPorLiquidacionesNoReclamadas%></b></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getTotalRecibido())%></b></font></td>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoAportaciones())%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intAportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoIntereses())%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoFondo())%></b></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesInactivos.getSaldo())%></font></td>
		<%}%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesInactivos.liquidacion)%></font></td>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">&nbsp;</font></td>
	</tr>
</table>
<%}%>


<table border="0" width="100%">
		<%if(movimientosExistentes.length()>1){%>
		<tr>
			<td width="30%" colspan="<%=valorColspan%>" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="2">Nota: No se mostraron los siguientes movimientos: <%=movimientosExistentes%></font></b></td>
		</tr>
		<%}%>
</table>

<table width="100%">
	<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"></DIV></td>
		</tr>
		<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel2" style ="display: block" align="center"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Imprimir</font></DIV></td>
		</tr>
	</table>
</body>
</html>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 66, 1, objGrupo.getIdGrupo(), hi, (String) session.getAttribute("plan"));
}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
