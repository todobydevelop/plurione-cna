<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<%@page session="true" %>
<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}

	//Para Obtener la direccion absoluta de las imagenes
	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

long hi=new Date().getTime();
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");

	if(objUsuario != null || objGrupo!= null){

	String patron = "$###,###,###,##0.00";
	String full = request.getParameter("full");
	if(full!=null){
		if(full.equals("1")){
			patron = "$###,###,###,##0.0000000000";
		}
		else{
			patron = "$###,###,###,##0.00";
		}
	}

    String cadFechaInicio = "";
    String cadFechaFin = "";
    String cadPeriodo = "";

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	NumberFormat nf1 = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df1 = (DecimalFormat) nf1;
	df1.applyPattern(patron);

	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String contratod = ((String)parametros.get("23"))+((String)parametros.get("195"));
	String valoresReporte		= (String)parametros.get("11");
	
	Hashtable nombresImagenes	= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
	String dirInterno 			= texto.getString("dirInterno");
        
        String plan = (String) session.getAttribute("plan");

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(fechaElegida!=null) {
		fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	}

	long fechaInicioFondo = Long.parseLong((String)parametros.get("3"));

	Date fechaInicioFondoDate = new Date(fechaInicioFondo);

	Vector periodos = new Vector();
	if((parametros.get("70")!=null)&&((String)parametros.get("70")).equals("Quincenal")){
		//Si el reporte es quincenal
		int numeroQuincenas = HerramientasFecha.calculaNumeroQuincenas(new Date(fechaInicioFondo),new Date(fechaSeleccionada));

		for (int i=0; i<numeroQuincenas; i++){
			String numPeriodos = HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate);

			long fechaInicio = HerramientasFecha.obtenInicioDia( HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime());
			long fechaFin =  HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaQuincena(fechaInicioFondoDate).getTime());

			cadFechaInicio+=fechaInicio+",";
			cadFechaFin+=fechaFin+",";
			cadPeriodo+=numPeriodos+",";

			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(fechaInicio);
			objPeriodo.setFechaFin(fechaFin);
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaQuincenaSiguiente(fechaInicioFondoDate);
		}
	}else{
		//Si el reporte es mensual
		int numeroMeses = HerramientasFecha.calculaNumeroMeses(new Date(fechaInicioFondo),new Date(fechaSeleccionada));
		for (int i=0; i<=numeroMeses; i++){
			ObjPeriodo objPeriodo = new ObjPeriodo();
			long fechaInicio = HerramientasFecha.obtenInicioDia(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
			cadFechaInicio+=fechaInicio+",";
			objPeriodo.setFechaInicio(fechaInicio);
			if(i==numeroMeses){
				long fechaFin = HerramientasFecha.obtenFinDia(fechaSeleccionada);
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}else{
				long fechaFin = HerramientasFecha.obtenFinDia(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}

			String numPeriodos = HerramientasFecha.obtenPeriodo(fechaInicioFondoDate);
			cadPeriodo+=numPeriodos+",";

			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate) + " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

	}
	//Se hará una consulta previa para saber que tipos de movimientos tiene activo un grupo y reducir el número de consultas
	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
	Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);
	/*Termina la búsqueda de diferentes tipos de movimientos*/
        String result = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenTotalesPorPeriodoPP_PLSQL(cadFechaInicio,cadFechaFin,cadPeriodo,objGrupo.getIdGrupo(),plan,tipoDeMovimientos);

	String [] archivos = result.split(",");
	EjbReporteFiniquitoRemote ejbRepFiniq = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();

	ObjSaldosMovimientosPP totalesAcumulados	= ejbRepFiniq.obtenTotalesArchivoReportePP(archivos[1]);
	Vector saldosPeriodos	= ejbRepFiniq.obtenElementosArchivoReportePP(archivos[0]);

	Hashtable totalesParticipante = null;

	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosPP totalesActivos = null;
	ObjSaldosMovimientosPP totalesInactivos = null;

		totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFechaPP(fechaSeleccionada,objGrupo.getIdGrupo(),plan,objUsuario.getTipo(),parametros,tipoDeMovimientos);
		cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
		cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
		totalesActivos			= (ObjSaldosMovimientosPP)totalesParticipante.get("totalesActivos");
		totalesInactivos		= (ObjSaldosMovimientosPP)totalesParticipante.get("totalesInactivos");

    sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

    String mostrarComentario = (String)parametros.get("139");
    String comentario=(String)parametros.get("140");

        double ahorroDeLiquidacionesT = 0;
        for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP) saldosPeriodos.elementAt(i);

                ahorroDeLiquidacionesT += osmpp.getAhorroDeLiquidaciones();
        }

        Date fechaSeleccionadaDate = new Date(fechaSeleccionada);
        ObjSaldosMovimientosPP saldoAcumulado = null;
        ObjSaldosMovimientosPP saldoAcumuladoLiq = null;
        Date fechaInicioFondoDate2 = new Date(fechaInicioFondo);
	boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada),fechaInicioFondoDate2);
        
        if(diferencia)
        {
            saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),fechaInicioFondo,fechaSeleccionada,"1");
            saldoAcumuladoLiq = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),fechaInicioFondo,fechaSeleccionada,"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);
	}
        else
        {
            saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada,"1");;
            saldoAcumuladoLiq = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada,"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);;
	}
        double montoFondoContingencia = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(), 4);
        
