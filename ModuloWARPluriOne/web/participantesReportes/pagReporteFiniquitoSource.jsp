<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*,sis.dat.*" session="true" %>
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

	if (nombreSolectron==null) {nombreSolectron="";} else{
		nombreSolectron=nombreSolectron.trim();
		nombreSolectron=nombreSolectron.toUpperCase();
	}
        ObjSaldosMovimientosFA osmfaInicio = new ObjSaldosMovimientosFA();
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
        
        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

	ObjParticipante objParticipante = ejbParticipantes.buscaParticipante(idParticipante);
	if(objParticipante!=null){
	long hi=new Date().getTime();
	int valorColspan = 1;

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	String comentario=(String)parametros.get("91");

        String tipoArchivoAportacion = (String)parametros.get("59");
        boolean esCajaFlex = tipoArchivoAportacion.equals("3");

        boolean sePublicanExt = false;
        if(tipoUsuario==3 || tipoUsuario==4){
             if(((String)parametros.get("164")).equals("No")){//Si no hay confidencialidad
                sePublicanExt=true;
             }
        }else{
            sePublicanExt=true;
        }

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
                // Hecho por Ariel
        valoresReporte = "1111111111011111011111111111111111111100111111111111110000111";
        valoresReporte = "1111111111011111011111111111111111111100111111111111110000111111";
        valoresReporte = "1111111111011111011111111111111111111100111111111111110000111";
        valoresReporte = "111111111111110111111111111111110001100111111000000000000000000";

	long fechaSeleccionada=0;

    String ifparticipante=(String)request.getParameter("esParticipante");
	if(ifparticipante==null){
	ifparticipante="false";
	}
	if(!sePublicanExt|ifparticipante.equals("true")){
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

		

                long fechaInicioFondoTemp = sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3))),0).getTime() ;
		Date fechaInicioFondoDate = new Date(fechaInicioFondoTemp);


		ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);

		int est = objCuenta.getEstatus();

		String estatus = "";
		if(est==1){ estatus = "Activo"; }
		else if(est==2){ estatus = "No aportó"; }
		else if(est==3){ estatus = "Liquidado"; }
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
		System.out.println("fecha seleccionada -- "+new Date(fechaSeleccionada));
                 fechaSeleccionada = new Date().getTime();
                int numeroMeses = HerramientasFecha.calculaNumeroMeses(fechaInicioFondoDate,new Date(fechaSeleccionada));

		Vector periodos = new Vector();
                Vector periodos2 = new Vector();

		for (int i=0; i<=numeroMeses; i++)
		{
			ObjPeriodo objPeriodo = new ObjPeriodo();

                        if(i==0){
                            objPeriodo.setFechaInicio(HerramientasFecha.obtenInicioDia(fechaInicioFondoDate.getTime()));
                        }else{
                            objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
                        }

			//objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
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


                fechaInicioFondoTemp = sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3))),0).getTime() ;
		fechaInicioFondoDate = new java.util.Date(fechaInicioFondoTemp);

                for (int i=0; i<=numeroMeses; i++)
		{
			ObjPeriodo objPeriodo = new ObjPeriodo();

                            objPeriodo.setFechaInicio(fechaInicioFondoDate.getTime());


			//objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
			if(i==numeroMeses)
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(fechaSeleccionada));
			}
			else
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
			}
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate)+ " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
			periodos2.addElement(objPeriodo);
			fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
		}

		Hashtable totalesPorPeriodo = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos,idParticipante,tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),objParticipante.getIdStatus());
                Hashtable totalesPorPeriodo2 = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos2,idParticipante,tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),objParticipante.getIdStatus());
		ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)totalesPorPeriodo.get("totalesAcumulados");
                ObjSaldosMovimientosFA osmfaST2	= (ObjSaldosMovimientosFA)totalesPorPeriodo2.get("totalesAcumulados");
		Vector saldosPeriodos						= (Vector)totalesPorPeriodo.get("saldosPeriodos");
		String movimientosExistentes				= (String)totalesPorPeriodo.get("movimientosExistentes");




                //Para obtener el rendimiento
                long fechaPrimerMovimiento = sis.neg.HerramientasFecha.obtenInicioDia(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMinimaFechaMovimientos(objParticipante.getIdGrupo(),plan));



                //Para los movimientos informativos
                Hashtable totalesPorPeriodoInfo     = null;
                ObjSaldosMovimientosFA osmfaSTInfo  = null;
                Vector saldosPeriodosInfo           = null;
                int numeroMesesInfo = HerramientasFecha.calculaNumeroMeses(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3))),new Date(Long.parseLong((String)parametros.get("166"))));
                Vector periodosInfo = new Vector();

                if(((String)parametros.get("165")).equals("Si")){
		
                Date fechaOrigen = sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 3))),-1);

		for (int i=0; i<=numeroMesesInfo; i++)
		{
			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaOrigen).getTime());
			if(i==numeroMeses)
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(Long.parseLong((String)parametros.get("166"))));
			}
			else
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaOrigen).getTime());
			}
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaOrigen)+ " " + HerramientasFecha.obtenAnio(fechaOrigen.getTime()));
			periodosInfo.addElement(objPeriodo);
			fechaOrigen = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaOrigen);
		}

                totalesPorPeriodoInfo   = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2Info(periodosInfo,idParticipante,tipoUsuario,objCuenta,valoresReporte,parametros,plan,objParticipante.getIdGrupo(),objParticipante.getIdStatus());
                osmfaSTInfo             = (ObjSaldosMovimientosFA)totalesPorPeriodoInfo.get("totalesAcumulados");
		saldosPeriodosInfo      = (Vector)totalesPorPeriodoInfo.get("saldosPeriodos");
                }
                //Fin Para los movimientos informativos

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

                String nombreEmpresa=new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtieneNombreEmpresa(objParticipante.getIdGrupo());

