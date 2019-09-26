<%@page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*,java.util.*,java.text.*" session="true" %>
<%
	long hi=new Date().getTime();
	String nombreSolectron="";
	String plan = request.getParameter("plan");
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");

	if (objGrupo!=null){
		nombreSolectron=objGrupo.getNombre();
		nombreSolectron=nombreSolectron.trim();
		nombreSolectron=nombreSolectron.toUpperCase();
	}else{
		nombreSolectron=" ";
		nombreSolectron=nombreSolectron.trim();
		nombreSolectron=nombreSolectron.toUpperCase();
	}

	if(objUsuario!=null){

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

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
	String fechaBase=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(fechaElegida!=null) {
		fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	}

	long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 3));
	long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 2));

	Date fechaInicioFondoDate = new Date(fechaInicioFondo);

	Vector periodos = new Vector();
	if((parametros.get("70")!=null)&&((String)parametros.get("70")).equals("Quincenal")){
		//Si el reporte es quincenal
		int numeroQuincenas = HerramientasFecha.calculaNumeroQuincenas(new Date(fechaInicioFondo),new Date(fechaSeleccionada));

		for (int i=0; i<numeroQuincenas; i++){
			String numPeriodos = HerramientasFecha.obtenPeriodoQuincenal(fechaInicioFondoDate);

			long fechaInicio = HerramientasFecha.obtenPrimerDiaQuincena(fechaInicioFondoDate).getTime();
			long fechaFin = HerramientasFecha.obtenUltimoDiaQuincena(fechaInicioFondoDate).getTime();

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
			long fechaInicio = HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime();

			cadFechaInicio+=fechaInicio+",";
			objPeriodo.setFechaInicio(fechaInicio);
			if(i==numeroMeses){
				long fechaFin = HerramientasFecha.obtenFinDia(fechaSeleccionada);
				cadFechaFin+=fechaFin+",";
				objPeriodo.setFechaFin(fechaFin);
			}else{
				long fechaFin = HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime();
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

	/*Actualización Rendimiento*/
	//Se hará una consulta previa para saber que tipos de movimientos tiene activo un grupo y reducir el número de consultas
	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
	Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);
	/*Termina la búsqueda de diferentes tipos de movimientos*/

	String result = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenTotalesPorPeriodoPLSQL(cadFechaInicio,cadFechaFin,cadPeriodo,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),tipoDeMovimientos);

	String [] archivos = result.split(",");
	EjbReporteFiniquitoRemote ejbRepFiniq = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();

	ObjSaldosMovimientosFA totalesAcumulados	= ejbRepFiniq.obtenTotalesArchivoReporteFA(archivos[1]);
	Vector saldosPeriodos	= ejbRepFiniq.obtenElementosArchivoReporteFA(archivos[0]);

	Hashtable totalesParticipante = null;

	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosFA totalesActivos = null;
	ObjSaldosMovimientosFA totalesInactivos = null;

	//if(!(((String)parametros.get("59")).equals("4"))){
		totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),plan,objUsuario.getTipo(),parametros,tipoDeMovimientos);
		cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
		cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
		totalesActivos			= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
		totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");
//	}
String saldoDelPlan = "";
String textoRecuadro = "";
if(plan.equals("3")){
	saldoDelPlan = " DE LA CAJA DE AHORRO";
	textoRecuadro = " de la Caja";
	if (((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
		textoRecuadro+=" de Ahorro";
	}
}else if(plan.equals("4")){
	saldoDelPlan = " DEL PLAN EDUCACIONAL";
	textoRecuadro = " del Plan Educacional";
}else if(plan.equals("1")){
	saldoDelPlan = " DEL FONDO DE AHORRO";
	textoRecuadro = " del Fondo";
}

	double aportacionExtraordinaria = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoTipoMovimiento(objGrupo.getIdGrupo(),0,fechaSeleccionada,1026);
	double interesAaportacionExtraordinaria = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoTipoMovimiento(objGrupo.getIdGrupo(),0,fechaSeleccionada,1027);

	double fondoDeContingencia = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),4);
	double comisionesDispersion = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),3);
	double premioAlAhorro = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);

    Hashtable parametrosEtiquetas = null;

