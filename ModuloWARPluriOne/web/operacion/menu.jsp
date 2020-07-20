<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.Hashtable"%>
<%@page errorPage="../operacion/errorPage.jsp"%>
<%@page autoFlush="true" buffer="1024kb"%>
<%
    response.setHeader("Cache-control", "no-cache");
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
    int CONTRALORIA = 6;
    int CALLCENTER = 5;

    if (objUsuario != null) {
        String nombreUsuario = "";
        String nombreEmpresa = "";
        String swfACargar = request.getAttribute("swf") == null ? "../operacion/centroVacio.swf" : (String) request.getAttribute("swf");

        ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
        String plan = (String) session.getAttribute("plan");
        Hashtable parametrosA=null;
        if (objGrupo != null) {
            nombreEmpresa = objGrupo.getNombre();
             parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
            //	swfACargar += "&pubc="+((String)parametrosA.get("78"));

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
%>
<html>
    <head>
        <title>Grupo Salinas - Record Keeping</title>
        <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link rel="stylesheet" href="../general.css">
        <link href="../style_val.css" rel="stylesheet"/>
        <script src="https://code.jquery.com/jquery-1.9.1.js"></script>
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.6.3/css/all.css" integrity="sha384-UHRtZLI+pbxtHCWp1t77Bi1L4ZtiqrqD80Kn4Z8NTSRyMA2Fd33n5dQ8lWUE00s/" crossorigin="anonymous">
        <script>
            $(document).ready(function () {
                $("#passUser3").keyup(function (e) {
                    validarPassword(e);
                });

                $('.modificar').click(function (e) {
                    validarPassword(e);
                });

                function validarPassword(e) {
                    var password = $("#passUser3").val();
                    if (password.length <= 6) {
                        $("#passUser3").css('border-color', '#FF0000');
                        $("#mensaje1").fadeIn();
                        e.preventDefault();
                    } else {
                        $("#passUser3").css('border-color', '#28921f');
                        $("#mensaje1").fadeOut();
                    }
                }

                $("#loginEmp").keyup(function () {
                    var nombre = $('#loginEmp').val();
                    $.get('validarLogin.jsp', {loginEmp: nombre},
                            function (responseText) {
                                $('#mensaje2').html(responseText);
                            });
                });

            });
        </script>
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
                border:1px solid #202C44; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; 
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#202C44));
                background-image: -webkit-linear-gradient(top, #202C44, #202C44);
                background-image: -moz-linear-gradient(top, #202C44, #202C44);
                background-image: -ms-linear-gradient(top, #202C44, #202C44);
                background-image: -o-linear-gradient(top, #202C44, #202C44);
                background-image: linear-gradient(to bottom, #202C44, #202C44);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#202C44);
            }
            .boton_general:hover{   
                width:86px;
                border:1px solid #202C44; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#506895));
                background-image: -webkit-linear-gradient(top, #202C44, #506895);
                background-image: -moz-linear-gradient(top, #202C44, #506895);
                background-image: -ms-linear-gradient(top, #202C44, #506895);
                background-image: -o-linear-gradient(top, #202C44, #506895);
                background-image: linear-gradient(to bottom, #202C44, #506895);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#506895);
                color: #FFFFFF;
            }
            #contenedor{
                position:relative;
                height:100%;
                min-height: 800px;
            }  
            #cabecera{
                position:relative;
                height:192px;  
            }
            #menu{  
                position:absolute;
                height:5%;  
                top:160px;
                left:200px;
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
                border:1px solid #fff;
                position:relative;
                width:88px;
                float: left;
            }
            .boton_menu a:visited{
                color:#fff;
            }
            .logo{
                position:absolute;
                padding-top: 20px;
                left:1%;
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
                background-color:#0140A5;  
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
                background-color:#eaeaea;  
            }  

            #contenido_menu_lateral{
                position:absolute;
                left: 31px;
                top: 34px;
                width: 163px;
                height: 420px;
                background-color:#eaeaea;  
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
                color: #FFF;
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
                color: #202C44;
            }

            #titulo_menu_superior{
                position:absolute;
                top: 161px;
                left: 10px;
                width: 184px;
                height: 42px;
                background-color:#0140A5;  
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
                top: 30px;
                right: 10%;
                left:280px;
                height: 120px;
                color: #fff;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding: 10px;
                border-radius: 10px;
                background: #00227B;
                background: -webkit-linear-gradient(#00227B, #0145AA); /* For Safari 5.1 to 6.0 */
                background: -o-linear-gradient(#00227B, #0145AA); /* For Opera 11.1 to 12.0 */
                background: -moz-linear-gradient(#00227B, #0145AA); /* For Firefox 3.6 to 15 */
                background: linear-gradient(#00227B, #0145AA); /* Standard syntax */
            }

            #datos_encabezado_nombre_usuario{
                position:absolute;
                top: 2px;
                right: 10px;
                width: 378px;
                height: 18px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_nombre_empresa{
                position:absolute;
                top: 20px;
                right: 10px;
                width: 600px;
                height: 18px; 
                text-align: right;
                font-size : 14px;
                font-weight: bold;
            }

            #datos_encabezado_fecha_inicio_titulo{
                position:absolute;
                top: 48px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_inicio_input{
                position:absolute;
                top: 48px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_fin_titulo{
                position:absolute;
                top: 66px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_fin_input{
                position:absolute;
                top: 66px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_dias_fin_fondo_titulo{
                position:absolute;
                top: 84px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_dias_fin_fondo_input{
                position:absolute;
                top: 84px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_numero_participantes_titulo{
                position:absolute;
                top: 48px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_numero_participantes_input{
                position:absolute;
                top: 48px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_ultimo_movimiento_titulo{
                position:absolute;
                top: 66px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_ultimo_movimiento_input{
                position:absolute;
                top: 66px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_solicitudes_titulo{
                position:absolute;
                top: 84px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_solicitudes_input{
                position:absolute;
                top: 84px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_saldo_total_titulo{
                position:absolute;
                top: 102px;
                right: 95px;
                width: 120px;
                height: 30px;
                font-size : 16px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_saldo_total_input{
                position:absolute;
                top: 104px;
                right: 0px;
                width: 88px;
                height: 18px; 
                text-align: left;
            }

            #menu_user_logout{
                position:absolute;
                top: 0px;
                right: 5%;
                width: 400px;
                height: 50px; 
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
                color: #0140A5;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-bottom: -1px; 
                float: left;
            }

            #menu_user_logout a:hover{
                color: #FFF;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-bottom: -1px; 
                border:1px solid #202C44; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#506895));
                background-image: -webkit-linear-gradient(top, #202C44, #506895);
                background-image: -moz-linear-gradient(top, #202C44, #506895);
                background-image: -ms-linear-gradient(top, #202C44, #506895);
                background-image: -o-linear-gradient(top, #202C44, #506895);
                background-image: linear-gradient(to bottom, #202C44, #506895);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#506895);
            }
            .imagen_empresa {
                width: 80px;
                height: 40px;
                overflow: hidden;
                margin: 10px;
                position: relative;
            }
            .imagenEmpresa > .crop {
                position:absolute;
                left: -100%;
                right: -100%;
                top: -100%;
                bottom: -100%;
                margin: auto;
                min-height: 100%;
                min-width: 100%;
            }
            .lista-alternada tr:nth-child(even) {background: #eaeaea}
            .lista-alternada tr:nth-child(odd) {background: #FFF}
        </style>
        <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
    </head>
    <body>
        <div id ="contenedor">
            <jsp:include page="../operacion/menuSuperior.jsp"/>
            <div id ="izquierda">
                <%
                if (swfACargar.contains("centroVacio.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp"/>
                <%} else if (swfACargar.contains("menuReglasFA.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuReglasFA" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuReglasPP.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuReglasPP" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuUsuariosFA.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuUsuariosFA" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuReportesFA.swf")) {
                     parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String tasaP = (String) parametrosA.get("8");
                    String solicitanteP = ((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre();
                    String fechaFinP = HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosA.get("2")));
                    String verIndividualesP = (String) session.getAttribute("tipoUsuario");
                    String opP = "1";
                    if (((String) parametrosA.get("180")).equals("Si")) {
                        opP = "2";
                    }
                    String pubcP = ((String) parametrosA.get("78"));
                    String verFormatos = "";
                    String verDepositosExtraordinarios = "";
                    if (((String) parametrosA.get("59")).equals("3")) {
                        verFormatos="1";
                    }
                    if (((String) parametrosA.get("59")).equals("4")) {
                        verDepositosExtraordinarios="1";
                    }
                %>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuReportesFA" />
                    <jsp:param name="tasa" value="<%=tasaP%>" />
                    <jsp:param name="solicitante" value="<%=solicitanteP%>" />
                    <jsp:param name="fechaFin" value="<%=fechaFinP%>" />
                    <jsp:param name="verIndividuales" value="<%=verIndividualesP%>" />
                    <jsp:param name="op" value="<%=opP%>" />
                    <jsp:param name="pubc" value="<%=pubcP%>" />
                    <jsp:param name="verFormatos" value="<%=verFormatos%>" />
                    <jsp:param name="verDepositosExtraordinarios" value="<%=verDepositosExtraordinarios%>" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuReportesPP.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuReportesPP" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuOperacionesFA.swf")) {
                     parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String repartirIntereses = (String) parametrosA.get("59");
                %>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuOperacionesFA" />
                    <jsp:param name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
                    <jsp:param name="repartirIntereses" value="<%=repartirIntereses%>" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuOperacionesPP.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuOperacionesPP" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuOperativosFA.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuOperativosFA" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuIndicesFA.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuIndicesFA" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuOperativosPP.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuOperativosPP" />
                </jsp:include>
                <%}else if (swfACargar.contains("menuIndicesPP.swf")) {%>
                <jsp:include page="../operacion/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuIndicesPP" />
                </jsp:include>
                <%}else {%>
                <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="190" height="400" id="<%= swfACargar.substring(0, swfACargar.indexOf(".swf"))%>" align="middle">
                    <param name="allowScriptAccess" value="sameDomain"/>
                    <param name="movie" value="<%= swfACargar%>?ver=2"/>
                    <param name="quality" value="high"/>
                    <param name="bgcolor" value="#ffffff"/>
                    <embed
                        src="<%= swfACargar%>?ver=2"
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
                <%}%>
            </div>  
            <script src="../popcalendar.js" type="text/javascript"></script>
            <div id ="contenido">
                <TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" WIDTH="100%" HEIGHT="100%">
                    <TR>
                        <TD HEIGHT="120" valign="top">