String saldoDelPlan = "";
String textoRecuadro = "";
if(plan.equals("3")){
	saldoDelPlan = " de la Caja de Ahorro";
	textoRecuadro = " de la Caja";
	if (esCajaFlex){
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
if(!sePublicanExt || esParticipante.equals("true")){
	textoSaldo = "Saldo Disponible";
}else{
	textoSaldo = "Saldo Neto";
}

String paramClasificacion = (String)parametros.get("93");
String clasificacionActual =" ";
	if(!"No".equals(paramClasificacion)){
                String cadenaClasificacion="";
                Hashtable hashClasificacion = new Hashtable();
                ////////////////////////////
                if(((String)parametros.get("185")).equals("Si")){
                //Numero de segmentos
                String segmentosS = "";
                int numeroSegmentosS = 0;

                if(!parametros.get("93").equals("No")){
                    segmentosS = (String)parametros.get("93");
                    for(int g=0; g<segmentosS.length(); g++){
                        if(segmentosS.charAt(g) == '1'){
                            numeroSegmentosS++;
                        }
                    }
                }
                hashClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfaST,paramClasificacion,objParticipante.getIdGrupo(),parametros,numeroSegmentosS);
                cadenaClasificacion = (String)hashClasificacion.get("msgSegmento");
                }else{
                    cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfaST,paramClasificacion);
                }
		if(!cadenaClasificacion.equals("")){
		clasificacionActual += cadenaClasificacion;
	}
	}

    Hashtable parametrosEtiquetas = null;

    Hashtable resultadoPeriodos3 = new sis.neg.NegReporteFiniquito().obtenerPeriodosReporte((String)parametros.get("70"), fechaPrimerMovimiento, fechaSeleccionada);
    Hashtable resultadoPeriodosNormal = new sis.neg.NegReporteFiniquito().obtenerPeriodosReporteNormal((String)parametros.get("70"), fechaPrimerMovimiento, fechaSeleccionada);

    Vector periodos3 = (Vector)resultadoPeriodos3.get("VectorPeriodos");
    String cadFechaInicio3 = (String)resultadoPeriodos3.get("cadFechaInicio");
    String cadFechaFin3 = (String)resultadoPeriodos3.get("cadFechaFin");

    String cadFechaInicioNormal = (String)resultadoPeriodosNormal.get("cadFechaInicio");
    String cadFechaFinNormal = (String)resultadoPeriodosNormal.get("cadFechaFin");

    String rendimiento = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenerRendimientoParticipante(objParticipante.getIdGrupo(), objCuenta.getIdCuenta(), cadFechaInicioNormal, cadFechaFinNormal);
    double valorRendimiento = 0;

    ObjSaldosMovimientosFA objSR = (ObjSaldosMovimientosFA) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipanteFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo());
    double saldoRecuadro = objSR.getSaldoTot();

    /*Si la empresa liquida sin intereses*/
    if(((String)(parametros.get("25"))).equals("No")){
        saldoRecuadro = objSR.getSaldoSinIntereses() ;
    }

            double porcentajeIntTot = 0;

    StringTokenizer lineaPartida = null;
    if(null!=rendimiento){
        lineaPartida = new StringTokenizer(rendimiento, ",");
    }

    Vector reporteDeRendimientos = new Vector();

DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
if(((String)parametros.get("59")).equals("6")){
    datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
}

if(((String)parametros.get("59")).equals("4"))
{
%>
<%@ include file="../participantesReportes/pagReporteFiniquitoSourceFonac.jsp" %>
<%}
else{%>
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>Estado de Cuenta Individual</title>
<script type="text/javascript">

    function muestraDetalleRendimiento(){
        window.open('../operacionReportes/detalleRendimientos.jsp','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=950, height=400 , left=10,top=10');
    }

</script>
<style type="text/css">
    a:link{ color: #EEC900; text-decoration: none}
    a:active{ color: #000000; text-decoration: none}
    a:visited{ color: #EEC900; text-decoration: none}
    a:hover{ color: #EEC900; text-decoration: underline}
</style>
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
<!-- Favicon -->
  <link href="http://www2.monex.com.mx/favicon.ico" rel="icon" type="image/png">
  <link rel="shortcut icon" href="http://www2.monex.com.mx/favicon.ico" />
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
                            <%if(((String)parametros.get("173")).equals("Si")){%><%=nombreEmpresa%><%}%><br>

			<%if(!sePublicanExt | esParticipante.equals("true")){%>
			Estado de Cuenta Individual<br>
			<%}else{%>
			Estado de Cuenta Individual<br>
			<%}%>
			<%=textoPlan%><br>
			<%=objParticipante.getNombre()%>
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
									<td width="62%" class="imprimir_movimientos_negrita">N&uacute;mero de empleado:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=objParticipante.getRfc()%></td>
								</tr>
								<tr>
									<td width="62%" class="imprimir_movimientos_negrita">Estatus:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=estatus%></td>
								</tr>
								<tr>
									<td width="62%" class="imprimir_movimientos_negrita">Fecha de inicio <%=textoRecuadro%>:</td>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("3")))%></td>
								</tr>
                                                                
                                                                <%if(((String)parametros.get("59")).equals("6")){%>
                                                                <tr>
                                                                    <td width="62%" class="imprimir_movimientos_negrita">Programa de inversión:</td>
                                                                    <td width="38%" align="right" class="imprimir_movimientos_negrita"><%=(String)parametros.get("211")%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td width="62%" class="imprimir_movimientos_negrita">Tipo de plan:</td>
                                                                    <td width="38%" align="right" class="imprimir_movimientos_negrita"><%=datInformacionParticipante.getTipoDePlan()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td width="62%" class="imprimir_movimientos_negrita">Contrato:</td>
                                                                    <td width="38%" align="right" class="imprimir_movimientos_negrita"><%=datInformacionParticipante.getContrato()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td width="62%" class="imprimir_movimientos_negrita">Año de maduración:</td>
                                                                    <td width="38%" align="right" class="imprimir_movimientos_negrita"><%=datInformacionParticipante.getAnioDeMaduracion()%></td>
                                                                </tr>
                                                                <%}%>
								<tr>
									<%if(!sePublicanExt  || esParticipante.equals("true")){%>
									<td width="62%"  class="imprimir_movimientos_negrita">Saldo Disponible:</td>
									<%}else{%>
									<td width="62%" class="imprimir_movimientos_negrita">Saldo Neto:</td>
									<%}%>
									<%if(est==1 || est==312){%>
									<td width="38%" align="right" class="imprimir_movimientos_negrita"><%=df.format(saldoRecuadro)%></td>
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

/*APORTACIONES*/
if(valoresReporte.charAt(0)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(2)=='1') {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(4)=='1') {colSpanApo++;colSpanIngresos++;}
if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))) {colSpanApo++;colSpanIngresos++;}
if(valoresReporte.charAt(6)=='1') {colSpanApo++;colSpanIngresos++;}

/*INTERESES*/
if(valoresReporte.charAt(1)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(3)=='1') {colSpanInt++;colSpanIngresos++;}
if(valoresReporte.charAt(5)=='1') {colSpanInt++;colSpanIngresos++;}
if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))) {colSpanInt++;colSpanIngresos++;}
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

