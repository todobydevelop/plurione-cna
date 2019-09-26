<%@page contentType="text/html" import="sis.ejb.*,java.io.*,java.util.*" session="true" %>
<html>
<head>
<title>
<%
int idBitacora = 0;
String nombreArchivo="";
if(request.getParameter("idBitacora") != null)
{
	idBitacora = Integer.parseInt(request.getParameter("idBitacora"));
	try
	{
		nombreArchivo = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombreArchivo(idBitacora);
	}catch(Exception e){
		System.out.println("Error al llamar a: traerNombreArchivo("+idBitacora+")");
		e.printStackTrace();
	}
}
%>
<%= nombreArchivo%>
</title>
</head>
<body bgcolor="#ffffff">
<%
//Permite leer el blob o clob

if(idBitacora != 0)
{
	try
	{
//		BufferedReader reader = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().leerBitacora(idBitacora);
		ArrayList arrayList =  new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().leerBitacora(idBitacora);

		Iterator iterador = arrayList.listIterator();

		while( iterador.hasNext()) {
			response.setContentType("text/html");
			String s = (String) iterador.next();
			out.println("<font size=\"2\">"+s+"</font><br>");
		}
/*
		if(reader != null)
		{
			response.setContentType("text/html");
			String linea= reader.readLine();
			while(linea!=null)
			{
				out.println("<font size=\"2\">"+linea+"</font><br>");
				linea= reader.readLine();
			}
		}else{
			System.out.println("No hay archivo");
		}
*/
	}catch(Exception e)
	{
		System.out.println("Desde verArchivo.jsp error al llamar a: leerBitacora("+idBitacora+")");
		e.printStackTrace();
	}
}
else
{
	out.println("Error: No hay idBitacora, especifique uno");
}
%>
</body>
</html>
