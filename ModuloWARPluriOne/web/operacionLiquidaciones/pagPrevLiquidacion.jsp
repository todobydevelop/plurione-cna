<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*" session="true" %>

<%!
final String INICIO_TD="<TD ";
	final String TD_TITULOS=" align='center' bgcolor='#1369A2' class='imprimir_titulos'>";
	final String FIN_TD=" </TD>";
	%>
<%!
String genera_HTML_TD(String valor,int rowspan){
	String td="";
	if(rowspan==0){
		td=INICIO_TD+TD_TITULOS+valor+FIN_TD;
	}else{
		td=INICIO_TD+"rowspan='"+rowspan+"'"+TD_TITULOS+valor+FIN_TD ;
	}
	return td;
}
	%>
<%

	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/word");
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

	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();

	int idUsuario = 0;
	int tipoUsuario = 0;
	String nombreSolectron="";
	boolean isSolectron= false;
	nombreSolectron=request.getParameter("nombreGrupo");

	if (nombreSolectron==null)
    {
        nombreSolectron="";
    }
    else
    {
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
	double aportacionEmpresaTotal = 0, aportacionEmpleadoTotal = 0, aportacionVoluntariaTotal = 0, prestamosTotal = 0, interesSobrePrestamosTotal = 0, comisionPrestamoTotal = 0, retiroTotal = 0, movimientosEnTransitoTotal = 0, prepagoTotal = 0;
	double interesesAportacionEmpresaTotal = 0, interesesAportacionEmpleadoTotal = 0, interesesAportacionVoluntariaTotal = 0, interesesMovimientosEnTransitoTotal = 0;
	double montoTotalAportaciones = 0, montoTotalIntereses = 0;
	long fechaSeleccionada=0;
//seleciona si es cliente para poner le fecha que esta sujeta a parametro 91
	String ifparticipante=(String)request.getParameter("esParticipante");
	if(ifparticipante==null){
	ifparticipante="false";
	}
	if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){
		fechaSeleccionada=HerramientasFecha.convierteCadenaALong((String)parametros.get("92"));
	}else if(tipoUsuario==1|tipoUsuario==2){//si es ejecutivo de cuenta o super usuario
		String requestParametrofechaSeleccionada=request.getParameter("fechaSeleccionada");
		fechaSeleccionada=HerramientasFecha.convierteCadenaALong(requestParametrofechaSeleccionada);
	}else{
		fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
	}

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
        float comision = parametros.get("35").equals("Si")? Integer.parseInt((String)parametros.get("80")) : 0;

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
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate)+ " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
			periodos.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

		Hashtable totalesPorPeriodo = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos,idParticipante,tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),1);
		ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)totalesPorPeriodo.get("totalesAcumulados");
		Vector saldosPeriodos						= (Vector)totalesPorPeriodo.get("saldosPeriodos");
		String movimientosExistentes				= (String)totalesPorPeriodo.get("movimientosExistentes");

		String textoPlan = "";
//		"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac"};
			textoPlan=(String)parametros.get("99");
		if(plan.equals("1")){
			/*textoPlan = "Fondo de Ahorro";
			if(((String)parametros.get("59")).equals("4")){
				textoPlan = "Fonac";
			}*/
		}
		else if(plan.equals("2"))textoPlan = "Pensiones";
		else if(plan.equals("3")){
			/*textoPlan = "Caja de Ahorro";
			if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "Caja de Ahorro Multiplan";
			}*/
		}else if(plan.equals("4")){
			textoPlan = "Plan Educacional";
			/* if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
				textoPlan = "Caja de Ahorro Multiplan";
			}*/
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
	textoSaldo = "SALDO DISPONIBLE";
}else{
	textoSaldo = "SALDO A LIQUIDAR";
}

String paramClasificacion = (String)parametros.get("93");
String clasificacionActual =" ";
//Clasificacion de Tipo de nomina
	if(!"No".equals(paramClasificacion))
    {
		String cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfaST,paramClasificacion);
		if(!cadenaClasificacion.equals(""))
        {
            clasificacionActual += cadenaClasificacion;
        }
	}

    Hashtable parametrosEtiquetas = null;