if(((String)parametros.get("59")).equals("4")){

%>
<script language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}

	function validaFecha(fecha){
		var toDay = new Date();
		var dia=toDay.getDate();
		var mes=toDay.getMonth()+1;
		var anio=toDay.getYear();
		toDay=dia +"/" + mes + "/" + anio;

		if (!Comparar_Fecha(fecha, toDay)){
			alert("La fecha no es valida");
			document.getElementById("fecha").value =document.getElementById("fechaBase").value;
			return false}
		else{
			document.estadoDeCuenta.submit();
		};
	}

	function Comparar_Fecha(String1,String2){
		if (String1.substring(1,2)=="/") {
			String1="0"+String1
		}
		if (String1.substring(4,5)=="/"){
			String1=String1.substring(0,3)+"0"+String1.substring(3,9)
		}

		if (String2.substring(1,2)=="/") {
			String2="0"+String2
		}
		if (String2.substring(4,5)=="/"){
			String2=String2.substring(0,3)+"0"+String2.substring(3,9)
		}

		dia1=String1.substring(0,2);
		mes1=String1.substring(3,5);
		anyo1=String1.substring(6,10);
		dia2=String2.substring(0,2);
		mes2=String2.substring(3,5);
		anyo2=String2.substring(6,10);


		if (dia1 == "08")
		dia1 = "8";
		if (dia1 == '09')
		dia1 = "9";
		if (mes1 == "08")
		mes1 = "8";
		if (mes1 == "09")
		mes1 = "9";
		if (dia2 == "08")
		dia2 = "8";
		if (dia2 == '09')
		dia2 = "9";
		if (mes2 == "08")
		mes2 = "8";
		if (mes2 == "09")
		mes2 = "9";

		dia1=parseInt(dia1);
		dia2=parseInt(dia2);
		mes1=parseInt(mes1);
		mes2=parseInt(mes2);
		anyo1=parseInt(anyo1);
		anyo2=parseInt(anyo2);

		if (anyo1>anyo2)
		{
			return false;
		}

		if ((anyo1==anyo2) && (mes1>mes2))
		{
			return false;
		}
		if ((anyo1==anyo2) && (mes1==mes2) && (dia1>dia2))
		{
			return false;
		}

		return true;

	}
	function noEditar(txtField){
	var key=window.event.keyCode;//codigo de tecla.
	window.event.keyCode=0;//anula la entrada de texto.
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
								<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha de inicio:</font></td>
								<td width="38%" align="right"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)))%></font></b></td>
							</tr>
							<tr>
								<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Disponible:</font></td>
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
<input type="hidden" id="fechaBase" value="<%=fechaBase%>"  />
<table width="100%">
	<tr>
		<TD width="100%" class="texto" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">Reporte al d&iacute;a</font> <INPUT id="fecha" size="10" value="<%=fechaEnCalendario%>" name="fechaElegida" onkeypress="noEditar(fechaElegida);">
			</TD>
	</tr>
	<tr>
		<TD width="100%" class="texto" align="center" ><SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuenta.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onclick="validaFecha(fechaElegida.value);">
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
if(valoresReporte.charAt(5)=='1') colSpanInt++;colSpanInt++;//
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
		<td rowspan="2" width="8%" height="16" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;PERIODO&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++;%>
		<%if(colSpanTotalRecibido>0){%>
		<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#0089CF" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">CAPITALIZABLES GOBIERNO FEDERAL</font></b></td>
		<%}%>
		<%valorColspan++;%>
		<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
		<%}%>
		<%if(colSpanInt>0){%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones</font></b></td>
		<%valorColspan++;%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones Acumulado</font></b></td>
		<%valorColspan++;%>
		<%}%>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td colspan="4" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">LIQUIDACIONES NO RECLAMADAS</font></b></td>
		<td colspan="4" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">DESINCORPORADOS</font></b></td>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO</font></b></td>
		<%valorColspan++;%>
		<%}%>
	</tr>
	<tr>
		<%
		String ap1="Aportacion Trabajador";
		String ap2="Aportacion Sindicato";
		String ap3="Aportacion Gobierno";

		 if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#0089CF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Inicial </font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#0089CF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Quincenales (.25SN1)</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#0089CF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Reembolso de Dividendos</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#0089CF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Aportaciones en Exceso</font></b></td>
		<%valorColspan++; }%>
        <td width="9%" align="center" height="16" bgcolor="#0089CF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones vencidas</font></b></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#0089CF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; }	if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capitalizables Gobierno Federal</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%valorColspan++;valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total: Participantes Activos y Liquidados</font></b></td>
		<%valorColspan++; }	%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%
		valorColspan++;
		valorColspan++;
		valorColspan++;
		valorColspan++;
		valorColspan++;
		valorColspan++;
		valorColspan++;
		%>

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
		<td width="8%" height="16" <%=color%>   ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=objPeriodo.getPeriodo()%></font></td>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.aportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<%}%>
        <td width="9%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>    ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.aportacionExtraordinaria+osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria+osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoInteresesTP)%></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.liquidacion)%></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.ahorroDeLiquidaciones)%></font></td>
		<%}%>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito+osmfa.intMovTransito)%></font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<td width="8%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(0.0)%></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.saldoALiquidar)%></font></td>
		<%}%>
	</tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
        <%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.aportacionExtraordinaria)%></b></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<%}%>
        <td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
        <% if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.aportacionExtraordinaria+totalesAcumulados.pagoExcedido)%></b></font></td>

		<%}if(valoresReporte.charAt(17)=='1'){%>
		<%}if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpresa)%></font></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpresa + totalesAcumulados.apoEmpleado + totalesAcumulados.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intRecibidosPorPrestamo)%></b></font></td>
        <td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpresa)%></b></font></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpresa + totalesAcumulados.intApoEmpleado + totalesAcumulados.intApoVoluntaria + totalesAcumulados.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoInteresesTP)%></b></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.liquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.ahorroDeLiquidaciones)%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b>-</font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.movTransito)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intMovTransito)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.movTransito+totalesAcumulados.intMovTransito)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b>-</font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(0.0)%></b></font></td>
		<%if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesAcumulados.saldoALiquidar)%></font></td>
		<%}%>
	</tr>
		<tr>
			<td width="91%" colspan="<%=valorColspan-1%>"></td>
		</tr>
</table>

<br><br><p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>RESUMEN POR EMPLEADO</b></font></p>

