<%@ page language="java" import="sis.ejb.*,sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
<%

    if ("xls".equals(request.getParameter("descarga"))) {
        response.setContentType("application/vnd.ms-excel");
        response.setHeader("Content-Disposition", "attachment; filename=\"reporte.xls\"");
    } else if ("doc".equals(request.getParameter("descarga"))) {
        response.setContentType("application/msword");
        response.setHeader("Content-Disposition", "attachment; filename=\"reporte.doc\"");
    } else {
        response.setContentType("text/html");
    }

    int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
    sis.ejb.EjbParticipantesRemote eparticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

    ObjParticipante objParticipante = eparticipantes.buscaParticipanteAgregaCuenta(idParticipante);

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"), url.length());
    url.delete(url.lastIndexOf("/"), url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO, NegConstantes.CONTEXTO_PUBLICO);
    ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno = texto.getString("dirInterno");

    int idUsuario = 0;

    if (null != request.getParameter("idUsuario")) {
        idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
    }

    sis.ejb.EjbUsuariosRemote eur = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();
    sis.ejb.EjbGruposRemote egrupos = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    sis.ejb.EjbParametrosRemote epar = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    sis.ejb.EjbReporteMovimientosParticipanteRemote ereportemovs = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosParticipante();
    EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    sis.ejb.EjbTipoMovimientosRemote etm = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos();
    sis.ejb.EjbCuentasRemote ejbCuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
    sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

    Hashtable nombresImagenes = epar.obtenerNombresImagenes();

    ObjUsuario objUsuario = eur.buscaUsuario(idUsuario);

    String plan = "";

    if (null != request.getParameter("plan")) {
        plan = request.getParameter("plan");
    } else {
        plan = (String) session.getAttribute("plan");
    }

    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

    long hi = new Date().getTime();

    int tipoMovimiento;
    String fechaEnCalendario = request.getParameter("fechaSeleccionada");
    String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

    Hashtable parametros = epar.obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
    long parametroFechaFinDia = HerramientasFecha.convierteCadenaALong((String) parametros.get("92"));
    System.out.println("Fecha Inicio --" + (String) parametros.get("92"));
    long fechaHack = parametroFechaFinDia;
    long fechaSeleccionada = parametroFechaFinDia;
    long fechaSeleccionada2 = fechaSeleccionada;
    String ifParticipante = request.getParameter("esParticipante");

    if (ifParticipante == null) {
        ifParticipante = "false";
    }

    if (fechaEnCalendario != null && fechaEnCalendario2 != null) {
        if (ifParticipante.equals("true")) {
            if (HerramientasFecha.convierteCadenaALong(fechaEnCalendario2) <= parametroFechaFinDia) {
                fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
                fechaSeleccionada2 = HerramientasFecha.obtenFinDia((HerramientasFecha.convierteCadenaALong(fechaEnCalendario2)));
            } else {
                fechaSeleccionada2 = parametroFechaFinDia;
                fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            }
        } else {
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
        }
    }

    fechaSeleccionada = fechaHack;
    fechaSeleccionada2 = new Date().getTime();

    Vector movimientos = new Vector();
    movimientos = ereportemovs.obtenMovimientosParticipante(objParticipante.getIdParticipante(), fechaSeleccionada, fechaSeleccionada2, plan, ifParticipante, objParticipante.getIdStatus(), objParticipante.getIdGrupo());

    double saldo = 0;
    if (movimientos.size() > 0) {
        saldo = ((ObjMovimiento) movimientos.elementAt(movimientos.size() - 1)).getSaldo();
    }

    int IDGRUPO = 0;
    if (session.getAttribute("ObjGrupo") != null) {
        IDGRUPO = ((ObjGrupo) session.getAttribute("ObjGrupo")).getIdGrupo();
    }
    if (session.getAttribute("ObjParticipante") != null) {
        IDGRUPO = ((ObjParticipante) session.getAttribute("ObjParticipante")).getIdGrupo();
    }
    if (request.getParameter("idGrupo") != null) {
        IDGRUPO = Integer.parseInt((String) request.getParameter("idGrupo"));
    }

    ObjSaldosMovimientosFA objSaldosMovimientosFA2 = null;
    double saldoAnterior = 0.0;
    int identificadores[] = null;

    if (objParticipante.getIdStatus() == 2) {
        identificadores = eparticipantes.buscaIdParticipantesActivos(idParticipante, IDGRUPO);
        objSaldosMovimientosFA2 = emr.obtenSaldosParticipantePorPeriodoFA2Info(identificadores, IDGRUPO, objUsuario.getTipo(), 0, fechaSeleccionada2, parametros);
        saldoAnterior = emr.obtenSaldosParticipantePorPeriodoFA2Info(identificadores, IDGRUPO, objUsuario.getTipo(), 0, HerramientasFecha.obtenInicioDia(fechaSeleccionada) - 1, parametros).getSaldoConLiquidacionActual();
    } else {
        objSaldosMovimientosFA2 = emr.obtenSaldosParticipantePorPeriodoFA2Info(idParticipante, IDGRUPO, objUsuario.getTipo(), 0, fechaSeleccionada2, parametros);
        saldoAnterior = emr.obtenSaldosParticipantePorPeriodoFA2Info(idParticipante, IDGRUPO, objUsuario.getTipo(), 0, HerramientasFecha.obtenInicioDia(fechaSeleccionada) - 1, parametros).getSaldoConLiquidacionActual();
    }

    double totalFondo = 0.0;
    if (plan.equals("2")) {
        //saldoAnterior = emr.obtenTotalGrupoPP(IDGRUPO,HerramientasFecha.obtenFinDia(fechaSeleccionada)-1,objParticipante.getIdCuenta());

        int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(), plan);
        totalFondo = emr.obtenTotalGrupoPP(IDGRUPO, HerramientasFecha.obtenFinDia(fechaSeleccionada2), idCuenta);

        Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividualPP(IDGRUPO, plan, idCuenta, 1, HerramientasFecha.obtenInicioDia(fechaSeleccionada) - 1, "false");
        ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP) resultados.get("Osmpp");
        saldoAnterior = osmpp.getSaldoFondo();
    } else {
        totalFondo = objSaldosMovimientosFA2.getSaldoConLiquidacionActual();
    }

    double movsPosDepositosExtraordinarios = 0.0, movsNegDepositosExtraordinarios = 0.0;

    char TRUE = '1';
    int TOTAL_APORTACIONES = 6;
    int TOTAL_INTERESES = 7;
    int TOTAL_RECBIDO = 27;
    int TOTAL_PRESTAMOS = 25;
    int TOTAL_COMISION = 35;
    int TOTAL_RETIROS = 16;
    String TD_BLANCO = "<td>&nbsp;</td>";

    /**
     * implementacion de multiplan*
     */
    ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
    EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    objSaldosMovimientosFA = ejbMovimientos.obtenSaldosParticipantePorPeriodoFA_detalleMovs(objParticipante.getIdParticipante(), IDGRUPO, HerramientasFecha.obtenInicioDia(fechaSeleccionada), HerramientasFecha.obtenFinDia(fechaSeleccionada2), 3);
    String tipoArchivoAportacion = (String) parametros.get("59");
    boolean esCajaFlex = tipoArchivoAportacion.equals("3");

    boolean sePublicanExt = false;
    if (objUsuario.getTipo() == 3 || objUsuario.getTipo() == 4) {
        if (((String) parametros.get("164")).equals("No")) {//Si no hay confidencialidad
            sePublicanExt = true;
        }
    } else {
        sePublicanExt = true;
    }

    Hashtable parametrosEtiquetas = null;

    if ((plan.equals("3") & esCajaFlex) | plan.equals("4")) {
        parametrosEtiquetas = epar.obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

        if ((objUsuario.getTipo() == 3 || objUsuario.getTipo() == 4 || objUsuario.getTipo() == 8) && (sePublicanExt == false)) {
            totalFondo -= movsPosDepositosExtraordinarios;
            totalFondo += movsNegDepositosExtraordinarios;
            objSaldosMovimientosFA.aportacionExtraordinaria = 0;
            objSaldosMovimientosFA.intAportacionExtraordinaria = 0;
            objSaldosMovimientosFA.retiroExtraordinarias = 0;
            objSaldosMovimientosFA.comisionDepositosExtr = 0;
        }
    }

    String nombreEmpresa = egrupos.obtieneNombreEmpresa(objParticipante.getIdGrupo());

    long fechaAplicacion = 0;
    String fechaAplicacionMostrar = "";

    String planAMostrar = "";
    String planAMostrarRecuadro = "";

    if (null != parametros.get("99")) {
        planAMostrar = ((String) parametros.get("99")).toUpperCase();
        planAMostrarRecuadro = (String) parametros.get("99");
    } else if (plan.equals("1")) {
        planAMostrar = "FONDO DE AHORRO";
        planAMostrarRecuadro = "Fondo de Ahorro";
    } else if (plan.equals("3")) {
        planAMostrar = "CAJA DE AHORRO";
        planAMostrarRecuadro = "Caja de Ahorro";
    } else if (plan.equals("2")) {
        planAMostrar = "PENSIONES";
        planAMostrarRecuadro = "Pensiones";
    } else if (plan.equals("4")) {
        planAMostrar = "PLAN EDUCACIONAL";
        planAMostrarRecuadro = "Plan Educacional";
    }

    double totalIngresos = 0, totalEgresos = 0;
    ObjCuenta objCuenta = ejbCuentas.traerDatosDeCuenta(objParticipante.getIdParticipante(), plan);
    String valoresReporte = (String) parametros.get("11");

    DatClasificacionParticipante datClasificacionParticipante = ejbParticipantes.traeDatClasificacionParticipante(objParticipante.getIdParticipante());
    ObjSaldosMovimientosFA osmfaOrig = new ObjSaldosMovimientosFA();
    osmfaOrig.region = datClasificacionParticipante.getRegion();
    osmfaOrig.sucursal = datClasificacionParticipante.getSucursal();

    Hashtable etiquetasClasif = egrupos.obtenerEtiquetasDeCodigo2("", objParticipante.getIdGrupo(), 2, osmfaOrig);
    ObjSaldosMovimientosFA osmfaFin = (ObjSaldosMovimientosFA) etiquetasClasif.get("osmfaFinal");

    DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
    if (((String) parametros.get("59")).equals("6")) {
        datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
    }

    if (!plan.equals("2")) {
        totalFondo -= objSaldosMovimientosFA.liquidacion;
    }

    /* Publicando textos personalizados en los encabezados del Reporte */
    String[] encabezadoReporte = ((String) parametros.get("154")).split(",");
    String txtAportacion = encabezadoReporte[0];
    String txtInteres = encabezadoReporte[1];
    String txtAportaciones = encabezadoReporte[2];
    String txtIntereses = encabezadoReporte[3];
    String txtEmpresa = encabezadoReporte[4];
    String txtEmpleado = encabezadoReporte[5];
    String txtBasica = encabezadoReporte[6];
    String txtAdicional = encabezadoReporte[7];
    String txtComplementaria = encabezadoReporte[8];
    String txtComplementariaExcedida = encabezadoReporte[9];
    /* Fin de la publicación de textos personalizados en los encabezados del Reporte */