if(((String)parametros.get("59")).equals("4"))
{
%>
<html>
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
String tamfonac=(String)parametros.get("96");
String tabsExcel=request.getParameter("descarga");
%>
<!-- ESTILOS PARA MANDAR A IMPRIMIR y DOC's XLS -->
<style type="text/css" media="<%out.print((request.getParameter("descarga")!=null ? "all" :"print"));%>">
.imprimir_titulos {
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tamfonac%>px;
	/*padding: 0 4;*/
}
.imprimir_campos {
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
}
.imprimir_resultados{
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#FFFFFF;
	line-height : <%=tamfonac%>px;
}
.imprimir_movimientos{
	font-size : <%=tamfonac%>px;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
}
.imprimir_movimientos_negrita{
	font-size : <%=tamfonac%>px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	line-height : <%=tamfonac%>px;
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

<table  width="100%" border="0">
	<!--<TR>
		<TD colspan="4" height="40"><IMG src="<%= imagenesurl + "/logos/plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
	</TR>-->
	<TR>
		<TD align="left" width="33%">
			<IMG src="<%= imagenesurl + "logos/logoPluri.gif"%>"  alt="">
		</TD>
		<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>");
				}
			}
		%>
		<TD width="33%" class="imprimir_movimientos_negrita" align="center">ESTADO DE CUENTA INDIVIDUAL<br>
					<%if(!"No".equals(paramClasificacion)){%>
						<%=clasificacionActual%><br>
					<%}%>
						<%=objParticipante.getNombre()%></TD>
		<TD width="33%" align="right">
			<IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt="">
		</TD>
	</TR>
	<%
//Para los reporte de excel
if(tabsExcel!=null){
	if(request.getParameter("descarga").equals("xls")){
	out.print("<tr><td colspan='4'><br><br><br><br><br></td></tr>");
	}
}
%>
</table>
<table width="100%" border="0">
	<tr ><%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td >&nbsp;</td>");
				}
			}
		%>
		<td  colspan="5" align="right">
			<table class="tabla_borde_marco" cellspacing="0" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
				<tr>
					<td width="100%">
					<%if(!((String)parametros.get("59")).equals("4")){%>
						 <table border="0" cellspacing="0" width="100%">
						 	<tr>
						    	<td width="62%" class="imprimir_movimientos">Numero de Empleado:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=objParticipante.getRfc()%></td>
							</tr>
							<tr>
							<td width="62%" class="imprimir_movimientos">Estatus:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=estatus%></td>
							</tr>
							<tr>
								<td width="62%" class="imprimir_movimientos">Fecha de inicio del Fondo de Ahorro:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("2")))%></td>
							</tr>
							<tr>
							<%if(tipoUsuario==3 || tipoUsuario==4 || esParticipante.equals("true") ){%>
							<td width="62%" class="imprimir_movimientos">Saldo Disponible:</td>
							<%}else{%>
							<td width="62%" class="imprimir_movimientos">Saldo a liquidar:</td>
							<%} %>
								<%if(est==3 || est>300){%>
								<td width="38%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.liquidacion)%></td>
								<%}else{%>
								<td width="38%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldo())%></td>
								<%}%>
							</tr>
						</table>
						<%} else{%>
						 <table border="0" cellspacing="0" width="100%">
						 	<tr>
						    	<td width="62%" class="imprimir_movimientos">Numero de Empleado:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=objParticipante.getRfc()%></td>
							</tr>
							<tr>
								<td width="62%" class="imprimir_movimientos">Fecha de corte:</td>
								<td width="38%" align="right" class="imprimir_movimientos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></td>
							</tr>
							<tr>
							<td width="62%" class="imprimir_movimientos">Saldo:</td>
								<%if(est==3 || est>300){%>
								<td width="38%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.liquidacion)%></td>
								<%}else{%>
								<td width="38%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldo())%></td>
								<%}%>
							</tr>
						</table>

						<%}%>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<table  class="tabla_borde" width="100%" cellspacing="0"   >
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
if(valoresReporte.charAt(7)=='1') colSpanInt++;

if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')) colSpanInt++;
if(valoresReporte.charAt(21)=='1') colSpanInt++;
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
		<td rowspan="2" bgcolor="#1369A2" align="center"  valign="top" class="imprimir_titulos">PERIODO</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACIONES</td>
		<td colspan="4" bgcolor="#1369A2" align="center" class="imprimir_titulos">RENDIMIENTOS</td>
		<td colspan="2" bgcolor="#1369A2" align="center" class="imprimir_titulos">INCIDENCIAS</td>
		<td rowspan="2" align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL</td>
	</tr>

		<%
		String ap1="Trabajador";
		String ap2="Sindicato";
		String ap3="Gobierno";
		while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE)
		valoresReporte+="0";
		%>
	<tr>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depositos</td>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Retiros</td>
	</tr>
	<%String color="";
	 String borderColor = "";
	 boolean verificaPrimerMes = false;
     if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
			osmfaST.intPrestamo = 0;
		}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
			osmfaST.intPrestamo = 0;
		}
    if(("Si").equalsIgnoreCase((String)parametros.get("123"))){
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

		if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
			osmfa.intPrestamo = 0;
			osmfaST.intPrestamo = 0;
		}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
			osmfa.intPrestamo = 0;
			osmfaST.intPrestamo = 0;
		}

		if(!verificaPrimerMes){
			if(osmfa.getSaldo() != 0)verificaPrimerMes = true;
		}
		if(verificaPrimerMes){
//		if(osmfa.getSaldo() != 0.0){ 258
	%>
	<tr>
		<td  <%=color%>  class="imprimir_campos"><%=objPeriodo.getPeriodo()%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.apoEmpresa)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.apoEmpleado)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.apoVoluntaria)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.saldoAportaciones)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoEmpresa)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoEmpleado)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoVoluntaria)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.intApoEmpresa+osmfa.intApoEmpleado+osmfa.intApoVoluntaria+osmfa.intRecibidosPorPrestamo)%></td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos">$0.00</td>
		<td align="center"  <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=df.format(osmfa.getSaldo())%></td>
	</tr>
	<%}
	}}//for 426%>
	<tr>
		<td   align="left" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">Totales</td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa + osmfaST.intApoEmpleado + osmfaST.intApoVoluntaria + osmfaST.intRecibidosPorPrestamo)%></td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">$0.00</td>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">$0.00</td>
		<%if(est==3 || est>300){%>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
		<%}else{%>
		<td  align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldo())%></td>
		<%}%>
	</tr>
