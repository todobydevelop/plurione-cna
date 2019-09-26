<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true" %>
<%
	//Para Obtener la direccion absoluta de las imagenes
	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();

	int idUsuario = 0;
	int tipoUsuario = 0;
	String nombreSolectron="";
	boolean isSolectron= false;
	nombreSolectron=request.getParameter("nombreGrupo");

	if (nombreSolectron==null) {nombreSolectron="";} else{
		nombreSolectron=nombreSolectron.trim();
		nombreSolectron=nombreSolectron.toUpperCase();
	}

	String esParticipante = "false";
	if((request.getParameter("esParticipante"))!=null)esParticipante=request.getParameter("esParticipante");

	if(request.getParameter("idUsuario") != null)
	idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	String plan = "";

	if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");

	ObjUsuario objUsuario = null;
	if(!(request.getParameter("idUsuario")==null)){
		objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
		tipoUsuario = objUsuario.getTipo();
	}else{
		tipoUsuario = 1;
	}

	ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
	if(objParticipante!=null){
	long hi=new Date().getTime();
	int valorColspan = 1;

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	String comentario=(String)parametros.get("91");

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
	long fechaSeleccionada=0;

    String ifparticipante=(String)request.getParameter("esParticipante");
	if(ifparticipante==null){
	ifparticipante="false";
	}
	fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);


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
		ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);

		int est = objCuenta.getEstatus();

		int numeroMeses = HerramientasFecha.calculaNumeroMeses(fechaInicioFondoDate,new Date(fechaSeleccionada));

		Vector periodos = new Vector();

		for (int i=0; i<=numeroMeses; i++){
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
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate)+ " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

		Hashtable totalesPorPeriodo = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos,idParticipante,tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),objParticipante.getIdStatus());
		ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)totalesPorPeriodo.get("totalesAcumulados");
		Vector saldosPeriodos						= (Vector)totalesPorPeriodo.get("saldosPeriodos");
		String movimientosExistentes				= (String)totalesPorPeriodo.get("movimientosExistentes");

		String textoPlan = "";
			textoPlan=(String)parametros.get("99");
		if(plan.equals("1")){
		}
		else if(plan.equals("2"))textoPlan = "Pensiones";
		else if(plan.equals("3")){
		}
		long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 2));
		long fechaLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoParticipante(objCuenta.getIdCuenta());

		int resultSolectron=nombreSolectron.indexOf("SOLECTRON");
		if(resultSolectron >= 0){ isSolectron=true;}

		if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
			osmfaST.intPrestamo = 0;
		}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
			osmfaST.intPrestamo = 0;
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
	textoRecuadro = " del Fondo de Ahorro";
}else if(plan.equals("4")){
	saldoDelPlan = " del Plan Educacional";
	textoRecuadro = " del Plan Educacional";
}

String textoSaldo = "";
if(tipoUsuario==3 || tipoUsuario==4 || esParticipante.equals("true")){
	textoSaldo = "Saldo Disponible";
}else{
	textoSaldo = "Saldo Neto";
}

String paramClasificacion = (String)parametros.get("93");
String clasificacionActual =" ";
	if(!"No".equals(paramClasificacion)){
		String cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfaST,paramClasificacion);
		if(!cadenaClasificacion.equals("")){
		clasificacionActual += cadenaClasificacion;
	}
	}

    Hashtable parametrosEtiquetas = null;
    String identificadorBase = request.getParameter("identificadorBase");
    String nombre = request.getParameter("nombre");
    String ref = request.getParameter("ref");
%>

<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>Detalle de pr&eacute;stamo</title>

<%
String tabsExcel=request.getParameter("descarga");
String tam=(String)parametros.get("96");
if(tam==null){
		tam="5";}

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
<body bgcolor="#ffffff">

<script language="Javascript">
function imprSelec()
{
	document.getElementById("panel").style.display = "none";
	document.getElementById("panel2").style.display = "none";
	window.print();
}
</script>
</head>
<body >

<script language="Javascript">
function imprSelec()
{
	document.getElementById("panel").style.display = "none";
	document.getElementById("panel2").style.display = "none";
	window.print();
}
</script>