<table border="1" width="100%" cellspacing="0"  height="107" >
	<tr>
	<td rowspan="2" width="5%" height="16" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">N&uacute;mero de Empleado </font></b></td>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Nombre del Participante</font></b></td>
	<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){if(valoresReporte.charAt(31)=='1'){colSpanInt--;}%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
		<td colspan="4" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">LIQUIDACIONES NO RECLAMADAS</font></b></td>
		<td colspan="4" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">DESINCORPORADOS</font></b></td>

    <%}
	if(valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Disponible</font></b></td>
		<%}%>
   	</tr>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capitalizables Gobierno Federal</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>

		<%}valorColspan--;valorColspan--;%>
		<%valorColspan--; %>
	</tr>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan%>"><hr size="1" color="#000000"></td>
	</tr>
	<%
	j=0;
	for(int i=0;i<cuentasActivas.size();i++){
		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasActivas.elementAt(i);
		if(!osmfa.nombre.equals("PARTICIPANTE EMPRESA")){
			if(j%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#FFFFFF\"";
				borderColor = "#FFFFFF";
			}
			j++;
	%>
	<tr>
		<td width="5%" height="16" <%=color%>   ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.identificadorReporte%></font></td>
		<td width="25%" align="left" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.nombre%></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.movTransito)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.intMovTransito)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.movTransito + osmfa.intMovTransito)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>

		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria + osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.movTransito + osmfa.intMovTransito + osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}%>
	</tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left"    bgcolor="#1369A2" colspan="2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpresa + totalesActivos.apoEmpleado + totalesActivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intRecibidosPorPrestamo)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpresa + totalesActivos.intApoEmpleado + totalesActivos.intApoVoluntaria + totalesActivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesActivos.movTransito)%></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesActivos.intMovTransito)%></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">-</font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(0.0)%></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(totalesActivos.apoEmpresa + totalesActivos.apoEmpleado + totalesActivos.apoVoluntaria + totalesActivos.intApoEmpresa + totalesActivos.intApoEmpleado + totalesActivos.intApoVoluntaria+totalesActivos.movTransito+totalesActivos.intMovTransito + totalesActivos.intRecibidosPorPrestamo)%></font></td>
		<%}%>
	</tr>
</table>
<%if(cuentasInactivas.size()>=1){
	valorColspan++;%>
<br><br><p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>RESUMEN POR EMPLEADO LIQUIDADO</b></font></p>

<table border="1" width="100%" cellspacing="0" height="107" >
	<tr>
	<td rowspan="2" width="5%" height="16" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">N&uacute;mero de Empleado </font></b></td>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Nombre del Participante</font></b></td>
	<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PARTICIPANTES</font></b></td>
    <%}%>
    <%if(colSpanInt>0){if(valoresReporte.charAt(31)=='1'){}%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEV - PARTICIPANTES</font></b></td>
    <%}
	if(valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Disponible</font></b></td>
		<%}%>
	<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidado sin inteses y con ajuste </font></b></td>
	<%}else{%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidado con intereses y con ajuste</font></b></td>
	<%}%>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha de Liquidacion</font></b></td>
   	</tr>
	<tr>

		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capitalizables Gobierno Federal</font></b></td>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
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
		<td width="5%" height="16" <%=color%>   ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.identificadorReporte%></font></td>
		<td width="25%" align="left" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.nombre%></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}%>
		<td width="8%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria + osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria + osmfa.movTransito + osmfa.intMovTransito + osmfa.intRecibidosPorPrestamo)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.liquidacion)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>    bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().obtenFechaLiquidacion(osmfa.getIdCuenta()))))%></font></td>
	</tr>
	<%}%>
	<tr>
		<td width="8%" height="16" align="left"    bgcolor="#1369A2" colspan="2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpresa + totalesInactivos.apoEmpleado + totalesInactivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intRecibidosPorPrestamo)%></b></font></td>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpresa + totalesInactivos.intApoEmpleado + totalesInactivos.intApoVoluntaria + totalesInactivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesInactivos.apoEmpresa + totalesInactivos.apoEmpleado + totalesInactivos.apoVoluntaria + totalesInactivos.intApoEmpresa + totalesInactivos.intApoEmpleado + totalesInactivos.intApoVoluntaria + totalesInactivos.movTransito + totalesInactivos.intMovTransito + totalesInactivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesInactivos.liquidacion)%></b></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">&nbsp;</font></td>
	</tr>
