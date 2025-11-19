<%
    String mensaje = request.getParameter("mensaje");
%>
<!--[if lt IE 7]>      <html class="no-js lt-ie9 lt-ie8 lt-ie7"> <![endif]-->
<!--[if IE 7]>         <html class="no-js lt-ie9 lt-ie8"> <![endif]-->
<!--[if IE 8]>         <html class="no-js lt-ie9"> <![endif]-->
<!--[if gt IE 8]><!--> <html class="no-js"> <!--<![endif]-->
<head>
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
<style type="text/css"> 
*{-webkit-box-sizing:border-box;-moz-box-sizing:border-box;box-sizing:border-box}
body{background-color:#F1F1F1;margin:0}
button,input{margin:0;padding:0;border:none;font:inherit;color:inherit}
button,input[type="button"]{-webkit-appearance:none;-moz-appearance:none;appearance:none;cursor:pointer;display:block}
.right{float:right}
.container{padding-right:15px;padding-left:15px;margin-right:auto;margin-left:auto;position:relative;width:1024px;z-index:10}
.blue{color:#0090d7}
.bg-blue{background-color:#0090d7}
a.bg-blue{color:white}
button.bg-blue:hover{background-color:#006ea4}
.mb30{margin-bottom:30px}
body{font-size:16px;color:#000;font-family:'Lato', sans-serif;font-weight:400}
.f23{font-size:1.44em}
.white{color:white}
::-webkit-input-placeholder{color:#575757}
:-moz-placeholder{color:#575757}::-moz-placeholder{color:#575757}
:-ms-input-placeholder{color:#575757}
.btn{color:#FFF;font-size:0.75em;padding:8px 30px;text-align:center;display:inline-block;text-transform:uppercase}
input[type="text"],input[type="password"]{height:45px;width:100%;padding:10px;background-color:#FFF;border:1px solid #FFF}
.modal{display:none;position:fixed;top:0;left:0;z-index:999999;overflow:scroll;background-color:#000;background-color:rgba(0,0,0,0.8);top:0;left:0;z-index:999;width:100%;height:100%}
.modal .logo{height:110px;padding-top:30px}
.modal .container{width:500px}
.login{background-color:#030405;padding:45px 40px 30px;word-break:break-word}
.login .input,.login button{width:315px;margin:0 auto 25px}
.login .input{position:relative}
.login .input .icon{width:50px;height:45px;position:absolute;top:0;left:0;background:#AAA center center no-repeat}
.login .input .icon.lock{background-image:url(assets/img/icons/lock.png)}
.login .input .icon.key{background-image:url(assets/img/icons/key.png)}
.login .input input{padding-left:60px}
.login button{display:block;padding-top:15px;padding-bottom:15px}
</style>
  <link rel="icon" href="favicon.ico" type="image/vnd.microsoft.icon" /> 
  <link rel="shortcut icon" href="favicon.ico" type="image/vnd.microsoft.icon" /> 
  <link rel="apple-touch-icon" href="apple-touch-icon.png" />
  <link rel="apple-touch-icon" sizes="72x72" href="apple-touch-icon-72x72-precomposed.png" />
  <link rel="apple-touch-icon" sizes="114x114" href="apple-touch-icon-114x114-precomposed.png" />
  <link rel="apple-touch-icon" sizes="144x144" href="apple-touch-icon-144x144-precomposed.png" />

  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
  <meta http-equiv="Content-Language" content="es-MX" />
  <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no">

  <meta name="title" content="Corporativo de Negocios y Administracion" /> 
  <meta name="author" content="Corporativo de Negocios y Administracion" />
  <meta name="copyright" content="Corporativo de Negocios y Administracion" />
  <meta name="Language" content="Spanish" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="robots" content="all | index | follow" />

  <title>Corporativo de Negocios y Administracion - Servicios y Productos Financieros</title>
  
 

  <link href='https://fonts.googleapis.com/css?family=Lato:300,400,700,900' rel='stylesheet' type='text/css'>
<script>
    function verificaMensaje()
    {
        var mensaje = <%=mensaje%>;
            if(mensaje)
            {
                document.getElementById("login").style.display = "none";
                document.getElementById("error").style.display = "block";
            }else
            {
                document.getElementById("login").style.display = "block";
                document.getElementById("error").style.display = "none";
            }    
    }
</script>
</head>
<body onload="verificaMensaje()">
    
<div class="modal">

    <!--<a class="close-modal"></a>-->
    <div class="container">
        <div class="logo">
            <img src="assets/img/icons/logo.png" alt="">
            <div class="right" align="center"><p class="f20 blue"><strong>Acceso<br>Servicios en Línea</strong></p></div>
        </div>
    
        <div id="login" class="login"> 
            <form name="entradaUsuario" method="POST" action="accesar.jsp">
                <div class="white f23 mb30">Sistema de Fondos y Cajas de Ahorro</div>      
                <div class="input">
                    <span class="icon lock"></span>
                    <input type="text" placeholder="Clave de acceso" name="usr">
                </div>
                <div class="input">
                    <span class="icon key"></span>
                    <input type="password" placeholder="Contraseña" name="psw">
                </div>        
                <button class="btn btn-enviar bg-blue" onclick="submit">Enviar</button>   
            </form>
        </div> 
    
        <div id="error" style="display: none;">    
            <form name="entradaUsuarioError" method="POST" action="entradaUsuario.jsp">
                <div class="login">
                    <div class="mb30"><p class="f23 white">Acceso Inválido</p></div>
                    <div class="mb30" style="background-color:#0090D7; width:100%; padding:10px;">
                        <img src="assets/img/icons/error.png" align="center">
                    </div>
                    <div class="white">
                        <p class="mb20">Verifique los datos de acceso.</p>
                        <div align="center">             
                            <button class="btn btn-regresar bg-blue" onclick="verificaMensaje()">Intentar de Nuevo</button>        
                        </div>
                    </div>           
                </div>
          </form>
        </div>
  
    </div>
</div>
<script type="text/javascript" src="../resources/jquery.min.js"></script>
<script type="text/javascript" src="assets/js/site.js"></script>
</body>
</html>