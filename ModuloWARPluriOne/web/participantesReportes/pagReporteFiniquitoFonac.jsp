<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true" %>
<%
	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
	int idUsuario = 0;
	if(request.getParameter("idUsuario") != null)
	idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	String plan = "";

	if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");

	ObjUsuario objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);

	int tipoUsuario = objUsuario.getTipo();

	ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
	if(objParticipante!=null){
	long hi=new Date().getTime();
	int valorColspan = 1;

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

	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
	double aportacionEmpresaTotal = 0, aportacionEmpleadoTotal = 0, aportacionVoluntariaTotal = 0, prestamosTotal = 0, interesSobrePrestamosTotal = 0, comisionPrestamoTotal = 0, retiroTotal = 0, movimientosEnTransitoTotal = 0, prepagoTotal = 0;
	double interesesAportacionEmpresaTotal = 0, interesesAportacionEmpleadoTotal = 0, interesesAportacionVoluntariaTotal = 0, interesesMovimientosEnTransitoTotal = 0;
	double montoTotalAportaciones = 0, montoTotalIntereses = 0;

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(objParticipante!=null)
	{
		/*long hi = new Date().getTime();
		int valorColspan = 1;

		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");

		Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
		ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
		String dirWeb 			  = texto.getString("dirWeb");
		String dirInterno 			= texto.getString("dirInterno");

		Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
		String valoresReporte  = (String)parametros.get("11");
		double aportacionEmpresaTotal = 0, aportacionEmpleadoTotal = 0, aportacionVoluntariaTotal = 0, interesesAportacionEmpresaTotal = 0, interesesAportacionEmpleadoTotal = 0, interesesAportacionVoluntariaTotal = 0, prestamosTotal = 0, interesSobrePrestamosTotal = 0, comisionPrestamoTotal = 0, retiroTotal = 0, movimientosEnTransitoTotal = 0, interesesMovimientosEnTransitoTotal = 0, prepagoTotal = 0;
		double montoTotalAportaciones = 0, montoTotalIntereses = 0;

		long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),(String) session.getAttribute("plan"));
		String fechaElegida 		= request.getParameter("fechaElegida");
		String fechaEnCalendario 	= request.getParameter("fechaElegida");
*/
		if(fechaElegida!=null)
		{
			fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
		}

		if(fechaEnCalendario==null)
		{
			fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
		}

		NegReporteFiniquito negReporteFiniquito = new NegReporteFiniquito();

		long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3));
		Date fechaInicioFondoDate = new Date(fechaInicioFondo);
		ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);

		int est = objCuenta.getEstatus();
		String estatus = "";
		if(est==1){ estatus = "aportó"; }
		else if(est==2){ estatus = "no aportó"; }
		else if(est==3 || est>300){ estatus = "liquidado"; }
		int numeroMeses = HerramientasFecha.calculaNumeroMeses(fechaInicioFondoDate,new Date(fechaSeleccionada));

		Vector periodos = new Vector();

		for (int i=0; i<=numeroMeses; i++)
		{
			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
			if(i==numeroMeses)
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(fechaSeleccionada));
			}
			else
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
			}
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

		Hashtable totalesPorPeriodo = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos,idParticipante,tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),1);
		ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)totalesPorPeriodo.get("totalesAcumulados");
		Vector saldosPeriodos						= (Vector)totalesPorPeriodo.get("saldosPeriodos");
		String movimientosExistentes				= (String)totalesPorPeriodo.get("movimientosExistentes");

		//Hashtable saldosTotales = negReporteFiniquito.obtenSaldosTotalesPorPeriodos(objParticipante,valoresReporte,fechaSeleccionada);
		//ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)saldosTotales.get("saldosTotales");
		//String movimientosExistentes			= (String)saldosTotales.get("movimientosExistentes");
%>
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>
<%=parametros.get("149")%>
</title>
</head>
<body bgcolor="#ffffff">

<script language="Javascript">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>

<table width="100%" height="1">
<TR>
	<TD width="18%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
		<TD class="Forma" width="25%">&nbsp;</TD>
		<TD width="13%"><IMG src="<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%>" alt=""></TD>