if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))) {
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
	if((esCajaFlex && valoresReporte.charAt(32)=='1' && sePublicanExt)|((valoresReporte.charAt(32)=='1')&&plan.equals("4"))) {colSpanRet++;colSpanEgresos++;}
	if(valoresReporte.charAt(16)=='1') {colSpanRet++;colSpanEgresos++;}
        
        if(valoresReporte.charAt(47)=='1') {colSpanRet++;colSpanEgresos++;}
        if(valoresReporte.charAt(48)=='1') {colSpanRet++;colSpanEgresos++;}
        if(valoresReporte.charAt(49)=='1') {colSpanRet++;colSpanEgresos++;}
        if(valoresReporte.charAt(50)=='1') {colSpanRet++;colSpanEgresos++;}
        if(valoresReporte.charAt(51)=='1') {colSpanRet++;colSpanEgresos++;}
        if(valoresReporte.charAt(52)=='1') {colSpanRet++;colSpanEgresos++;}
        if(valoresReporte.charAt(53)=='1') {colSpanRet++;colSpanEgresos++;}

	//System.out.println("colSpanComisxiones:" + colSpanComisiones);

	/*TRANSITO*/
	if(valoresReporte.charAt(17)=='1') {colSpanMovs++;colSpanEgresos++;}
	if(valoresReporte.charAt(18)=='1') {colSpanMovs++;colSpanEgresos++;}

        //Si el participante es liquidado, se contempla mostrar la columna Liquidación
        if(!(est==1 | est ==2)){
            colSpanEgresos++;
        }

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
                
                <%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
		<td rowspan="4" align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=textoSaldo%></td>
                <%}%>
                <%if( (((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2"))  & ((String)parametros.get("178")).equals("Si")){%>
                <td rowspan="4" align="center"  bgcolor="#1369A2" class="imprimir_titulos">PORCENTAJE DE INVERSION</td>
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
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">PRESTAMOS</td>
                    <%} else {%>
                        <td colspan="<%=colSpanPre-1%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">PRESTAMOS</td>
                    <%}%>
                <%

	}if(colSpanComisiones>0){%>
            <%if(((String)(parametros.get("199"))).equals("No")){%>
                <td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">COMISIONES</td>
            <%} else {%>
                <td colspan="<%=colSpanComisiones+1%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">COMISIONES</td>
            <%}%>
        <%}if(colSpanPrimas>0){%>
	<td colspan="<%=colSpanPrimas%>" rowspan="3" bgcolor="#1369A2" align="center" class="imprimir_titulos" >PRIMA SEGURO DE VIDA</td>
	<%}if(colSpanRet>0){%>
	<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">RETIROS</td>
	<%}%>
	<%if(colSpanMovs>0){%>
	<td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
	<%}if(!(est==1 | est ==2)){%>
        <td rowspan="3"  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >LIQUIDACION</td>
	<%}if(colSpanEgresos>=1){%>
	<td rowspan="3"  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >SALDO FINAL <br>EGRESOS</td>
	<%}valorColspan++;valorColspan++; %>
	</tr>
	<tr>
	<%
	String ap1=" Empresa";
	String ap2=" Empleado";
	String ap3=" Voluntaria";
    String ap4=" Extraordinaria";
	if((plan.equals("3") & esCajaFlex) | plan.equals("4")){
                  parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

                  ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
                  ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
                  ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
	}

	String ret1=" Empresa";
	String ret2=" Empleado";
	String ret3=" Voluntaria";
    String ret4=" Extraordinaria";
	if((plan.equals("3") & esCajaFlex)|plan.equals("4")){
		ret1=ret1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
		ret2=ret2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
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
		<%valorColspan++; }if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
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
		<%valorColspan++; } if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))){%>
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
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión de Préstamo</td>
                    <%}%>
		<%valorColspan++; } if(valoresReporte.charAt(11)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Capital</td>
		<%valorColspan++; } if(valoresReporte.charAt(12)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Intereses</td>
		<%valorColspan++; } if(valoresReporte.charAt(13)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total Pagos</td>
		<%valorColspan++; } if(valoresReporte.charAt(25)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; } if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depósito <%=(String)parametrosEtiquetas.get("1026")%></td>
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
		<%valorColspan++; } if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Préstamo</td>
                    <%}%>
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
		<%valorColspan++; }if(valoresReporte.charAt(32)=='1' & sePublicanExt){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ret4%></td>
		<%valorColspan++; }
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap1%></td>
		<%valorColspan++; } if(valoresReporte.charAt(48)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap2%></td>
		<%valorColspan++; } if(valoresReporte.charAt(49)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap3%></td>
		<%valorColspan++; } if(valoresReporte.charAt(50)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Pago Excedido</td>
		<%valorColspan++; } if(valoresReporte.charAt(51)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Pr&eacute;stamos</td>
		<%valorColspan++; } if(valoresReporte.charAt(52)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Liquidaci&oacute;n</td>
		<%valorColspan++; } if(valoresReporte.charAt(53)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td>
		<%valorColspan++; }
                

                if(valoresReporte.charAt(16)=='1'){%>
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
		</td>
	</tr>
    <% } %>
	<%String color="";
	boolean verificaPrimerMes = false;
	double verificaSaldo = 0.0;
    if(("Si").equalsIgnoreCase((String)parametros.get("123"))){
%>
<%
if(((String)parametros.get("165")).equals("Si")){
	for(int i=0;i<periodosInfo.size();i++)
	{
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodosInfo.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodosInfo.elementAt(i);

			color="bgcolor=\"#A5A0AD\"";


		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){


		if(osmfa.getSaldo() != 0.0){
			%>
			<tr>
					<td   class="imprimir_campos" <%=color%> ><%=objPeriodo.getPeriodo()%></td>
					<%if(valoresReporte.charAt(0)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoEmpresa)%></td>
					<%}if(valoresReporte.charAt(2)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoEmpleado)%></td>
					<%}if(valoresReporte.charAt(4)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoVoluntaria)%></td>
					<%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.aportacionExtraordinaria)%></td>
					<%}if(valoresReporte.charAt(6)=='1' && sePublicanExt){%>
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
					<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
					<%}%>
					<%if(esCajaFlex && valoresReporte.charAt(7)=='1' && sePublicanExt){%>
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
					<%}%>
                                        <td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoTotalDelFondo + osmfa.getTotalRecibido())%></td>
					<%if(valoresReporte.charAt(8)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prestamo)%></td>
					<%}if(valoresReporte.charAt(9)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intPrestamo)%></td>
					<%}if(valoresReporte.charAt(10)=='1'){%>
                                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision)%></td>
                                            <%}%>
					<%}if(valoresReporte.charAt(11)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoCapital)%></td>
					<%}if(valoresReporte.charAt(12)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoIntereses)%></td>
					<%}if(valoresReporte.charAt(13)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrepago())%></td>
					<%} if(valoresReporte.charAt(25)=='1'){%>
                                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos())%></td>
                                            <%} else {%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                                            <%}%>
					<%} if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))){%>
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
                                        <%}if(valoresReporte.charAt(10)=='1'){%>
                                            <%if(((String)(parametros.get("199"))).equals("Si")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision)%></td>
                                            <%}%>
					<%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
                                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoComisiones())%></td>
                                            <%} else {%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                                            <%}%>
                                        <%}
					if(valoresReporte.charAt(34)=='1' & esCajaFlex){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionSeguro)%></td>
					<%} if(valoresReporte.charAt(14)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroEmpresa)%></td>
					<%}if(valoresReporte.charAt(15)=='1'){%>
					<td align="center"   class="imprimir_campos" <%=color%>><%=df.format(osmfa.retiroParticipante)%></td>
					<%}if(valoresReporte.charAt(22)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroParticipanteVol)%></td>
					<%}if(valoresReporte.charAt(43)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPagoExcedido)%></td>
					<%}if((esCajaFlex && valoresReporte.charAt(32)=='1' && sePublicanExt)|((valoresReporte.charAt(32)=='1')&&plan.equals("4"))){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroExtraordinarias)%></td>
					<%}
                                        
                                        if(valoresReporte.charAt(47)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpresa)%></td>
					<%}if(valoresReporte.charAt(48)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleado)%></td>
					<%}if(valoresReporte.charAt(49)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleadoVol)%></td>
					<%}if(valoresReporte.charAt(50)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntPagoExcedido)%></td>
					<%}if(valoresReporte.charAt(51)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXPres)%></td>
					<%}if(valoresReporte.charAt(52)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXLiq)%></td>
					<%}if(valoresReporte.charAt(53)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPremioAlAhorro)%></td>
					<%}

                                        if(valoresReporte.charAt(16)=='1' && sePublicanExt){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoRetiro())%></td>
					<%}else if(valoresReporte.charAt(16)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoRetiro())%></td>
					<%}if(valoresReporte.charAt(17)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.movTransito)%></td>
					<%}if(valoresReporte.charAt(18)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intMovTransito)%></td>
					<%}if(!(est==1 | est ==2)){%>
                                        <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.liquidacion)%></td>
                                        <%}
                                        if(colSpanEgresos>=1 && sePublicanExt){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoALiquidar)%></td>
					<%}else if(colSpanEgresos>=1){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
					<%}%>
					<%}%>
                                        <%if(valoresReporte.charAt(40)=='1'){%>
                                        <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.saldoALiquidar)%></td>
                                        <%}%>

                                    </tr>
