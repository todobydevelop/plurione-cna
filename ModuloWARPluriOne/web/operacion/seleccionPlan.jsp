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
        <title>Grupo Salinas - PluriOne</title>
        <link rel="stylesheet" href="../general.css">
        <style type="text/css">
            .fondo{
                position:absolute;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background: #00227B;
                background: -webkit-linear-gradient(#00227B, #0145AA); /* For Safari 5.1 to 6.0 */
                background: -o-linear-gradient(#00227B, #0145AA); /* For Opera 11.1 to 12.0 */
                background: -moz-linear-gradient(#00227B, #0145AA); /* For Firefox 3.6 to 15 */
                background: linear-gradient(#00227B, #0145AA); /* Standard syntax */
            }
            .boton_general{
                border:1px solid #202C44; -webkit-border-radius: 1px; -moz-border-radius: 1px;border-radius: 1px;
                font-size:12px;font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; padding: 15px 30px 15px 30px; text-decoration:none; display:inline-block;text-shadow: -1px -1px 0 rgba(0,0,0,0.3); color: #FFFFFF;
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#202C44));
                background-image: -webkit-linear-gradient(top, #202C44, #202C44);
                background-image: -moz-linear-gradient(top, #202C44, #202C44);
                background-image: -ms-linear-gradient(top, #202C44, #202C44);
                background-image: -o-linear-gradient(top, #202C44, #202C44);
                background-image: linear-gradient(to bottom, #202C44, #202C44);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#202C44);
            }
            .boton_general:hover{
                font-size:12px;font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; padding: 15px 30px 15px 30px; text-decoration:none; display:inline-block;text-shadow: -1px -1px 0 rgba(0,0,0,0.3); color: #FFFFFF;
                border:1px solid #202C44; color: #FFFFFF;
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#506895));
                background-image: -webkit-linear-gradient(top, #202C44, #506895);
                background-image: -moz-linear-gradient(top, #202C44, #506895);
                background-image: -ms-linear-gradient(top, #202C44, #506895);
                background-image: -o-linear-gradient(top, #202C44, #506895);
                background-image: linear-gradient(to bottom, #202C44, #506895);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#506895);
            }
            .boton_general:visited{
                color:#FFF;
            }
            #contenedor{
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            }  
            #cabecera{
                position:relative;
                height:25%;  
            }  
            #menu{  
                position:relative;
                height:5%;  
            }  
            #izquierda{  
                height:70%;
                float:left;  
                width:0%;  
            }  
            #contenido{
                position: absolute;
                left:10%;  
                align-content: center;
                right: 10%;
                top: 250px;
            } 
            #contenido_centrable{
                width:200px;height:50px;margin:5px auto;text-align: center;
            } 
            #pie{  
                height:5%;  
                background-color:#f1f1f2;  
                clear:both;  
            } 
            .boton_salir{
                position:absolute;
                bottom:0;
                right:8%;
            }
            .logo{
                position:absolute;
                top:10%;
                left:5%;
            }
            .ligas{
                position:absolute;
                top:30%;
                left:15%;
            }
            .textoLinks {
                font-size : 20px;
                font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
                color: #000;
                padding: 5px;
            }
            .textoLinks:Hover {
                color: #0140A5;
                font-size : 20px;
                font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
                text-decoration:underline;
            }

            .centrado{
                align-items: center;
                padding: 10px;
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
                <div class="fondo"></div>
                <div class="logo"><img src="../logo_blanco.png" height="90" width="auto"></div>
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
            <div id ="pie"></div>  
        </div>  
    </body>
</html>
<%}%>