/*Ocultando las columnas que no deben de verse*/

String muestraApoEmprB = "";
String muestraApoEmprA = "";
String muestraApoEmplB = "";
String muestraApoEmplA = "";
String muestraApoEC = "";
String muestraApoECE = "";
String muestraApoTot = "";
String muestraIntEmprB = "";
String muestraIntEmprA = "";
String muestraIntEmplB = "";
String muestraIntEmplA = "";
String muestraIntEC = "";
String muestraIntECE = "";
String muestraIntTot = "";
String muestraComA = "";
String muestraComL = "";
String muestraLiq = "";
String muestraTot = "";
String muestraBenAdq = "";

int colApo = 0;
int colInt = 0;
int colCom = 0;
int colTotal = 0;

boolean verApoEmprB = valoresReporte.charAt(1)=='1';
boolean verApoEmprA = valoresReporte.charAt(2)=='1';
boolean verApoEmplB = valoresReporte.charAt(3)=='1';
boolean verApoEmplA = valoresReporte.charAt(4)=='1';
boolean verApoEC = valoresReporte.charAt(5)=='1';
boolean verApoECE = valoresReporte.charAt(13)=='1';
boolean verApoTot = valoresReporte.charAt(20)=='1';
boolean verIntEmprB = valoresReporte.charAt(6)=='1';
boolean verIntEmprA = valoresReporte.charAt(7)=='1';
boolean verIntEmplB = valoresReporte.charAt(8)=='1';
boolean verIntEmplA = valoresReporte.charAt(9)=='1';
boolean verIntEC = valoresReporte.charAt(10)=='1';
boolean verIntECE = valoresReporte.charAt(16)=='1';
boolean verIntTot = valoresReporte.charAt(21)=='1';
boolean verComA = valoresReporte.charAt(27)=='1';
boolean verComL = valoresReporte.charAt(26)=='1';
boolean verLiq = valoresReporte.charAt(19)=='1';
boolean verTot = valoresReporte.charAt(22)=='1';
boolean verBenAdq = valoresReporte.charAt(28)=='1';

if(verApoEmprB){ colApo++; colTotal++; }
if(verApoEmprA){ colApo++; colTotal++; } 
if(verApoEmplB){ colApo++; colTotal++; }
if(verApoEmplA){ colApo++; colTotal++; } 
if(verApoEC){ colApo++; colTotal++; }
if(verApoECE){ colApo++; colTotal++; }
if(verApoTot){ colApo++; colTotal++; } 
if(verIntEmprB){ colInt++; colTotal++; } 
if(verIntEmprA){ colInt++; colTotal++; } 
if(verIntEmplB){ colInt++; colTotal++; } 
if(verIntEmplA){ colInt++; colTotal++; } 
if(verIntEC){ colInt++; colTotal++; } 
if(verIntECE){ colInt++; colTotal++; } 
if(verIntTot){ colInt++; colTotal++; } 
if(verComA){ colCom++; colTotal++; } 
if(verComL){ colCom++; colTotal++; } 
if(verLiq){ colTotal++; } 
if(verTot){ colTotal++; } 
if(verBenAdq){ colTotal++; } 

String muestraApo = "colspan=\""+colApo+"\"";
String muestraInt = "colspan=\""+colInt+"\"";
String muestraCom = "colspan=\""+colCom+"\"";


