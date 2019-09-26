<%@page contentType="text/html" import="sis.ejb.*,java.io.*,java.util.*" session="true" %>
<html>
<head>
<title>
<%
String nombreArchivo="C:\\properties\\archivos\\carpetasTemporales\\archivosAportacion\\AportacionPensiones3.csv";
%>
</title>
</head>
<body bgcolor="#ffffff">
<%

	try
	{
        ArrayList arrayList =  new sis.ejb.AccesoEJB().inicializaEjbAportacion().leerArchivo(nombreArchivo);

		Iterator iterador = arrayList.listIterator();

		while( iterador.hasNext()) {
			response.setContentType("text/html");
			String s = (String) iterador.next();
			out.println("<font size=\"2\">"+s+"</font><br>");
		}
	}catch(Exception e)
	{
		e.printStackTrace();
	}

%>
</body>
</html>