</table>
 <div align="center">
<br>
	<table border="0"  width="50%">
		<tr>
			<td bgcolor="#527AAE" colspan="5" class="imprimir_titulos" align="center">Resumen de Movimientos</td>
		</tr>
	</table>

 	<table border="0" cellspacing="0" width="86%" align="center">
		<tr>
            <td width="25%">&nbsp;</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total de Aportaciones:</td>
			<td width="10%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total de Intereses:</td>
			<td width="10%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total Depositos Incidencias:</td>
			<td width="10%" align="right" class="imprimir_movimientos">$0.00</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos">Total Retiros Incidencias:</td>
			<td width="10%" align="right" class="imprimir_movimientos">$0.00</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="50%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
            <td width="25%">&nbsp;</td>
		</tr>
		<tr>
            <td width="25%">&nbsp;</td>
			<td width="40%" class="imprimir_movimientos_negrita">Saldo:</td>
			<td width="10%" class="imprimir_movimientos_negrita" align="right"><%=df.format(osmfaST.getSaldoAportaciones() + osmfaST.getSaldoIntereses() + osmfaST.intRecibidosPorPrestamo)%></td>
            <td width="25%">&nbsp;</td>

		</tr>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%" style="border-top: 1px solid #000000; border-bottom: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
			<td width="25%">&nbsp;</td>

		</tr>
		<tr>
			<td colspan="5" class="imprimir_movimientos"><%if(!comentario.equals("0")){out.print(comentario);}%></td>
		</tr>
        <%if(("Si").equalsIgnoreCase((String)parametros.get("122"))){%>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        <%= objParticipante.getNombre() %>
                  </td>
            </tr>
            <tr>
                  <td>
                  &nbsp;
                  </td>
            </tr>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        ________________________________________________________
                  </td>
            </tr>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        Firma
                  </td>
            </tr>
        <%}
        %>
		<tr>
			<td width="25%">&nbsp;</td>
			<td width="40%">&nbsp;</td>
			<td width="10%">&nbsp;</td>
			<td width="25%">&nbsp;</td>
		</tr>
<% if(request.getParameter("descarga")==null){ %>
	<TR>
		<TABLE WIDTH="85%" align="center">
			<TR>
				<TD align="center"><DIV id="panel" style ="display: block"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" align="center" value="Imprimir" onClick="imprSelec();"> </DIV></TD>
			</TR>
			<TR>
				<TD align="center"><DIV id="panel2" style ="display: block"><font face="Arial" size="2">Imprimir</font></DIV></TD>
			</TR>
		</TABLE>
	</TR>
	<%}%>
	</table>