<%}}}%>

        <%

        if(((String)(parametros.get("187"))).equals("Si")){
            long fechaAjustada = sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong((String)parametros.get("3"))),-1).getTime();
            osmfaInicio = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaAjustada), HerramientasFecha.obtenFinDia(fechaAjustada));
        %>
        <tr><td></td></tr>
        <tr>
                <td   align="left" bgcolor="#1369A2" class="imprimir_titulos">Saldos Iniciales</td>
                <%if(valoresReporte.charAt(0)=='1'){%>
                <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.apoEmpresa)%></td>
                <%}if(valoresReporte.charAt(2)=='1'){%>
                <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.apoEmpleado)%></td>
                <%}if(valoresReporte.charAt(4)=='1'){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.apoVoluntaria)%></td>
                <%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.aportacionExtraordinaria)%></td>
                <%}if(valoresReporte.charAt(6)=='1' && sePublicanExt){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoAportaciones())%></td>
                <%}else if(valoresReporte.charAt(6)=='1'){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoAportaciones())%></td>
                <%}%>

                <% if (isSolectron){
                osmfaInicio.saldoALiquidar -= osmfaInicio.intPrestamo;
                %>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.saldoIntereses-osmfaInicio.intPrestamo)%></td>
                <%}else{%>
                
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intApoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}%>
		<%if(esCajaFlex && valoresReporte.charAt(7)=='1' && sePublicanExt){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIntereses())%></td>
		<%}else if (valoresReporte.charAt(7)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.pagoExcedido)%></td>
		<%} %>
		<%if(valoresReporte.charAt(20)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getTotalRecibido())%></td>
		<%}
		if(esCajaFlex && sePublicanExt){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIngresos())%></td>
		<%}else {%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIngresos())%></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaInicio.comision)%></td>
                    <%}%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrepago())%></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrestamos()-osmfaInicio.comision)%></td>
                    <%}%>
                <%} if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionDepositosExtr)%></td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionAdministracion)%></td>
		<%} if(valoresReporte.charAt(54)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision2)%></td>
		<%} if(valoresReporte.charAt(55)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision3)%></td>
		<%} if(valoresReporte.charAt(56)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision4)%></td>
		<%} if(valoresReporte.charAt(57)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision5)%></td>
		<%} if(valoresReporte.charAt(39)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaInicio.comisionRetiro)%></td>
		<%} if(valoresReporte.charAt(36)=='1' & esCajaFlex & !(est == 1 | est == 2)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaInicio.comisionLiquidacion)%></td>
                <%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaInicio.comision)%></td>
                    <%}%>
		<%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoComisiones()+osmfaInicio.comision)%></td>
                    <%}%>
                <%}
		if(valoresReporte.charAt(34)=='1' & esCajaFlex){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionSeguro)%></td>
		<%} if(valoresReporte.charAt(14)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(32)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}

                if(valoresReporte.charAt(16)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.saldoRetiro)%></td>
		<%}else if (valoresReporte.charAt(16)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.saldoRetiro)%></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intMovTransito)%></td>
		<%}if(!(est==1 | est ==2)){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.liquidacion)%></td>
                <%}
                if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrestamos() + osmfaInicio.comisionSeguro + osmfaInicio.getSaldoRetiro() + osmfaInicio.getSaldoComisiones())%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
	</tr>
        <tr><td></td></tr>
        <%}%>

