<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
    Hashtable permisosPlan = (Hashtable) session.getAttribute("permisosPlan");
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
    int CALLCENTER = 5;
    int CONTRALORIA = 6;

    session.setAttribute("ObjGrupo", null);

%>
<%if (objUsuario.getTipo() == CALLCENTER || objUsuario.getTipo() == CONTRALORIA) {
        if (HerramientasStrings.contains(request.getHeader("Referer"), "menuArriba.swf")) { %>
<jsp:forward page="salir.jsp?error=1"></jsp:forward>
<% } else {%>
<jsp:forward page="entrada.jsp?plan=3"></jsp:forward>
<%} %>
<%} else {%>
<html>
    <head>
        <title>Corporativo de Negocios y Administracion - Servicios y Productos Financieros</title>
        <link rel="stylesheet" href="../general.css">
        <style type="text/css">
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
                background-color: #0090D7;
            }
            .boton_general:hover{   
                width:86px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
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
            .boton_general:visited{ 
                width:86px;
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
                background-color: #0090D7;
            }
            #contenedor{
                position:relative;
                height:100%;
                min-height: 600px;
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
                background-color:#0140A5;  
                bottom : 0px;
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
                height:100px;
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
                color: #0090D7;
                padding: 5px;
            }

            .textoLinks:Visited {
                font-size : 16px;
                font-weight: bold;
                color: #0090D7;
            }

            .textoLinks:Active {
                font-size : 16px;
                font-weight: bold;
                color: #0090D7;
            }

            .textoLinks:Hover {
                color: #000;
                font-size : 16px;
                text-decoration:underline;
            }

            .centrado{
                align-items: center;
                padding: 10px;
                top:50px;
            }
            .centrado:Hover{
                color: #0140A5;
                text-decoration:underline;
                transform: scale(1.05);
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
                padding: 15px;
            }
        </style>
        <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" rel="stylesheet"
              integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">
    </head>
    <body>
        <div id ="contenedor">
            <div id ="cabecera">
                <div class="logo"><img width="180" height="auto" src="../logo_blanco.png"></div>
            </div>  
            <div id ="menu">
                <div class="boton_salir">
                    <a class="boton_general" href="salir.jsp">Salir</a>
                </div>
            </div>  
            <div id ="izquierda"></div>  
            <div id="contenido" class="row">
                <div class="col-sm-4">
                    <div class="card bg-light centrado">
                        <a class="textoLinks" href="entrada.jsp?plan=1">Fondos de ahorro</a>
                        <a class="textoLinks" href="entrada.jsp?plan=1"><img width="315" height="210" src="../imagenes/fondo_ahorro.jpg"/></a>
                    </div>
                </div>
                <div class="col-sm-4">
                    <div class="card bg-light centrado">
                        <a class="textoLinks" href="entrada.jsp?plan=2">Plan de Pensiones</a>
                        <a class="textoLinks" href="entrada.jsp?plan=2"><img width="315" height="210" src="../imagenes/pensiones.jpg"/></a>
                    </div>
                </div>
                <div class="col-sm-4">
                    <div class="card bg-light centrado">
                        <a class="textoLinks" href="entrada.jsp?plan=3">Caja de Ahorro</a>
                        <a class="textoLinks" href="entrada.jsp?plan=3"><img width="315" height="210" src="../imagenes/caja_ahorro.jpg"/></a>
                    </div>
                </div>
            </div>  
        </div> 
        <div id ="pie"></div>  
    </body>
</html>
<%}%>