</div>
</body>
</html>
<!-- *******************************REPORTE INDIVIDUAL(FINIQUITO)*******************                     -->
<%} //parametros.get("59")
else{%>
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>Estado de Cuenta Individual</title>

<%
String tabsExcel=request.getParameter("descarga");
String tam=(String)parametros.get("96");
//out.print("tam"+tamfonac);
//out.print((request.getParameter("descarga")!=null ? "all" :"print"));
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
	<!--<TR>
		<TD colspan="4" height="40"><IMG src="<%= imagenesurl + "/logos/plecaSuperior.gif"%>" width="770" height="38" alt=""></TD>
	</TR>-->
	<TR>
		<TD  align="left" width="33%">
			<IMG src="<%= imagenesurl + "logos/logoPluri.gif"%>" alt="">
		</TD>
		<%
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td>");
				}
			}
			%>
			<td align="center" class="imprimir_movimientos_negrita" width="33%">
			<%if((tipoUsuario==3 | tipoUsuario==4) | esParticipante.equals("true")){%>
			Estado de Cuenta Individual<br>
			<%}else{%>
			Estado de Cuenta Individual<br>
			<%}%>
			<%=textoPlan%><br>
			<%=objParticipante.getNombre()%>
		</td>
			<%
			//Para los reporte de excel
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
//Para los reporte de excel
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
			//Para los reporte de excel
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td><td width='70%'>&nbsp;</td>");
				}
			}
			%>
		<td width="26%" height="86" align="right">
				<table   class="tabla_borde_marco" cellspacing="0" cellpadding="0" width="98%" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
					<tr>
						<td width="100%">
							<table border="0" cellspacing="0" width="100%">
								<tr>
									<td width="62%" class="imprimir_movimientos_negrita">Numero de Empleado:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=objParticipante.getRfc()%></td>
								</tr>
								<%if(!((String)parametros.get("59")).equals("3")){%>
								<tr>
									<td width="62%" class="imprimir_movimientos_negrita">Estatus:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=estatus%></td>
								</tr>
								<%}%>
								<tr>
									<td width="62%" class="imprimir_movimientos_negrita">Fecha de inicio <%=textoRecuadro%>:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("3")))%></td>
								</tr>
								<tr>
									<%if(tipoUsuario==3 || tipoUsuario==4  || esParticipante.equals("true")){%>
									<td width="62%"  class="imprimir_movimientos_negrita">Saldo Disponible:</td>
									<%}else{%>
									<td width="62%" class="imprimir_movimientos_negrita">Saldo a liquidar:</td>
									<%}%>
									<%if(est==1 || est==312){%>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST.getSaldo())%></td>
									<%}else{%>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST.liquidacion)%></td>
									<%}%>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</td>
	</tr>
</table>

<!-- *****************************TERMINA  ENCABEZADO DEL REPORTE INDIVIFUAL(TEXTOS PLANOS)   -->

<!-- *****************************ENCABEZADO DEL REPORTE INDIVIFUAL(VALORES DE REPORTES (SI-NO))   -->
<!-- *****************************SE FORMATEAN LOS COLSPAN DE LOS ENCABEZADOS    -->
<table  class="tabla_borde" cellspacing="0" cellpadding="0" >
<%

int colSpanApo = 0;
int colSpanInt = 0;
int colSpanPre = 0;
int colSpanRet = 0;
int colSpanPagoExcedido = 0;
int colSpanMovs = 0;
int colSpanComisiones = 0;
int colSpanPrimas =0;
int colSpanIngresos = 0;
int colSpanEgresos = 0;
int colSpanTotalRecibido = 0;

double interesSolectron=0;


String tipoArchivoAportacion = (String)parametros.get("59");

/*APORTACIONES*/
if(valoresReporte.charAt(0)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(2)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(4)=='1') {colSpanApo++;colSpanIngresos++;}
if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1' & !(tipoUsuario==3 || tipoUsuario==4)) {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(6)=='1') {colSpanApo++;colSpanIngresos++;}

/*INTERESES*/
if(valoresReporte.charAt(1)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(3)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(5)=='1') {colSpanInt++;colSpanIngresos++;}
if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1' & !(tipoUsuario==3 || tipoUsuario==4)) {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(7)=='1') {colSpanInt++;colSpanIngresos++;}
// para solectron

if(resultSolectron >= 0){ colSpanInt=1;  colSpanIngresos=colSpanIngresos-2; }

//if(valoresReporte.charAt(31)=='1') {colSpanInt++;colSpanIngresos++;}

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
if(valoresReporte.charAt(34)=='1') {colSpanPrimas++;colSpanEgresos++;}

/*COMISIONES*/
//System.out.println("est: " + est);

if(valoresReporte.charAt(33)=='1' & !(tipoUsuario==3 | tipoUsuario==4)) {
	colSpanComisiones++;colSpanEgresos++;}


	if(valoresReporte.charAt(35)=='1') {colSpanComisiones++;colSpanEgresos++;}
	if(valoresReporte.charAt(36)=='1' & !(est == 1 | est == 2)) {colSpanComisiones++;colSpanEgresos++;
}
if(valoresReporte.charAt(37)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(54)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(55)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(56)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(57)=='1') {colSpanComisiones++;colSpanEgresos++;}
if(valoresReporte.charAt(39)=='1') {colSpanComisiones++;colSpanEgresos++;}

	/*RETIROS*/
	if(valoresReporte.charAt(14)=='1' ) {colSpanRet++;colSpanEgresos++;}
	if(valoresReporte.charAt(15)=='1') {colSpanRet++;colSpanEgresos++;}
	if(valoresReporte.charAt(22)=='1') {colSpanRet++;colSpanEgresos++;}
    if(valoresReporte.charAt(43)=='1') {colSpanRet++;colSpanEgresos++;}
	if(valoresReporte.charAt(32)=='1' & !(tipoUsuario==3 || tipoUsuario==4)) {colSpanRet++;colSpanEgresos++;}
	if(valoresReporte.charAt(16)=='1') {colSpanRet++;colSpanEgresos++;}

	//System.out.println("colSpanComisxiones:" + colSpanComisiones);

	/*TRANSITO*/
	if(valoresReporte.charAt(17)=='1') {colSpanMovs++;colSpanEgresos++;}
	if(valoresReporte.charAt(18)=='1') {colSpanMovs++;colSpanEgresos++;}

	/*Recuperacion De Prestamos or Liquidciones*/
	//if(valoresReporte.charAt(30)=='1') colSpanInt++;//


	//System.out.println("colSpanInt: " + colSpanInt);
	%>
