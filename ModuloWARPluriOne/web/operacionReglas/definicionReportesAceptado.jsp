<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
int PARAMETROSSECCIONLIQUIDADOS=3;
String opcionesReporte = "";
String mensajeParametros = "";
String textoReporteF1 = request.getParameter("textoReporteF1");
String numeroEmpleado = request.getParameter("numeroEmpleado");
String periodoReporte = request.getParameter("periodoReporte");
String datoParaDigitoVerificador = request.getParameter("datoParaDigitoVerificador");
String numReferencias = request.getParameter("numReferencias");
String comentariosResumenEsatdoCuenta=request.getParameter("comentariosResumenEsatdoCuenta");
String campoSaldoDisponible=request.getParameter("campoSaldoDisponible");
String LiquidadoInteresesAjuste =request.getParameter("LiquidadoInteresesAjuste");
String FechaLiquidacion=request.getParameter("FechaLiquidacion");
String fechaFinDia=request.getParameter("fechaFinDia");
String paginadoRep=request.getParameter("paginadoRep");
String mostrarReporteAcumulados=request.getParameter("mostrarReporteAcumulados");
String mostrarReportePrestamosSolicitados=request.getParameter("mostrarReportePrestamosSolicitados");
String mostrarReportePrepagos=request.getParameter("mostrarReportePrepagos");
String mostrarAceptacion = request.getParameter("mostrarAceptacion");
String mostrarValidacion = request.getParameter("mostrarValidacion");
String mostrarDescargaReportes = request.getParameter("mostrarDescargaReportes");
String textoAceptacion = request.getParameter("elm1");
String mostrarSubtotales = request.getParameter("mostrarSubtotales");
String mostrarReportePrestamos = request.getParameter("mostrarReportePrestamos");
String mostrarContadorEmpleados = request.getParameter("mostrarContadorEmpleados");
String mostrarCifrasControl = request.getParameter("mostrarCifrasControl");
String layoutConComision = request.getParameter("layoutConComision");
String cargoDispersion = request.getParameter("cargoDispersion");
String nombreReporteFiniquito = request.getParameter("nombreReporteFiniquito");
String leyendaAportacionNoPermanente = request.getParameter("leyendaAportacionNoPermanente");
String mostrarFondoDeContingencia = request.getParameter("mostrarFondoDeContingencia");
String mostrarPorcentajeInversion = request.getParameter("mostrarPorcentajeInversion");
String etiquetaCuentaVirtual = request.getParameter("etiquetaCuentaVirtual");
String etiquetaComisionPorAdministracion = request.getParameter("comisionPorAdministracion");
String etiquetaComision2 = request.getParameter("comision2");
String etiquetaComision3 = request.getParameter("comision3");
String etiquetaComision4 = request.getParameter("comision4");
String etiquetaComision5 = request.getParameter("comision5");
String msgDisp=request.getParameter("msgDisp");
String hrInicioDisp=request.getParameter("hrInicioDisp");
String hrFinDisp=request.getParameter("hrFinDisp");
String montoMenosComision = request.getParameter("montoMenosComision");
String comentariosEstadoDeCuenta = request.getParameter("comentariosEstadoDeCuenta");
String mesesAcumulados = request.getParameter("mesesAcumulados");
String mostrarPorcentajePrestamo = request.getParameter("mostrarPorcentajePrestamo");
String mostrarNombreEmpresa = request.getParameter("mostrarNombreEmpresa");
String mostrarElCronograma = request.getParameter("mostrarElCronograma");
String mostrarPorcentajeInversionPart = request.getParameter("mostrarPorcentajeInversionPart");
String mostrarDietzSimple = request.getParameter("mostrarDietzSimple");
String estadoCtaReal = request.getParameter("estadoCtaReal");
String mostrarSaldoDisponible = request.getParameter("mostrarSaldoDisponible");
String param215 = request.getParameter("param215");
String mostrarSaldoComision = request.getParameter("mostrarSaldoComision");
String formaPago1 = request.getParameter("formaPago1");
String formaPago2 = request.getParameter("formaPago2");
String formaPago3 = request.getParameter("formaPago3");