<table  width="100%" border="0">
	<TR>
		<TD  align="left" width="33%">
			<IMG src="<%= imagenesurl + "logos/logoPluri.gif"%>" alt="">
		</TD>
		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td>");
				}
			}
			%>
			<td align="center" class="imprimir_movimientos_negrita" width="33%">
			<%=nombre%>
		</td>
			<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td>");
				}
			}
			%>
		<TD align="right" width="33%">
			<IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt="">
		</TD>
	</TR>
</table>
<%
if(tabsExcel!=null){
	if(request.getParameter("descarga").equals("xls")){
	out.print("<tr><td colspan='4'><br><br><br><br><br><br></td></tr>");
	}
}
%>

<table  width="100%" border="0">
	<%if(!"No".equals(paramClasificacion)){%>
	<tr>
		<td width="48%" height="25" colspan="4" align="center" class="imprimir_movimientos_negrita">
			<%=clasificacionActual%>
		</td>
	</tr>
	<%}%>
	<tr>
		<td>&nbsp;</td>
		<td>&nbsp;</td>
		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td>");
				}
			}
			%>
		<td width="26%" height="86" align="right">
				<table   class="tabla_borde_marco" cellspacing="0" cellpadding="0" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
					<tr>
						<td width="100%">
							<table border="0" cellspacing="0" >
								<tr>
									<td width="62%" class="imprimir_movimientos_negrita">Número de empleado:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=identificadorBase%></td>
								</tr>
                                <tr>
									<td width="62%" class="imprimir_movimientos_negrita">Folio de préstamo:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=objParticipante.getRfc()%></td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</td>
	</tr>
</table>
<table class="tabla_borde" cellspacing="0" cellpadding="0" align="center">
	<tr>
		<td bgcolor="#1369A2" align="center" class="imprimir_titulos" colspan="8">PRESTAMO - <%=ref%></td>
	</tr>
    <tr>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Periodo</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Pr&eacute;stamos</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Interes sobre Pr&eacute;stamos</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Comision de Pr&eacute;stamos</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Pago Capital</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Pago Intereses</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Total Pagos</td>
        <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Total Deuda</td>
    </tr>
<%String color="";
	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
    ObjSaldosMovimientosFA osmfaT = new ObjSaldosMovimientosFA();
	for(int i=0;i<periodos.size();i++)
	{
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);

        osmfaT.prestamo += osmfa.prestamo;
        osmfaT.intPrestamo += osmfa.intPrestamo;
        osmfaT.comision += osmfa.comision;
        osmfaT.prepagoCapital += osmfa.prepagoCapital;
        osmfaT.prepagoIntereses += osmfa.prepagoIntereses;

		if(i%2==0){
			color="bgcolor=\"#C9E0ED\"";
		}else{
			color="bgcolor=\"#FFFFFF\"";
		}

		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){
			%>
    <tr>
        <td class="imprimir_campos" <%=color%>><%=objPeriodo.getPeriodo()%></td>
		<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prestamo)%></td>
		<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intPrestamo)%></td>
		<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision)%></td>
		<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoCapital)%></td>
		<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoIntereses)%></td>
		<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrepago())%></td>
        <td align="center" class="imprimir_campos" <%=color%>><%=df.format(osmfa.prestamo+osmfa.intPrestamo+osmfa.comision-osmfa.prepagoCapital-osmfa.prepagoIntereses)%></td>
    </tr>
<%}}%>
<tr>
        <td align="center" bgcolor="#1369A2" class="imprimir_resultados">Totales</td>
		<td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.prestamo)%></td>
		<td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.intPrestamo)%></td>
		<td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.comision)%></td>
		<td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.prepagoCapital)%></td>
		<td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.prepagoIntereses)%></td>
		<td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.getSaldoPrepago())%></td>
        <td align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaT.prestamo+osmfaT.intPrestamo+osmfaT.comision-osmfaT.prepagoCapital-osmfaT.prepagoIntereses)%></td>
    </tr>
</table>
<%

		String descripcion = "Se consulto el Reporte finiquito del participante "+objParticipante.getNombre();
		sis.neg.NegBitacora.insertaBitacora(idUsuario, 70, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, new Date().getTime(),plan);
}}%>


</body>
</html>