<!-- *************************************** SE FORMATEAN LOS ENCABEZADOS CON LOS VALORES EN LAS REGLAS DE LOS REPORTES -->

	<tr><!-- jorge width="8%" -->
		<%out.print(genera_HTML_TD("PERIODO",4));%>
		<%valorColspan++;%>
		<%if(colSpanIngresos>0){
		colSpanIngresos++;%>
		<td colspan="<%=colSpanIngresos%>"  bgcolor="#1369A2" align="center" class="imprimir_titulos" >INGRESOS</td>
		<%}%>
		<%if(colSpanEgresos>0){
		colSpanEgresos++;%>
		<td colspan="<%=colSpanEgresos%>"  bgcolor="#1369A2" align="center" class="imprimir_titulos" >EGRESOS</td>
		<td rowspan="4" align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=textoSaldo%></td>
		<%}%>
	</tr>
	<tr>
		<%valorColspan++;valorColspan++;%>
		<%if(colSpanApo>0){%>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">APORTACIONES</td>
		<%}%>
		<%if(colSpanInt>0){%>
		<% if (isSolectron){
		if(valoresReporte.charAt(31)=='1'){colSpanInt=1;}  %>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">INTERESES</td>
		<% }else{%>
		<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">INTERESES DEVENGADOS</td>
		<%}%>

		<%}if(colSpanTotalRecibido>0){%>
		<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">TOTAL RECIBIDO</td>
		<%}%>
		<td rowspan="3"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL <br>INGRESOS</td>
		<%valorColspan++;%>
		<%if(colSpanPre>0){%>
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">PRESTAMOS</td>
		<%

	}if(colSpanComisiones>0){%>
	<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">COMISIONES</td>
	<%}if(colSpanPrimas>0){%>
	<td colspan="<%=colSpanPrimas%>" rowspan="3" bgcolor="#1369A2" align="center" class="imprimir_titulos" >PRIMA SEGURO DE VIDA</td>
	<%}if(colSpanRet>0){%>
	<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">RETIROS</td>
	<%}%>
	<%if(colSpanMovs>0){%>
	<td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
	<%}%>
	<%if(colSpanEgresos>=1){%>
	<td rowspan="3"  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >SALDO FINAL <br>EGRESOS</td>
	<%}valorColspan++;valorColspan++; %>
	</tr>
	<tr>
	<%
	String ap1=" Empresa";
	String ap2=" Participante";
	String ap3=" Voluntaria";
    String ap4=" Extraordinaria";
	if((plan.equals("3") & tipoArchivoAportacion.equals("3")) | plan.equals("4")){
            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

			ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
			ap2=ap2.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
			ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
            ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
	}

	String ret1=" Empresa";
	String ret2=" Participante";
	String ret3=" Voluntaria";
    String ret4=" Extraordinaria";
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
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(2)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(4)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; }if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1' & !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; }if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }%>

		<% if (isSolectron){ %>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++;}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%valorColspan++; } if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1' & !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++;}if(valoresReporte.charAt(7)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%}%>
		<%}%>
		<%if(valoresReporte.charAt(21)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Recibidos por Préstamos </td>
		<%valorColspan++; }valorColspan++; %>
		<%-- Inician columnas que no deben aparecer si el usuario es de caja de ahorro--%>
		<% if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%valorColspan++; } if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Interés de Pago Excedido</td>
		<%valorColspan++; }if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Por diferencia en Liquidacion</td>
		<%valorColspan++; }if(valoresReporte.charAt(38)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td>
		<%valorColspan++; }if(valoresReporte.charAt(27)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }if(valoresReporte.charAt(8)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Prestamos</td>
		<%valorColspan++; } if(valoresReporte.charAt(9)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Interés sobre Prestamos </td>
		<%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión de Préstamo</td>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Intereses</td>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total Pagos</td>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(33)=='1' & !(tipoUsuario==3 | tipoUsuario==4)){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depósito Extraordinario</td>
		<%valorColspan++; } if(valoresReporte.charAt(37)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(39)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Retiro</td>
		<%valorColspan++; } if(valoresReporte.charAt(36)=='1' & !(est == 1 | est == 2)) {%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Liquidación</td>
		<%valorColspan++; }if(valoresReporte.charAt(35)=='1' & colSpanComisiones >=1){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }if(valoresReporte.charAt(14)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ret1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(15)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ret2 %></td>
		<%valorColspan++; } if(valoresReporte.charAt(22)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ret3%></td>
		<%valorColspan++; } if(valoresReporte.charAt(43)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%valorColspan++; }if(valoresReporte.charAt(32)=='1' & !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ret4%></td>
		<%valorColspan++; }if(valoresReporte.charAt(16)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; }	if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses</td>
		<%valorColspan++;valorColspan++;valorColspan++; valorColspan++;valorColspan++;}	%>
		<%-- Terminan columnas que no deben aparecer si el usuario es de caja de ahorro--%>
	</tr>
    <% if(request.getParameter("descarga")==null){ %>
	<tr>
		<td width="100%" bgcolor="#FFFFFF" colspan="<%=valorColspan%>" style="padding: 0; margin: 0" class="imprimir_movimientos_negrita">
			<div style="border-top: 1px solid #666666; margin: 5px 0 3px 0" >&nbsp;</div>
			<!--<hr size="1" color="#000000">-->
		</td>
	</tr>
    <% } %>
	<%String color="";
	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
    if(("Si").equalsIgnoreCase((String)parametros.get("123"))){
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

		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){


///		if(osmfa.getSaldo() != 0.0){
			%>
			<tr>
					<td   class="imprimir_campos" <%=color%> ><%=objPeriodo.getPeriodo()%></td>
					<%if(valoresReporte.charAt(0)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoEmpresa)%></td>
					<%}if(valoresReporte.charAt(2)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoEmpleado)%></td>
					<%}if(valoresReporte.charAt(4)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoVoluntaria)%></td>
					<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.aportacionExtraordinaria)%></td>
					<%}if(valoresReporte.charAt(6)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.saldoAportaciones)%></td>
					<%}else if(valoresReporte.charAt(6)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.saldoAportaciones)%></td>
					<%}%>

					<%

					if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
						osmfa.intPrestamo = 0;
						osmfa.saldoALiquidar -= osmfa.intPrestamo;

					}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
						osmfa.intPrestamo = 0;
						osmfa.saldoALiquidar -= osmfa.intPrestamo;
					}else if (isSolectron){
						interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
						osmfa.saldoALiquidar -= osmfa.intPrestamo;
					}
					if (isSolectron){
					%>
					<td align="center"  class="imprimir_campos" <%=color%>><%=df.format(interesSolectron)%></td>
					<%}else{ %>
					<%if(valoresReporte.charAt(1)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intApoEmpresa)%></td>
					<%}if(valoresReporte.charAt(3)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intApoEmpleado)%></td>
					<%}if(valoresReporte.charAt(5)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intApoVoluntaria)%></td>
					<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
					<%}%>
					<%if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(7)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoIntereses)%></td>
					<%}else if (valoresReporte.charAt(7)=='1') {%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoIntereses)%></td>
					<%}%>
					<%}%>

					<%if(valoresReporte.charAt(21)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intRecibidosPorPrestamo)%></td>
					<%}if(valoresReporte.charAt(19)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.pagoExcedido)%></td>
					<%} %>
					<%if(valoresReporte.charAt(20)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intPagoExcedido)%></td>
					<%}if(valoresReporte.charAt(26)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intRecPorDifLiquidacion)%></td>
					<%}if(valoresReporte.charAt(38)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.premioAlAhorro)%></td>
					<%}if(valoresReporte.charAt(27)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getTotalRecibido())%></td>
					<%}
					if((tipoArchivoAportacion).equals("3") && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoTotalDelFondo + osmfa.getTotalRecibido())%></td>
					<%}else{%>
					<td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoTotalDelFondo + osmfa.getTotalRecibido())%></td>
					<%}%>
					<%if(valoresReporte.charAt(8)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prestamo)%></td>
					<%}if(valoresReporte.charAt(9)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intPrestamo)%></td>
					<%}if(valoresReporte.charAt(10)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision)%></td>
					<%}if(valoresReporte.charAt(11)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoCapital)%></td>
					<%}if(valoresReporte.charAt(12)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoIntereses)%></td>
					<%}if(valoresReporte.charAt(13)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrepago())%></td>
					<%} if(valoresReporte.charAt(25)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos())%></td>
					<%} if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") & !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionDepositosExtr)%></td>
					<%} if(valoresReporte.charAt(37)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionAdministracion)%></td>
					<%} if(valoresReporte.charAt(54)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision2)%></td>
					<%} if(valoresReporte.charAt(55)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision3)%></td>
					<%} if(valoresReporte.charAt(56)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision4)%></td>
					<%} if(valoresReporte.charAt(57)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision5)%></td>
					<%} if(valoresReporte.charAt(39)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionRetiro)%></td>
					<%} if(valoresReporte.charAt(36)=='1' & !(est == 1 | est == 2)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionLiquidacion)%></td>
					<%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoComisiones())%></td>
					<%}
					if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionSeguro)%></td>
					<%} if(valoresReporte.charAt(14)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroEmpresa)%></td>
					<%}if(valoresReporte.charAt(15)=='1'){%>
					<td align="center"   class="imprimir_campos" <%=color%>><%=df.format(osmfa.retiroParticipante)%></td>
					<%}if(valoresReporte.charAt(22)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroParticipanteVol)%></td>
					<%}if(valoresReporte.charAt(43)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPagoExcedido)%></td>
					<%}if(valoresReporte.charAt(32)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroExtraordinarias)%></td>
					<%}if(valoresReporte.charAt(16)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoRetiro())%></td>
					<%}else if(valoresReporte.charAt(16)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoRetiro())%></td>
					<%}if(valoresReporte.charAt(17)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.movTransito)%></td>
					<%}if(valoresReporte.charAt(18)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intMovTransito)%></td>
					<%}if(colSpanEgresos>=1 && !(tipoUsuario==3 || tipoUsuario==4)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoALiquidar)%></td>
					<%}else if(colSpanEgresos>=1){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoALiquidar)%></td>
					<%}%>
					<%}%>
					</tr>
