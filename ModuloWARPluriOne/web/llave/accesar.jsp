<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaHttp = texto.getString("rutaHttp");
	String usr = request.getParameter("usr");
	String psw = request.getParameter("psw");
	session.setAttribute("clave",psw);
	session.setAttribute("usr",usr);

	ObjUsuario objUsuario = new NegEntrar().verificar(usr,psw,session);
	if(objUsuario != null  && (objUsuario.getTipo()== 1 || objUsuario.getTipo()== 2)){
		%><html><head><title>MNet - Entrada a Administradores</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</head>
<body bgcolor="#FFFFFF">
<applet code="SignedAppletDemo.class"
   archive="SSignedApplet.jar"
   width=1 height=1>
   <param name="rutaServ" value="<%=rutaHttp%>"/>
</applet>
<p><center><strong><font color="#000000" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Validando la llave</font></strong></p>
<p><font color="#000000" size="2" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Este proceso puede ser tardado.</font> </p>
<p><font color="#000000" size="2" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Debe de aceptar la ejecuci&oacute;n de este applet para poder validar su llave.</font></center> </p>
</body></html>
<%
	}else{
		%><jsp:forward page="sinAcceso.jsp"></jsp:forward><%
}%>

</body>
</html>