<%ObjSaldosMovimientosFA osmfaTemporalUV = new ObjSaldosMovimientosFA();
        double acumMesAnterior = 0;
        double acumEgresosMesAnterior = 0;

        double saldoTotalDelFondoTT = 0;
        double saldoEgresosTT = 0;
        double saldoALiquidarTT = 0;

	for(int i=0;i<periodos.size();i++)
	{
		ObjPeriodo objPeriodo = new ObjPeriodo();
		objPeriodo = (ObjPeriodo)periodos.elementAt(i);

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);

                if(i==0){

                    if(osmfaInicio.getSaldoIngresos() != 0 | osmfaInicio.getSaldoEgresos() !=0 ){
                   saldoTotalDelFondoTT += osmfaInicio.getSaldoIngresos();
                   saldoEgresosTT += osmfaInicio.getSaldoEgresos();
                    }
                }

                

                saldoTotalDelFondoTT += osmfa.getSaldoIngresos();
                saldoEgresosTT += osmfa.getSaldoEgresos();
                saldoALiquidarTT = (saldoTotalDelFondoTT-saldoEgresosTT);

		if(i%2==0){
			color="bgcolor=\"#C9E0ED\"";
		}else{
			color="bgcolor=\"#FFFFFF\"";
		}

                
		verificaSaldo += osmfa.getSaldo();
		if(verificaSaldo != 0)verificaPrimerMes = true;
		if(verificaPrimerMes){

                    if(((String)parametros.get("170")).equals("Si")){
                        if((objPeriodo.getPeriodo().equals("Enero 2010") | objPeriodo.getPeriodo().equals("Febrero 2010"))){
                            osmfaTemporalUV.prestamo += osmfa.prestamo;
                            osmfaTemporalUV.intPrestamo += osmfa.intPrestamo;
                            osmfaTemporalUV.prepagoCapital += osmfa.prepagoCapital;
                            osmfaTemporalUV.prepagoIntereses += osmfa.prepagoIntereses;
                            osmfaTemporalUV.comisionDepositosExtr += osmfa.comisionDepositosExtr;
                            osmfaTemporalUV.comisionAdministracion += osmfa.comisionAdministracion;
                            osmfaTemporalUV.comision2 += osmfa.comision2;
                            osmfaTemporalUV.comision3 += osmfa.comision3;
                            osmfaTemporalUV.comision4 += osmfa.comision4;
                            osmfaTemporalUV.comision5 += osmfa.comision5;
                            osmfaTemporalUV.comisionRetiro += osmfa.comisionRetiro;
                            osmfaTemporalUV.comisionSeguro += osmfa.comisionSeguro;
                        }
                        if(objPeriodo.getPeriodo().equals("Abril 2010")){
                            osmfaTemporalUV.prestamo = 0;
                            osmfaTemporalUV.intPrestamo = 0;
                            osmfaTemporalUV.prepagoCapital = 0;
                            osmfaTemporalUV.prepagoIntereses = 0;
                            osmfaTemporalUV.comisionDepositosExtr = 0;
                            osmfaTemporalUV.comisionAdministracion = 0;
                            osmfaTemporalUV.comision2 = 0;
                            osmfaTemporalUV.comision3 = 0;
                            osmfaTemporalUV.comision4 = 0;
                            osmfaTemporalUV.comision5 = 0;
                            osmfaTemporalUV.comisionRetiro = 0;
                            osmfaTemporalUV.comisionSeguro = 0;
                            }
                    }

                    if(!(objPeriodo.getPeriodo().equals("Enero 2010") | objPeriodo.getPeriodo().equals("Febrero 2010")) & ((String)parametros.get("170")).equals("Si")  || ((String)parametros.get("170")).equals("No")){

                            

                   %>
			<tr>
					<td   class="imprimir_campos" <%=color%> ><%=objPeriodo.getPeriodo()%></td>
					<%if(valoresReporte.charAt(0)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoEmpresa)%></td>
					<%}if(valoresReporte.charAt(2)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoEmpleado)%></td>
					<%}if(valoresReporte.charAt(4)=='1'){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.apoVoluntaria)%></td>
					<%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
					<td align="center" class="imprimir_campos"  <%=color%> ><%=df.format(osmfa.aportacionExtraordinaria)%></td>
					<%}if(valoresReporte.charAt(6)=='1' && sePublicanExt){%>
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
					<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
					<%}%>
					<%if(esCajaFlex && valoresReporte.charAt(7)=='1' && sePublicanExt){%>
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
					if(i!=0){%>
					<td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(saldoTotalDelFondoTT)%></td>
					<%}else{%>
                                        <td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(saldoTotalDelFondoTT )%></td>
                                        <%}%>
					<%if(valoresReporte.charAt(8)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prestamo+osmfaTemporalUV.prestamo)%></td>
					<%}if(valoresReporte.charAt(9)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intPrestamo+osmfaTemporalUV.intPrestamo)%></td>
					<%}if(valoresReporte.charAt(10)=='1'){%>
                                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision)%></td>
                                            <%}%>
					<%}if(valoresReporte.charAt(11)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoCapital+osmfaTemporalUV.prepagoCapital)%></td>
					<%}if(valoresReporte.charAt(12)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.prepagoIntereses+osmfaTemporalUV.prepagoIntereses)%></td>
					<%}if(valoresReporte.charAt(13)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrepago() + osmfaTemporalUV.getSaldoPrepago())%></td>
					<%} if(valoresReporte.charAt(25)=='1'){%>
                                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos())%></td>
                                            <%} else {%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                                            <%}%>
					<%} if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionDepositosExtr+osmfaTemporalUV.comisionDepositosExtr)%></td>
					<%} if(valoresReporte.charAt(37)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionAdministracion+osmfaTemporalUV.comisionAdministracion)%></td>
					<%} if(valoresReporte.charAt(54)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision2+osmfaTemporalUV.comision2)%></td>
					<%} if(valoresReporte.charAt(55)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision3+osmfaTemporalUV.comision3)%></td>
					<%} if(valoresReporte.charAt(56)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision4+osmfaTemporalUV.comision4)%></td>
					<%} if(valoresReporte.charAt(57)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision5+osmfaTemporalUV.comision5)%></td>
					<%} if(valoresReporte.charAt(39)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionRetiro+osmfaTemporalUV.comisionRetiro)%></td>
					<%} if(valoresReporte.charAt(36)=='1' & !(est == 1 | est == 2)){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionLiquidacion+osmfaTemporalUV.comisionLiquidacion)%></td>
					<%}if(valoresReporte.charAt(10)=='1'){%>
                                            <%if(((String)(parametros.get("199"))).equals("Si")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comision)%></td>
                                            <%}%>
                                        <%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
                                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoComisiones())%></td>
                                            <%} else {%>
                                                <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                                            <%}%>
					<%}
					if(valoresReporte.charAt(34)=='1' & esCajaFlex){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.comisionSeguro+osmfaTemporalUV.comisionSeguro)%></td>
					<%} if(valoresReporte.charAt(14)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroEmpresa)%></td>
					<%}if(valoresReporte.charAt(15)=='1'){%>
					<td align="center"   class="imprimir_campos" <%=color%>><%=df.format(osmfa.retiroParticipante)%></td>
					<%}if(valoresReporte.charAt(22)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroParticipanteVol)%></td>
					<%}if(valoresReporte.charAt(43)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPagoExcedido)%></td>
					<%}if((esCajaFlex && valoresReporte.charAt(32)=='1' && sePublicanExt)|((valoresReporte.charAt(32)=='1')&&plan.equals("4"))){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroExtraordinarias)%></td>
					<%}
                                        
                                        if(valoresReporte.charAt(47)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpresa)%></td>
					<%}if(valoresReporte.charAt(48)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleado)%></td>
					<%}if(valoresReporte.charAt(49)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleadoVol)%></td>
					<%}if(valoresReporte.charAt(50)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntPagoExcedido)%></td>
					<%}if(valoresReporte.charAt(51)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXPres)%></td>
					<%}if(valoresReporte.charAt(52)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXLiq)%></td>
					<%}if(valoresReporte.charAt(53)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPremioAlAhorro)%></td>
					<%}

                                        if(valoresReporte.charAt(16)=='1' && sePublicanExt){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoRetiro())%></td>
					<%}else if(valoresReporte.charAt(16)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoRetiro())%></td>
					<%}if(valoresReporte.charAt(17)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.movTransito)%></td>
					<%}if(valoresReporte.charAt(18)=='1'){%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.intMovTransito)%></td>
					<%}if(!(est==1 | est ==2)){%>
                                        <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.liquidacion)%></td>
                                        <%}if(colSpanEgresos>=1){
                                            if(i!=0){%>
                                        <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones() + acumEgresosMesAnterior + osmfa.liquidacion)%></td>
                                            <%}else{%>
					<td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones() + osmfa.liquidacion)%></td>
                                        <%}}%>
                                       <%if(valoresReporte.charAt(40)=='1'){%>
                                        <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(saldoALiquidarTT)%></td>
                                        <%}%>
                                        <%if((((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")) & ((String)parametros.get("178")).equals("Si")){
                                            valorRendimiento = Double.parseDouble(lineaPartida.nextToken());
                                            porcentajeIntTot += valorRendimiento;

                                            ObjReporteRendimiento objReporteRendimiento = new ObjReporteRendimiento();
                                            objReporteRendimiento.setMes(objPeriodo.getPeriodo());
                                            objReporteRendimiento.setAportaciones(osmfa.saldoAportaciones-osmfaInicio.getSaldoAportaciones());
                                            objReporteRendimiento.setIntereses(osmfa.saldoIntereses-osmfaInicio.getSaldoIntereses());
                                            objReporteRendimiento.setRetiros(osmfa.getSaldoRetiro()-osmfaInicio.getSaldoRetiro());
                                            objReporteRendimiento.setLiquidaciones(osmfa.liquidacion);
                                            objReporteRendimiento.setInteresMensual(valorRendimiento);
                                            reporteDeRendimientos.add(objReporteRendimiento);
                                        %>
                                        <td align="right"  class="imprimir_campos" <%=color%> ><%=sis.neg.HerramientasFormato.formatoNumeroS$(valorRendimiento)%>%</td>

                                        <%}%>



                                        <%}else{%>



<%}%>
					</tr>
<%}
        acumMesAnterior += osmfa.getTotalRecibido();
        acumEgresosMesAnterior += osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones();
        }%>

