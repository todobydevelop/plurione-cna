<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true" %>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuCajadeAhorroParticipante_DoFSCommand(command, args) {
	var menuCajadeAhorroParticipanteObj = InternetExplorer ? menuCajadeAhorroParticipante : document.menuCajadeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuCajadeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuCajadeAhorroParticipante_DoFSCommand(command, args)\n');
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
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf");

%>
<%@ include file="../participantes/menu.jsp" %>
<html>
<head>
<title>
Reporte de Estado de Cuenta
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

<%
	long hi=new Date().getTime();

	int tipoUsuario = 0;

	//ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(objParticipante.getIdParticipante());
	if(objParticipante!=null){

	int valorColspan = 1;

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());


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

	String valoresReporte = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
	double aportacionEmpresaTotal = 0, aportacionEmpleadoTotal = 0, aportacionVoluntariaTotal = 0, prestamosTotal = 0, interesSobrePrestamosTotal = 0, comisionPrestamoTotal = 0, retiroTotal = 0, movimientosEnTransitoTotal = 0, prepagoTotal = 0;
	double interesesAportacionEmpresaTotal = 0, interesesAportacionEmpleadoTotal = 0, interesesAportacionVoluntariaTotal = 0, interesesMovimientosEnTransitoTotal = 0;
	double montoTotalAportaciones = 0, montoTotalIntereses = 0;

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(objParticipante!=null)
	{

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
		ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(objParticipante.getIdParticipante(),plan);

		int est = objCuenta.getEstatus();
		String estatus = "";
		if(est==1){ estatus = "aportó"; }
		else if(est==2){ estatus = "no aportó"; }
		else if(est==3){ estatus = "liquidado"; }
		else if(est==311){
			estatus = "Fallecimiento";
		}else if(est==301){
			estatus = "Baja en la entidad donde presta servicios";
		}else if(est==302){
			estatus = "Transferencia a otra entidad";
		}else if(est==303){
			estatus = "Renuncia al Plan";
		}else if(est==304){
			estatus = "Promoción a nivel mas alto";
		}else if(est==305){
			estatus = "Licencia sin goce de sueldo";
		}else if(est==306){
			estatus = "Enfermedad que cauce que el trabajador deje de pecibir salario";
		}else if(est==307){
			estatus = "Incorporación al Plan de Retiro Voluntario";
		}else if(est==308){
			estatus = "Disolución o extinción de la entidad donde presta servicios el participante";
		}else if(est==309){
			estatus = "Incapacidad total y permanente";
		}else if(est==310){
			estatus = "Baja Voluntaria";
		}else if(est==312){
				estatus = "Jubilado";
		} else if(est==313){
			estatus = "Baja Obligatoria";
		}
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

		Hashtable totalesPorPeriodo = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos,objParticipante.getIdParticipante(),tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),1);
		ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)totalesPorPeriodo.get("totalesAcumulados");
		Vector saldosPeriodos						= (Vector)totalesPorPeriodo.get("saldosPeriodos");
		String movimientosExistentes				= (String)totalesPorPeriodo.get("movimientosExistentes");

		String textoPlan = "";
//		"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac"};
		if(plan.equals("1")){
			textoPlan = "Fondos de Ahorro";
			if(((String)parametros.get("59")).equals("4")){
				textoPlan = "Fonac";
			}
		}
		else if(plan.equals("2"))textoPlan = "Pensiones";
		else if(plan.equals("3")){
			textoPlan = "Caja de Ahorro";
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "Caja de Ahorro Multiplan";
			}
		}else if(plan.equals("4")){
			textoPlan = "Plan Educacional";
		}

