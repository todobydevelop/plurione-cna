<%@ page contentType="text/html" language="java" import="sis.obj.*,java.awt.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
	long hi=new Date().getTime();
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	
        ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }
        
	if(objUsuario != null || objGrupo!= null){

		Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
		String valoresReporte  = (String)parametros.get("11");

		Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
		ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
		String dirWeb 			  = texto.getString("dirWeb");
		String dirInterno 		  = texto.getString("dirInterno");

        //Para Obtener la direccion absoluta de las imagenes
        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorro","sistemaIndividualizador");


    if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}

        String plan = "";
        if( null != (String)session.getAttribute("plan")){
            plan = (String)session.getAttribute("plan");
        }else if( null != request.getParameter("plan")){
            plan = request.getParameter("plan");
        }

		long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
		String fechaElegida 		= request.getParameter("fechaSeleccionada");
		String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");

		if(fechaElegida!=null) {
			fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaElegida);
		}

		if(fechaEnCalendario==null) {
			fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
		}
long parametroFechaFinDia=HerramientasFecha.convierteCadenaALong((String)parametros.get("92"));
	if(fechaEnCalendario!=null) {
			if( HerramientasFecha.convierteCadenaALong(fechaEnCalendario)<=parametroFechaFinDia){
				fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
			}else{
				fechaSeleccionada=HerramientasFecha.obtenFinDia(parametroFechaFinDia);
			}
		}

       	long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 3));
        Date fechaInicioFondoDate = new Date(fechaInicioFondo);
        Date fechaSeleccionadaDate = new Date(fechaSeleccionada);

		ObjSaldosMovimientosPP saldoMes = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(),fechaSeleccionada,"1");
        ObjSaldosMovimientosPP saldoMesLiq = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenPrimerDiaMes(fechaSeleccionadaDate).getTime(),fechaSeleccionada,"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);
		ObjSaldosMovimientosPP saldoAnio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada,"1");
        ObjSaldosMovimientosPP saldoAnioLiq = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenDiaInicioAnioFiscal(fechaSeleccionadaDate).getTime(),fechaSeleccionada,"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);
		ObjSaldosMovimientosPP saldoAcumulado = null;
        ObjSaldosMovimientosPP saldoAcumuladoLiq = null;
		boolean diferencia = HerramientasFecha.diferenciaAnios(new Date(fechaSeleccionada),fechaInicioFondoDate);

		if(diferencia){
			saldoAcumulado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),fechaInicioFondo,fechaSeleccionada,"1");
            saldoAcumuladoLiq = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),fechaInicioFondo,fechaSeleccionada,"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);
		}else{
			saldoAcumulado = saldoAnio;
            saldoAcumuladoLiq = saldoAnioLiq;
		}

		Vector movimientoUltimoMes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente().obtenTotalesPorFechasEnPeriodoEspecifico((HerramientasFecha.obtenPrimerDiaMes(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)))).getTime(),fechaSeleccionada,objGrupo.getIdGrupo(),plan);
		ObjSaldosMovimientosPP saldoMesAnterior = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),(HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(),(HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime(),"1");
        ObjSaldosMovimientosPP saldoMesAnteriorLiq = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoPPActivos(objGrupo.getIdGrupo(),(HerramientasFecha.obtenDiaInicioMesAnterior(fechaSeleccionadaDate)).getTime(),(HerramientasFecha.obtenDiaFinMesAnterior(fechaSeleccionadaDate)).getTime(),"3,"+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ+","+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE);
                String tamfonac=(String)parametros.get("96");

        String movimientosExistentes = "";


/* Sección ocultando las columnas que no deben de verse*/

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

boolean verApoEmprB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_BASICA)=='1';
boolean verApoEmprA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPRESA_ADICIONAL)=='1';
boolean verApoEmplB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_BASICA)=='1';
boolean verApoEmplA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_ADICIONAL)=='1';
boolean verApoEC = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA)=='1';
boolean verApoECE = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1';
boolean verApoTot = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_APORTACIONES)=='1';
boolean verIntEmprB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_BASICA)=='1';
boolean verIntEmprA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPRESA_ADICIONAL)=='1';
boolean verIntEmplB = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_BASICA)=='1';
boolean verIntEmplA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_ADICIONAL)=='1';
boolean verIntEC = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA)=='1';
boolean verIntECE = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.INTERES_APORTACION_EMPLEADO_COMPLEMENTARIA_EXCEDIDA)=='1';
boolean verIntTot = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.TOTAL_DE_INTERESES)=='1';
boolean verComA = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_ADMINISTRACION)=='1';
boolean verComL = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.COMISION_POR_LIQUIDACION)=='1';
boolean verLiq = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.LIQUIDACION)=='1';
boolean verTot = valoresReporte.charAt(sis.neg.NegConstantes.IdentificadorMovimientosReportesPP.SALDO_NETO)=='1';