</table>
<%}%>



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
<%}else{%>
<script language="Javascript" type="">
function imprSelec()
{
	document.getElementById("panel").style.display = "none";
	document.getElementById("panel2").style.display = "none";
	window.print();
}


function validaFecha(fecha){
	var toDay = new Date();
	var dia=toDay.getDate();
	var mes=toDay.getMonth()+1;
	var anio=toDay.getYear();
	toDay=dia +"/" + mes + "/" + anio;

	if (!Comparar_Fecha(fecha, toDay)){
		alert("La fecha no es valida");
		document.getElementById("fecha").value =document.getElementById("fechaBase").value;
		return false}
		else{
			document.estadoDeCuenta.submit();
		};
	}

	function Comparar_Fecha(String1,String2){
		if (String1.substring(1,2)=="/") {
			String1="0"+String1
		}
		if (String1.substring(4,5)=="/"){
			String1=String1.substring(0,3)+"0"+String1.substring(3,9)
		}

		if (String2.substring(1,2)=="/") {
			String2="0"+String2
		}
		if (String2.substring(4,5)=="/"){
			String2=String2.substring(0,3)+"0"+String2.substring(3,9)
		}

		dia1=String1.substring(0,2);
		mes1=String1.substring(3,5);
		anyo1=String1.substring(6,10);
		dia2=String2.substring(0,2);
		mes2=String2.substring(3,5);
		anyo2=String2.substring(6,10);


		if (dia1 == "08")
		dia1 = "8";
		if (dia1 == '09')
		dia1 = "9";
		if (mes1 == "08")
		mes1 = "8";
		if (mes1 == "09")
		mes1 = "9";
		if (dia2 == "08")
		dia2 = "8";
		if (dia2 == '09')
		dia2 = "9";
		if (mes2 == "08")
		mes2 = "8";
		if (mes2 == "09")
		mes2 = "9";

		dia1=parseInt(dia1);
		dia2=parseInt(dia2);
		mes1=parseInt(mes1);
		mes2=parseInt(mes2);
		anyo1=parseInt(anyo1);
		anyo2=parseInt(anyo2);

		if (anyo1>anyo2)
		{
			return false;
		}

		if ((anyo1==anyo2) && (mes1>mes2))
		{
			return false;
		}
		if ((anyo1==anyo2) && (mes1==mes2) && (dia1>dia2))
		{
			return false;
		}

		return true;

	}

	function noEditar(txtField){
		var key=window.event.keyCode;//codigo de tecla.
		window.event.keyCode=0;//anula la entrada de texto.
	}

	function noEditar(txtField){
		var key=window.event.keyCode;//codigo de tecla.
		window.event.keyCode=0;//anula la entrada de texto.
	}


	</script>
	<script src="../popcalendar.js" type=""></script>
	<html>
	<link rel="stylesheet" href="../general.css">
	<head>
	<title>
	Estado de Cuenta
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
										<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha de inicio <%=textoRecuadro%>:</font></td>
										<td width="38%" align="right"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)))%></font></b></td>
									</tr>
									<tr>
										<td width="62%"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Saldo Disponible:</font></td>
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
	<input type="hidden" id="fechaBase" value="<%=fechaBase%>"  />
	<table width="100%">
		<tr>
			<TD width="100%" class="texto" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">Reporte al d&iacute;a</font> <INPUT id="fecha" size="10" value="<%=fechaEnCalendario%>" name="fechaElegida" onkeypress="noEditar(fechaElegida);" >
				</TD>
		</tr>
		<tr>
			<TD width="100%" class="texto" align="center" ><SCRIPT> <!--
			if (!document.layers) {
				document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuenta.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
			</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onclick="validaFecha(fechaElegida.value);">
			</TD>
		</tr>
	</table>
	</form>
	<table border="1" width="100%" cellspacing="0" height="107" bordercolor="#FFFFFF">
	<%
	int colSpanApo = 0;
	int colSpanApo2 = 0;
	int colSpanInt = 0;
	int colSpanInt2 = 0;
	int colSpanPre = 0;
	int colSpanRet = 0;
	int colSpanPagoExcedido = 0;
	int colSpanMovs = 0;
	int colSpanTotalRecibido = 0;
	int colSpanComisiones = 0;
	int colSpanPrimas = 0;
	int colSpanIngresos = 0;
	int colSpanEgresos = 0;
	boolean isSolectron= false;
	double interesSolectron=0;

String tipoArchivoAportacion = (String)parametros.get("59");

/*APORTACIONES*/
if(valoresReporte.charAt(0)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(2)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(4)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(6)=='1') {colSpanApo++;colSpanIngresos++;}
if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')) {colSpanApo++;colSpanIngresos++;}

/*INTERESES*/
if(valoresReporte.charAt(1)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(3)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(5)=='1') {colSpanInt++;colSpanIngresos++;}
if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')) {colSpanInt++;colSpanIngresos++;}
//if(valoresReporte.charAt(30)=='1') colSpanInt++;//
if(valoresReporte.charAt(31)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(7)=='1') {colSpanInt++;colSpanIngresos++;}

// para solectron
int resultSolectron=nombreSolectron.indexOf("SOLECTRON");
if(resultSolectron >= 0){ colSpanInt=1; isSolectron=true; }


/*TOTAL RECIBIDO*/
if(valoresReporte.charAt(21)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(19)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(20)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(26)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(27)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
if(valoresReporte.charAt(38)=='1') {colSpanTotalRecibido++;colSpanIngresos++;}//Premio al Ahorro

/*PRESTAMOS*/
if(valoresReporte.charAt(8)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(9)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(10)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(11)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(12)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(13)=='1') {colSpanPre++;colSpanEgresos++;}
if(valoresReporte.charAt(25)=='1') {colSpanPre++;colSpanEgresos++;}

/*PRIMA*/
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(34)=='1') {colSpanPrimas++;colSpanEgresos++;}

/*COMISIONES*/
if(valoresReporte.charAt(35)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(37)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(54)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(55)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(56)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(57)=='1') {colSpanComisiones++;colSpanEgresos++;}
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(33)=='1') {colSpanComisiones++;colSpanEgresos++;}
//if(valoresReporte.charAt(34)=='1') {colSpanComisiones++;colSpanEgresos++;}

/*RETIROS*/
if(valoresReporte.charAt(14)=='1') {colSpanRet++;colSpanEgresos++;}
if(valoresReporte.charAt(15)=='1') {colSpanRet++;colSpanEgresos++;}
if(valoresReporte.charAt(22)=='1') {colSpanRet++;colSpanEgresos++;}
if(valoresReporte.charAt(32)=='1') {colSpanRet++;colSpanEgresos++;}
if(valoresReporte.charAt(16)=='1') {colSpanRet++;colSpanEgresos++;}

/*TRANSITO*/
if(valoresReporte.charAt(17)=='1') {colSpanMovs++;colSpanEgresos++;}
if(valoresReporte.charAt(18)=='1') {colSpanMovs++;colSpanEgresos++;}