String saldoDelPlan = "";
String textoRecuadro = "";
if(plan.equals("3")){
	saldoDelPlan = " de la Caja de Ahorro";
	textoRecuadro = " de la Caja";
	if (((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
		textoRecuadro+=" de Ahorro";
	}
}else if(plan.equals("1")){
	saldoDelPlan = " del Fondo de Ahorro";
	textoRecuadro = " al Fondo";
}

Hashtable parametrosEtiquetas = null;

if(((String)parametros.get("59")).equals("4")){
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
			<p align="center"><font face="Arial" size="3"><b><%=parametros.get("149")%> Fonac</b></font></p>
			<p align="center"><b><font face="Arial" size="3"><%=objParticipante.getNombre()%></font></b>
		</td>
		<td width="26%" height="1"><font face="Arial"></font></td>
	</tr>
	<tr bordercolor="#FFFFFF">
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
<table border="0" width="100%" cellspacing="0" height="107" >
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
if(valoresReporte.charAt(32)=='1') colSpanRet++;
if(valoresReporte.charAt(16)=='1') colSpanRet++;
if(valoresReporte.charAt(19)=='1') colSpanPagoExcedido++;  //En el otro es total recibido
if(valoresReporte.charAt(20)=='1') colSpanPagoExcedido++;  //En el otro es total recibido
if(valoresReporte.charAt(17)=='1') colSpanMovs++;
if(valoresReporte.charAt(18)=='1') colSpanMovs++;

%>
	<tr>
    <td rowspan="3" width="8%" height="16" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PERIODO</font></b></td>
    <%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">APORTACIONES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){%>
	<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEVENGADOS</font></b></td>
	<td colspan="4" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">LIQUIDACIONES NO RECLAMADAS</font></b></td>
	<td colspan="4" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">DESINCORPORADOSS</font></b></td>
    <%}%>
<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td rowspan="3" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Total a Liquidar</font></b></td>
		<%}valorColspan++; %>
   	</tr>
	<tr>
		<%
String ap1="Trabajador";
String ap2="Sindicato";
String ap3="Gobierno";

while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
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
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Capitalizables Gobierno Federal</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes <%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes <%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes <%=ap3%></font></b></td>
		<%valorColspan++; }if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interes Aportacion Extraordinaria</font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total de Intereses</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Fecha</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Capital</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Intereses</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Fecha</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Capital</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Intereses</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total</font></b></td>

		<%}valorColspan++; %>
	</tr>
	<tr>

	</tr>
	<%String color="";
	 String borderColor = "";
	for(int i=0;i<periodos.size();i++)
	{
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);
		if(i%2==0){
			color="bgcolor=\"#C9E0ED\"";
			borderColor = "#C9E0ED";
		}else{
			color="bgcolor=\"#FFFFFF\"";
			borderColor = "#FFFFFF";
		}
		if(osmfa.getSaldo() != 0.0){
	%>
	<tr>
		<td width="8%" height="16" <%=color%> bordercolor="<%=borderColor%>" ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=objPeriodo.getPeriodo()%></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.aportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoAportaciones)%></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intAportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria+osmfa.intRecibidosPorPrestamo)%></font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito+osmfa.intMovTransito)%></font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<td width="8%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> bordercolor="<%=borderColor%>"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoALiquidar)%></font></td>
		<%}%></tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.aportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoAportaciones())%></b></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intAportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpresa + osmfaST.intApoEmpleado + osmfaST.intApoVoluntaria + osmfaST.intRecibidosPorPrestamo)%></b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>-</b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.movTransito)%></b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intMovTransito)%></b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.movTransito + osmfaST.intMovTransito)%></b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>-</b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<td width="8%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<%if(est==3 || est>300){%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfaST.liquidacion)%></font></td>
		<%}else{%>
		<td width="9%" height="16" align="center" bordercolor="#1369A2" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfaST.getSaldo())%></font></td>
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
 	<table border="0" cellspacing="0" width="86%" align="center">
		<tr>
            <td width="25%">&nbsp;</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%"><font face="Arial" size="2">Subtotal de Aportaciones:</font></td>
			<td width="10%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoAportaciones())%></font></b></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%"><font face="Arial" size="2">Subtotal de Intereses:</font></td>
			<td width="10%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></font></b></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%">&nbsp;</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="50%" colspan="2"><hr size="1" color="#000000"></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%"><b><font face="Arial" size="2">Saldo Total:</font></b></td>
			<td width="10%"><p align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoAportaciones() + osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></font></b></p></td>
            <td width="25%">&nbsp;</td>

		</tr>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%">&nbsp;</td>
			<td width="25%">&nbsp;</td>

		</tr>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%">&nbsp;</td>
			<td width="25%">&nbsp;</td>
		</tr>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%">&nbsp;</td>
			<td width="25%">&nbsp;</td>


		</tr>
	</table>
</div>
</body>
</html>

<%}else{%>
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
		<td width="48%" height="3" colspan="4" align="center">
			<p align="center"><b><font face="Arial" size="3"><%=textoPlan%></font></b></p>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){%>
			<p align="center"><font face="Arial" size="3"><b><%=parametros.get("149")%></b></font></p>
			<%}%>
			<b><font face="Arial" size="3"><%=objParticipante.getNombre()%></font></b>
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
							<%if(!((String)parametros.get("59")).equals("3")){%>
							<tr>
								<td width="62%"><font face="Arial" size="1">Estatus:</font></td>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=estatus%></font></b></td>
							</tr>
							<%}%>
							<tr>
								<td width="62%"><font face="Arial" size="1">Fecha de inicio <%=textoRecuadro%>:</font></td>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></font></b></td>
							</tr>
							<tr>
								<td width="62%"><font face="Arial" size="1">Saldo Disponible:</font></td>
								<%if(est==1 || est==312){%>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=df.format(osmfaST.getSaldo())%></font></b></td>
								<%}else{%>
								<td width="38%" align="right"><b><font face="Arial" size="1"><%=df.format(osmfaST.liquidacion)%></font></b></td>
								<%}%>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<table border="1" width="100%" cellspacing="0" height="107">
		<%