if(!verApoEmprB){ muestraApoEmprB="style=\"display:none\""; }
if(!verApoEmprA){ muestraApoEmprA="style=\"display:none\""; }
if(!verApoEmplB){ muestraApoEmplB="style=\"display:none\""; }
if(!verApoEmplA){ muestraApoEmplA="style=\"display:none\""; }
if(!verApoEC){ muestraApoEC="style=\"display:none\""; }
if(!verApoECE){ muestraApoECE="style=\"display:none\""; }
if(!verApoTot){ muestraApoTot="style=\"display:none\""; }
if(!verIntEmprB){ muestraIntEmprB="style=\"display:none\""; }
if(!verIntEmprA){ muestraIntEmprA="style=\"display:none\""; }
if(!verIntEmplB){ muestraIntEmplB="style=\"display:none\""; }
if(!verIntEmplA){ muestraIntEmplA="style=\"display:none\""; }
if(!verIntEC){ muestraIntEC="style=\"display:none\""; }
if(!verIntECE){ muestraIntECE="style=\"display:none\""; }
if(!verIntTot){ muestraIntTot="style=\"display:none\""; }
if(!verComA){ muestraComA="style=\"display:none\""; }
if(!verComL){ muestraComL="style=\"display:none\""; }
if(!verLiq){ muestraLiq="style=\"display:none\""; }
if(!verTot){ muestraTot="style=\"display:none\""; }

/* Fin de la sección ocultando columnas */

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
<script language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>
<script src="../popcalendar.js" type=""></script>
<html><head><title>Estado de Cuenta</title>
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
        <jsp:include flush="" page="../general.css"></jsp:include>
	</style>
<%}%>
<!-- FIN ESTILOS PARA MANDAR HTML -->
</head>