String param195 = request.getParameter("param195");
String param196 = request.getParameter("param196");
String param197 = request.getParameter("param197");
String param198 = request.getParameter("param198");
String param200 = request.getParameter("param200");
String param214 = request.getParameter("param214");
String param201 = request.getParameter("param201");
String param213 = request.getParameter("formatosCliente");

String programaInversion = request.getParameter("programaInversion");

String saldosIniciales = request.getParameter("saldosIniciales");
String saldosFinales = request.getParameter("saldosFinales");
String saldoDisponibleAPrestar = request.getParameter("saldoDisponibleAPrestar");

String montrarFirmaCartaDispersion = request.getParameter("montrarFirmaCartaDispersion");

String confidencialidad = "Si";
if ( request.getParameter("confidencialidad")!=null){
    confidencialidad=request.getParameter("confidencialidad");
}

String tipoCalculadora = "0";
if ( request.getParameter("tipoCalculadora")!=null){
    tipoCalculadora=request.getParameter("tipoCalculadora");
    }

//jorge
String nombresSeleccionado=request.getParameter("nombreSeleccionado");

String listanombres[] = request.getParameterValues("text");
String listanombresPromotor[] = request.getParameterValues("textPromotor");
String listanombresAnalista[] = request.getParameterValues("textAnalista");

String tamReporte=request.getParameter("tamReporte");
StringBuffer parametroNombresDispersion=new StringBuffer();
StringBuffer parametroNombresPromotor=new StringBuffer();
StringBuffer parametroNombresAnalista=new StringBuffer();

if(listanombres!=null){
	for(int i=0;i<listanombres.length;i++){
		parametroNombresDispersion.append(listanombres[i]);
		if(i<listanombres.length-1){
			parametroNombresDispersion.append(",");
		}
	}
}
if(listanombresPromotor!=null){
	for(int i=0;i<listanombresPromotor.length;i++){
		parametroNombresPromotor.append(listanombresPromotor[i]);
		if(i<listanombresPromotor.length-1){
			parametroNombresPromotor.append(",");
		}
	}
}

if(listanombresAnalista!=null){
	for(int i=0;i<listanombresAnalista.length;i++){
		parametroNombresAnalista.append(listanombresAnalista[i]);
		if(i<listanombresAnalista.length-1){
			parametroNombresAnalista.append(",");
		}
	}
}
/* Agregado por Carlos Olaguibert el 11/06/2008 para texto de Carta de bienvenida */
String cartaDeBienvenida[] = new String[3];
cartaDeBienvenida[0] = request.getParameter("cartaDeBienvenidaTexto1");
cartaDeBienvenida[1] = request.getParameter("cartaDeBienvenidaTexto2");
cartaDeBienvenida[2] = request.getParameter("cartaDeBienvenidaCuerpo");
for(int i = 0;i < cartaDeBienvenida.length ;i++)
   if(cartaDeBienvenida[i] == null)
      cartaDeBienvenida[i] = "";
/*******************************************************************************/

//jorge
//Parametrizando la clasificacion de los participantes
String conClasificacion="";
if (request.getParameter("conClasificacion")==null) {
    conClasificacion="No";
    } else {
     conClasificacion=request.getParameter("conClasificacion");
    }

StringBuffer clasificacionSegmentos = new StringBuffer("00000");
if(!conClasificacion.equals("No")){
	if(request.getParameter("secRegion")!=null)
		clasificacionSegmentos.replace(0, 1, "1");
	if(request.getParameter("secSucursal")!=null)
		clasificacionSegmentos.replace(1, 2, "1");
	if(request.getParameter("secNomina")!=null)
		clasificacionSegmentos.replace(2, 3, "1");
	if(request.getParameter("secContrato")!=null)
		clasificacionSegmentos.replace(3, 4, "1");
	if(request.getParameter("secParticipante")!=null)
		clasificacionSegmentos.replace(4, 5, "1");
        if(request.getParameter("seccion6")!=null)
		clasificacionSegmentos.replace(5, 6, "1");
	conClasificacion += clasificacionSegmentos.toString();
}


