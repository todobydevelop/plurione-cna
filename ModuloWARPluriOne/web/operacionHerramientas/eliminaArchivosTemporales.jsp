<%@ page contentType="text/html" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>

<%
	String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
	String rutaArchivosPrestamos = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrestamos");
	String rutaArchivosPrepagos = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrepagos");
	String rutaArchivosRetiros = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosRetiros");
	String rutaArchivosLiquidaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosLiquidaciones");

	String [] directorios = {rutaArchivosAportaciones,
	rutaArchivosPrestamos,
	rutaArchivosPrepagos,
	rutaArchivosRetiros,
	rutaArchivosLiquidaciones};

	String directorio = "";

	for(int i=0; i<directorios.length; i++){

		directorio = directorios[i].replaceAll("\\\\","\\\\\\\\");
		File nombreArchivos = new File(directorio);
		String[] listaTodos = nombreArchivos.list();

		for(int j=0; j<listaTodos.length; j++){
			File archivoEliminar = new File(directorio + listaTodos[j]);
			archivoEliminar.delete();
		}
	}
%>