int colSpanApo = 0;
int colSpanInt = 0;
int colSpanPre = 0;
int colSpanRet = 0;
int colSpanPagoExcedido = 0;
int colSpanMovs = 0;
int colSpanComisiones = 0;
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
if(valoresReporte.charAt(32)=='1') colSpanRet++;
if(valoresReporte.charAt(19)=='1') colSpanPagoExcedido++;
if(valoresReporte.charAt(20)=='1') colSpanPagoExcedido++;
if(valoresReporte.charAt(17)=='1') colSpanMovs++;
if(valoresReporte.charAt(18)=='1') colSpanMovs++;
if(valoresReporte.charAt(33)=='1') colSpanComisiones++;
if(valoresReporte.charAt(34)=='1') colSpanComisiones++;
if(valoresReporte.charAt(35)=='1') colSpanComisiones++;

%>
	<tr>
    <td rowspan="3" width="8%" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PERIODO</font></b></td>
	<%valorColspan++;%>
    <%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"  bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">APORTACIONES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEVENGADOS</font></b></td>
    <%}if(colSpanPagoExcedido>0){%>
    <td colspan="<%=colSpanPagoExcedido%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PAGO EXCEDIDO</font></b></td>
    <%}%>
    <td rowspan="3" width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO TOTAL</font></b></td>
	<%valorColspan++;%>
    <%if(colSpanPre>0){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRESTAMOS</font></b></td>
    <%}if(colSpanComisiones>0){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">COMISIONES</font></b></td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">RETIROS</font></b></td>
    <%}%>
    <%if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
    <%}%>
<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td rowspan="3" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO DISPONIBLE</font></b></td>
		<%}valorColspan++; %>
   	</tr>
	<tr>
		<%
String ap1=" Empresa";
String ap2=" Participante";
String ap3=" Voluntaria";
String ap4=" Voluntaria";
if((plan.equals("3") & tipoArchivoAportacion.equals("3")) | plan.equals("4")){
                  parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

                  ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
                  ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
                  ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
}

String ret1=" Empresa";
String ret2=" Participante";
String ret3=" Voluntaria";
String ret4=" Estraordinarias";
if((plan.equals("3") & tipoArchivoAportacion.equals("3"))|plan.equals("4")){
    ret1=ret1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
	ret2=ret2.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
	ret3=ret3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
    ret4=ret4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
}

