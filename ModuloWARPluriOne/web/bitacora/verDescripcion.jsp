<%@page contentType="text/html" import="sis.ejb.*,java.io.*,java.util.*" session="true" %>
<html>
<head>
<title>
Ver Descripcion
</title>
</head>
<body bgcolor="#ffffff">
<%
//Permite leer el blob o clob
int idBitacora = 0;

if(request.getParameter("idBitacora") != null)
{
	idBitacora = Integer.parseInt(request.getParameter("idBitacora"));

	try
	{
		//BufferedReader reader = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion().traerDescripcion(idBitacora);
		ArrayList arrayList =  new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion().traerDescripcion(idBitacora);
		Iterator iterador = arrayList.listIterator();

		while( iterador.hasNext()) {
			response.setContentType("text/html");
			String s = (String) iterador.next();
			out.println("<font size=\"2\">"+s+"</font><br>");
		}

	}catch(Exception e)
	{
		System.out.println("Desde verDescripcion.jsp error al llamar a: traerDescripcion("+idBitacora+")");
		System.out.println("Descripcion del error: "+e.getMessage());
		e.getMessage();
	}
}
else
{
	out.println("Error: No hay idBitacora, especifique uno");
}
%>

</body>
</html>