<% }}%>
					<tr>
						<td   align="left" bgcolor="#1369A2" class="imprimir_titulos">Totales</td>
						<%if(valoresReporte.charAt(0)=='1'){%>
						<td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa)%></td>
						<%}if(valoresReporte.charAt(2)=='1'){%>
						<td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado)%></td>
						<%}if(valoresReporte.charAt(4)=='1'){%>
						<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria)%></td>
						<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
						<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.aportacionExtraordinaria)%></td>
						<%}if(valoresReporte.charAt(6)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
						<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones)%></td>
						<%}else if(valoresReporte.charAt(6)=='1'){%>
						<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones)%></td>
						<%}%>

			<% if (isSolectron){
			interesSolectron=osmfaST.saldoIntereses-osmfaST.intPrestamo;
			osmfaST.saldoALiquidar -= osmfaST.intPrestamo;
			%>
			<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(interesSolectron)%></td>
			<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria)%></td>
		<%}if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intAportacionExtraordinaria)%></td>
		<%}%>
		<%if((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(7)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses)%></td>
		<%}else if (valoresReporte.charAt(7)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses)%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.pagoExcedido)%></td>
		<%} %>
		<%if(valoresReporte.charAt(20)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getTotalRecibido())%></td>
		<%}
		if((tipoArchivoAportacion).equals("3") && !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido())%></td>
		<%}else { // Valida parametro de reporte%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido())%></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comision)%></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrepago())%></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos())%></td>
		<%} if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") & !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionDepositosExtr)%></td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionAdministracion)%></td>
		<%} if(valoresReporte.charAt(54)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision2)%></td>
		<%} if(valoresReporte.charAt(55)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision3)%></td>
		<%} if(valoresReporte.charAt(56)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision4)%></td>
		<%} if(valoresReporte.charAt(57)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision5)%></td>
		<%} if(valoresReporte.charAt(39)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comisionRetiro)%></td>
		<%} if(valoresReporte.charAt(36)=='1' & ((String)parametros.get("59")).equals("3") & !(est == 1 | est == 2)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comisionLiquidacion)%></td>
		<%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoComisiones())%></td>
		<%}
		if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionSeguro)%></td>
		<%} if(valoresReporte.charAt(14)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(32)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroExtraordinarias)%></td>
		<%}if(valoresReporte.charAt(16)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro)%></td>
		<%}else if (valoresReporte.charAt(16)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro)%></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() + osmfaST.getSaldoComisiones())%></td>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoALiquidar)%></td>
		<%}else if(colSpanEgresos>=1){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos() + osmfaST.comisionSeguro + osmfaST.saldoRetiro + osmfaST.getSaldoComisiones())%></td>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoALiquidar)%></td>
		<%}%>
	</tr>