<body bgcolor="#FFFFFF">
<TABLE width="95%" border="0" cellspacing="0" cellpadding="0" align="center" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
	<TR>
		<TD align="center">
            <TABLE width="100%" border="0" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                <TR>
                    <TD width="100%" valign="top">
                        <TABLE width="100%" border="0" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                            <TR>
                                <TD height="130">
                                    <IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>"  alt="">
                                </TD>
                                <TD >&nbsp;</TD>
                                <TD align="right"><IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt=""></TD>
                            </TR>
							<TR>
								<TD width="200%" colspan="3">
                                    <FORM name="estadoDeCuentaEmpresaPensiones2" action="" method="POST">
									<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                        <TR>
                                            <TD width="15%" class="textoAzul"><DIV align="center">Raz&oacute;n Social</DIV></TD>
											<TD width="60%" class="textoAzul" align="center"><%=objGrupo.getNombre()%></TD>
                                            <TD width="15%" class="textoAzul" align="center">Reporte al d&iacute;a <INPUT size="10" value="<%= HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada) %>" name="fechaSeleccionada" readonly="readonly">
											<SCRIPT type=""> <!--
                                                if (!document.layers) {
												document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, estadoDeCuentaEmpresaPensiones2.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
												}//-->
											</SCRIPT></TD>
											<TD width="10%" class="textoAzul" align="center" ><INPUT type="image"  src="../imagenes/botonActualizar.gif" name="agregar" onClick="submit"></TD>
										</TR>
										<TR>
                                            <TD height="30" colspan="4" class="textoAzul"> <DIV align="center">Saldos y Movimientos al Mes de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%></DIV></TD>
										</TR>
									</TABLE>
									</FORM>
								</TD>
							</TR>
							<TR>
                                <TD colspan="3">
                                    <TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                        <TR>
											<TD colspan="3" class="TitulosGris" BGCOLOR="#1369A2"><FONT size="2" color="#FFFFFF"><DIV align="center">Movimientos del 1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></DIV></FONT></TD>
										</TR>
										<TR>
											<TD colspan="3">
												<TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
													<TR class="TituloAzul">
														<TD align=middle width="8%" rowSpan=2>Fecha</TD>
														<TD align=middle width="12%" rowSpan=2>Movimiento</TD>
														<TD colSpan=2 width="20%"><%=txtEmpresa%></TD>
														<TD colSpan=4 width="60%"><%=txtEmpleado%></TD>
													</TR>
													<TR class="TituloAzul">
														<TD align=middle width="10%"><%=txtBasica%></TD>
														<TD align=middle width="10%"><%=txtAdicional%></TD>
														<TD width="10%" align=middle><%=txtBasica%></TD>
														<TD width="10%" align=middle><%=txtAdicional%></TD>
														<TD width="10%" align=middle><%=txtComplementaria%></TD>
														<TD width="10%" align=middle><%=txtComplementariaExcedida%></TD>
													</TR>
                                                    <%
                                                    for(int i=0;i<movimientoUltimoMes.size();i++){
                                                        ObjMovimientosPorPeriodoPP objMovimientosPorPeriodoPP = new ObjMovimientosPorPeriodoPP();
                                                        objMovimientosPorPeriodoPP = (ObjMovimientosPorPeriodoPP)movimientoUltimoMes.elementAt(i);
                                                        if(((String)objMovimientosPorPeriodoPP.getMovimiento()).equals("Rendimientos") | ((String)objMovimientosPorPeriodoPP.getMovimiento()).equals("Aportacion") ){
                                                    %>
                                                    <TR class="Contenidos">
                                                        <TD><DIV align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoPP.getFecha())%></DIV></TD>
                                                        <TD><DIV align="center"><%=(String)objMovimientosPorPeriodoPP.getMovimiento()%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpresaBasica())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpresaAdicional())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoBasica())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoAdicional())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoComplementaria())%></DIV></TD>
                                                        <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpleadoComplementariaExcedida())%></DIV></TD>
                                                    </TR>
                                                    <%}else{%>
                                                    <TR class="Contenidos2">
                                                        <TD><DIV align="center"><%=HerramientasFecha.convierteLongACadenaCorta(objMovimientosPorPeriodoPP.getFecha())%></DIV></TD>
                                                        <TD><DIV align="center"><%=(String)objMovimientosPorPeriodoPP.getMovimiento()%></DIV></TD>
                                                        <TD colspan="8"><DIV align="center"><%=HerramientasFormato.formatoNumero(objMovimientosPorPeriodoPP.getEmpresaBasica())%></DIV></TD>
                                                    </TR>
                                                    <%}
                                                    }%>
                                                    <TR>
                                                        <TD colspan="10">&nbsp;</TD>
                                                    </TR>
                                                    <TR>
                                                        <TD colspan="10">
                                                            <TABLE width="100%" border="1" cellspacing="0" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                                <TR>
                                                                    <TD colspan="4" class="TitulosGris" BGCOLOR="#1369A2"><FONT size="2" color="#FFFFFF"><DIV align="center">Estado de Cuenta al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></DIV></FONT></TD>
                                                                </TR>
                                                                <TR class="TituloAzul">
                                                                    <TD width="36%" align="center">&nbsp;</TD>
                                                                    <TD width="22%" align="center">Mes Actual</TD>
                                                                    <TD width="19%" align="center">Año Fiscal</TD>
                                                                    <TD width="23%" align="center">Acumulado</TD>
                                                                </TR>
                                                                <TR class="TituloAzul">
                                                                    <TD width="36%">&nbsp;</TD>
                                                                    <TD width="22%">1 de <%=HerramientasFecha.nombreMes[HerramientasFecha.obtenMes(fechaSeleccionada)]%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
                                                                    <TD width="19%">Del 1 de Enero del <%=HerramientasFecha.obtenAnio(fechaSeleccionada)%> al   <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
                                                                    <TD width="23%">Acumulado del <%=HerramientasFecha.convierteFechaEspanol(fechaInicioFondoDate)%> al <%=HerramientasFecha.convierteFechaEspanol(fechaSeleccionadaDate)%></TD>
                                                                </TR>
                                                                <TR class="Contenidos">
                                                                    <TD>Saldo Anterior</TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMesAnterior.getSaldoFondo())%></DIV></TD>
                                                                    <TD width="19%"> <DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoFondo()-saldoAnio.getSaldoFondo())%></DIV></TD>
                                                                    <TD width="23%"> <DIV align="center"><%=HerramientasFormato.formatoNumero(0)%></DIV></TD>
                                                                </TR>
                                                                <TR class="textoAzul">
                                                                    <TD  class="texto" colspan="4"><FONT size="2" color="#000000"><DIV align="center">Detalle de las subcuentas</DIV></FONT></TD>
                                                                </TR>
                                                                <!-- Inician aportaciones -->
                                                                <TR <%=muestraApoEmprB%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD" ><strong><%=txtAportaciones%> <%=txtEmpresaBasica%></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmprBas)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEmprA%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD" ><strong><%=txtAportaciones%> <%=txtEmpresaAdicional%></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmprAdi)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEmplB%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoBasica%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplBas)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEmplA%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoAdicional%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplAdi)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraApoEC%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoComplementaria%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplCom)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraApoECE%> class="textoAzul">
                                                                    <TD><%=txtAportaciones%> <%=txtEmpleadoComplementariaExcedida%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.apoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.apoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.apoEmplComExc)%></DIV></TD>
                                                                </TR>
                                                                <!-- Terminan aportaciones -->
                                                                <!-- Inician rendimientos -->
                                                                <TR <%=muestraIntEmprB%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong><%=txtInteres%> por <%=txtEmpresaBasica%></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmprBas)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmprBas)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEmprA%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong><%=txtIntereses%> por <%=txtEmpresaAdicional%></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmprAdi)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmprAdi)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEmplB%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoBasica%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplBas)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplBas)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEmplA%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoAdicional%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplAdi)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplAdi)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraIntEC%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoComplementaria%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplCom)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplCom)%></DIV></TD>
                                                                </TR>
                                                                <TR <%=muestraIntECE%> class="textoAzul">
                                                                    <TD><%=txtIntereses%> por <%=txtEmpleadoComplementariaExcedida%></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.intApoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.intApoEmplComExc)%></DIV></TD>
                                                                    <TD><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.intApoEmplComExc)%></DIV></TD>
                                                                </TR>
                                                                <!-- Terminan rendimientos -->
                                                                <!-- Inician movimientos en tránsito
                                                                <TR class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong>Mov. en Tránsito</strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%//=HerramientasFormato.formatoNumero(saldoMes.transito+saldoMesLiq.transito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%//=HerramientasFormato.formatoNumero(saldoAnio.transito+saldoAnioLiq.transito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%//=HerramientasFormato.formatoNumero(saldoAcumulado.transito+saldoAcumuladoLiq.transito)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong>Int. Mov. Tránsito</strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%//=HerramientasFormato.formatoNumero(saldoMes.intTransito+saldoMesLiq.intTransito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%//=HerramientasFormato.formatoNumero(saldoAnio.intTransito+saldoAnioLiq.intTransito)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%//=HerramientasFormato.formatoNumero(saldoAcumulado.intTransito+saldoAcumuladoLiq.intTransito)%></DIV></strong></TD>
                                                                </TR>-->
                                                                <TR <%=muestraComA%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong>Comisión por Administración</strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.comisionPorAdministracion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.comisionPorAdministracion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.comisionPorAdministracion)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraComL%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong>Comisión por Liquidación</strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.comisionPorLiquidacion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.comisionPorLiquidacion)%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.comisionPorLiquidacion)%></DIV></strong></TD>
                                                                </TR>
                                                                <TR <%=muestraLiq%> class="textoAzul">
                                                                    <TD bgcolor="#DDDDDD"><strong>Liquidación</strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoMes.getSaldoLiquidacion()+saldoMesLiq.getSaldoLiquidacion())%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAnio.getSaldoLiquidacion()+saldoAnioLiq.getSaldoLiquidacion())%></DIV></strong></TD>
                                                                    <TD bgcolor="#DDDDDD"><strong><DIV align="center"><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoLiquidacion()+saldoAcumuladoLiq.getSaldoLiquidacion())%></DIV></strong></TD>
                                                                </TR>
            							<TR <%=muestraTot%> class="Contenidos">
                        											<TD>Saldo Actual</TD>
                                    								<TD><DIV align="center"><strong><%=HerramientasFormato.formatoNumero(saldoMes.getSaldoFondo())%></strong></DIV></TD>
                                                					<TD width="19%"> <DIV align="center"><strong><%=HerramientasFormato.formatoNumero(saldoAnio.getSaldoFondo())%></strong></DIV></TD>
                                                            		<TD width="23%"> <DIV align="center"><strong><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoFondo())%></strong></DIV></TD>
                                                                </TR>
                                                                <TR>
                                                                    <TD bgcolor="#DDDDDD" colspan="6" class="Nota"><FONT color="#7A7A78"><strong>NOTA:</strong></FONT>
                                                                    La Informaci&oacute;n desplegada no tiene validez oficial
                                                                    ni confiere derecho alguno al trabajador; se muestra &uacute;nicamente para
                                                                    fines informativos, sujeta a las reglas del Plan de Pensiones y
                                                                    lineamientos fiscales correspondientes.</TD>
                                                                </TR>
                                                            </TABLE>
                                                        </TD>
                                                    </TR>
                                                </TABLE>
                                            </TD>
                                            <TD width="13%" valign="top">
                                                <TABLE width="98%" border="0" align="right" cellpadding="0" cellspacing="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                    <TR>
                                                        <TD align="center">
                                                            <TABLE width="98%" border="1" cellspacing="2" cellpadding="2" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                                <TR>
                                                                    <TD height="42" valign="middle" bgcolor="#FFFFFF"><DIV align="center">
                                                                        <TABLE width="100%" border="1" cellspacing="1" cellpadding="0" bordercolordark="#012A56" bordercolorlight="#D6D5BE">
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center">Fecha de Inicio del Fondo:</DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center"><FONT color="#7A7A78"><%=HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)%></FONT></DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center">Saldo Total:</DIV></TD>
                                                                            </TR>
                                                                            <TR class="textoAzul">
                                                                                <TD><DIV align="center"><FONT color="#7A7A78"><%=HerramientasFormato.formatoNumero(saldoAcumulado.getSaldoFondo())%></FONT></DIV></TD>
                                                                            </TR>
                                                                        </TABLE></DIV>
                                                                    </TD>
                                                                </TR>
                                                            </TABLE>
                                                            <br>
                                                            <div id="panel" style ="display: block" align="center">
                                                                <input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();">
                                                            </div>
                                                            <DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV>
                                                        </TD>
                                                    </TR>
                                                </TABLE>
                                            </TD>
                                        </TR>
                                    </TABLE>
                                </TD>
                            </TR>
                        </TABLE>
                    </TD>
                </TR>
            </TABLE>
        </TD>
    </TR>
</TABLE>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 61, 1, objGrupo.getIdGrupo(), hi, plan);
}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