<%}
        if(((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")){
            session.setAttribute("reporteDeRendimientos", reporteDeRendimientos);
        }
        %>
        <tr>
                <td   align="left" bgcolor="#1369A2" class="imprimir_titulos">Totales</td>
                <%if(valoresReporte.charAt(0)=='1'){%>
                <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
                <%}if(valoresReporte.charAt(2)=='1'){%>
                <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
                <%}if(valoresReporte.charAt(4)=='1'){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
                <%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
                <%}if(valoresReporte.charAt(6)=='1' && sePublicanExt){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                <%}else if(valoresReporte.charAt(6)=='1'){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                <%}%>

                <% if (isSolectron){
                interesSolectron=osmfaST.saldoIntereses-osmfaST.intPrestamo;
                osmfaST.saldoALiquidar -= osmfaST.intPrestamo;
                %>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(interesSolectron)%></td>
                <%}else{%>
                
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}%>
		<%if(esCajaFlex && valoresReporte.charAt(7)=='1' && sePublicanExt){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}else if (valoresReporte.charAt(7)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
		<%} %>
		<%if(valoresReporte.charAt(20)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
		<%}
		if(esCajaFlex && sePublicanExt){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido()) + osmfaInicio.getSaldoIngresos() )%></td>
		<%}else {%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido()) + osmfaInicio.getSaldoIngresos())%></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prestamo+ osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.intPrestamo+ osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoCapital+ osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoIntereses+ osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrepago()+ osmfaInicio.getSaldoPrepago())%></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos()+ osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoPrestamos()+ osmfaInicio.getSaldoPrestamos())-(osmfaST.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%} if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionDepositosExtr+ osmfaInicio.comisionDepositosExtr)%></td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionAdministracion+ osmfaInicio.comisionAdministracion)%></td>
		<%} if(valoresReporte.charAt(54)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision2+ osmfaInicio.comision2)%></td>
		<%} if(valoresReporte.charAt(55)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision3+ osmfaInicio.comision3)%></td>
		<%} if(valoresReporte.charAt(56)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision4+ osmfaInicio.comision4)%></td>
		<%} if(valoresReporte.charAt(57)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision5+ osmfaInicio.comision5)%></td>
		<%} if(valoresReporte.charAt(39)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionRetiro+ osmfaInicio.comisionRetiro)%></td>
		<%} if(valoresReporte.charAt(36)=='1' & !(est == 1 | est == 2)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionLiquidacion+ osmfaInicio.comisionLiquidacion)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())+(osmfaST.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%}
		if(valoresReporte.charAt(34)=='1' & esCajaFlex){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionSeguro+ osmfaInicio.comisionSeguro)%></td>
		<%} if(valoresReporte.charAt(14)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroEmpresa+ osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipante+ osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipanteVol+ osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPagoExcedido+ osmfaInicio.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(32)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroExtraordinarias+ osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpresa+ osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleado+ osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleadoVol+ osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntPagoExcedido+ osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXPres+ osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXLiq+ osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPremioAlAhorro+ osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}

                if(valoresReporte.charAt(16)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro+ osmfaInicio.getSaldoRetiro())%></td>
		<%}else if (valoresReporte.charAt(16)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro+ osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intMovTransito)%></td>
		<%}if(!(est==1 | est ==2)){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
                <%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1' && sePublicanExt){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() + osmfaST.getSaldoComisiones() + osmfaST.liquidacion +  osmfaInicio.getSaldoEgresos())%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoALiquidar - osmfaST.liquidacion + osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos() )%></td>
		<%}%>
                <%if( (((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2"))  & ((String)parametros.get("178")).equals("Si")){
                %>
                <td align="right" bgcolor="#1369A2" class="imprimir_resultados"><a href="#" onclick="javascript:muestraDetalleRendimiento()"  ><%=HerramientasFormato.formatoNumeroS$((porcentajeIntTot/periodos.size())*12)%>%</a></td>
                <%}%>
	</tr>
        
        <%if(((String)(parametros.get("188"))).equals("Si")){%>
        <tr><td></td></tr>
        <tr>
                <td   align="left" bgcolor="#1369A2" class="imprimir_titulos">Saldos Finales</td>
                <%if(valoresReporte.charAt(0)=='1'){%>
                <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
                <%}if(valoresReporte.charAt(2)=='1'){%>
                <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
                <%}if(valoresReporte.charAt(4)=='1'){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
                <%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
                <%}if(valoresReporte.charAt(6)=='1' && sePublicanExt){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                <%}else if(valoresReporte.charAt(6)=='1'){%>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                <%}%>

                <% if (isSolectron){
                interesSolectron=osmfaST.saldoIntereses-osmfaST.intPrestamo;
                osmfaST.saldoALiquidar -= osmfaST.intPrestamo;
                %>
                <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(interesSolectron)%></td>
                <%}else{%>
                
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && sePublicanExt)|(valoresReporte.charAt(24)=='1' & plan.equals("4"))){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
		<%}%>
		<%if(esCajaFlex && valoresReporte.charAt(7)=='1' && sePublicanExt){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}else if (valoresReporte.charAt(7)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
		<%} %>
		<%if(valoresReporte.charAt(20)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
		<%}
		if(esCajaFlex && sePublicanExt){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido() + osmfaInicio.getSaldoIngresos())%></td>
		<%}else {%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido()+ osmfaInicio.getSaldoIngresos())%></td>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prestamo+ osmfaInicio.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.intPrestamo+ osmfaInicio.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoCapital+ osmfaInicio.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoIntereses+ osmfaInicio.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrepago()+ osmfaInicio.getSaldoPrepago())%></td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%} if((valoresReporte.charAt(33)=='1' & sePublicanExt & esCajaFlex) | (valoresReporte.charAt(33)=='1' & plan.equals("4"))){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionDepositosExtr+ osmfaInicio.comisionDepositosExtr)%></td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionAdministracion+ osmfaInicio.comisionAdministracion)%></td>
		<%} if(valoresReporte.charAt(54)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision2+ osmfaInicio.comision2)%></td>
		<%} if(valoresReporte.charAt(55)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision3+ osmfaInicio.comision3)%></td>
		<%} if(valoresReporte.charAt(56)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision4+ osmfaInicio.comision4)%></td>
		<%} if(valoresReporte.charAt(57)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision5+ osmfaInicio.comision5)%></td>
		<%} if(valoresReporte.charAt(39)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comisionRetiro+ osmfaInicio.comisionRetiro)%></td>
		<%} if(valoresReporte.charAt(36)=='1' & esCajaFlex & !(est == 1 | est == 2)){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comisionLiquidacion+ osmfaInicio.comisionLiquidacion)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados" ><%=df.format(osmfaST.comision+ osmfaInicio.comision)%></td>
                    <%}%>
                <%} if(valoresReporte.charAt(35)=='1' & colSpanComisiones>=1){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoComisiones()+ osmfaInicio.getSaldoComisiones())+(osmfaST.comision+ osmfaInicio.comision))%></td>
                    <%}%>
                <%}
		if(valoresReporte.charAt(34)=='1' & esCajaFlex){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionSeguro+ osmfaInicio.comisionSeguro)%></td>
		<%} if(valoresReporte.charAt(14)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroEmpresa+ osmfaInicio.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipante+ osmfaInicio.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipanteVol+ osmfaInicio.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPagoExcedido+ osmfaInicio.retiroPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(32)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroExtraordinarias+ osmfaInicio.retiroExtraordinarias)%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpresa+ osmfaInicio.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleado+ osmfaInicio.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleadoVol+ osmfaInicio.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntPagoExcedido+ osmfaInicio.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXPres+ osmfaInicio.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXLiq+ osmfaInicio.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPremioAlAhorro+ osmfaInicio.retiroPremioAlAhorro)%></td>
		<%}

                if(valoresReporte.charAt(16)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro+ osmfaInicio.getSaldoRetiro())%></td>
		<%}else if (valoresReporte.charAt(16)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro+ osmfaInicio.getSaldoRetiro())%></td>
		<%}if(valoresReporte.charAt(17)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.movTransito+ osmfaInicio.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intMovTransito+ osmfaInicio.intMovTransito)%></td>
		<%}if(!(est==1 | est ==2)){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
                
                <%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1' && sePublicanExt){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() + osmfaST.getSaldoComisiones()+
                                                                                                osmfaInicio.getSaldoPrestamos() + osmfaInicio.comisionSeguro + osmfaInicio.getSaldoRetiro() + osmfaInicio.getSaldoComisiones()
                )%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoALiquidar+osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos())%></td>
		<%}%>
                
	</tr>
        <%}%>
        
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
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoAportaciones()+osmfaInicio.getSaldoAportaciones())%></td>
			<td width="10%"></td>
			<%if(!(esCajaFlex) & valoresReporte.charAt(25)=='1'){ %>
			<td width="30%" class="imprimir_movimientos">Total Préstamos</td>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                            <%} else {%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision + osmfaInicio.comision))%></td>
                            <%}%>
                        <%}else if(esCajaFlex){%>
                        <%if( valoresReporte.charAt(35)=='1'){ %>
			<td width="30%" class="imprimir_movimientos">Total Comisiones</td>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                            <%} else {%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(osmfaST.comision + osmfaInicio.comision))%></td>
                            <%}%>
                            
                           <%}//fin else charat%> 
                        <%}%>
		</tr>
		<tr><%if(valoresReporte.charAt(3)=='1' || valoresReporte.charAt(4)=='1' || valoresReporte.charAt(5)=='1' || valoresReporte.charAt(7)=='1')%>
			<td width="30%" class="imprimir_movimientos">Total Intereses Devengados</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoIntereses()+osmfaInicio.getSaldoIntereses())%></td>
			<td width="10%"></td>
			<%if( valoresReporte.charAt(35)=='1'& !(esCajaFlex)){ %>
			<td width="30%" class="imprimir_movimientos">Total Comisiones</td>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                            <%} else {%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(osmfaST.comision + osmfaInicio.comision))%></td>
                            <%}%>
                        <%}else if(esCajaFlex){%>
                            <%if( valoresReporte.charAt(16)=='1'){ %>
                            <td width="30%" class="imprimir_movimientos">Total Retiros</td>
                            <td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoRetiro()+osmfaInicio.getSaldoRetiro()))%></td>
                            <%}%>
                        <%}%>
		</tr>
		<%if(esCajaFlex){ %>
		<tr>
		<%if((valoresReporte.charAt(27)=='1')){%>
			<td width="30%" class="imprimir_movimientos">Total recibido</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
			<%}else{%>
			<td width="30%">&nbsp;</td>
			<td width="15%" align="right">&nbsp;</td>
		<%}%>
			<td width="10%"></td>
                        <%if((valoresReporte.charAt(34)=='1')){%>
			<td width="30%" class="imprimir_movimientos">Prima Seguro de Vida</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.comisionSeguro+osmfaInicio.comisionSeguro)%></td>
                        <%}else{%>
			<td width="30%">&nbsp;</td>
			<td width="15%" align="right">&nbsp;</td>
                        <%}%>
		</tr>




		<%if((valoresReporte.charAt(25)=='1')){%>
                 <tr>
                    <td width="30%" class="imprimir_movimientos"></td>
			<td width="15%" align="right" class="imprimir_movimientos"></td>
			<td width="10%"></td>
			<td width="30%" class="imprimir_movimientos">Total Préstamos</td>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                            <%} else {%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision + osmfaInicio.comision))%></td>
                            <%}%>
                </tr>
                <%}%>

		<%}%>
		<tr><%if(valoresReporte.charAt(27)=='1' & !(esCajaFlex) ){%>
			<td width="30%" class="imprimir_movimientos">Total recibido</td>
			<td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
			<%}else{%>
			<td width="30%">&nbsp;</td>
			<td width="15%" align="right">&nbsp;</td>
			<%}%>
			<td width="10%"></td>
			<%if( valoresReporte.charAt(16)=='1'){ %>
			<td width="30%" class="imprimir_movimientos">Total Retiros</td>
			<td width="15%" class="imprimir_movimientos" align="right"><%=df.format(osmfaST2.getSaldoRetiro()+osmfaInicio.getSaldoRetiro())%></td>
			<%}%>
		</tr>
                
                
                <%if(!(est==1 | est ==2)){%>
                <tr>
			<td width="30%" class="imprimir_movimientos"></td>
			<td width="15%" align="right" class="imprimir_movimientos"></td>
			<td width="10%"></td>
			<td width="30%" class="imprimir_movimientos">Total Liquidación</td>
			<td width="15%" class="imprimir_movimientos" align="right"><%=df.format(osmfaST2.liquidacion)%></td>
		</tr>
                <%}%>
                
		<tr>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
			<td width="10%" class="imprimir_movimientos_negrita" ></td>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
		</tr>
		<tr>
			<td width="30%" class="imprimir_movimientos_negrita" >Saldo Final Ingresos</td>
			<td width="15%" class="imprimir_movimientos_negrita" align="right"><%=df.format(osmfaST2.getSaldoIngresos()+osmfaInicio.getSaldoIngresos())%></td>
			<td width="10%"></td>
			<%if(!(esCajaFlex)){%>
			<td class="imprimir_movimientos_negrita">Saldo Final Egresos</td>
			<td width="15%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoEgresos()+osmfaInicio.getSaldoEgresos())%></td>
			<%}else{%>
			<td class="imprimir_movimientos_negrita">Saldo Final Egresos</td>
			<td width="15%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoEgresos()+osmfaInicio.getSaldoEgresos())%></td>
			<%}%>
		</tr>
		<tr>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
			<td width="10%" class="imprimir_movimientos_negrita" ></td>
			<td width="45%" colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos_negrita" >&nbsp;</td>
		</tr>
		<tr>
			<%if(!sePublicanExt  || esParticipante.equals("true")){%>
			<td colspan="2" width="30%" class="imprimir_movimientos_negrita" align="right">Saldo Disponible</td>
			<%}else{%>
			<td colspan="2" width="30%" class="imprimir_movimientos_negrita" align="right">Saldo Neto</td>
			<%}%>
			<td width="10%"></td>
			<td colspan="2" width="30%" align="left" class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoTot()+osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos())%></td>
		</tr>
                <tr>
                    <td width="30%"></td>
                    <td width="15%"></td>
                    <td width="10%"></td>
                    <td width="45%" colspan="2" style="border-top: 1px solid #000000; border-bottom: 1px solid #000000;" class="imprimir_movimientos_negrita">&nbsp;</td>
		</tr>
                <%if(((String)parametros.get("186")).equals("Si") & est==1){%>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="3" width="40%"></td>
                    <td width="30%" align="right" class="imprimir_movimientos_negrita">Si desea retirar el total del saldo neto:</td>
                    <td width="30%" align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoTot()+osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos())%></td>
		</tr>
                <tr>
                    <td colspan="3" width="40%"></td>
                    <td width="30%" align="right" class="imprimir_movimientos_negrita">Su pago menos la comisión:</td>
                    <td width="30%" align="right" class="imprimir_movimientos_negrita"><%=df.format(Double.parseDouble((String)parametros.get("80")))%></td>
		</tr>
                <tr>
                    <td colspan="3" width="40%"></td>
                    <td width="30%" align="right" class="imprimir_movimientos_negrita">Será de:</td>
                    <td width="30%" align="right" class="imprimir_movimientos_negrita"><%=df.format((osmfaST2.getSaldoTot() +osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos() - Double.parseDouble((String)parametros.get("80"))))%></td>
		</tr>
                <%}%>
        <tr>
			<td width="100%" colspan="5">&nbsp;</td>
		</tr>
        <%if(((String)parametros.get("151")).equals("Si") |  objParticipante.getIdStatus() == 2){%>
        <tr>
            <%if(((String)parametros.get("151")).equals("Si")){%>
                <td width="30%" class="texto"><b>Disponibilidad Aportaci&oacute;n NO Permanente:</b></td>
                <td width="15%" align="right" class="texto"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoVoluntaria-osmfaST.retiroParticipanteVol)%></b></td>
			<%}else{%>
                <td width="30%" class="texto">&nbsp;</td>
                <td width="15%" align="right" class="texto">&nbsp;</td>
            <%}%>
            <td width="10%" class="texto"></td>
            <%if(objParticipante.getIdStatus() == 2){%>
                <td width="45%" colspan="2" class="texto"><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/detallePrestamos.jsp?id=<%=objParticipante.getIdParticipante()%>&idGrupo=<%=objParticipante.getIdGrupo()%>&tipo=1&plan=<%=plan%>&identificadorBase=<%=objParticipante.getRfc()%>&nombre=<%=objParticipante.getNombre()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Ver detalle de Pr&eacute;stamos</u></a></b></td>
            <%}else{%>
                <td width="45%" colspan="2" class="texto">&nbsp;</td>
            <%}%>
        </tr>
        <%}%>

        <%if((esCajaFlex & ((String)parametros.get("183")).equals("Si"))){%>
        <TR>
            <table width="70%">
                <TR>
					<TD class="texto" COLSPAN="5">&nbsp;</TD>
				</TR>
                <TR>
                    <TD width="25%" class="texto"></TD>
					<TD width="50%" bgcolor="#527AAE" colspan="3" class="imprimir_titulos" align="center">Saldos Disponibles</TD>
                    <TD width="25%" class="texto"></TD>
                </TR>
                <%if(valoresReporte.charAt(0)=='1'){%>
                <TR>
                    <TD width="24%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="24%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1001")%></TD>
                    <TD width="4%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="24%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoEmpresa+osmfaST.intApoEmpresa-osmfaST.retiroEmpresa)%></TD>
                    <TD width="24%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}if(valoresReporte.charAt(2)=='1'){%>
                <TR>
                    <TD width="22%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="23%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1002")%></TD>
                    <TD width="3%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="16%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoEmpleado+osmfaST.intApoEmpleado-osmfaST.retiroParticipante)%></TD>
                    <TD width="36%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}if(valoresReporte.charAt(4)=='1'){%>
                <TR>
                    <TD width="22%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="23%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1003")%></TD>
                    <TD width="3%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="16%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoVoluntaria+osmfaST.intApoVoluntaria-osmfaST.retiroParticipanteVol)%></TD>
                    <TD width="36%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}%>
                <%if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
                <%if(valoresReporte.charAt(23)=='1'){%>
                <TR>
                    <TD width="22%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="23%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1026")%></TD>
                    <TD width="3%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="16%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.aportacionExtraordinaria+osmfaST.intAportacionExtraordinaria-osmfaST.retiroExtraordinarias-osmfaST.comisionDepositosExtr)%></TD>
                    <TD width="36%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}%>
                <%}%>
            </table>
        </TR>
        <%}%>
        <tr>
			<td colspan="5">&nbsp;</td>
		</tr>
        <br>
        <tr>
				<td colspan="5" class="texto"><span class="texto"><%if(!comentario.equals("0")){out.print(comentario);}%></span></td>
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
        </div>
        <%if(((String)parametros.get("167")).length()>1){%>
            <tr>
                <td  colspan="7" align="left" class="imprimir_movimientos_negrita"><span class="imprimir_movimientos_negrita">
                        <%=parametros.get("167")%>
                    </span></td>
            </tr>
        <%}%>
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

<%
}

}}%>


</body>
</html>