while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
%>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap3%></font></b></td>
		<%valorColspan++; }if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap4%></font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap3%></font></b></td>
		<%valorColspan++; }if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ap4%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Recibidos por Préstamos </font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total</font></b></td>
		<%}valorColspan++; %>
		<%-- Inician columnas que no deben aparecer si el usuario es de caja de ahorro--%>
		<% if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Capital</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Intereses</font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Prestamos</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Interés sobre Prestamos </font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Comisión de Préstamo</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Pago Capital</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Pago Intereses</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total Pagos</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Depósito (String)parametrosEtiquetas.get("1026")</font></b></td>
		<%valorColspan++; } if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Seguro de vida</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(35)=='1' & ((String)parametros.get("59")).equals("3")){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ret1 %></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ret2 %></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ret3 %></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(32)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=ret4 %></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Total Retiros</font></b></td>
		<%valorColspan++; }	if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Capital</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Intereses</font></b></td>
		<%valorColspan++; }	%>
		<%-- Terminan columnas que no deben aparecer si el usuario es de caja de ahorro--%>
	</tr>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan%>">
			<hr size="1" color="#000000">
		</td>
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
		<td width="8%" height="16" <%=color%> ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=objPeriodo.getPeriodo()%></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.aportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoAportaciones)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intAportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoIntereses)%></font></td>
		<%}%>
		<%if(valoresReporte.charAt(19)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%} %>
		<%if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%} %>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoTotalDelFondo)%></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prestamo)%></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision)%></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prepagoCapital)%></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prepagoIntereses)%></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoPrepago)%></font></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoPrestamos())%></font></td>
		<%} if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionDepositosExtr)%></font></td>
		<%} if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionSeguro)%></font></td>
		<%} if(valoresReporte.charAt(35)=='1' & ((String)parametros.get("59")).equals("3")){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionDepositosExtr + osmfa.comisionSeguro)%></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipante)%></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipanteVol)%></font></td>
		<%}if(valoresReporte.charAt(32)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroExtraordinarias)%></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoRetiro)%></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoALiquidar)%></font></td>
		<%}%>	</tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.apoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.aportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoAportaciones())%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intAportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intApoEmpresa+osmfaST.intApoEmpleado+osmfaST.intApoVoluntaria+osmfaST.intAportacionExtraordinaria+osmfaST.intRecibidosPorPrestamo)%></b></font></td>
		<%}%>
		<% if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intPagoExcedido)%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoFondo())%></b></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.prestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.comision)%></b></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.prepagoCapital)%></b></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.prepagoIntereses)%></b></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoPrepago())%></b></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoPrestamos())%></b></font></td>
		<%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.comisionDepositosExtr)%></b></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.comisionSeguro)%></b></font></td>
		<%}if(valoresReporte.charAt(35)=='1' & ((String)parametros.get("59")).equals("3")){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.comisionDepositosExtr + osmfaST.comisionSeguro)%></b></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.retiroEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.retiroParticipante)%></b></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.retiroParticipanteVol)%></b></font></td>
		<%}if(valoresReporte.charAt(32)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.retiroExtraordinarias)%></b></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.getSaldoRetiro())%></b></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(osmfaST.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<%if(est==1 | est==312){%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfaST.getSaldo())%></font></td>
		<%}else{%>
		<td width="9%" height="16" align="center" bordercolor="#FFFFFF" bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfaST.liquidacion)%></font></td>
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
			<td width="30%" colspan="2">&nbsp;</td>
		</tr>
		<tr>
			<td width="30%"><font face="Arial" size="2">Subtotal de Aportaciones:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoAportaciones())%></font></b></td>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){ %>
			<td width="30%"><font face="Arial" size="2">Total de Préstamos:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.prestamo)%></font></b></td>
			<%}else{%>
			<td width="30%"><font face="Arial" size="2">Comisión:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.comisionDepositosExtr + osmfaST.comisionSeguro)%></font></b></td>
			<%}%>
		</tr>
		<tr>
			<td width="30%"><font face="Arial" size="2">Subtotal Intereses:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoIntereses())%></font></b></td>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){ %>
			<td width="30%"><font face="Arial" size="2">Prepagos:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format((osmfaST.prepagoCapital+osmfaST.prepagoIntereses))%></font></b></td>
			<%}else{%>
			<td width="30%"><font face="Arial" size="2">Retiros:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format((osmfaST.getSaldoRetiro()))%></font></b></td>
			<%}%>
		</tr>
		<tr>
			<td width="30%"><font face="Arial" size="2">&nbsp;</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">&nbsp;</font></b></td>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){ %>
			<td width="30%"><font face="Arial" size="2">Interés de préstamos:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.intPrestamo)%></font></b></td>
			<%}%>
		</tr>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){ %>
		<tr>
			<td width="30%"><font face="Arial" size="2">&nbsp;</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">&nbsp;</font></b></td>
			<td width="10%"></td>

			<td width="30%"><font face="Arial" size="2">Comisión:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.comision)%></font></b></td>
		</tr>
			<%} %>
		<%if(!((String)parametros.get("59")).equals("3")){ %>
		<tr>
			<td width="30%"><font face="Arial" size="2">&nbsp;</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2">&nbsp;</font></b></td>
			<td width="10%"></td>

			<td width="30%"><font face="Arial" size="2">Retiros:</font></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoRetiro())%></font></b></td>
		</tr>
			<%} %>
		<tr>
			<td width="45%" colspan="2"><hr size="1" color="#000000"></td>
			<td width="10%"></td>
			<td width="45%" colspan="2"><hr size="1" color="#000000"></td>
		</tr>
		<tr>
			<td width="30%"><b><font face="Arial" size="2">Saldo Total:</font></b></td>
			<center>
			<td width="15%"><p align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoFondo())%></font></b></p></td>
			</center>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){%>
			<td width="30%"><b><font face="Arial" size="2">Adeudo Final:</font></b></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldoPrestamos())%></font></b></td>
			<%}else{%>
			<td width="30%"><b><font face="Arial" size="2">Adeudo Final:</font></b></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.comisionDepositosExtr + osmfaST.comisionSeguro)%></font></b></td>
			<%}%>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%"><b><font face="Arial" size="2"></font></b></td>
			<td width="15%" align="right"><b><font face="Arial" size="2"></font></b></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%"><b><font face="Arial" size="2">Saldo Disponible:</font></b></td>
			<%if(est==1 || est==312){%>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.getSaldo())%></font></b></td>
			<%}else{%>
			<td width="15%" align="right"><b><font face="Arial" size="2"><%=df.format(osmfaST.liquidacion)%></font></b></td>
			<%}%>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>

			<td width="30%"></td>
			<td width="15%" align="right"><font face="Arial" class="texto"><a href="pagReporteFiniquito.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>&<%if(fechaElegida!=null){%>fechaElegida=<%=fechaElegida%>&<%}%>full=<%=cadCompletarRuta%></a></font></b></td>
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
<%}
sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(), 58, 2, objParticipante.getIdGrupo(), hi,plan);
	}}%>
<%@ include file="../participantes/base.jsp" %>
