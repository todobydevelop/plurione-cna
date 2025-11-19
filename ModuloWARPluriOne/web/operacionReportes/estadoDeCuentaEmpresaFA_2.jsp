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

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

    long hi=new Date().getTime();
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    String nombreSolectron = null;

    if(objUsuario != null || objGrupo!= null){
        nombreSolectron = ((objGrupo.getNombre()).trim()).toUpperCase();

	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte		= (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
        //valoresReporte = "11111111111111111111111111111111111111111111111111111111111111111";
        valoresReporte = "1111111111011100011111011111111111101100111000000000000000111111";

	Hashtable nombresImagenes	= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
	String dirInterno 		= texto.getString("dirInterno");

	int valorColspan = 0;

        EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();
	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

	long fechaSeleccionada          = ejbMovimientos.fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	String fechaElegida 		= request.getParameter("fechaElegida");
	String fechaEnCalendario 	= request.getParameter("fechaElegida");

	if(fechaElegida!=null) {
		fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
	}

	if(fechaEnCalendario==null) {
		fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	}

        /*Adecuacion Infonavit*/
        String op = request.getParameter("op");
        String verif = "";

        long fechaSeleccionadaInfo = fechaSeleccionada;

	long fechaInicioFondo = Long.parseLong((String)parametros.get("3"));
	long fechaFinFondo = Long.parseLong((String)parametros.get("2"));

        //Seccion Nueva Optimizacion
        long fechaPrimerMovimiento =  sis.neg.HerramientasFecha.obtenInicioDia(ejbMovimientos.obtieneMinimaFechaMovimientos(objGrupo.getIdGrupo(),(String) session.getAttribute("plan")));

        double fondoDeContingencia  = 0;
	double comisionesDispersion = 0;
	double premioAlAhorro       = 0;
	
        Hashtable parametrosEtiquetas = null;
        ObjSaldosMovimientosFA objMovsDiaDespues = new ObjSaldosMovimientosFA();

        /*Adecuacion Infonavit*/
        if(op.equals("real")){
           objMovsDiaDespues = (ObjSaldosMovimientosFA)ejbMovimientos.obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),sis.neg.HerramientasFecha.obtenInicioDia(fechaSeleccionada),sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada));
           if(! (objMovsDiaDespues.getSaldoAportaciones() > 0 | objMovsDiaDespues.getSaldoRetiro() > 0 | objMovsDiaDespues.prestamo>0 )){
                fechaSeleccionada -= 86400000;
            }
        }

        Hashtable resultadoPeriodos = new sis.neg.NegReporteFiniquito().obtenerPeriodosReporte((String)parametros.get("70"), sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong((String)parametros.get("3"))),-1).getTime(),fechaSeleccionada);

        //long var1 = sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong((String)parametros.get("3"))),-1).getTime();
        //System.out.println("Param: " + new java.util.Date(var1));
        //System.out.println("Uso: " + sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(var1), 1));

        Vector periodos = (Vector)resultadoPeriodos.get("VectorPeriodos");
        String cadFechaInicio = (String)resultadoPeriodos.get("cadFechaInicio");
        //System.out.println("cadFechaInicio: " + cadFechaInicio);
        String cadFechaFin = (String)resultadoPeriodos.get("cadFechaFin");
        String cadPeriodo = (String)resultadoPeriodos.get("cadPeriodo");

        String result = erfr.obtenTotalesPorPeriodoPLSQL(cadFechaInicio,cadFechaFin,cadPeriodo,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),"%");

	String [] archivos = result.split(",");
	ObjSaldosMovimientosFA totalesAcumulados = erfr.obtenTotalesArchivoReporteFA(archivos[1]);
        double saldoRecuadroTotal = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalGrupoFAFechaDefinidaMod(objGrupo.getIdGrupo(),sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(fechaEnCalendario)),(String) session.getAttribute("plan"));
	//System.out.println("Fecha: " + sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(fechaEnCalendario)));

        Vector saldosPeriodos	                 = erfr.obtenElementosArchivoReporteFA(archivos[0]);

        /*Adecuacion Infonavit*/
        if(op.equals("real")){
            totalesAcumulados.intPrestamo += objMovsDiaDespues.intPrestamo;

            totalesAcumulados.intApoEmpresa += objMovsDiaDespues.intApoEmpresa;
            totalesAcumulados.intApoEmpleado += objMovsDiaDespues.intApoEmpleado;
            totalesAcumulados.intApoVoluntaria += objMovsDiaDespues.intApoVoluntaria;
            totalesAcumulados.intAportacionExtraordinaria += objMovsDiaDespues.intAportacionExtraordinaria;
            totalesAcumulados.intRecibidosPorPrestamo += objMovsDiaDespues.intRecibidosPorPrestamo;

            totalesAcumulados.saldoEgresos += objMovsDiaDespues.intPrestamo;

            totalesAcumulados.saldoTotalDelFondo += (objMovsDiaDespues.intApoEmpresa +
            objMovsDiaDespues.intApoEmpleado +
            objMovsDiaDespues.intApoVoluntaria +
            objMovsDiaDespues.intAportacionExtraordinaria +
            objMovsDiaDespues.intRecibidosPorPrestamo);
        }

        totalesAcumulados.saldoEgresos += totalesAcumulados.comisionRetiro - totalesAcumulados.recuperacionDeComisionDeRetiro ;
        
        Hashtable saldosCuentaEmpresa = rcr.obtenerSaldosCuentasEmpresa(objGrupo.getIdGrupo());

        if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4") != null){
            fondoDeContingencia = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("4")).getMonto();
        }
        if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("3") != null){
            comisionesDispersion = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("3")).getMonto();
        }
        if((ObjCuentaEmpresa)saldosCuentaEmpresa.get("5") != null){
            premioAlAhorro = ((ObjCuentaEmpresa)saldosCuentaEmpresa.get("5")).getMonto();
        }

        // Variables Para realizar la clasificacion
        String paramClasificacion = (String)parametros.get("93");
        String clasificacionActual;
        String clasificacionPrevia;
        String clasificacionPrevia2;
        String clasificacionPrevia3;
        String cadenaClasificacion="";
        int contadorSubtotales = 0;

        String mostrarComentario = (String)parametros.get("139");
        String comentario=(String)parametros.get("140");

        int colSpanApo = 0;
        int colSpanInt = 0;
        int colSpanPre = 0;
        int colSpanRet = 0;
        int colSpanPagoExcedido = 0;
        int colSpanMovs = 0;
        int colSpanTotalRecibido = 0;
        int colSpanComisiones = 0;
        int colSpanPrimas = 0;
        boolean isSolectron= false;
        double interesSolectron=0;
        String tipoArchivoAportacion = (String)parametros.get("59");
        String ap1="";
        String ap2="";
        String ap3="";
        String ap4="";

        String color="";
	String borderColor = "";
	int j=0;

	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
	double ahorroLiqTot = 0.0;
        double liqTotal = 0.0, acumulado =0.0;

        //int numeroParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivos(objGrupo.getIdGrupo(), (String) session.getAttribute("plan"));
        int numeroParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivosAFecha(objGrupo.getIdGrupo(), (String) session.getAttribute("plan"),fechaSeleccionada);

        String fechaMenosUndia = sis.neg.HerramientasFecha.fechaDiaMesAnio(sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(fechaSeleccionadaInfo),-1));