</TR>
	<tr>
		<td width="48%" height="1" colspan="4">
			<p align="center"><b><font face="Arial" size="3">Fondo de Ahorro</font></b></p>
			<p align="center"><font face="Arial" size="3"><b><%=parametros.get("149")%> Fonac</b></font></p>
			<p align="center"><b><font face="Arial" size="3"><%=objParticipante.getNombre()%></font></b>
		</td>
		<td width="26%" height="1"><font face="Arial"></font></td>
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
						    	<td width="62%"><font face="Arial" size="1">Numero de Empleado:</font></td>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=objParticipante.getIdParticipante()%></font></b></td>
							</tr>
							<td width="62%"><font face="Arial" size="1">Estatus:</font></td>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=estatus%></font></b></td>
							</tr>
							<tr>
								<td width="62%"><font face="Arial" size="1">Fecha de inicio al Fondo:</font></td>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></font></b></td>
							</tr>
							<tr>
								<td width="62%"><font face="Arial" size="1">Saldo a Liquidar:</font></td>
								<%if(est==3 || est>300){%>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=df.format(osmfaST.liquidacion)%></font></b></td>
								<%}else{%>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=df.format(osmfaST.getSaldo())%></font></b></td>
								<%}%>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<table border="0" width="100%" cellspacing="0" height="107" bgcolor="#1369A2">
		<%

int colSpanApo = 0;
int colSpanInt = 0;
int colSpanPre = 0;
int colSpanRet = 0;
int colSpanPagoExcedido = 0;
int colSpanMovs = 0;
String tipoArchivoAportacion = (String)parametros.get("59");

if(valoresReporte.charAt(0)=='1') colSpanApo++;
if(valoresReporte.charAt(2)=='1') colSpanApo++;
if(valoresReporte.charAt(4)=='1') colSpanApo++;
if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')) colSpanApo++;
if(valoresReporte.charAt(6)=='1') colSpanApo++;
if(valoresReporte.charAt(1)=='1') colSpanInt++;
if(valoresReporte.charAt(3)=='1') colSpanInt++;
if(valoresReporte.charAt(5)=='1') colSpanInt++;
if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')) colSpanInt++;
if(valoresReporte.charAt(21)=='1') colSpanInt++;
if(valoresReporte.charAt(7)=='1') colSpanInt++;
if(valoresReporte.charAt(8)=='1') colSpanPre++;
if(valoresReporte.charAt(9)=='1') colSpanPre++;
if(valoresReporte.charAt(10)=='1') colSpanPre++;
if(valoresReporte.charAt(11)=='1') colSpanPre++;
if(valoresReporte.charAt(12)=='1') colSpanPre++;
if(valoresReporte.charAt(13)=='1') colSpanPre++;
if(valoresReporte.charAt(25)=='1') colSpanPre++;
if(valoresReporte.charAt(14)=='1') colSpanRet++;
if(valoresReporte.charAt(15)=='1') colSpanRet++;
if(valoresReporte.charAt(22)=='1') colSpanRet++;
if(valoresReporte.charAt(16)=='1') colSpanRet++;
if(valoresReporte.charAt(19)=='1') colSpanPagoExcedido++;  //En el otro es total recibido
if(valoresReporte.charAt(20)=='1') colSpanPagoExcedido++;  //En el otro es total recibido
if(valoresReporte.charAt(17)=='1') colSpanMovs++;
if(valoresReporte.charAt(18)=='1') colSpanMovs++;
%>
	<tr>
    <td rowspan="3" width="8%" height="16" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Periodo</font></b></td>
    <%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
    <%}%>
<%if(valoresReporte.charAt(28)=='1'){%>
		<td rowspan="3" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Ahorro de Liquidaciones</font></b></td>
		<%}valorColspan++; %>
<%if(valoresReporte.charAt(29)=='1'){%>
		<td rowspan="3" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Ahorro de Liquidaciones Acumulado</font></b></td>
		<%}valorColspan++; %>
<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td rowspan="3" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Total a Liquidar</font></b></td>
		<%}valorColspan++; %>
   	</tr>
	<tr>
		<%
String ap1="Aportacion Trabajador";
String ap2="Aportacion Sindicato";
String ap3="Aportacion Gobierno";

while(valoresReporte.length()<44) valoresReporte+="0";
%>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap3%></font></b></td>
		<%valorColspan++; }if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Aportacion Extraordinaria</font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total de Aportaciones</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes <%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes <%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes <%=ap3%></font></b></td>
		<%valorColspan++; }if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes Aportacion Extraordinaria</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Intereses recibidos por Prestamos </font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total de Intereses</font></b></td>
		<%}valorColspan++; %>
	</tr>
	<tr>

	</tr>
	<%String color="";
	for(int i=0;i<periodos.size();i++)
	{
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);
		if(i%2==0){
			color="bgcolor=\"#C9E0ED\"";
		}else{
			color="bgcolor=\"#FFFFFF\"";
		}
		if(osmfa.getSaldo() != 0.0){
	%>
	<tr>
		<td width="8%" height="16" <%=color%> bordercolor="#000000" ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=objPeriodo.getPeriodo()%></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.aportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoAportaciones)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intAportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoIntereses)%></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.liquidacion)%></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.ahorroDeLiquidaciones)%></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="#000000"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoALiquidar)%></font></td>
		<%}%>	</tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.aportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoAportaciones())%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intAportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoIntereses())%></b></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.liquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.ahorroDeLiquidaciones)%></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<%if(est==3 || est>300){%>
		<td width="9%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfaST.liquidacion)%></font></td>
		<%}else{%>
		<td width="9%" height="16" align="center" bordercolor="#000000" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfaST.getSaldo())%></font></td>
		<%}%>
		<%}%></tr>