colSpanApo2 = colSpanApo;
colSpanInt2 = colSpanInt;
%>

	<tr>
		<td rowspan="2" width="8%" height="16" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;PERIODO&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++;%>
		<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">APORTACIONES</font></b></td>
		<%}%>
		<%if(colSpanInt>0){%>
		 <% if (isSolectron){
			if(valoresReporte.charAt(31)=='1'){colSpanInt=2;}  %>
		 	<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES</font></b></td>
		 <% colSpanInt=1; }else{%>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEVENGADOS</font></b></td>
		<%}%>

		<%}if(colSpanTotalRecibido>0){%>
		<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">TOTAL RECIBIDO</font></b></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones</font></b></td>
		<%valorColspan++;%>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidaciones Acumulado</font></b></td>
		<%valorColspan++;%>
		<%}%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO FINAL INGRESOS</font></b></td>
		<%valorColspan++;%>
		<%if(colSpanPre>0){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRESTAMOS</font></b></td>
		<%}%>
		<%if(colSpanComisiones>0){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">COMISIONES</font></b></td>
		<%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRIMA SEGURO DE VIDA</font></b></td>
		<%valorColspan++;}%>
		<%if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">RETIROS</font></b></td>
		<%}%>
		<%if(valoresReporte.charAt(30)=='1'){%>
		<td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Recuperaci&oacute;n de Pr&eacute;stamos por Liquidaciones</font></b></td>
		<%valorColspan++;}%>
		<%if(colSpanMovs>0){%>
		<td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO FINAL EGRESOS</font></b></td>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO DISPONIBLE</font></b></td>
		<%valorColspan++;valorColspan++;%>
		<%}%>

	</tr>
	<tr>
		<%
		String ap1="Empresa";
		String ap2="Participante";
		String ap3="Voluntaria";
        String ap4="Extraordinaria";
		if(tipoArchivoAportacion.equals("3") | tipoArchivoAportacion.equals("6")){

            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

			ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
			ap2=ap2.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
			ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
            ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
		}

		if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap1%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap2%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap3%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap4%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } %>

		 <% if (isSolectron){ %>
 		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total&nbsp;&nbsp;</font></b></td>
		 <%valorColspan++;}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=ap1%>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=ap2%>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;&nbsp;&nbsp;<%=ap3%>&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;&nbsp;&nbsp;<%=ap4%>&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Total&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; }%>
		<%}%>

		<% if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total: Participantes Activos y Liquidados&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Intereses recibidos por Prestamos&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Pago Excedido&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Interés de Pago Excedido&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Intereses recibidos por liquidaciones&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Premio al Ahorro&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Prestamos&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Interés sobre Prestamos&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Comisión de Préstamo&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Pago Capital&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Pago Intereses&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total Pagos&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total Prestamos Acumulado&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Depósito Extraordinario&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("206")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("207")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("208")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("209")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("210")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap1%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap2%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap3%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(32)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;<%=ap4%>&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Total&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Capital&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">&nbsp;&nbsp;Intereses&nbsp;&nbsp;</font></b></td>
		<%valorColspan++; }	%>
	</tr>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan%>"><hr size="1" color="#000000"></td>
	</tr>
	<%String color="";
     String borderColor = "";
	int j=0;

	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
	double ahorroLiqTot = 0.0;

	for(int i=0;i<periodos.size();i++){
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA) saldosPeriodos.elementAt(i);
		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){
			if(j%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#FFFFFF\"";
				borderColor = "#FFFFFF";
			}
			ahorroLiqTot += osmfa.liquidacion;
			j++;//Utilizada debido a que puede haber meses intermedios sin movimitos que hagan que el color de 2 meses consecutivos pueda repetirse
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
		<%}%>
		<% if (isSolectron){
			 interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
			 %>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(interesSolectron)%></font></td>
		<%}else{ %>
		<% if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intAportacionExtraordinaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoIntereses)%></font></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoInteresesTP)%></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecPorDifLiquidacion)%></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>  ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.premioAlAhorro)%></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%>  ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getTotalRecibido())%></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.liquidacion)%></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.ahorroDeLiquidaciones)%></font></td>
		<%}%>
		<td width="8%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoTotalDelFondo)%></font></td>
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
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.saldoPrestamos)%></font></td>
		<%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionDepositosExtr)%></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionAdministracion)%></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision2)%></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision3)%></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision4)%></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision5)%></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoComisiones())%></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionSeguro)%></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipante)%></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipanteVol)%></font></td>
		<%}if(valoresReporte.charAt(32)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroExtraordinarias)%></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoRetiro())%></font></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.recuperacionDePrestamosPorLiquidaciones)%></font></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.saldoEgresos)%></font></td>
		<td width="9%" align="center" height="16" <%=color%> ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.saldoTotalDelFondo - osmfa.saldoEgresos)%></font></td>
		<%}%>
	</tr>
	<%}}%>
	<tr>
		<td width="8%" height="16" align="left"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
        <%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpresa)%></font></td>
        <%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.apoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.aportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoAportaciones)%></b></font></td>
		<%}%>

			<% if (isSolectron){
				interesSolectron=totalesAcumulados.saldoIntereses-totalesAcumulados.intRecibidosPorPrestamo;
				%>
			<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(interesSolectron)%></b></font></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
        <td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpresa)%></b></font></td>
        <%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intApoVoluntaria)%></b></font></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intAportacionExtraordinaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoIntereses)%></b></font></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(31)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoInteresesTP)%></b></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intRecibidosPorPrestamo)%></b></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intPagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intRecPorDifLiquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.premioAlAhorro)%></b></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.getTotalRecibido())%></b></font></td>
		<%}if(valoresReporte.charAt(28)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(ahorroLiqTot)%></b></font></td>
		<%}if(valoresReporte.charAt(29)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(ahorroLiqTot)%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoTotalDelFondo)%></b></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.prestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comision)%></b></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.prepagoCapital)%></b></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.prepagoIntereses)%></b></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoPrepago)%></b></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.saldoPrestamos)%></b></font></td>
		<%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comisionDepositosExtr)%></b></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comisionAdministracion)%></b></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comision2)%></b></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comision3)%></b></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comision4)%></b></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comision5)%></b></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.getSaldoComisiones())%></b></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.comisionSeguro)%></b></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.retiroEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.retiroParticipante)%></b></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.retiroParticipanteVol)%></b></font></td>
		<%}if(valoresReporte.charAt(32)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.retiroExtraordinarias)%></b></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.getSaldoRetiro())%></b></font></td>
		<%}if(valoresReporte.charAt(30)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.recuperacionDePrestamosPorLiquidaciones)%></b></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesAcumulados.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesAcumulados.saldoPrestamos+totalesAcumulados.getSaldoRetiro()+totalesAcumulados.getSaldoTransito()-totalesAcumulados.recuperacionDePrestamosPorLiquidaciones)%></b></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesAcumulados.saldoALiquidar)%></b></font></td>
		<%}%>
	</tr>
</table>
<%valorColspan++;valorColspan++;valorColspan++;%>