if(colApo==0) muestraApo+=" style=\"display:none\"";
if(colInt==0) muestraInt+=" style=\"display:none\"";
if(colCom==0) muestraCom+=" style=\"display:none\"";



/* Publicando textos personalizados en los encabezados del Reporte */
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
String txtAportacion = encabezadoReporte[0];
String txtInteres = encabezadoReporte[1];
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
String txtAPORTACIONES = txtAportaciones.toUpperCase();
String txtINTERESES = txtIntereses.toUpperCase();
String txtEmpresa = encabezadoReporte[4];
String txtEmpleado = encabezadoReporte[5];
String txtBasica = encabezadoReporte[6];
String txtAdicional = encabezadoReporte[7];
String txtComplementaria = encabezadoReporte[8];
String txtComplementariaExcedida = encabezadoReporte[9];
String txtEmpresaBasica = txtEmpresa+" "+txtBasica;
String txtEmpresaAdicional = txtEmpresa+" "+txtAdicional;
String txtEmpleadoBasica = txtEmpleado+" "+txtBasica;
String txtEmpleadoAdicional = txtEmpleado+" "+txtAdicional;
String txtEmpleadoComplementaria = txtEmpleado+" "+txtComplementaria;
String txtEmpleadoComplementariaExcedida = txtEmpleado+" "+txtComplementariaExcedida;
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */

%>
<html>
<head>
<script type="text/javascript" src="../resources/tiny_mce/tiny_mce.js"></script>
<script type="text/javascript">
<!--
tinyMCE.init({
	mode : "textareas",
	theme : "advanced",
    theme_advanced_resizing : true,
    auto_resize: true,
    height: "100",
    content_css : "../resources/css/word.css",
    readonly : true
});
-->
</script>
<script type="text/javascript">
<!--
	function imprSelec(){
		var panel = document.getElementById("panel");
        panel.style.display = "none";
		window.print();
	}
//-->
</script>
<script src="../popcalendar.js" type=""></script>
<title>
Estado de Cuenta <%= ((String)parametros.get("59")).equals("4")?"Fonac":"" %>
</title>
<%
String tabsExcel=request.getParameter("descarga");
String tam=(String)parametros.get("96");
%>
<!-- ESTILOS PARA MANDAR A IMPRIMIR y DOC's XLS -->
<style type="text/css" media="<%out.print((request.getParameter("descarga")!=null ? "all" :"print"));%>">
.imprimir_titulos {
	font-size : <%=tam%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tam%>px;
	/*padding: 0 4;*/
}
.imprimir_campos {
	font-size : <%=tam%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tam%>px;
}
.imprimir_resultados{
	font-size : <%=tam%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tam%>px;
}
.imprimir_movimientos{
	font-size : <%=tam%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	/*line-height : <%//=tam%>px;*/
}
.imprimir_movimientos_negrita{
	font-size : <%=tam%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tam%>px;
	padding: 0 3;
/*	border: 1px solid #00FF00;*/
}
.tabla_borde_marco{
	border: #999999 1px solid;
}
.tabla_borde{
	border-top: #999999 1px solid;
	border-left: #999999 1px solid;
}

