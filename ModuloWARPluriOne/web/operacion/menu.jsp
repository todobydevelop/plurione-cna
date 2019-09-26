<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page errorPage="../operacion/errorPage.jsp"%>
<%
    response.setHeader("Cache-control", "no-cache");
    int CONTRALORIA = 6;
    int CALLCENTER = 5;
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");

    if (objUsuario != null) {

        String nombreUsuario = "";
        String nombreEmpresa = "";
        String swfACargar = request.getAttribute("swf") == null ? "../operacion/centroVacio.swf" : (String) request.getAttribute("swf");

        Hashtable permisos = (Hashtable) session.getAttribute("permisos");
        Hashtable permisosPlan = (Hashtable) session.getAttribute("permisosPlan");
        ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
        String plan = (String) session.getAttribute("plan");
        String parametrosMenu = "?";
        Hashtable parametrosA = null;
        if (objGrupo != null) {
            nombreEmpresa = objGrupo.getNombre();
            parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
            //	swfACargar += "&pubc="+((String)parametrosA.get("78"));

            //Si es Monex Multiplan carga los parametros de etiquetas para su publicación en reportes
            Hashtable parametrosEtiquetas = null;
            if (((String) parametrosA.get("59")).equals("3")) {
                parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
            }

            if (sis.neg.HerramientasStrings.contains(swfACargar, "menuReportesFA")) {
                if (swfACargar.equals("menuReportesFA.swf")) {
                    swfACargar += "?pubc=" + ((String) parametrosA.get("78"));
                } else {
                    swfACargar += "&pubc=" + ((String) parametrosA.get("78"));
                }
            }

            if (sis.neg.HerramientasStrings.contains(swfACargar, "../operacionUsuarios/menuUsuariosFA.swf")) {
                if (objUsuario.getTipo() == 1) {
                    swfACargar += "?bot1=1&bot2=2&bot3=3&bot4=4&bot5=5";
                } else if (objUsuario.getTipo() == 2 || objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP) {
                    swfACargar += "?bot3=3&bot4=4&bot5=5";
                }
            }

            if (sis.neg.HerramientasStrings.contains(swfACargar, "menuOperacionesFA.swf")) {
                if (((String) parametrosA.get("59")).equals("3")) {
                    swfACargar += "?botOp14=1&idGrupo=" + objGrupo.getIdGrupo();
                }
                if (((String) parametrosA.get("59")).equals("4")) {
                    swfACargar += "?botOp15=1&idGrupo=" + objGrupo.getIdGrupo();
                }
            }

        } else {
            new sis.neg.NegDatosDeEncabezadoMenuAdministrador().reiniciarDatos(session);
        }

        sis.dat.DatMenuOperaciones datMenuOperaciones = (sis.dat.DatMenuOperaciones) session.getAttribute("DatMenuOperaciones");
        //PARAMETROS PARA MENU DE FLASH
        if (permisos.get("1") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot1=1";
        }
        if (permisos.get("2") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot2=2";
        }
        if (permisos.get("3") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot3=3";
        }
        if (permisos.get("4") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot4=4";
        }
        if (permisos.get("5") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot5=5";
        }
        if (permisos.get("6") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot6=6";
        }
        if (permisos.get("7") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot7=7";
        }
        if (permisos.get("8") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot8=8";
        }
        if (permisos.get("9") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot9=9";
        }
        if (permisos.get("10") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot10=10";
        }
        if (permisos.get("11") != null || objUsuario.getTipo() == 1) {
            parametrosMenu += "&bot11=11";
        }
        if (permisos.get("8") != null || objUsuario.getTipo() == 2) {
            parametrosMenu += "&bot8=8";
        }
        if (permisos.get("12") != null || objUsuario.getTipo() == 2) {
            parametrosMenu += "&bot12=12";
        }
        if (objUsuario.getTipo() == 5) {
            parametrosMenu += "&bot1=1";
        }
        if (objUsuario.getTipo() == 5) {
            parametrosMenu += "&bot8=8";
        }
        if (objUsuario.getTipo() == 5) {
            parametrosMenu += "&bot9=9";
        }
        if (objUsuario.getTipo() == CONTRALORIA) {
            parametrosMenu += "&bot1=1&bot8=8&bot9=9";
        }
        if (datMenuOperaciones != null) {
            parametrosMenu += "&nombreUsuario=" + datMenuOperaciones.getNombreUsuario();
            parametrosMenu += "&nombreEmpresa=" + datMenuOperaciones.getNombreEmpresa();
            parametrosMenu += "&fechaInicio=" + datMenuOperaciones.getFechaInicio();
            parametrosMenu += "&fechaFin=" + datMenuOperaciones.getFechaFin();
            parametrosMenu += "&diasParaFinFondo=" + datMenuOperaciones.getDiasParaFinFondo();
            parametrosMenu += "&prestamosInternet=" + datMenuOperaciones.getPrestamosInternet();
            parametrosMenu += "&retirosSolicitados=" + datMenuOperaciones.getRetirosSolicitados();
            parametrosMenu += "&saldoTotal=" + sis.neg.HerramientasFormato.aMoneda("" + datMenuOperaciones.getSaldoTotal());
            parametrosMenu += "&numeroParticipantes=" + datMenuOperaciones.getNumeroParticipantes();
            parametrosMenu += "&plan=" + datMenuOperaciones.getPlan();
            parametrosMenu += "&esMultiplan=" + datMenuOperaciones.esMultiplan();
            parametrosMenu += "&numeroExtraordinarios=" + datMenuOperaciones.getDepositosExtraordinarios();
            parametrosMenu += "&fechaUltimoMov=" + datMenuOperaciones.getFechaActualizacion();
        } else {
            parametrosMenu += "&nombreUsuario=" + objUsuario.getNombre();
        }

        parametrosMenu += "&nombrePlan=" + plan;
        if (objUsuario.getTipo() == 1) {
            parametrosMenu += "&op=si";
        }

        String colorFondo = "FFFFFF";
        String colorCentro = "FFFFFF";
        String colorFondoMenuAbajo = "0140A5";
        //PARAMETROS PARA COLORES Y TIPOS EN JSPs
        if (plan.equals("1")) {
            colorFondo = "FFFFFF";
            colorFondoMenuAbajo = "0140A5";
            colorCentro = "FFFFFF";
        }
        if (plan.equals("2")) {
            colorFondo = "FFFFFF";
            colorFondoMenuAbajo = "0140A5";
            colorCentro = "FFFFFF";
        }
%>
<html>
  <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
  <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
    <link rel="stylesheet" href="../general.css">
    <script type="text/javascript" src="../resources/general.js"></script>

    <head>
        <title>Ahorro institucional Monex</title>

    </head>
    <body topmargin="0">
        <TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" WIDTH="100%" HEIGHT="100%">
            <TR>
                <TD HEIGHT="120" valign="top" style="
    width: 100%;
    background-image: url(../barraMenuSuperior.jpg);
    background-repeat: repeat-x;
">
                    <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="192" id="menuArriba" align="middle">
                        <param name="allowScriptAccess" value="sameDomain"/>
                        <param name="movie" value="../operacion/menuArriba.swf<%=parametrosMenu%>"/>
                        <param name="quality" value="high"/>
                        <param name="salign" value="l"/>
                        <param name="bgcolor" value="#<%=colorFondo%>"/>
                        <embed
                            src="../operacion/menuArriba.swf<%=parametrosMenu%>"
                            quality="high"
                            salign="l"
                            bgcolor="#<%=colorFondo%>"
                            width="1024"
                            height="192"
                            name="menuArriba"
                            align="middle"
                            allowScriptAccess="sameDomain"
                            type="application/x-shockwave-flash"
                            pluginspage="http://www.macromedia.com/go/getflashplayer"/>
                    </object>
                </TD>
            </TR>
            <TR valign="top">
                <TD HEIGHT="100%" WIDTH="100%" valign="top" COLSPAN="3">
                    <TABLE HEIGHT="100%" WIDTH="100%" CELLSPACING="0" CELLPADDING="0">
                        <TR>
                            <TD width="190" valign="top">
                                <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="190" height="400" id="<%= swfACargar.substring(0, swfACargar.indexOf(".swf"))%>" align="middle">
                                    <param name="allowScriptAccess" value="sameDomain"/>
                                    <param name="movie" value="<%= swfACargar%>"/>
                                    <param name="quality" value="high"/>
                                    <param name="bgcolor" value="#ffffff"/>
                                    <embed
                                        src="<%= swfACargar%>?ver=3"
                                        quality="high"
                                        bgcolor="#ffffff"
                                        width="190"
                                        height="400"
                                        name="<%= swfACargar.substring(0, swfACargar.indexOf(".swf"))%>"
                                        align="middle"
                                        allowScriptAccess="sameDomain"
                                        type="application/x-shockwave-flash"
                                        pluginspage="http://www.macromedia.com/go/getflashplayer"/>
                                </object>
                            </TD>
                            <TD HEIGHT="100%" valign="top">
                        <center>
