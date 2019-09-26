<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*,java.util.*,java.text.*" %>
<%@page session="true" %>
<%
    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";

    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
    }else if("doc".equals(request.getParameter("descarga"))){
        response.setContentType("application/msword");
	response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
    }else{
	response.setContentType("text/html");
    }

    long hi=new Date().getTime();
    String nombreSolectron="";
    String plan = request.getParameter("plan");
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");

    if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }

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

	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

	Hashtable nombresImagenes	= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
	String dirInterno 			= texto.getString("dirInterno");

	int valorColspan = 0;

	long parametroFechaFinDia=HerramientasFecha.convierteCadenaALong((String)parametros.get("92"));
	long fechaSeleccionada =parametroFechaFinDia;

	long fechaDeUltimoMovimientoPorEmpresaPorPlan= new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
	String fechaBase=HerramientasFecha.fechaDiaMesAnio(new Date(fechaDeUltimoMovimientoPorEmpresaPorPlan));
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(fechaElegida!=null) {
		if( HerramientasFecha.convierteCadenaALong(fechaElegida)<=parametroFechaFinDia){
			fechaSeleccionada =HerramientasFecha.obtenFinDia((HerramientasFecha.convierteCadenaALong(fechaElegida)));
		}else{
			fechaSeleccionada=parametroFechaFinDia;
		}
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	}

	long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 3));
	long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 2));

	Date fechaInicioFondoDate = new Date(fechaInicioFondo);

        Hashtable resultadoPeriodos = new sis.neg.NegReporteFiniquito().obtenerPeriodosReporte((String)parametros.get("70"), fechaInicioFondo, fechaSeleccionada);
	Vector periodos = (Vector)resultadoPeriodos.get("VectorPeriodos");
        String cadFechaInicio = (String)resultadoPeriodos.get("cadFechaInicio");
        String cadFechaFin = (String)resultadoPeriodos.get("cadFechaFin");
        String cadPeriodo = (String)resultadoPeriodos.get("cadPeriodo");

	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
	Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);

	//String result = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenTotalesPorPeriodoPLSQL(cadFechaInicio,cadFechaFin,cadPeriodo,objGrupo.getIdGrupo(),plan,tipoDeMovimientos);
        
        String segmentacion = "%";

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            segmentacion = (String)session.getAttribute("PatronClasificacion");
        }
        
        String result = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenTotalesPorPeriodoPLSQL(cadFechaInicio,cadFechaFin,cadPeriodo,objGrupo.getIdGrupo(),plan,segmentacion);

	String [] archivos = result.split(",");
	EjbReporteFiniquitoRemote ejbRepFiniq = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();

	ObjSaldosMovimientosFA totalesAcumulados	= ejbRepFiniq.obtenTotalesArchivoReporteFA(archivos[1]);
	Vector saldosPeriodos	= ejbRepFiniq.obtenElementosArchivoReporteFA(archivos[0]);

	Hashtable totalesParticipante = null;

        Hashtable saldosCuentaEmpresa = rcr.obtenerSaldosCuentasEmpresa(objGrupo.getIdGrupo());

        double fondoDeContingencia  = 0;
	double comisionesDispersion = 0;
	double premioAlAhorro       = 0;

        if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4") != null){
            fondoDeContingencia = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4")).getMonto();
        }
        if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("3") != null){
            comisionesDispersion = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("3")).getMonto();
        }
        if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("5") != null){
            premioAlAhorro = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("5")).getMonto();
        }
	String paramClasificacion = (String)parametros.get("93");

        String clasificacionActual;
        String clasificacionPrevia;

        String clasificacionActualTot;
        String clasificacionPreviaTot;
        String clasificacionPrevia2;
        String clasificacionPrevia3;

        Hashtable parametrosEtiquetas = null;

        String mostrarComentario = (String)parametros.get("139");
        String comentario=(String)parametros.get("140");

        int contadorSubtotales = 0;
        String cadenaClasificacion="";
        int numeroParticipantes = 0;

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
            numeroParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantesDeSegmento(objGrupo.getIdGrupo(),plan,(String)session.getAttribute("PatronClasificacion"));
        }else{
            numeroParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantes(objGrupo.getIdGrupo(),plan);
        }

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

        String tituloSegmento = "";
        if(null != session.getAttribute("PatronClasificacion") & (objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)){
            tituloSegmento = " : " + new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerEtiquetaPatronSegmentacion(objGrupo.getIdGrupo(), objUsuario.getIdUsuario());
        }

        double saldoRecuadroTotal = 0;
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            saldoRecuadroTotal = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalGrupoFASeg(objGrupo.getIdGrupo(),segmentacion);
        }
        %>