%>
<html>
<head>
<script type="text/javascript">
//<!--
    function imprSelec(){
        var panel = document.getElementById("panel");
        panel.style.display = "none";
	window.print();
    }
//-->
</script>
<script type="text/javascript">

    function muestraDetalleRendimiento(){
        window.open('../operacionReportes/detalleRendimientos.jsp','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=950, height=400 , left=10,top=10');
    }

</script>
<script src="../popcalendar.js" type=""></script>
<style type="text/css">
    a:link{ color: #EEC900; text-decoration: none}
    a:active{ color: #000000; text-decoration: none}
    a:visited{ color: #EEC900; text-decoration: none}
    a:hover{ color: #EEC900; text-decoration: underline}
</style>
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
	/*line-height : <%/*=tam*/%>px;*/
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
                    <IMG src="<%=imagenesurl+"logos/logoPluri.gif"%>" alt="">
		</TD>
		<%
                //Para los reporte de excel
		if(tabsExcel!=null){
                    if(request.getParameter("descarga").equals("xls")){
                        out.print("<td >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;");
                    }
		}
		%>
		<td align="center" class="imprimir_movimientos_negrita" width="33%"><%if(((String)parametros.get("173")).equals("Si")){%><%=objGrupo.getNombre()%><%}%><br><%=(String)parametros.get("62")%></td>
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
								<td align="right" class="imprimir_movimientos_negrita"><%=HerramientasFormato.formatoNumero(saldoRecuadroTotal)%></td>
							</tr>
							<tr>
								<td class="imprimir_movimientos_negrita">N&uacute;mero de participantes:</td>
								<%if(((String)parametros.get("59")).equals("4")){%>
								<td align="right" class="imprimir_movimientos_negrita"><%=numeroParticipantes%></td>
								<%}else{%>
								<td align="right" class="imprimir_movimientos_negrita"><%=numeroParticipantes%></td>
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
<%
/*Adecuacion Infonavit*/
if(op.equals("real") & !(objMovsDiaDespues.getSaldoAportaciones() > 0 | objMovsDiaDespues.getSaldoRetiro() > 0 | objMovsDiaDespues.prestamo>0)){

%>
<script type="text/javascript">
<!--
document.getElementById('fechaElegida').value = '<%=fechaMenosUndia%>';
//-->
</script>
<%}%>

<%
    System.out.println("EDO.CTA OK1");
if(((String)parametros.get("59")).equals("4")){
%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_Fonac.jsp" %>
<%}else{%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA.jsp" %>
<%--cambiando el include --%>
<%--jsp:include page="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA.jsp" /--%>
<%}
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 66, 1, objGrupo.getIdGrupo(), hi, (String) session.getAttribute("plan"));
}else{
	out.print("<script>window.close ();</script>");
	%>
<%}%>