.tabla_borde td{
	border-right: #999999 1px solid;
	border-bottom: #999999 1px solid;
}
</style>
<!-- FIN ESTILOS PARA MANDAR A IMPRIMIR -->
<!-- ESTILOS PARA MANDAR HTML -->
<%if(request.getParameter("descarga")==null){ %>
	<style type="text/css" media="screen">
		<jsp:include flush="" page="../screen.css"></jsp:include>
	</style>
<%}%>
<!-- FIN ESTILOS PARA MANDAR HTML -->
</head>
<body >
<table  width="100%" border="0">
	<TR>
		<TD align="left" width="33%" >
			<IMG src="<%=imagenesurl+"logos/logoPluri.gif"%>">
		</TD>
		<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;");
				}
			}
		%>
		<td align="center" class="imprimir_movimientos_negrita" width="33%"><%=(String)parametros.get("62")%><br>
				   		   <%=objGrupo.getNombre()%>
		</td>
				<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;");
				}
			}
		%>
		<TD  align="right" width="33%">
			<IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt="">
		</TD>
	</TR>
		<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<tr><td colspan='6'>&nbsp;<br><br><br><br></td></tr>");
				}
			}
		%>
	<tr>
		<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;");
				}
			}
		%>
		<td>&nbsp;</td>
		<td align="center" class="imprimir_movimientos_negrita">
				<% if(request.getParameter("descarga")==null){ %>
				<form name="estadoDeCuenta" action="" method="POST">
				Reporte al d&iacute;a
				<input size="10" value="<%=fechaEnCalendario%>" name="fechaElegida" readonly="readonly">
				<br>
				<SCRIPT type="text/javascript">
				<!--
				if (!document.layers) {
					document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuenta.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}
				//-->
				</SCRIPT>
				<input type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onClick="submit">
                </form>
				<% }else{ %>
				Reporte al d&iacute;a <%=fechaEnCalendario%>
				<% } %>
		</td>
		<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;");
				}
			}
		%>
		<td colspan="2"  align="right">
			<table border="0" class="tabla_borde_marco" cellspacing="0" >
				<tr>
					<td>
						<table border="0" cellspacing="0" >
							<tr>
								<td width="55%" class="imprimir_movimientos_negrita">Fecha de inicio:</td>
								<td align="right" class="imprimir_movimientos_negrita"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)))%></td>
							</tr>
							<tr>
								<td class="imprimir_movimientos_negrita">Saldo a liquidar:</td>
								<td align="right" class="imprimir_movimientos_negrita"><%=df.format(totalesAcumulados.getSaldoAportaciones() + totalesAcumulados.getSaldoIntereses()-totalesAcumulados.comisionPorAdministracion - totalesAcumulados.comisionPorLiquidacion - ahorroDeLiquidacionesT

                                                                )%></td>
							</tr>
							<tr>
								<td class="imprimir_movimientos_negrita">N&uacute;mero de participantes:</td>
								<%if(((String)parametros.get("59")).equals("4")){%>
								<td align="right" class="imprimir_movimientos_negrita"><%=cuentasActivas.size()-1%></td>
								<%}else{%>
								<td align="right" class="imprimir_movimientos_negrita"><%=cuentasActivas.size()%></td>
								<%}%>
							</tr>
						</table>
					</td>
				</tr>
			</table>
	  </td>
	</tr>
	<%
	//Para los reporte de excel
	if(tabsExcel!=null){
		if(request.getParameter("descarga").equals("xls")){
		out.print("<tr><td colspan='4'><br><br><br></td></tr>");
		}
	}
	%>