<%

if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(23)=='1') colSpanApo--;
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(24)=='1') colSpanInt--;
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(32)=='1') colSpanRet--;
if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(33)=='1') colSpanComisiones--;

//if(valoresReporte.charAt(33)=='1' & valoresReporte.charAt(35)=='1') colSpanComisiones--;
//if((tipoArchivoAportacion).equals("3") & valoresReporte.charAt(35)=='1') colSpanComisiones--;

%>
<br><br><p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>RESUMEN POR EMPLEADO</b></font></p>

<table border="1" width="100%" cellspacing="0"  height="107" bordercolor="#FFFFFF">
	<tr>
	<td rowspan="2" width="5%" height="16" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">N&uacute;mero de Empleado </font></b></td>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Nombre del Participante</font></b></td>
	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Estatus</font></b></td>
	<%}%>
    <%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">APORTACIONES</font></b></td>
    <%}%>

    <%if(colSpanInt>0){	if(valoresReporte.charAt(31)=='1'){colSpanInt--;}%>

	 <% if (isSolectron){ %>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES</font></b></td>
			<%}else{%>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEVENGADOS</font></b></td>
		<%}%>

	<%}if(colSpanTotalRecibido>0){%>
	<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">TOTAL RECIBIDO</font></b></td>
	<%}%>
    <td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO FINAL INGRESOS</font></b></td>
    <%if(colSpanPre>0){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRESTAMOS</font></b></td>
    <%}if((colSpanComisiones>0)){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">COMISIONES</font></b></td>
    <%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRIMA SEGURO DE VIDA</font></b></td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">RETIROS</font></b></td>
    <%}if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" ><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
    <%}	if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO FINAL EGRESOS</font></b></td>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" ><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO DISPONIBLE</font></b></td>
		<%}%>
   	</tr>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}%>

		 <% if (isSolectron){ %>
		 <td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}else{%>
		<% if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses recibidos por Prestamos</font></b></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Pago Excedido</font></b></td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Interés de Pago Excedido</font></b></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses recibidos por Liquidaciones</font></b></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Premio al Ahorro</font></b></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Prestamos</font></b></td>
		<%} if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Interés sobre Prestamos</font></b></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Comisión de Préstamo</font></b></td>
		<%} if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Pago Capital</font></b></td>
		<%} if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Pago Intereses</font></b></td>
		<%} if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total Pagos</font></b></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("206")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("207")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("208")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("209")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("210")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%} if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}	if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Capital</font></b></td>
		<%} if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses</font></b></td>
		<%}%>
	</tr>
	<tr>
		<td width="100%" height="16" bgcolor="#FFFFFF" colspan="<%=valorColspan%>"><hr size="1" color="#000000"></td>
	</tr>
	<%
	String estatus = "";
	String expande = "";
	if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
		expande = "3";
	}else{
		expande = "2";
	}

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
		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
			if(osmfa.estatus==1){
				estatus = "Activo";
			}else if(osmfa.estatus==312){
				estatus = "Jubilado";
			}
			%>
		<%}%>
		<td width="5%" height="16" <%=color%>   ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.identificadorReporte%></font></td>
		<td width="25%" align="left" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.nombre%></font></td>
		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
		<td width="5%" height="16" <%=color%>   ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=estatus%></font></td>
		<%}%>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoAportaciones())%></font></td>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=osmfa.getSaldoIntereses()-osmfa.intPrestamo;
			 %>
		<td width="8%" height="16" align="center" <%=color%> bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(interesSolectron)%></font></td>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoIntereses())%></font></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecPorDifLiquidacion)%></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.premioAlAhorro)%></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getTotalRecibido())%></font></td>
		<%}%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoFondo())%></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prestamo)%></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision)%></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%> bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prepagoCapital)%></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prepagoIntereses)%></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoPrepago())%></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoPrestamos())%></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionAdministracion)%></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision2)%></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision3)%></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision4)%></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision5)%></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoComisiones())%></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionSeguro)%></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipante)%></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipanteVol)%></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoRetiro())%></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.saldoPrestamos+osmfa.getSaldoRetiro()+osmfa.getSaldoTransito()-osmfa.recuperacionDePrestamosPorLiquidaciones+osmfa.getSaldoComisiones())%></font></td>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.getSaldo())%></font></td>
		<%}%>
	</tr>
	<%}%>
	<tr>
		<td width="8%" height="16" align="left"    bgcolor="#1369A2" colspan="<%=expande%>"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoAportaciones())%></b></font></td>
		<%}%>
		 <% if (isSolectron){
		 interesSolectron=totalesActivos.getSaldoIntereses()-totalesActivos.intPrestamo;
		 %>
		 <td width="8%" align="center" height="16"  bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(interesSolectron)%></b></font></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoIntereses())%></b></font></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intPagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intRecPorDifLiquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.premioAlAhorro)%></b></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getTotalRecibido())%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoFondo())%></b></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.prestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comision)%></b></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.prepagoCapital)%></b></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.prepagoIntereses)%></b></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoPrepago())%></b></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoPrestamos())%></b></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comisionAdministracion)%></b></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comision2)%></b></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comision3)%></b></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comision4)%></b></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comision5)%></b></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoComisiones())%></b></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.comisionSeguro)%></b></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.retiroEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.retiroParticipante)%></b></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.retiroParticipanteVol)%></b></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.getSaldoRetiro())%></b></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesActivos.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesActivos.saldoPrestamos+totalesActivos.getSaldoRetiro()+totalesActivos.getSaldoTransito()-totalesActivos.recuperacionDePrestamosPorLiquidaciones+totalesActivos.getSaldoComisiones())%></b></font></td>
		<td width="9%" height="16" align="center"    bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesActivos.getSaldo())%></b></font></td>
		<%}%>
	</tr>
	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
	<tr>
		<td width="8%" height="16" align="left"  colspan="6"><font color="000000" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><BR>Total de Aportaciones Extraordinarias más sus intereses<BR>Fondo de Contingencia<BR>Comisiones por Dispersión<BR>Premio al Ahorro<BR><BR>Total</b></font></td>
		<%if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" ><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"></font></td>
		<td width="9%" height="16" align="center" ><font color="000000" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><BR><%=df.format(aportacionExtraordinaria+interesAaportacionExtraordinaria)%><BR><%=df.format(fondoDeContingencia)%><BR><%=df.format(comisionesDispersion)%><BR><BR><%=df.format(premioAlAhorro)%><BR><HR><%=df.format(totalesActivos.getSaldo() + fondoDeContingencia + comisionesDispersion + aportacionExtraordinaria+interesAaportacionExtraordinaria+premioAlAhorro) %><B></font></td>
		<%}%>
	</tr>
	<%}%>
