<%
    ObjParticipante objParticipante = (ObjParticipante) session.getAttribute("ObjParticipante");

    if (request.getParameter("idParticipante") != null) {
        objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt((String) request.getParameter("idParticipante")));
        session.setAttribute("ObjParticipante", objParticipante);
    }

    if (objParticipante != null) {

        Hashtable permisosPlan = (Hashtable) session.getAttribute("permisosPlan");
        String planSeleccionado = (String) session.getAttribute("planSeleccionado");
        Vector mensajes1 = new Vector();
        String swfACargar = request.getAttribute("swf") == null ? "../operacion/centroVacio.swf" : (String) request.getAttribute("swf");

        sis.ejb.EjbParametrosRemote eparamTemp = new sis.ejb.AccesoEJB().inicializaEjbParametros();

        Hashtable parametrosA = eparamTemp.obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
        if (swfACargar.equals("menuCajadeAhorroParticipante.swf") | swfACargar.equals("centroVacio.swf") | swfACargar.equals("../operacion/centroVacio.swf") | swfACargar.equals("menuFondodeAhorroParticipante.swf")) {
            swfACargar += "?pubc=" + ((String) parametrosA.get("78"));
        } else {
            swfACargar += "&pubc=" + ((String) parametrosA.get("78"));
        }

        sis.ejb.EjbParticipantesRemote eprTemp = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <!-- Required meta tags -->
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

        <!-- Twitter -->
        <meta name="twitter:site" content="@themepixels">
        <meta name="twitter:creator" content="@themepixels">
        <meta name="twitter:card" content="summary_large_image">
        <meta name="twitter:title" content="Amanda">
        <meta name="twitter:description" content="Premium Quality and Responsive UI for Dashboard.">
        <meta name="twitter:image" content="http://themepixels.me/amanda/img/amanda-social.png">

        <!-- Facebook -->
        <meta property="og:url" content="http://themepixels.me/amanda">
        <meta property="og:title" content="Bracket">
        <meta property="og:description" content="Premium Quality and Responsive UI for Dashboard.">

        <meta property="og:image" content="http://themepixels.me/amanda/img/amanda-social.png">
        <meta property="og:image:secure_url" content="http://themepixels.me/amanda/img/amanda-social.png">
        <meta property="og:image:type" content="image/png">
        <meta property="og:image:width" content="1200">
        <meta property="og:image:height" content="600">

        <!-- Meta -->
        <meta name="description" content="Premium Quality and Responsive UI for Dashboard.">
        <meta name="author" content="ThemePixels">
        <%--link rel="icon" type="image/png" href="../img/icono_gs.png"--%>
        <%--link rel="icon" type="image/png" href="../imagenes/vineta.png"--%>

        <title>Sistema</title>

        <!-- vendor css -->
        <link href="../lib/font-awesome/css/font-awesome.css" rel="stylesheet">
        <link href="../lib/Ionicons/css/ionicons.css" rel="stylesheet">
        <link href="../lib/perfect-scrollbar/css/perfect-scrollbar.css" rel="stylesheet">
        <link href="../lib/jquery-toggles/toggles-full.css" rel="stylesheet">
        <link href="../lib/rickshaw/rickshaw.min.css" rel="stylesheet">

        <!-- Amanda CSS -->
        <link rel="stylesheet" href="../css/amanda.css">
    </head>

    <body>

        <div class="am-header">
            <div class="am-header-left">
                <a id="naviconLeft" href="" class="am-navicon d-none d-lg-flex"><i class="icon ion-navicon-round"></i></a>
                <a id="naviconLeftMobile" href="" class="am-navicon d-lg-none"><i class="icon ion-navicon-round"></i></a>
                <a href="../participantes/entrada.jsp" class="am-logo"><img src="../img/logo.png" height="42px" width="auto"/></a>
            </div><!-- am-header-left -->

            <div class="am-header-right">

                <div class="dropdown dropdown-profile">
                    <a href="" class="nav-link nav-link-profile" data-toggle="dropdown">
                        <img src="../img/logo.png" class="wd-32 rounded-circle" alt="">
                        <span class="logged-name"><span class="hidden-xs-down"><%=objParticipante.getNombre()%></span> <i class="fa fa-angle-down mg-l-3"></i></span>
                    </a>
                    <div class="dropdown-menu wd-200">
                        <ul class="list-unstyled user-profile-nav">
                            <li><a href="../participantesDatosPersonales/modificarLoginYPaswwordParticipante.jsp"><i class="icon ion-ios-person-outline"></i>Modificar perfil</a></li>
                            <li><a href="../participantes/salir.jsp"><i class="icon ion-power"></i> Salir</a></li>
                        </ul>
                    </div><!-- dropdown-menu -->
                </div><!-- dropdown -->
            </div><!-- am-header-right -->
        </div><!-- am-header -->

        <div class="am-sideleft">
            <ul class="nav am-sideleft-tab">
                    <%if (permisosPlan.get("1") != null) {
                            //textTit1 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante1Temp))).getIdGrupo(),99);%>
                <li class="nav-item">
                    <%if (request.getServletPath().contains("/participantes/menuFA.jsp")) {%>
                        <a href="#fondosMenu" class="nav-link <%if(planSeleccionado!=null && planSeleccionado.equals("1")){%>active<%}%>"><i class="icon ion-ios-upload-outline tx-24"></i></a>
                         <%}else{%>
                        <a href="../participantes/menuFA.jsp#fondosMenu" class="nav-link <%if(planSeleccionado!=null && planSeleccionado.equals("1")){%>active<%}%>"><i class="icon ion-ios-upload-outline tx-24"></i></a>
                        <%}%>
                </li>
                        <%}%>
                    <%if (permisosPlan.get("2") != null) {
                            //textTit3 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante3Temp))).getIdGrupo(),99);%>
                <li class="nav-item">
                    <%if (request.getServletPath().contains("/participantes/menuPP.jsp")) {%>
                        <a href="#pensionesMenu" class="nav-link <%if(planSeleccionado!=null && planSeleccionado.equals("2")){%>active<%}%>"><i class="icon ion-leaf tx-24"></i></a>
                         <%}else{%>
                    <a href="../participantes/menuPP.jsp#pensionesMenu" class="nav-link <%if(planSeleccionado!=null && planSeleccionado.equals("2")){%>active<%}%>"><i class="icon ion-leaf tx-24"></i></a>
                        <%}%>
                </li>
                        <%}%>
                    <%if (permisosPlan.get("3") != null) {
                            //textTit2 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante2Temp))).getIdGrupo(),99);%>
                <li class="nav-item">
                    <%if (request.getServletPath().contains("/participantes/menuCA.jsp")) {%>
                        <a href="#cajasMenu" class="nav-link <%if(planSeleccionado!=null && planSeleccionado.equals("3")){%>active<%}%>"><i class="icon ion-cube tx-24"></i></a>
                         <%}else{%>
                    <a href="../participantes/menuCA.jsp#cajasMenu" class="nav-link <%if(planSeleccionado!=null && planSeleccionado.equals("3")){%>active<%}%>"><i class="icon ion-cube tx-24"></i></a>
                    <%}%>
                </li>
                        <%}%>
                    <%if (permisosPlan.get("4") != null) {
                            //textTit4 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante4Temp))).getIdGrupo(),99);%>
                <li class="nav-item">
                    <a href="#planEduMenu" class="nav-link"><i class="icon ion-ios-book-outline tx-24"></i></a>
                </li>
                        <%}%>
                <%if(permisosPlan.get("1") == null){%>
                <li class="nav-item">
                    <a class="nav-link"></a>
                </li>
                <%}if(permisosPlan.get("2") == null){%>
                <li class="nav-item">
                    <a class="nav-link"></a>
                </li>
                <%}if(permisosPlan.get("3") == null){%>
                <li class="nav-item">
                    <a class="nav-link"></a>
                </li>
                <%}if(permisosPlan.get("4") == null){%>
                <li class="nav-item">
                    <a class="nav-link"></a>
                </li>
                <%}%>
            </ul>

            <div class="tab-content">
                <%if (permisosPlan.get("1") != null && planSeleccionado!=null && planSeleccionado.equals("1")) {%>
                <div id="fondosMenu" class="tab-pane active">
                    <ul class="nav am-sideleft-menu">
                        <li class="nav-item">
                            <a href="../participantes/menuFA.jsp" class="nav-link active">
                                <i class="icon ion-ios-upload-outline"></i>
                                <span><%=(String) parametrosA.get("99")%></span>
                            </a>
                        </li><!-- nav-item -->
                        <li class="nav-item">
                            <a href="../participantes/menuReportesParticipante.jsp?plan=1" class="nav-link">
                                <i class="icon ion-document-text"></i>
                                <span>Reportes</span>
                            </a>
                        </li><!-- nav-item -->
                        <%if (((String) parametrosA.get("10")).equals("Si") & ((String) parametrosA.get("190")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesPrestamo/solicitarPrestamo.jsp?plan=1" class="nav-link">
                                <i class="icon ion-cash"></i>
                                <span>Solicitar pr&eacute;stamo</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("217")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesRetiros/retirosSaldo.jsp?plan=1" class="nav-link with-sub">
                                <i class="icon ion-arrow-down-c"></i>
                                <span>Solicitar retiro</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            String calculadora = (String) parametrosA.get("78");
                            if (calculadora != null && (calculadora.equals("1") || calculadora.equals("2") || calculadora.equals("3"))) {
                                String enlaceCalculadora = "";
                                if (calculadora.equals("1")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDePrestamos.jsp";
                                } else if (calculadora.equals("2")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDeUniversidades.jsp";
                                } else if (calculadora.equals("3")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDePrestamosGeneral.jsp";
                                }
                        %>
                        <li class="nav-item">
                            <a href="" class="nav-link with-sub">
                                <i class="icon ion-ios-navigate-outline"></i>
                                <span><a href="<%=enlaceCalculadora%>">Calculadora</a></span>
                            </a>
                        </li><!-- nav-item -->
                        <%}%>
                    </ul>
                </div><!-- #fondosMenu -->
                <%}
                    if (permisosPlan.get("2") != null && planSeleccionado!=null && planSeleccionado.equals("2")) {%>
                <div id="pensionesMenu" class="tab-pane active">
                    <ul class="nav am-sideleft-menu">
                        <li class="nav-item">
                            <a href="../participantes/menuPP.jsp" class="nav-link active">
                                <i class="icon ion-ios-upload-outline"></i>
                                <span><%=(String) parametrosA.get("99")%></span>
                            </a>
                        </li><!-- nav-item -->
                        <li class="nav-item">
                            <a href="" class="nav-link with-sub">
                                <i class="icon ion-document-text"></i>
                                <span><a href="../participantes/menuReportesParticipante.jsp?plan=2">Reportes</a></span>
                            </a>
                        </li><!-- nav-item -->
                    </ul>
                </div><!-- #pensionesMenu -->
                <%}
                    if (permisosPlan.get("3") != null && planSeleccionado!=null && planSeleccionado.equals("3")) {%>
                <div id="cajasMenu" class="tab-pane active">
                    <ul class="nav am-sideleft-menu">
                        <li class="nav-item">
                            <a href="../participantes/menuCA.jsp" class="nav-link active">
                                <i class="icon ion-ios-upload-outline"></i>
                                <span><%=(String) parametrosA.get("99")%></span>
                            </a>
                        </li><!-- nav-item -->
                        <li class="nav-item">
                            <a href="../participantes/menuReportesParticipante.jsp?plan=3" class="nav-link">
                                <i class="icon ion-document-text"></i>
                                <span>Reportes</span>
                            </a>
                        </li><!-- nav-item -->
                        <%if (((String) parametrosA.get("10")).equals("Si") & ((String) parametrosA.get("190")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesPrestamo/solicitarPrestamo.jsp?plan=3" class="nav-link">
                                <i class="icon ion-cash"></i>
                                <span>Solicitar pr&eacute;stamo</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("217")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesRetiros/retirosSaldo.jsp?plan=3" class="nav-link">
                                <i class="icon ion-arrow-down-c"></i>
                                <span>Solicitar retiro</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("248")).equals("Si") | ((String) parametrosA.get("212")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesHerramientas/cuotasApo.jsp?plan=3" class="nav-link with-sub">
                                <i class="icon ion-android-sync"></i>
                                <span>Modificaci&oacute;n de cuotas</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("212")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesHerramientas/reporteDeposito.jsp?plan=3" class="nav-link">
                                <i class="icon ion-arrow-up-c"></i>
                                <span>Reporte Dep&oacute;sito</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("59")).equals("3")) {
                                if (((String) parametrosA.get("240")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesReportes/beneficiariosUniversidades.jsp?plan=3" class="nav-link">
                                <i class="icon ion-ios-personadd"></i>
                                <span>Personas designadas</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("241")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesReportes/beneficiariosAportaciones.jsp?plan=3" class="nav-link">
                                <i class="icon ion-ios-people"></i>
                                <span>Beneficiarios aportaciones</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("242")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="" class="nav-link with-sub">
                                <i class="icon ion-ios-filing-outline"></i>
                                <span><a href="../participantesReportes/beneficiariosSeguros.jsp?plan=3">Beneficiarios seguros</a></span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            if (((String) parametrosA.get("243")).equals("Si")) {%>
                        <li class="nav-item">
                            <a href="../participantesReportes/beneficiariosSeguros.jsp?plan=3" class="nav-link with-sub">
                                <i class="icon ion-ios-people-outline"></i>
                                <span>Aseguradora</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}
                            }
                            String calculadora = (String) parametrosA.get("78");
                            if (calculadora != null && (calculadora.equals("1") || calculadora.equals("2") || calculadora.equals("3"))) {
                                String enlaceCalculadora = "";
                                if (calculadora.equals("1")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDePrestamos.jsp";
                                } else if (calculadora.equals("2")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDeUniversidades.jsp";
                                } else if (calculadora.equals("3")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDePrestamosGeneral.jsp";
                                }
                        %>
                        <li class="nav-item">
                            <a href="<%=enlaceCalculadora%>" class="nav-link with-sub">
                                <i class="icon ion-ios-calculator"></i>
                                <span>Calculadora</span>
                            </a>
                        </li><!-- nav-item -->
                        <%}%>
                    </ul>
                </div><!-- #cajasMenu -->
                <%}
                    if (permisosPlan.get("4") != null && planSeleccionado!=null && planSeleccionado.equals("4")) {%>
                <div id="planEduMenu" class="tab-pane">
                    <ul class="nav am-sideleft-menu">
                        <li class="nav-item">
                            <a href="../participantes/menuCA.jsp" class="nav-link active">
                                <i class="icon ion-ios-upload-outline"></i>
                                <span><%=(String) parametrosA.get("99")%></span>
                            </a>
                        </li><!-- nav-item -->
                        <li class="nav-item">
                            <a href="" class="nav-link with-sub">
                                <i class="icon ion-document-text"></i>
                                <span><a href="../participantes/menuReportesParticipante.jsp?plan=4">Reportes</a></span>
                            </a>
                        </li><!-- nav-item -->
                        <%
                            String calculadora = (String) parametrosA.get("78");
                            if (calculadora != null && (calculadora.equals("1") || calculadora.equals("2") || calculadora.equals("3"))) {
                                String enlaceCalculadora = "";
                                if (calculadora.equals("1")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDePrestamos.jsp";
                                } else if (calculadora.equals("2")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDeUniversidades.jsp";
                                } else if (calculadora.equals("3")) {
                                    enlaceCalculadora = "../operacionReportes/calculadoraDePrestamosGeneral.jsp";
                                }
                        %>
                        <li class="nav-item">
                            <a href="" class="nav-link with-sub">
                                <i class="icon ion-ios-navigate-outline"></i>
                                <span><a href="<%=enlaceCalculadora%>">Calculadora</a></span>
                            </a>
                        </li><!-- nav-item -->
                        <%}%>
                    </ul>
                </div>
            </div><!-- #planEduMenu -->
            <%}%>
        </div><!-- tab-content -->
    </div><!-- am-sideleft -->

    <div class="am-mainpanel">
        <div class="am-pagetitle">
            <h5 class="am-title"><%=(String) parametrosA.get("99")%></h5>
        </div><!-- am-pagetitle -->

        <div class="am-pagebody">