</table>
<table  class="tabla_borde" width="100%" border="0" cellspacing="0">

	<tr>
		<td rowspan="2" class="imprimir_titulos"  bgcolor="#1369A2" align="center" >PERIODO</td>
		<td <%=muestraApo%> class="imprimir_titulos" bgcolor="#1369A2" align="center">APORTACIONES</td>
		<td <%=muestraInt%> class="imprimir_titulos" bgcolor="#1369A2" align="center">INTERESES</td>
                <%if(colCom != 0){%>
		<td <%=muestraCom%> class="imprimir_titulos" bgcolor="#1369A2" align="center">COMISIONES</td>
		<%}%>
                <td <%=muestraLiq%> class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Ahorro de Liquidaciones</td>
		<td <%=muestraTot%> class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO</td>
	</tr>
	<tr>    
                <%if(verApoEmprB){%>
		<td <%=muestraApoEmprB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaBasica%></td>
                <%}if(verApoEmprA){%>
		<td <%=muestraApoEmprA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaAdicional%></td>
                <%}if(verApoEmplB){%>
		<td <%=muestraApoEmplB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoBasica%></td>
                <%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoAdicional%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementaria%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementariaExcedida%></td>
                <%}if(verApoTot){%>
		<td <%=muestraApoTot%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
                <%}if(verIntEmprB){%>
		<td <%=muestraIntEmprB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaBasica%></td>
                <%}if(verIntEmprA){%>
		<td <%=muestraIntEmprA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaAdicional%></td>
                <%}if(verIntEmplB){%>
		<td <%=muestraIntEmplB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoBasica%></td>
                <%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoAdicional%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementaria%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementariaExcedida%></td>
                <%}if(verIntTot){%>
		<td <%=muestraIntTot%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
                <%}if(verComA){%>
		<td <%=muestraComA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión por Administración</td>
		<%}if(verComL){%>
                <td <%=muestraComL%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión por Liquidación</td>
                <%}%>
	</tr>
	<%String color="";
	String borderColor = "";
	int j=0;

	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
	double ahorroLiqTot = 0.0;
	double ahorroLiqTotAc = 0.0;
        double acumuladoPorMes = 0.0;

        for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP) saldosPeriodos.elementAt(i);

		verificaSaldo += osmpp.getSaldoFondo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){

			if(j%2==0){
				color="bgcolor=\"#DDDDDD\"";
				borderColor = "#DDDDDD";
			}else{
				color="bgcolor=\"#ffffff\"";
				borderColor = "#ffffff";
			}
                        ahorroLiqTot += osmpp.getAhorroDeLiquidaciones();
                        ahorroLiqTotAc += osmpp.ahorroDeLiquidaciones;
			j++;//Utilizada debido a que puede haber meses intermedios sin movimitos que hagan que el color de 2 meses consecutivos pueda repetirse
	%>
	<tr>
		<td class="imprimir_campos" <%=color%> ><%=objPeriodo.getPeriodo()%></td>
                <%if(verApoEmprB){%>
		<td <%=muestraApoEmprB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmprBas)%></td>
                <%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmprAdi)%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplBas)%></td>
                <%}if(verApoEmplA){%>
		<td <%=muestraApoEmplA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplAdi)%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplCom)%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplComExc)%></td>
                <%}if(verApoTot){%>
		<td <%=muestraApoTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoAportaciones())%></td>
                <%}if(verIntEmprB){%>
		<td <%=muestraIntEmprB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmprBas)%></td>
                <%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmprAdi)%></td>
                <%}if(verIntEmplB){%>
		<td <%=muestraIntEmplB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplBas)%></td>
                <%}if(verIntEmplA){%>
		<td <%=muestraIntEmplA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplAdi)%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplCom)%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplComExc)%></td>
                <%}if(verIntTot){%>
		<td <%=muestraIntTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoIntereses())%></td>               
                <%}if(verComA){%>
		<td <%=muestraComA%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.comisionPorAdministracion)%></td>
                <%}if(verComL){%>
		<td <%=muestraComL%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.comisionPorLiquidacion)%></td>
                <%}%>
		<td <%=muestraLiq%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getAhorroDeLiquidaciones()) %></td>
                <%acumuladoPorMes = acumuladoPorMes + osmpp.getSaldoAportaciones()+osmpp.getSaldoIntereses()- osmpp.comisionPorAdministracion - osmpp.comisionPorLiquidacion- osmpp.getAhorroDeLiquidaciones();%>
                <td <%=muestraTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(acumuladoPorMes)%>
    	</tr>
	<%}}%>
	<tr>
		<td class="imprimir_resultados" align="left" bordercolor="#1369A2" bgcolor="#1369A2">Totales</td>
                <%if(verApoEmprB){%>
		<td <%=muestraApoEmprB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.apoEmprBas)%></td>
		<%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.apoEmprAdi)%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.apoEmplBas)%></td>
		<%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.apoEmplAdi)%></td>
		<%}if(verApoEC){%>
                <td <%=muestraApoEC%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.apoEmplCom)%></td>
		<%}if(verApoECE){%>
                <td <%=muestraApoECE%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.apoEmplComExc)%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.getSaldoAportaciones())%></td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.intApoEmprBas)%></td>
		<%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.intApoEmprAdi)%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.intApoEmplBas)%></td>
		<%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.intApoEmplAdi)%></td>
		<%}if(verIntEC){%>
                <td <%=muestraIntEC%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.intApoEmplCom)%></td>
		<%}if(verIntECE){%>
                <td <%=muestraIntECE%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.intApoEmplComExc)%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.getSaldoIntereses())%></td>
		<%}if(verComA){%>               
                <td <%=muestraComA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.comisionPorAdministracion)%></td>
		<%}if(verComL){%>
                <td <%=muestraComL%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.comisionPorLiquidacion)%></td>
		<% }%>
                <td <%=muestraLiq%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(ahorroLiqTot)%></td>
		
                <td <%=muestraTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesAcumulados.getSaldoAportaciones() + totalesAcumulados.getSaldoIntereses()-totalesAcumulados.comisionPorAdministracion - totalesAcumulados.comisionPorLiquidacion - ahorroLiqTot)%></td>
    	</tr>