%>
<html>
    <head>
        <title>Detalle de Movimientos</title>
        <%if (request.getParameter("descarga") == null) { %>
        <link rel="stylesheet" href="../general.css">
        <%} else { %>
        <style type="text/css">
            <jsp:include flush="" page="../general.css"></jsp:include>
            </style>
        <% }%>
        <script src="../popcalendar.js" ></script>
    </head>
    <body>
    <CENTER>
        <TABLE width="100%">
            <TR>
                <TD  height="130">
                    <IMG src="<%=imagenesurl + "/logos/logoPluri.gif"%>" alt="">
                </TD>
                <TD></TD>
            </TR>
            <TR>
            <TR>
                <TD align="center" colspan="2"><b><%=planAMostrar%> <%=nombreEmpresa%></b></TD>
            </TR>
            <TR><TD colspan="2">&nbsp;</TD></TR>
            <TR>
                <TD align="center" colspan="2"><b>DETALLE DE MOVIMIENTOS</b></TD>
            </TR>
        </table>
        <TABLE width="80%" BGCOLOR="#0089CF">
            <TD BGCOLOR="#FFFFFF">
            <CENTER>


                <table width="90%">
                    <tr>
                        <td width="70%" valign="top">
                            <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
                                <tr>
                                    <td width="100%">
                                        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
                                            <tr>
                                                <td width="25%" CLASS="lista"><%if (null != osmfaFin.region) {%><%=osmfaFin.region%><%}%></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Número de Empleado:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=objParticipante.getClave()%></td>
                                            </tr>
                                            <tr>
                                                <td width="25%" CLASS="lista"><%if (null != osmfaFin.sucursal) {%><%=osmfaFin.sucursal%><%}%></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Estatus:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=objCuenta.getEtiquetaEstatus()%></td>
                                            </tr>
                                            <tr>
                                                <td width="25%" CLASS="lista"></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de ingreso:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(objParticipante.getFechaIngreso()))%></td>
                                            </tr>
                                            <%if (((String) parametros.get("59")).equals("6")) {%>
                                            <tr>
                                                <td width="25%" CLASS="lista"></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Programa de inversión:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=(String) parametros.get("211")%></td>
                                            </tr>
                                            <tr>
                                                <td width="25%" CLASS="lista"></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Tipo de plan:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=datInformacionParticipante.getTipoDePlan()%></td>
                                            </tr>
                                            <tr>
                                                <td width="25%" CLASS="lista"></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Contrato:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=datInformacionParticipante.getContrato()%></td>
                                            </tr>
                                            <tr>
                                                <td width="25%" CLASS="lista"></td>
                                                <td width="20%" CLASS="lista"></td>
                                                <td width="10%">&nbsp;</td>
                                                <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Año de maduración:</td>
                                                <td width="20%" CLASS="lista" align="right"><%=datInformacionParticipante.getAnioDeMaduracion()%></td>
                                            </tr>
                                            <%}%>
                                        </table>
                                    </td>
                                </tr>
                            </table>     
                        </td>
                    </tr>
                </table>   

                <table>                  
                    <%if (request.getParameter("descarga") == null) {%>
                    <form name="reporteDeMovimientosPP" action="pagReporteDeMovimientosFA.jsp" method="GET">
                        <input type="hidden" name="idGrupo" value="<%=IDGRUPO%>" />
                        <TR>
                            <TD CLASS="lista" align="center" colspan="2">Fecha Inicio: <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaHack))%>" name="fechaSeleccionada">
                                <SCRIPT> <!--
                                    if (!document.layers) {
                                        document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosPP.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }//-->
                                </SCRIPT>
                            </TD>
                            <TD CLASS="lista" align="center">Fecha Fin: <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2">
                                <SCRIPT> <!--
                                if (!document.layers) {
                                    document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosPP.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                                </SCRIPT>
                            </TD>
                            <TD width="10%" class="texto" align="left" ><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onClick="submit()"></TD>
                        </TR>
                        <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
                        <input type="hidden" name="idUsuario" value="<%=idUsuario%>" />
                        <input type="hidden" name="esParticipante" value="<%=ifParticipante%>" />
                        <input type="hidden" name="plan" value="<%=plan%>" />
                    </form>
                    <%} else {%>
                    <TR>
                        <td  CLASS="lista" align="center">
                            Inicio: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>
                        </td>
                        <TD CLASS="lista" align="center">
                            Fin: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>
                        </TD>
                        <TD colspan="3" class="texto" align="left">&nbsp;</TD>
                    </TR>
                    <%}%>
                </table>  


                <%if (!plan.equals("2")) {%>                            
                <%@ include file="../operacionReportes/pagRecuadroDetalleMovimientosParticipante.jsp" %>                                         
                <%}%>         

                <div class="TitulosGris"><%=objParticipante.getNombre()%></div>
                <BR>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <tr>
                        <td colspan="5" align="right" class="textoAzul">Saldo Anterior </td>
                        <td colspan="1"  align="center" class="home" bgcolor="#C9E0ED" ><%=df.format(saldoAnterior)%></td>
                    </tr>
                    <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Fecha</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Tipo de Operación</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Ingresos</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Egresos</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Saldo</td>
                    </tr>
                    <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Operación</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Aplicación</td>
                    </tr>
                    <%
                        saldo = totalFondo;

                        String tipoPlan = "1";
                        if (plan.equals("2")) {
                            tipoPlan = plan;
                        }

                        Hashtable tm = etm.obtenTiposMovimiento(tipoPlan);
                        while (valoresReporte.length() <= sis.neg.NegConstantes.COLUMNAS_REPORTE) {
                            valoresReporte += "0";
                        }

                        for (int i = 0; i < movimientos.size(); i++) {
                            String movimiento = "";

                            ObjMovimiento objMovimiento = new ObjMovimiento();
                            objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
                            tipoMovimiento = objMovimiento.getTipo();
                            ObjTipoMovimiento otm = (ObjTipoMovimiento) (tm.get("" + tipoMovimiento));
                            movimiento = otm.getTipoMovimiento();

                            if (objMovimiento.getMonto() != 0) {

                                fechaAplicacion = objMovimiento.getFechaAplicacion();

                                if (fechaAplicacion == 0) {
                                    fechaAplicacionMostrar = "-";
                                } else {
                                    fechaAplicacionMostrar = HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFechaAplicacion()));
                                }

                                if ((plan.equals("3") & esCajaFlex) | plan.equals("4")) {

                                    movimiento = movimiento.replaceAll("de la Empresa", " " + (String) parametrosEtiquetas.get("1001"));
                                    movimiento = movimiento.replaceAll("del Empleado", " " + (String) parametrosEtiquetas.get("1002"));
                                    movimiento = movimiento.replaceAll("Participante", " " + (String) parametrosEtiquetas.get("1002"));
                                    movimiento = movimiento.replaceAll("Voluntaria", " " + (String) parametrosEtiquetas.get("1003"));
                                    movimiento = movimiento.replaceAll("Extraordinaria", " " + (String) parametrosEtiquetas.get("1026"));
                                }

                                if (tipoArchivoAportacion.equals("4")) {
                                    movimiento = movimiento.replaceAll(" de la Empresa", " Trabajador");
                                    movimiento = movimiento.replaceAll(" del Empleado", " Sindicato");
                                    movimiento = movimiento.replaceAll("Voluntaria", "Gobierno");
                                    movimiento = movimiento.replaceAll("Aportacion Extraordinaria", "CAPITALIZABLE EJERCICIOS ANTERIORES");
                                    movimiento = movimiento.replaceAll("Intereses Recibidos por Préstamos", "CAPITALIZABLES GOBIERNO FEDERAL: Inicial");
                                    movimiento = movimiento.replaceAll("Interes Recibido por Diferencia en Liquidacion", "CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso");
                                    movimiento = movimiento.replaceAll("Total recibido", "CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)");
                                    movimiento = movimiento.replaceAll("Pago Excedido", "CAPITALIZABLES EJERCICIO ACTUAL");
                                    movimiento = movimiento.replaceAll("Intereses Pago Excedido", "CAPITALIZABLES GOBIERNO FEDERAL: Total");
                                }

                                if (plan.equals("2")) {
                                    if (tipoMovimiento == 1) {
                                        movimiento = txtAportacion + " de la " + txtEmpresa + " " + txtBasica;
                                    } else if (tipoMovimiento == 2) {
                                        movimiento = txtAportacion + " de la " + txtEmpresa + " " + txtAdicional;
                                    } else if (tipoMovimiento == 3) {
                                        movimiento = txtAportacion + " del " + txtEmpleado + " " + txtBasica;
                                    } else if (tipoMovimiento == 4) {
                                        movimiento = txtAportacion + " del " + txtEmpleado + " " + txtAdicional;
                                    } else if (tipoMovimiento == 5) {
                                        movimiento = txtAportacion + " del " + txtEmpleado + " " + txtComplementaria;
                                    } else if (tipoMovimiento == 6) {
                                        movimiento = txtInteres + " de la " + txtAportacion + " de la " + txtEmpresa + " " + txtBasica;
                                    } else if (tipoMovimiento == 7) {
                                        movimiento = txtInteres + " de la " + txtAportacion + " de la " + txtEmpresa + " " + txtAdicional;
                                    } else if (tipoMovimiento == 8) {
                                        movimiento = txtInteres + " de la " + txtAportacion + " del " + txtEmpleado + " " + txtBasica;
                                    } else if (tipoMovimiento == 9) {
                                        movimiento = txtInteres + " de la " + txtAportacion + " del " + txtEmpleado + " " + txtAdicional;
                                    } else if (tipoMovimiento == 10) {
                                        movimiento = txtInteres + " de la " + txtAportacion + " del " + txtEmpleado + " " + txtComplementaria;
                                    } else if (tipoMovimiento == 13) {
                                        movimiento = txtAportacion + " del " + txtEmpleado + " " + txtComplementaria + " Excedida";
                                    } else if (tipoMovimiento == 15) {
                                        movimiento = txtInteres + " de la " + txtAportacion + " del " + txtEmpleado + " " + txtComplementaria + " Excedida";
                                    } else if (tipoMovimiento == 19) {
                                        movimiento = "Liquidación  " + txtEmpleado;
                                    } else if (tipoMovimiento == 20) {
                                        movimiento = "Liquidación  " + txtEmpresa + " " + txtBasica;
                                    } else if (tipoMovimiento == 21) {
                                        movimiento = "Liquidación  " + txtEmpresa + " " + txtAdicional;
                                    } else if (tipoMovimiento == 22) {
                                        movimiento = "Liquidación  " + txtInteres + " " + txtEmpresa + " " + txtBasica;
                                    } else if (tipoMovimiento == 23) {
                                        movimiento = "Liquidación  " + txtInteres + " " + txtEmpresa + " " + txtAdicional;
                                    }
                                }

                    %>
                    <%                            //Si sePublicanExt considerar los movimientos extraordinarios
                        if (!(objMovimiento.getTipo() == NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA | objMovimiento.getTipo() == NegConstantes.movimientosFA.INTERES_APORTACION_EXTRAORDINARIA | objMovimiento.getTipo() == NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA | objMovimiento.getTipo() == NegConstantes.movimientosFA.COMISION_DEPOSITO_EXTRAORDINARIO) || sePublicanExt) {

                            if ((objMovimiento.getSigno()).equals("-")) {
                                totalEgresos += objMovimiento.getMonto();
                            } else {
                                totalIngresos += objMovimiento.getMonto();
                            }

                            if ((double) Math.abs(objMovimiento.getMonto()) > 0.005) {
                    %>
                    <tr>
                        <td bgcolor="#C9E0ED" class="lista" align="center"><%=fechaAplicacionMostrar%></td>
                        <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                        <td bgcolor="#C9E0ED" class="lista"><%=movimiento%></td>
                        <%if ((objMovimiento.getSigno()).equals("-")) {
                        %>
                        <td bgcolor="#C9E0ED" class="lista"></td>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                        <%} else {
                        %>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                        <td bgcolor="#C9E0ED" class="lista"></td>
                        <%}%>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getSaldo() + saldoAnterior)%></td>
                    </tr>
                    <%}
                            }%>
                    <%}%>
                    <%}%>
                    <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="right" colspan="3">Suma</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalIngresos)%></td>
                        <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalEgresos)%></td>
                        <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalFondo)%></td>
                    </tr>
                    <tr><td colspan="6">&nbsp;</td></tr>
                </TABLE>
                <CENTER>
                    </TD>
                    </TR>
                    </TABLE>

                </CENTER>
                <%
                    String descripcion = "Se consulto el Reporte de Movimientos del participante " + objParticipante.getNombre();
                    sis.neg.NegBitacora.insertaBitacora(idUsuario, 59, 1, objParticipante.getIdGrupo(), hi, -999, descripcion, hi, new Date().getTime(), plan);
                %>
                </body>
                </html>