</table>
<%if(cuentasInactivas.size()>=1){
if(valoresReporte.charAt(36)=='1') colSpanComisiones++;//Comisión por Liquidación
	valorColspan++;%>
<br><br><p align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>RESUMEN POR EMPLEADO LIQUIDADO</b></font></p>

<%String colspanLiq = "2";
if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){
	 colspanLiq = "3";
}
if(valoresReporte.charAt(36)=='1' & (tipoArchivoAportacion).equals("3")) colSpanComisiones++;//
%>

<table border="1" width="100%" cellspacing="0" height="107" bordercolor="#FFFFFF">
	<tr>
	<td rowspan="2" width="5%" height="16" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">N&uacute;mero de Empleado </font></b></td>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Nombre del Participante</font></b></td>
	<%if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){%>
	<td rowspan="2" width="25%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Estatus</font></b></td>
	<%}%>
    <%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">APORTACIONES</font></b></td>
    <%}%>


	<%if(colSpanInt>0){%>
	 <% if (isSolectron){%>
	  	<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES</font></b></td>
	 <% colSpanInt=1; }else{%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">INTERESES DEVENGADOS</font></b></td>
	<%}%>
    <%}if(colSpanTotalRecibido>0){%>
	<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">TOTAL RECIBIDO</font></b></td>
	<%}%>
    <td rowspan="2" width="8%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO FINAL INGRESOS</font></b></td>
    <%if(colSpanPre>0){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRESTAMOS</font></b></td>
    <%}if(colSpanComisiones>0){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">COMISIONES</font></b></td>
    <%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">PRIMA SEGURO DE VIDA</font></b></td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">RETIROS</font></b></td>
    <%}if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" bordercolor="#FFFFFF"><b><font color="#FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">MOVIMIENTOS EN TRANSITO</font></b></td>
    <%}	if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO FINAL EGRESOS</font></b></td>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">SALDO DISPONIBLE</font></b></td>
		<%}%>
	<%if(parametros.get("25").equals("No")){%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidado sin inteses y con ajuste </font></b></td>
	<%}else{%>
		<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidado con intereses y con ajuste</font></b></td>
	<%}%>
	<td rowspan="2" width="9%" align="center" height="16" bgcolor="#1369A2" bordercolor="#FFFFFF"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Fecha de Liquidacion</font></b></td>
   	</tr>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}%>
		<% if (isSolectron){ %>
 		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		 <%valorColspan++;}else{%>
		<%  if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses recibidos por Prestamos</font></b></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Pago Excedido</font></b></td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Interés de Pago Excedido</font></b></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Intereses recibidos por Liquidaciones</font></b></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Premio al Ahorro</font></b></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Prestamos</font></b></td>
		<%} if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Interés sobre Prestamos</font></b></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Comisión de Préstamo</font></b></td>
		<%} if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Pago Capital</font></b></td>
		<%} if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Pago Intereses</font></b></td>
		<%} if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total Pagos</font></b></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("206")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("207")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("208")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("209")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=(String)parametros.get("210")%></font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(36)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Liquidación</font></b></td>
		<%valorColspan++; }if(valoresReporte.charAt(35)=='1' & ((String)parametros.get("59")).equals("3")){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap1%></font></b></td>
		<%} if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap2%></font></b></td>
		<%} if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1"><%=ap3%></font></b></td>
		<%} if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" align="center" height="16" bgcolor="#1369A2"><b><font color="#FFFFFF" face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">Total</font></b></td>
		<%}	if(valoresReporte.charAt(17)=='1'){%>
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


	if(((String)parametros.get("59")).equals("4")){
		if(osmfa.estatus==3){
			estatus = "Normal";
		}else if(osmfa.estatus==311){
			estatus = "Fallecimiento";
		}else if(osmfa.estatus==301){
			estatus = "Baja en la entidad donde presta servicios";
		}else if(osmfa.estatus==302){
			estatus = "Transferencia a otra entidad";
		}else if(osmfa.estatus==303){
			estatus = "Renuncia al Plan";
		}else if(osmfa.estatus==304){
			estatus = "Promoción a nivel mas alto";
		}else if(osmfa.estatus==305){
			estatus = "Licencia sin goce de sueldo";
		}else if(osmfa.estatus==306){
			estatus = "Enfermedad que cauce que el trabajador deje de pecibir salario";
		}else if(osmfa.estatus==307){
			estatus = "Incorporación al Plan de Retiro Voluntario";
		}else if(osmfa.estatus==308){
			estatus = "Disolución o extinción de la entidad donde presta servicios el participante";
		}else if(osmfa.estatus==309){
			estatus = "Incapacidad total y permanente";
		}
	}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
		if(osmfa.estatus==3){
			estatus = "Normal";
		}else if(osmfa.estatus==310){
			estatus = "Baja Voluntaria";
		}else if(osmfa.estatus==313){
			estatus = "Baja Obligatoria";
		}
	}


		if(i%2==0){
				color="bgcolor=\"#C9E0ED\"";
				borderColor = "#C9E0ED";
			}else{
				color="bgcolor=\"#FFFFFF\"";
				borderColor = "#FFFFFF";
			}
	%>
	<tr>
		<td width="5%" height="16" <%=color%>   ><p align="left"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.identificadorReporte%></font></td>
		<td width="25%" align="left" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=osmfa.nombre%></font></td>
		<%if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){%>
		<td width="25%" align="left" height="16" <%=color%>   ><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=estatus%></font></td>
		<%}%>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.apoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoAportaciones())%></font></td>
		<%}%>
			<%		long fechaLiquidacion = osmfa.fechaLiqidacion;
					if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
				osmfa.intPrestamo = 0;
				totalesInactivos.intPrestamo = 0;
				interesSolectron=osmfa.saldoIntereses;
				interesSolectron=totalesInactivos.getSaldoIntereses()-totalesInactivos.intPrestamo;
			}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
				osmfa.intPrestamo = 0;
				totalesInactivos.intPrestamo = 0;
				interesSolectron=osmfa.saldoIntereses;
				interesSolectron=totalesInactivos.getSaldoIntereses()-totalesInactivos.intPrestamo;
			}else{
				interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
			}
		if (isSolectron){

			 %>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(interesSolectron)%></font></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoEmpleado)%></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intApoVoluntaria)%></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoIntereses())%></font></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecibidosPorPrestamo)%></font></td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.pagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPagoExcedido)%></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intRecPorDifLiquidacion)%></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.premioAlAhorro)%></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getTotalRecibido())%></font></td>
		<%}%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoFondo()+ osmfa.getTotalRecibido())%></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prestamo)%></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intPrestamo)%></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision)%></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prepagoCapital)%></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.prepagoIntereses)%></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoPrepago())%></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoPrestamos())%></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionAdministracion)%></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision2)%></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision3)%></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision4)%></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comision5)%></font></td>
		<%}if(valoresReporte.charAt(36)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionLiquidacion)%></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoComisiones())%></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.comisionSeguro)%></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipante)%></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.retiroParticipanteVol)%></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.getSaldoRetiro())%></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.movTransito)%></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center" <%=color%>   bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df.format(osmfa.intMovTransito)%></font></td>
		<%}%>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.saldoPrestamos+osmfa.getSaldoRetiro()+osmfa.getSaldoTransito()-osmfa.recuperacionDePrestamosPorLiquidaciones-osmfa.retiroExtraordinarias)%></font></td>
		<td width="9%" height="16" align="center" <%=color%> bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.getSaldo()-osmfa.intAportacionExtraordinaria-osmfa.aportacionExtraordinaria+osmfa.retiroExtraordinarias)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=df1.format(osmfa.liquidacion)%></font></td>
		<td width="9%" height="16" align="center" <%=color%>  bgcolor="#1369A2"><font size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaLiquidacion)))%></font></td>
	</tr>
	<%}%>
	<tr>
		<td width="8%" height="16" align="left"   bgcolor="#1369A2" colspan="<%=colspanLiq%>"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b>Totales</b></font></td>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpresa)%></font></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.apoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoAportaciones()-totalesInactivos.aportacionExtraordinaria)%></b></font></td>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=totalesInactivos.getSaldoIntereses()-totalesInactivos.intPrestamo;
			 %>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(interesSolectron)%></b></font></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoEmpleado)%></b></font></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intApoVoluntaria)%></b></font></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoIntereses()-totalesInactivos.intAportacionExtraordinaria)%></b></font></td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intRecibidosPorPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.pagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intPagoExcedido)%></b></font></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intRecPorDifLiquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.premioAlAhorro)%></b></font></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getTotalRecibido())%></b></font></td>
		<%}%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoFondo()-totalesInactivos.aportacionExtraordinaria-totalesInactivos.intAportacionExtraordinaria + totalesInactivos.getTotalRecibido())%></b></font></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.prestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td width="8%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intPrestamo)%></b></font></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comision)%></b></font></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.prepagoCapital)%></b></font></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.prepagoIntereses)%></b></font></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoPrepago())%></b></font></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoPrestamos())%></b></font></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comisionAdministracion)%></b></font></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comision2)%></b></font></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comision3)%></b></font></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comision4)%></b></font></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comision5)%></b></font></td>
		<%}if(valoresReporte.charAt(36)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comisionLiquidacion)%></b></font></td>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoComisiones())%></b></font></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.comisionSeguro)%></b></font></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.retiroEmpresa)%></b></font></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.retiroParticipante)%></b></font></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.retiroParticipanteVol)%></b></font></td>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.getSaldoRetiro()+totalesInactivos.retiroExtraordinarias)%></b></font></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.movTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.intMovTransito)%></b></font></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df.format(totalesInactivos.saldoPrestamos+totalesInactivos.getSaldoRetiro()+totalesInactivos.getSaldoTransito()-totalesInactivos.recuperacionDePrestamosPorLiquidaciones+totalesInactivos.getSaldoComisiones())%></b></font></td>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesInactivos.getSaldo()-totalesInactivos.aportacionExtraordinaria-totalesInactivos.intAportacionExtraordinaria+totalesInactivos.retiroExtraordinarias)%></b></font></td>
		<%}%>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif"><b><%=df1.format(totalesInactivos.liquidacion)%></b></font></td>
		<td width="9%" height="16" align="center"   bgcolor="#1369A2"><font color="FFFFFF" size="1" face="'Trebuchet MS', Arial, Helvetica, sans-serif">&nbsp;</font></td>
	</tr>
</table>
<%}%>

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
<%}
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 83, 1, objGrupo.getIdGrupo(), hi, plan);
}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