</table>
<br><br><br>
<p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>
<%if(verComL){ 
    colCom--;
    muestraCom = "colspan=\""+colCom+"\"";
}
%>
<table  class="tabla_borde" width="100%" cellspacing="0">

	<tr>
                <td rowspan="2"   bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
                <td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
		<td <%=muestraApo%> class="imprimir_titulos" bgcolor="#1369A2" align="center">APORTACIONES</td>
		<td <%=muestraInt%> class="imprimir_titulos" bgcolor="#1369A2" align="center">INTERESES</td>
                <%if(colCom != 0){%>
		<td <%=muestraCom%> class="imprimir_titulos" bgcolor="#1369A2" align="center">COMISIONES</td>
		<%}%>
                <td <%=muestraTot%> class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO</td>
                <!--<td <%=muestraTot%> class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Liquidación en base a la Tabla de Beneficios Adquiridos:</td>-->
        </tr>
	<tr>    
                <%if(verApoEmprB){%>
		<td <%=muestraApoEmprB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaBasica%></td>
		<%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaAdicional%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoBasica%></td>
                <%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoAdicional%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementaria%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementariaExcedida%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaBasica%></td>
		<%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaAdicional%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoBasica%></td>
                <%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoAdicional%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementaria%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementariaExcedida%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
                <%}if(verComA){%>
		<td <%=muestraComA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión por Administración</td>
		<%}%>

	</tr>
	<%
	String estatus = "";
	String expande = "";
	if(((String)parametros.get("59")).equals("3")){
		expande = "3";
	}else{
		expande = "2";
	}

        double totalSaldoLiquidadoActual = 0;
        double sumBenAdqLiq = 0.0;
        EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        EjbMovimientosRemote ejbM = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        EjbCuentasRemote ejbC = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
        double parametroDouble = 0.0;
        long fechaLiquidacion = 0;
        Hashtable beneficiosA = null;
        //if(verBenAdq) {
        //    parametroDouble = ((((String)(parametros.get("35"))).equals("Si"))?Double.parseDouble(((String)parametros.get("80"))):0.0);
        //    fechaLiquidacion = System.currentTimeMillis();
         //   beneficiosA = ejbP.obtenBeneficiosAdquiridosAfecha(objGrupo.getIdGrupo(), fechaLiquidacion);
        //}
        
	//Inicializacion de la clasificacion previa
	for(int i=0;i<cuentasActivas.size();i++){
		ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP)cuentasActivas.elementAt(i);
                
                //Publicacion de la Liquidacion en base a la tabla de beneficios adquiridos.
                String textoLiquidacion = "";
                if(verBenAdq) {
                    int idParticipante = 0;
                    if(((String)parametros.get("68")).equals("idParticipante")) {
                        idParticipante = Integer.parseInt(osmpp.identificadorReporte);
                    } else {
                        idParticipante = ejbP.buscaIdParticipantePorClave(osmpp.identificadorReporte, objGrupo.getIdGrupo(), plan);
                    }
                    

                }
                
		if(i%2==0){
				color="bgcolor=\"#DDDDDD\"";
				borderColor = "#DDDDDD";
			}else{
				color="bgcolor=\"#ffffff\"";
				borderColor = "#ffffff";
			}

                /*String textoLiqBA = "";
                if(osmpp.saldoActualBA!=-1){
                    textoLiqBA=df.format(osmpp.saldoActualBA);
                    totalSaldoLiquidadoActual += osmpp.saldoActualBA;
                }else{
                    textoLiqBA = "No Aplica";
                }*/
	%>

	<tr>
		<%if(((String)parametros.get("59")).equals("3")){
			if(osmpp.estatus==1){
				estatus = "Activo";
			}else if(osmpp.estatus==312){
				estatus = "Jubilado";
			}
			%>
		<%}%>
		<td <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmpp.identificadorReporte%></td>
		<td  align="left"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmpp.nombre%></td>
		<%if(verApoEmprB){%>
                <td <%=muestraApoEmprB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmprBas)%></td>
                <%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmprAdi)%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplBas)%></td>
		<%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplAdi)%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplCom)%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplComExc)%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoAportaciones())%></td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmprBas)%></td>
                <%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmprAdi)%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplBas)%></td>
		<%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplAdi)%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplCom)%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplComExc)%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoIntereses())%></td>
		<%}if(verComA){%>
                <td <%=muestraComA%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.comisionPorAdministracion)%></td>
		<%}%>
                <td <%=muestraTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoFondo())%></td>

                <!--<td < %=muestraTot%> class="imprimir_campos" align="center"  < %=color%>>< %=textoLiqBA%></td>-->
	</tr>
	<%}%>

	<tr>
		<td align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2" class="imprimir_resultados">Totales</td>
		<%if(verApoEmprB){%>
                <td <%=muestraApoEmprB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.apoEmprBas)%></td>
                <%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.apoEmprAdi)%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.apoEmplBas)%></td>
		<%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.apoEmplAdi)%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.apoEmplCom)%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.apoEmplComExc)%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.getSaldoAportaciones())%></td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.intApoEmprBas)%></td>
                <%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.intApoEmprAdi)%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.intApoEmplBas)%></td>
		<%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.intApoEmplAdi)%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.intApoEmplCom)%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.intApoEmplComExc)%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.getSaldoIntereses())%></td>
		<%}if(verComA){%>
                <td <%=muestraComA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.comisionPorAdministracion)%></td>
		<%}%>
                <td <%=muestraTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesActivos.getSaldoFondo())%></td>

                <!--<td < %=muestraTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center"  < %=color%>>< %=df.format(totalSaldoLiquidadoActual)%></td>-->
	</tr>

