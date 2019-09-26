<%@page contentType="text/html" import="sis.neg.*,java.util.*" session="true" %>
<%
ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaLlave = texto.getString("rutaLlave");
String clave= request.getParameter("clave");
String cifrado=rutaLlave+"Key10";
new sis.neg.Cripto().encripta(clave,rutaLlave+"sinCifrar.txt",cifrado);

%>
<html>
<head>
<title>
cifrado
</title>
</head>
<body bgcolor="#ffffff">
<h1>
Cifrando
</h1>
<p>Archivo cifrado:<%=cifrado%></p>
</body>
</html>