</table>
<br>
 <div align="center">
<table border="0" style="width: 20cm">
		<tr>
			<td width="100%" bgcolor="#527AAE" colspan="5" class="imprimir_titulos" align="center">Resumen de Movimientos</td>
		</tr>
	</table>

 	<table border="0" cellspacing="0" style="width: 20cm">
		<tr>
			<td width="30%" class="imprimir_movimientos">Total de Aportaciones</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoAportaciones())%></td>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")) & valoresReporte.charAt(25)=='1'){ %>
			<td width="30%" class="imprimir_movimientos">Total Préstamos</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoPrestamos())%></td>
			<%}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
			<td width="30%" class="imprimir_movimientos">Total Comisiones</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoComisiones())%></td>
			<%}%>
		</tr>
		<tr><%if(valoresReporte.charAt(3)=='1' || valoresReporte.charAt(4)=='1' || valoresReporte.charAt(5)=='1' || valoresReporte.charAt(7)=='1')%>
			<td width="30%" class="imprimir_movimientos">Total Intereses Devengados</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoIntereses())%></td>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")) & valoresReporte.charAt(35)=='1'){ %>
			<td width="30%" class="imprimir_movimientos">Total Comisiones</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getSaldoComisiones())%></td>
			<%}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
			<td width="30%" class="imprimir_movimientos">Total Retiros</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST.getSaldoRetiro()))%></td>
			<%}%>
		</tr>
		<%if((((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){ %>
		<tr>
		<%if((valoresReporte.charAt(27)=='1')){%>
			<td width="30%" class="imprimir_movimientos">Total recibido</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getTotalRecibido())%></td>
			<%}else{%>
			<td width="30%">&nbsp;</td>
			<td width="15%" align="right">&nbsp;</td>
		<%}%>
			<td width="10%"></td>
                        <%if((valoresReporte.charAt(34)=='1')){%>
			<td width="30%" class="imprimir_movimientos">Prima Seguro de Vida</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.comisionSeguro)%></td>
                        <%}else{%>
			<td width="30%">&nbsp;</td>
			<td width="15%" align="right">&nbsp;</td>
                        <%}%>
		</tr>
		<%}%>
		<tr><%if(valoresReporte.charAt(27)=='1' & !(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")) ){%>
			<td width="30%" class="imprimir_movimientos">Total recibido</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.getTotalRecibido())%></td>
			<%}else{%>
			<td width="30%">&nbsp;</td>
			<td width="15%" align="right">&nbsp;</td>
			<%}%>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")) & valoresReporte.charAt(16)=='1'){ %>
			<td width="30%" class="imprimir_movimientos">Total Retiros</td>
			<td width="15%" class="imprimir_movimientos" align="right"><%=df.format(osmfaST.getSaldoRetiro())%></td>
			<%}%>
		</tr>
		<tr>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
			<td width="10%" class="imprimir_movimientos_negrita" ></td>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
		</tr>
		<tr>
			<td width="30%" class="imprimir_movimientos_negrita" >Saldo Final Ingresos</td>
			<td width="15%" class="imprimir_movimientos_negrita" align="right"><%=df.format(osmfaST.getSaldoIngresos())%></td>
			<td width="10%"></td>
			<%if(!(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6"))){%>
			<td class="imprimir_movimientos_negrita">Saldo Final Egresos</td>
			<td width="15%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST.getSaldoEgresos())%></td>
			<%}else{%>
			<td class="imprimir_movimientos_negrita">Saldo Final Egresos</td>
			<td width="15%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST.getSaldoEgresos())%></td>
			<%}%>
		</tr>
		<tr>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
			<td width="10%" class="imprimir_movimientos_negrita" ></td>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
		</tr>


        <tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="30%" class="imprimir_movimientos_negrita">Comisión de Liquidacion</td>
			<td width="15%" align="right" class="imprimir_movimientos_negrita"><%=df.format(comision)%></td>
		</tr>
		<tr>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
			<td width="10%" class="imprimir_movimientos_negrita" ></td>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
		</tr>

		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<%if(tipoUsuario==3 || tipoUsuario==4  || esParticipante.equals("true")){%>
			<td width="30%" class="imprimir_movimientos_negrita">Saldo Disponible</td>
			<%}else{%>
			<td width="30%" class="imprimir_movimientos_negrita">Saldo a liquidar</td>
			<%}%>
			<td width="15%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST.getSaldoTot() - comision)%></td>
		</tr>
		<tr>
			<td width="30%"></td>
			<td width="15%"></td>
			<td width="10%"></td>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000; border-bottom: 1px solid #000000;" class="imprimir_movimientos_negrita">&nbsp;</td>
		</tr>
		<tr>
				<td colspan="5" class="imprimir_movimientos"><%if(!comentario.equals("0")){out.print(comentario);}%></td>
		</tr>
        <%if(("Si").equalsIgnoreCase((String)parametros.get("122"))){%>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        <%= objParticipante.getNombre() %>
                  </td>
            </tr>
            <tr>
                  <td>
                  &nbsp;
                  </td>
            </tr>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        ________________________________________________________
                  </td>
            </tr>
            <tr>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        Firma
                  </td>
            </tr>
        <%}
        %>
	</table>
	<% if(request.getParameter("descarga")==null){ %>
	<TR>
		<TABLE WIDTH="85%" align="center">
			<TR>
				<TD align="center"><DIV id="panel" style ="display: block"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" align="center" value="Imprimir" onClick="imprSelec();"> </DIV></TD>
			</TR>
			<TR>
				<TD align="center"><DIV id="panel2" style ="display: block"><font face="Arial" size="2">Imprimir</font></DIV></TD>
			</TR>
		</TABLE>
	</TR>
	<%}%>
</div>
<%
}
		String descripcion = "Se consulto el Reporte finiquito del participante "+objParticipante.getNombre();
		sis.neg.NegBitacora.insertaBitacora(idUsuario, 70, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, new Date().getTime(),plan);
}}%>


</body>
</html>