<%
    if(mostrarComentario.equals("Si")){%>
        <tr>
            <td colspan="<%=colTotal+2%>" style="border-top: #999999 1px solid"><span class="notaConfirmacion"><%if(!comentario.equals("0")){out.print(comentario);}%></span></td>
        </tr>
    <%}%>
</table>

<%if(cuentasInactivas.size()>=1){
if(verComL){
    colCom++;
    muestraCom = "colspan=\""+colCom+"\"";
}
%>
	<br><br><br>
<p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO LIQUIDADO</p>
<table  class="tabla_borde" border="0" width="100%" cellspacing="0" >
	<tr>
                <td rowspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
                <td rowspan="2" align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
		<td <%=muestraApo%> class="imprimir_titulos" bgcolor="#1369A2" align="center">APORTACIONES</td>
		<td <%=muestraInt%> class="imprimir_titulos" bgcolor="#1369A2" align="center">INTERESES</td>
                <%if(colCom != 0){%>
		<td <%=muestraCom%> class="imprimir_titulos" bgcolor="#1369A2" align="center">COMISIONES</td>
		<%}%>
                <td <%=muestraTot%> class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">SALDO</td>
                <td <%=muestraLiq%> class="imprimir_titulos" rowspan="2"  align="center"  bgcolor="#1369A2">Fecha de Liquidaci&oacute;n</td>
		
	</tr>
	<tr>
		<%if(verApoEmprB){%>
                <td <%=muestraApoEmprB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaBasica%></td>
		<%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaAdicional%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoBasica%></td>
                <%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoAdicional%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementaria%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementariaExcedida%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaBasica%></td>
		<%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpresaAdicional%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoBasica%></td>
                <%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoAdicional%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementaria%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=txtEmpleadoComplementariaExcedida%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
                <%}if(verComA){%>
		<td <%=muestraComA%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión por Administración</td>
		<%}if(verComL){%>
                <td <%=muestraComL%> align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión por Liquidación</td>
                <%}%>
	</tr>
	<%

	for(int i=0;i<cuentasInactivas.size();i++){
		ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP)cuentasInactivas.elementAt(i);

		if(i%2==0){
				color="bgcolor=\"#DDDDDD\"";
				borderColor = "#DDDDDD";
			}else{
				color="bgcolor=\"#ffffff\"";
				borderColor = "#ffffff";
			}
	%>
	<tr>
		<td   <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmpp.identificadorReporte%></td>
		<td align="left"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=osmpp.nombre%></td>
		<%if(verApoEmprB){%>
                <td <%=muestraApoEmprB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmprBas)%></td>
                <%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmprAdi)%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplBas)%></td>
		<%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplAdi)%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplCom)%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.apoEmplComExc)%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoAportaciones())%></td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmprBas)%></td>
                <%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmprAdi)%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplBas)%></td>
		<%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplAdi)%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplCom)%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> class="imprimir_campos" align="center"  <%=color%> ><%=df.format(osmpp.intApoEmplComExc)%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoIntereses())%></td>
		<%}if(verComA){%>
                <td <%=muestraComA%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.comisionPorAdministracion)%></td>
		<%}if(verComL){%>
                <td <%=muestraComL%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.comisionPorLiquidacion)%></td>
                <%}%>
                <td <%=muestraTot%> class="imprimir_campos" align="center"  <%=color%>><%=df.format(osmpp.getSaldoTotalLiquidado())%></td>
                <td <%=muestraLiq%> class="imprimir_campos" align="center"  <%=color%>><%=HerramientasFecha.convierteLongACadenaCorta(osmpp.fechaLiqidacion)%></td>
		
	</tr>
	<%}%>


	<tr>
		<td align="left" bordercolor="#1369A2" bgcolor="#1369A2" colspan="2" class="imprimir_resultados">Totales</td>
		<%if(verApoEmprB){%>
                <td <%=muestraApoEmprB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.apoEmprBas)%></td>
                <%}if(verApoEmprA){%>
                <td <%=muestraApoEmprA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.apoEmprAdi)%></td>
		<%}if(verApoEmplB){%>
                <td <%=muestraApoEmplB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.apoEmplBas)%></td>
		<%}if(verApoEmplA){%>
                <td <%=muestraApoEmplA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.apoEmplAdi)%></td>
                <%}if(verApoEC){%>
                <td <%=muestraApoEC%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.apoEmplCom)%></td>
                <%}if(verApoECE){%>
                <td <%=muestraApoECE%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.apoEmplComExc)%></td>
		<%}if(verApoTot){%>
                <td <%=muestraApoTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.getSaldoAportaciones())%></td>
		<%}if(verIntEmprB){%>
                <td <%=muestraIntEmprB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.intApoEmprBas)%></td>
                <%}if(verIntEmprA){%>
                <td <%=muestraIntEmprA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.intApoEmprAdi)%></td>
		<%}if(verIntEmplB){%>
                <td <%=muestraIntEmplB%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.intApoEmplBas)%></td>
		<%}if(verIntEmplA){%>
                <td <%=muestraIntEmplA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.intApoEmplAdi)%></td>
                <%}if(verIntEC){%>
                <td <%=muestraIntEC%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.intApoEmplCom)%></td>
                <%}if(verIntECE){%>
                <td <%=muestraIntECE%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.intApoEmplComExc)%></td>
		<%}if(verIntTot){%>
                <td <%=muestraIntTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.getSaldoIntereses())%></td>
		<%}if(verComA){%>
                <td <%=muestraComA%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.comisionPorAdministracion)%></td>
		<%}if(verComL){%>
                <td <%=muestraComL%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.comisionPorLiquidacion)%></td>
                <%}%>
		<td <%=muestraTot%> class="imprimir_resultados" bgcolor="#1369A2" align="center" ><%=df.format(totalesInactivos.getSaldoTotalLiquidado())%></td>
                <td <%=muestraLiq%> class="imprimir_resultados" bgcolor="#1369A2" align="center" >&nbsp;</td>
	</tr>