if((numeroEmpleado == null) || (numeroEmpleado.equals(""))){
	numeroEmpleado = "claveParticipante";
}
if((periodoReporte == null) || (periodoReporte.equals(""))){
	 periodoReporte = "Mensual";
}
if((datoParaDigitoVerificador == null) || (datoParaDigitoVerificador.equals(""))){
	 datoParaDigitoVerificador = "claveParticipante";
}
if((numReferencias == null) || (numReferencias.equals(""))){
	 numReferencias = "1";
}
String firma = request.getParameter("firma");
if( !("Si").equalsIgnoreCase(firma) )
     firma = "No";

String periodos = request.getParameter("periodos");
if( !("Si").equalsIgnoreCase(periodos) )
     periodos = "No";
//opcionesReporte += "1";//Liquidacion
//mensajeParametros = new NegParametros().modificaGrupoPorSeccion(objGrupo.getIdGrupo(),11,opcionesReporte,textoReporteF1,numeroEmpleado, periodoReporte,datoParaDigitoVerificador);

Vector tiposDeMovimientos = null;
try{
	tiposDeMovimientos = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimientos(plan);
}catch(Exception e){
	e.printStackTrace();
}


if((numeroEmpleado == null) || (numeroEmpleado.equals("")))
	numeroEmpleado = "claveParticipante";

/*if(plan.equals("1")){
	for (int i=0; i<=22; i++){*/
	for (int i=0; i<=sis.neg.NegConstantes.COLUMNAS_REPORTE+PARAMETROSSECCIONLIQUIDADOS; i++){
		if(request.getParameter("lista"+i)!=null){
			opcionesReporte += request.getParameter("lista"+i);
		}else{
			opcionesReporte += "0";
		}
	}

            /*Agregando el parámetro 154*/
            String textoEncabezadoReporte = "Aportación,Interés,Aportaciones,Intereses,Empresa,Empleado,Básica,Adicional,Complementaria,Complementaria Excedida";
            if (plan.equals("2")) {
                try {
                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String[] encabezadoReporte = ((String) parametros.get("154")).split(",");
                    textoEncabezadoReporte = "";
                    for (int i = 0; i < encabezadoReporte.length; i++) {
                        textoEncabezadoReporte += request.getParameter("enc"+i).replaceAll(",", ";") + ",";
                    }
                } catch (Exception e) {
                    System.out.println("Desde definicionReportesAceptado.jsp hay una excepcion >>" + e.getMessage());
                }
            }
	mensajeParametros = new NegParametros().modificaGrupoPorSeccion(objGrupo.getIdGrupo(),11,opcionesReporte,comentariosResumenEsatdoCuenta,textoReporteF1,numeroEmpleado,periodoReporte,datoParaDigitoVerificador,numReferencias,tipoCalculadora,fechaFinDia,conClasificacion,paginadoRep,parametroNombresDispersion.toString(),parametroNombresPromotor.toString(),tamReporte,cartaDeBienvenida,firma,periodos,mostrarReporteAcumulados,mostrarReportePrestamosSolicitados,mostrarReportePrepagos,mostrarAceptacion,mostrarValidacion,mostrarDescargaReportes,textoAceptacion,mostrarSubtotales,mostrarReportePrestamos,mostrarContadorEmpleados,mostrarCifrasControl,layoutConComision,cargoDispersion,nombreReporteFiniquito,parametroNombresAnalista.toString(),leyendaAportacionNoPermanente,mostrarFondoDeContingencia,textoEncabezadoReporte,mostrarPorcentajeInversion,etiquetaCuentaVirtual,msgDisp,hrInicioDisp,hrFinDisp,montoMenosComision, confidencialidad,comentariosEstadoDeCuenta,mesesAcumulados,mostrarPorcentajePrestamo,mostrarNombreEmpresa,mostrarElCronograma,mostrarPorcentajeInversionPart,mostrarDietzSimple,estadoCtaReal,mostrarSaldoDisponible,mostrarSaldoComision,saldosIniciales,saldosFinales,saldoDisponibleAPrestar,montrarFirmaCartaDispersion,formaPago1,formaPago2,formaPago3,param195,param196,param197,param198,param200,param201,programaInversion,etiquetaComisionPorAdministracion,etiquetaComision2,etiquetaComision3,etiquetaComision4,etiquetaComision5,param213,param214,param215);

if(mensajeParametros == null){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR PARAMETROS DE REPORTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionReglas/menuReglas.jsp"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>