</table>

<p>&nbsp;</p>
<div align="center"><center>
	<table border="0" width="86%">
		<tr>
			<td width="100%" bgcolor="#527AAE"><p align="center"><b><font face="Arial" size="2" color="#FFFFFF">Resumen de Movimientos</font></b></td>
		</tr>
	</table>
 <div align="center">
 	<table border="0" cellspacing="0" width="86%">
		<tr>
			<td width="45%" colspan="2">
				<table border="1" cellspacing="0" width="100%" bordercolor="#000000">
					<tr>
						<td width="100%"><p align="center"><b><font size="2" face="Arial">Fondo de Ahorro</font></b></td>
					</tr>
				</table>			</td>
			<td width="10%"></td>
			<td width="45%" colspan="2">
				<table border="1" cellspacing="0" width="100%" bordercolor="#000000">
					<tr>
						<td width="100%"><p align="center"><b><font size="2" face="Arial">Quitar</font></b></td>
					</tr>
				</table>			</td>
		</tr>
		<tr>
			<td width="30%"><font face="Arial" size="2">Total de Aportaciones:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoAportaciones())%></font></b></td>
			<td width="10%"></td>
			<td width="30%"><font face="Arial" size="2">Quitar</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">Quitar</font></b></td>
		</tr>
		<tr>
			<td width="30%"><font face="Arial" size="2">Intereses:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoIntereses())%></font></b></td>
			<td width="10%"></td>
			<td width="30%"><font face="Arial" size="2">Quitar</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">Quitar</font></b></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%"><font face="Arial" size="2">Quitar</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">Quitar</font></b></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%"><font face="Arial" size="2">Quitar</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">Quitar</font></b></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%"><font face="Arial" size="2">Quitar</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">Quitar</font></b></td>
		</tr>
		<tr>
			<td width="45%" colspan="2"><hr size="1" color="#000000"></td>
			<td width="10%"></td>
			<td width="45%" colspan="2"><hr size="1" color="#000000"></td>
		</tr>
		<tr>
			<td width="30%"><b><font face="Arial" size="2">Saldo Final de Fondo de Ahorro:</font></b></td>
			<center>
			<td width="15%"><p align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoFondo())%></font></b></p></td>
			</center>
			<td width="10%"></td>
			<td width="30%"><b><font face="Arial" size="2">Adeudo Final:</font></b></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoPrestamos())%></font></b></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%"><b><font face="Arial" size="2">Saldo a Liquidar:</font></b></td>
			<%if(est==3 || est>300){%>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.liquidacion)%></font></b></td>
			<%}else{%>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldo())%></font></b></td>
			<%}%>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>

			<td width="30%"></td>
			<td width="15%" align="right"><font face="Arial" class="texto"><a href="pagReporteFiniquito.jsp?idParticipante=<%=idParticipante%>&<%if(fechaElegida!=null){%>fechaElegida=<%=fechaElegida%>&<%}%>full=<%=cadCompletarRuta%></a></font></b></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>

			<td width="45%" colspan="2"><hr size="1" color="#000000"></td>
		</tr>
	</table>
	<TR>
		<TABLE WIDTH="85%" align="center">
			<TR>
				<TD align="center"><DIV id="panel" style ="display: block"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" align="center" value="Imprimir" onClick="imprSelec();"></DIV></TD>
			</TR>
			<TR>
				<TD align="center"><DIV id="panel2" style ="display: block"><font face="Arial" size="2">Imprimir</font></DIV></TD>
			</TR>
		</TABLE>
	</TR>
</div>
</body>
</html>
<%
		String descripcion = "Se consulto el Reporte finiquito del participante "+objParticipante.getNombre();
		sis.neg.NegBitacora.insertaBitacora(idUsuario, 70, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, new Date().getTime(),plan);
}}%>