<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>
Estado de Cuenta <%= ((String)parametros.get("59")).equals("4")?"Fonac":"" %>
</title>
<script type="text/javascript">
<!--
	function imprSelec(){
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
			alert(document.getElementById("fechaBase").value);
			document.getElementById("fecha").value =document.getElementById("fechaBase").value;
			return false
		}else{
			document.estadoDeCuenta.submit();
		}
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
//-->
</script>
<script src="../popcalendar.js" type="text/javascript" ></script>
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
	//font-weight: bold;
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
</head>
<body>
<table  width="100%" border="0">
	<TR>
        <TD align="left" width="33%">
			<IMG src="<%=imagenesurl+"logos/logoPluri.gif"%>" alt="">
		</TD>
		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>");
				}
			}
		%>
	  <td class="imprimir_movimientos_negrita" align="center"  width="33%"><%=(String)parametros.get("62")%><br>
	  	  <%=objGrupo.getNombre()%><%=tituloSegmento%>
	  </td>
	  		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>");
				}
			}
		%>
		<TD  align="right"  width="33%">
			<IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt="">		</TD>
	</TR>
		  		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<tr><td>&nbsp;<br><br><br><br><br><br></td></tr>");
				}
			}
		%>
	<tr>
		<%
			if(tabsExcel!=null){
				if(request.getParameter("descarga").equals("xls")){
				out.print("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>");
				}
			}
		%>
		<td colspan="2" height="86"></td>
		<td colspan="2" height="86" align="right">
			<table  class="tabla_borde_marco" cellspacing="0" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
				<tr>
					<td>
						<table border="0" cellspacing="0">
							<tr>
								<td width="62%" class="imprimir_movimientos">Fecha de inicio:</td>
								<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)))%></td>
							</tr>
							<tr>
								<td width="62%" class="imprimir_movimientos">Saldo Disponible:</td>
								<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=HerramientasFormato.formatoNumero(saldoRecuadroTotal)%></td>
							</tr>
							<tr>
								<td width="62%" class="imprimir_movimientos">N&uacute;mero de participantes:</td>
								<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=numeroParticipantes%></td>
							</tr>
						</table>					</td>
				</tr>
			</table>		</td>
	</tr>
	<tr>
		<TD colspan="4"  align="center" class="imprimir_movimientos_negrita">
			<% if(request.getParameter("descarga")==null){ %>
				<form name="estadoDeCuenta" action="" method="POST">
				Reporte al d&iacute;a
				<%if(fechaSeleccionada<=parametroFechaFinDia){%>
				<INPUT id="fecha" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)%>" name="fechaElegida" onKeyPress="noEditar(fechaElegida);">
				<%}else{%>
				<INPUT id="fecha" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(parametroFechaFinDia)%>" name="fechaElegida" onKeyPress="noEditar(fechaElegida);">
				<%}%>
				<br>
				<SCRIPT type="text/javascript">
				<!--
					if (!document.layers) {
					document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuenta.fechaElegida,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />");
					}
				//-->
				</SCRIPT><input type="image"  src="../imagenes/botonActualizar.gif" name="agregar">
				</form>
			<% }else{ %>
				Reporte al d&iacute;a<%=fechaEnCalendario%>
			<% } %>		</TD>
	</tr>
</table>
<%@ include file="../clientesReportes/cifrasControl_FA.jsp" %>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 83, 1, objGrupo.getIdGrupo(), hi, plan);
}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%} %>