</table>
        <br>            
        <br>            
<div align="right">                
<table border="0" class="tabla_borde_marco" cellspacing="0" >
				<tr>
					<td>
						<table border="0" cellspacing="0" >
							<tr>
								<td width="85%" class="imprimir_movimientos_negrita">Liquidaciones:</td>
								<td align="right" class="imprimir_movimientos_negrita"><%=df.format(saldoAcumulado.getSaldoLiquidacion()+saldoAcumuladoLiq.getSaldoLiquidacion())%></td>
							</tr>
							<tr>
								<td class="imprimir_movimientos_negrita">Fondo de Contingencia:</td>
								<td align="right" class="imprimir_movimientos_negrita"><%=df.format(montoFondoContingencia)%></td>
							</tr>
						</table>
					</td>
				</tr>
</table>
</div>        
                
<%}%>
<% if(request.getParameter("descarga")==null){ %>
	<table width="100%">
	<tr>
		<td class="texto"  align="center">
			<DIV id="panel" style ="display: block" align="center">
			<input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();">
			<br>
			Imprimir
			</DIV>
		</td>
	</tr>
	</table>
<%}%>
</body>
</html>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 66, 1, objGrupo.getIdGrupo(), hi, plan);
}else{
	out.print("<script>window.close ();</script>");
	%>

<%}%>
