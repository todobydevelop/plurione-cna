<%@page contentType="text/html" import="mx.com.plurione.obj.*,mx.com.plurione.neg.*,java.util.*" session="true"%>
<%
    response.setHeader("Cache-Control", "no-cache");
    response.setHeader("Cache-Control", "no-store");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    String mensaje = request.getParameter("mensaje");
%>
<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" />
        <title>Bienvenidos a Sistema de Individualizaci&oacute;n</title>

        <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
        <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 

        <script type="text/JavaScript">
            function envia()
            {
                    var F1=document.frmLogin;

                    document.frmLogin.usr.value="";
                    document.frmLogin.psw.value="";

                    if(F1.txtPas.value=='')
                    {
                            alert("Favor de capturar la Clave");
                            F1.txtPas.focus();
                            return false;
                    }
                    else if(F1.txtUsr.value=='')
                    {
                            alert("Favor de capturar el Usuario");
                            F1.txtUsr.focus();
                            return false;
                    }
                    else
                    {	
                            document.frmLogin.usr.value=F1.txtUsr.value;
                            document.frmLogin.psw.value=F1.txtPas.value;
                            document.frmLogin.action="accesar.jsp";
                            document.frmLogin.submit();
                    }
                    F1.txtPas.value='';
            }
        </script>
        <link href="../general.css" rel="stylesheet" type="text/css" />
        <style type="text/css">
            body {
                margin-left: 0px;
                margin-top: 0px;
            }
            .boton_menu{
                border:1px solid #fff;
                position:relative;
                width:100%;
                padding-top: 10px
            }
            .boton_menu a:visited{
                color:#fff;
            }
            .boton_general{ 
                width:110px;
                border:1px solid #117F40; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Avenir', 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; 
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #117F40; background-image: -webkit-gradient(linear, left top, left bottom, from(#117F40), to(#117F40));
                background-image: -webkit-linear-gradient(top, #117F40, #117F40);
                background-image: -moz-linear-gradient(top, #117F40, #117F40);
                background-image: -ms-linear-gradient(top, #117F40, #117F40);
                background-image: -o-linear-gradient(top, #117F40, #117F40);
                background-image: linear-gradient(to bottom, #117F40, #117F40);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#117F40, endColorstr=#117F40);
            }
            .boton_general:hover{   
                width:110px;
                border:1px solid #117F40; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Avenir', 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #117F40; background-image: -webkit-gradient(linear, left top, left bottom, from(#117F40), to(#3CB353));
                background-image: -webkit-linear-gradient(top, #117F40, #3CB353);
                background-image: -moz-linear-gradient(top, #117F40, #3CB353);
                background-image: -ms-linear-gradient(top, #117F40, #3CB353);
                background-image: -o-linear-gradient(top, #117F40, #3CB353);
                background-image: linear-gradient(to bottom, #117F40, #3CB353);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#117F40, endColorstr=#3CB353);
                color: #FFFFFF;
            }

        </style>
    </head>

    <body>
        <table border="0" height="100%" width="1024px" align="center" cellpadding="0" cellspacing="2"><tr align="center" valign="middle"><td>
                    <table border="0" align="center" cellpadding="0" cellspacing="2" bgcolor="#F2F2F2" class="estilos_menu">
                        <tr>    
                            <td><div align="center"><img src="../imagenes/logoPluri.png" alt=""/></div></td>
                        </tr>
                        <tr>    
                            <td class="Titulos"><div align="center" class="TituloAzul">Sistema de Individualizaci&oacute;n</div></td>
                        </tr>
                    </table>
                    <p>&nbsp;</p>
                    <p>&nbsp;</p>
                    <form name="frmLogin" method="POST" border="0" action="accesar.jsp">
                        <input type="hidden" name="lastLogonForm" value="<%= new java.util.Date().getTime()%>" />
                        <table border="0" align="center" cellpadding="0" cellspacing="2" bgcolor="#F2F2F2" class="estilos_menu">

                            <tr>
                                <td colspan="2" align="center"><label><p>&nbsp;</p></label></td>
                            </tr>
                            <%if (mensaje != null) {%>
                            <tr>
                                <td colspan="2" align="center" class="textoError">Datos incorrectos, verificar.</td>
                            </tr>
                            <%}%>

                            <tr>
                                <td align="right" class="TitulosGris">Usuario</td>
                                <td class="inp"><label>
                                        <div align="left">
                                            <input name="j_username" type="text" class="estilos_menu" size="12" maxlength="<%=NegConstantes.LongitudesCampos.USUARIO%>"/>
                                            <input type="hidden" name="usr"/>
                                        </div>
                                    </label></td>
                            </tr>

                            <tr>
                                <td align="right" class="TitulosGris">Clave</td>
                                <td class="inp"><div align="left">
                                        <input name="j_password" type="password" class="estilos_menu" size="12" maxlength="<%=NegConstantes.LongitudesCampos.CONTRASENIA%>"/>
                                        <input type="hidden" name="psw"/>
                                    </div>          
                                </td>                  
                            </tr>
                                                 
                            <tr>
                                <td align="center" colspan="2" >
                                        <div class="boton_menu">
                                            <input type="submit" onclick="envia()" class="boton_general" id="btIniciar" value="Iniciar Sesion">
                                        </div>
                                    </td>          
                            </tr>

                            <tr>
                                <td colspan="2" align="center"><label><p>&nbsp;</p></label></td>
                            </tr>
                        </table>
                    </form>

                </td></tr></table>

    </body>
</html>
