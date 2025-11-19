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
        
        ObjGrupo objGrupo_1 = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(objParticipante.getIdGrupo());

%>
<!DOCTYPE html>    
<html>

    <head>
        <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <title>Corporativo de Negocios y Administracion - Servicios y Productos Financieros</title>
        <script src="https://code.jquery.com/jquery-1.9.1.js"></script>
        <link rel="stylesheet" href="../general.css">
        <link rel="stylesheet" href="../menu_estilos.css">
        <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
        <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
        <%if(false){%>
        
        <style type="text/css">
            body{
                margin-top:0;
            }
            .fondo{
                position:absolute;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background: #136aa0;
                background: -webkit-linear-gradient(#136aa0, #136aa0); /* For Safari 5.1 to 6.0 */
                background: -o-linear-gradient(#136aa0, #136aa0); /* For Opera 11.1 to 12.0 */
                background: -moz-linear-gradient(#136aa0, #136aa0); /* For Firefox 3.6 to 15 */
                background: linear-gradient(#136aa0, #136aa0); /* Standard syntax */
            }
            .boton_general{ 
                width:86px;
                display: table-cell;
                vertical-align: middle;
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; 
                text-decoration:none; 
                text-align: center;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #0090D7;
                border:1px solid #fff;
            }
            .boton_general:hover{   
                width:86px;
                display: table-cell;
                vertical-align: middle;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                text-decoration:none; 
                text-align: center;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #0090D7; background-image: -webkit-gradient(linear, left top, left bottom, from(#0140A5), to(#0090D7));
                background-image: -webkit-linear-gradient(top, #0140A5, #0090D7);
                background-image: -moz-linear-gradient(top, #0140A5, #0090D7);
                background-image: -ms-linear-gradient(top, #0140A5, #0090D7);
                background-image: -o-linear-gradient(top, #0140A5, #0090D7);
                background-image: linear-gradient(to bottom, #0140A5, #0090D7);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#0140A5, endColorstr=#0090D7);
                color: #FFFFFF;
            }
            #contenedor{
                position:relative;
                height:100%;
                min-height: 800px;
            }  
            #cabecera{
                position:relative;
                height:182px;
                background-color: #ccc;
                background-image: url("../imagenes/fondo_menu.jpg");
                background-repeat: no-repeat;
                background-size: 100%;
            }
            #menu{  
                position:absolute;
                height:5%;  
                top:160px;
                right:10%;
                width: 75%;
                height: 90px;
                z-index:100;
            }
            #izquierda{
                position: absolute;
                top:180px;
                height:70%;
                float:left;  
                width:0%;  
            }  
            #contenido{
                top: 0;
                left: 190px;
                position: relative;
                height:auto;  
                width:80%;
            } 
            #contenido_centrable{
                width:200px;height:50px;margin:5px auto;text-align: center;
            } 
            #pie{  
                clear: both;
                position: relative;
                height:32px;  
                width:100%;
                margin-top: 40px;
                background-color:#0140A5;  
                vertical-align : bottom;
                z-index: -1;
            }  
            .boton_salir{
                border:1px solid #fff;
                position:absolute;
                right:0;
            }
            .boton_salir_2{
                position:absolute;
                right:100px;
                z-index:100;
            }
            .boton_menu{
                position:relative;
                width:88px;
                float: right;
                display: table;
                height:50px;
            }
            .boton_menu a:visited{
                color:#fff;
            }
            .logo{
                position:absolute;
                padding-top: 20px;
                left:5%;
                top:0;
                width:250px;
                height:80px;
                background-color: #0090D7;
                text-align: center;
            }
            .ligas{
                position:absolute;
                top:30%;
                left:15%;
            }
            .textoLinks {
                font-size : 16px;
                font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
                text-decoration:underline;
                color: 90A38A;
                padding: 5px;
            }

            .textoLinks:Visited {
                color: 0047CA;
            }

            .textoLinks:Active {
                color: 0047CA;
            }

            .textoLinks:Hover {
                color: 202C44;
            }

            #menu_lateral{
                position:relative;
                top: 13px;
                width: 150px;
                height: 400px;
                background-color:#FFF;  
            }  

            #encabezado_menu_lateral{
                position:relative;
                left: 10px;
                width: 184px;
                height: 27px;
                background-color:#0090D7;  
                text-align: right;
            }   

            #encabezado_menu_lateral p{
                position:relative;
                top:8px;
                right: 5px;
                color: #FFF;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
            }  

            #barra_vertical_menu_lateral{
                position:absolute;
                left: 10px;
                top: 34px;
                width: 21px;
                height: 420px;
                background-color:#EAEAEA;  
            }  

            #contenido_menu_lateral{
                position:absolute;
                left: 31px;
                top: 34px;
                width: 163px;
                height: 420px;
                background-color:#EAEAEA;  
            }  

            #ligas_menu_lateral{
                position:absolute;
                left: 10px;
                top: 34px;
                width: 184px;
                height: 420px;
            }

            #ligas_menu_lateral p{
                position:relative;
                left: 6px;
                color: #000;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
            }

            #ligas_menu_lateral p a{
                color: #000;
                font-size : 11px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            }  

            #ligas_menu_lateral p a:hover{
                color: #0090D7;
            }

            #titulo_menu_superior{
                position:absolute;
                top: 161px;
                left: 10px;
                width: 184px;
                height: 42px;
                background-color:#0090D7;  
                text-align: right;
            }   

            #titulo_menu_superior p{
                position:absolute;
                right: 10px;
                top: 6px;
                color: #FFF;
                font-size : 16px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding:0;
                margin-block-start: 3px !important;
            }

            #datos_encabezado{
                position:absolute;
                top: 10px;
                right: 10%;
                width:450px;
                height: 75px;
                color: #fff;
                opacity: 0.8;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding: 10px;
                background: #000;
            }

            #datos_encabezado_nombre_usuario{
                position:absolute;
                top: 8px;
                right: 10px;
                width: 578px;
                height: 18px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_nombre_empresa{
                position:absolute;
                top: 45px;
                right: 10px;
                width: 400px;
                height: 18px; 
                text-align: right;
                font-size : 14px;
                font-weight: bold;
            }

            #datos_encabezado_fecha_inicio_titulo{
                position:absolute;
                top: 58px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_inicio_input{
                position:absolute;
                top: 58px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_fin_titulo{
                position:absolute;
                top: 76px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_fin_input{
                position:absolute;
                top: 76px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_dias_fin_fondo_titulo{
                position:absolute;
                top: 94px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_dias_fin_fondo_input{
                position:absolute;
                top: 94px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_numero_participantes_titulo{
                position:absolute;
                top: 58px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_numero_participantes_input{
                position:absolute;
                top: 58px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_ultimo_movimiento_titulo{
                position:absolute;
                top: 76px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_ultimo_movimiento_input{
                position:absolute;
                top: 76px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_solicitudes_titulo{
                position:absolute;
                top: 94px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_solicitudes_input{
                position:absolute;
                top: 94px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_saldo_total_titulo{
                position:absolute;
                top: 112px;
                right: 95px;
                width: 120px;
                height: 30px;
                font-size : 16px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_saldo_total_input{
                position:absolute;
                top: 114px;
                right: 0px;
                width: 88px;
                height: 18px; 
                text-align: left;
            }

            #menu_user_logout{
                position:absolute;
                top: 50px;
                right: 1%;
                width: 120px;
                height: 150px; 
                text-align: left;
                color: #0140A5;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            }

            #menu_user_logout_item{
                position: relative; 
                color: #0140A5;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 10px 15px; 
                margin-bottom: -1px; 
                float: left;
            }

            #menu_user_logout a{
                position: relative; 
                color: #0090D7;
                text-shadow: 1px 1px #fff;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-left: 1px; 
                float: left;
            }

            #menu_user_logout a:hover{
                color: #fff;
                text-shadow: 0px 0px #fff;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-left: 1px; 
                background-color: #0090D7;
            }
        </style>
        <%}%>
    </head>
    <body>
        <div id ="contenedor">
            <div id ="cabecera">
                <div class="logo"><a href="../participantes/entrada.jsp"><img width="180" height="auto" src="../logo_blanco.png" alt="Corporativo de Negocios y Administracion"></a></div>
            </div>  
            <div id ="titulo_menu_superior">
                <p></p>
            </div> 		
            <div id ="datos_encabezado">
                <div id ="datos_encabezado_nombre_usuario">
                    <%=objParticipante.getNombre()%>
                </div>  
                <div id ="datos_encabezado_nombre_empresa">
                    <%=objGrupo_1.getNombre()%>
                </div>  
            </div>  
            <div id ="menu">
                <div class="boton_menu">
                    <a class="boton_general" href="../participantes/salir.jsp">Salir</a>
                </div>
                <div class="boton_menu">
                    <a class="boton_general" href="../participantesDatosPersonales/modificarLoginYPaswwordParticipante.jsp">Perfil</a>
                </div>
<!--                <div class="boton_menu">
                    <a class="boton_general" href="../clientesUsuarios/administracionUsuarios4.jsp?ran=123">Usuarios</a>
                </div>-->
                <%if (permisosPlan.get("1") != null) {%>
                <div class="boton_menu">
                    <a class="boton_general" href="../participantes/menuFA.jsp">Fondo de Ahorro</a>
                </div>
                <%}%>
                <%if (permisosPlan.get("2") != null) {%>
                <div class="boton_menu">
                    <a class="boton_general" href="../participantes/menuPP.jsp">Plan de Pensiones</a>
                </div>
                <%}%>
                <%if (permisosPlan.get("3") != null) {%>
                <div class="boton_menu">
                    <a class="boton_general" href="../participantes/menuCA.jsp">Caja de Ahorro</a>
                </div>
                <%}%>
                <%if (permisosPlan.get("4") != null) {%>
                <div class="boton_menu">
                    <a class="boton_general" href="../participantes/menuCA.jsp">Fonac</a>
                </div>
                <%}%>
            </div>
            <div id ="izquierda">
                <div id ="menu_lateral">
                    <div id ="encabezado_menu_lateral">
                        <p><%=(String) parametrosA.get("99")%></p>
                    </div>
                    <div id ="barra_vertical_menu_lateral">

                    </div>
                    <div id ="contenido_menu_lateral">

                    </div>
                    <div id ="ligas_menu_lateral">
                        <%if (permisosPlan.get("1") != null && planSeleccionado != null && planSeleccionado.equals("1")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantes/menuReportesParticipante.jsp?plan=1">Reportes</a></p>
                            <%if (((String) parametrosA.get("10")).equals("Si") & ((String) parametrosA.get("190")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesPrestamo/solicitarPrestamo.jsp?plan=1">Solicitar pr&eacute;stamo</a></p>
                            <%}
            if (((String) parametrosA.get("217")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesRetiros/retirosSaldo.jsp?plan=1">Solicitar retiro</a></p>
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
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="<%=enlaceCalculadora%>">Calculadora</a></p>
                            <%}%>
                            <%}
            if (permisosPlan.get("2") != null && planSeleccionado != null && planSeleccionado.equals("2")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantes/menuReportesParticipante.jsp?plan=2">Reportes</a></p>
                            <%}
            if (permisosPlan.get("3") != null && planSeleccionado != null && planSeleccionado.equals("3")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantes/menuReportesParticipante.jsp?plan=3">Reportes</a></p>

                        <%if (((String) parametrosA.get("10")).equals("Si") & ((String) parametrosA.get("190")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesPrestamo/solicitarPrestamo.jsp?plan=3">Solicitar pr&eacute;stamo</a></p>
                            <%}
            if (((String) parametrosA.get("217")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesRetiros/retirosSaldo.jsp?plan=3">Solicitar retiro</a></p>
                            <%}
            if (((String) parametrosA.get("248")).equals("Si") | ((String) parametrosA.get("212")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesHerramientas/cuotasApo.jsp?plan=3">Modificaci&oacute;n de cuotas</a></p>
                            <%}
            if (((String) parametrosA.get("212")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesHerramientas/reporteDeposito.jsp?plan=3">Reporte Dep&oacute;sito</a></p>
                            <%}
                                if (((String) parametrosA.get("59")).equals("3")) {
                                    if (((String) parametrosA.get("240")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesReportes/beneficiariosUniversidades.jsp?plan=3">Personas designadas</a></p>
                            <%}
            if (((String) parametrosA.get("241")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesReportes/beneficiariosAportaciones.jsp?plan=3">Beneficiarios aportaciones</a></p>
                            <%}
            if (((String) parametrosA.get("242")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesReportes/beneficiariosSeguros.jsp?plan=3">Beneficiarios seguros</a></p>
                            <%}
            if (((String) parametrosA.get("243")).equals("Si")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantesReportes/beneficiariosSeguros.jsp?plan=3">Aseguradora</a></p>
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
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="<%=enlaceCalculadora%>">Calculadora</a></p>
                            <%}%>

                        <%}
            if (permisosPlan.get("4") != null && planSeleccionado != null && planSeleccionado.equals("4")) {%>
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../participantes/menuReportesParticipante.jsp?plan=4">Reportes</a></p>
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
                        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="<%=enlaceCalculadora%>">Calculadora</a></p>
                            <%}%>
                            <%}%>
                    </div>
                </div>
            </div>  
            <div id ="contenido">
                <BR><BR>
                <TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" WIDTH="100%" HEIGHT="100%">
                    <TR>
                        <TD HEIGHT="120" valign="top">            
