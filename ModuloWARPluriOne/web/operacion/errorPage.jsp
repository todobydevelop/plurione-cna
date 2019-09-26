<%@page isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
body, html {
    height: 100%;
    margin: 0;
}

.bg {
    /* The image used */
    background-image: url("../imagenes/fondoError.png");

    /* Full height */
    height: 100%; 
    width: 100%; 

    /* Center and scale the image nicely */
    background-position: center;
    background-repeat: no-repeat;
    background-size: cover;
	
	display: table; 
	overflow: hidden;
}

.container {
	display: table-cell; 
	vertical-align: middle;
	text-align: center;
    width: 50%; 
	height: 100%;
	z-index: 10;
	
	color: white;
	font-family: Calibri;
	font-size: 24px;
	text-shadow: 2px 1px black;
}
</style>
</head>
<body>

<div class="bg">
<div class="container">
<p><b>Error en el Sistema.</b></p>
<p>Verifique que las opciones que seleccion&oacute; sean correctas,<br/>
si el problema persiste consulte a su Administrador de Sistemas.</p>
</div>
</div>
<!--
Error: <%=exception.getMessage()%>

Cause: <%=exception.getCause()%>

URI: <%=request.getRequestURI()%>

<% exception.printStackTrace(response.getWriter()); %>
-->

</body>
</html>