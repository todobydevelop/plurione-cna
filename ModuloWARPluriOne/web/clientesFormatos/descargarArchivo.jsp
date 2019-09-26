<%@page import="sis.obj.*,java.util.*,java.text.*,java.io.*,sis.neg.*" session="true"%><%
    String identificador = (String) request.getParameter("identificador");
    sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();

    byte[] archivo = ebar.leerArchivoBitacora(Integer.parseInt(identificador));

    String nombreArchivo = ebar.traerNombreArchivo(Integer.parseInt(identificador));
    response.setContentType("application/download;");
    response.setHeader("Content-Disposition", "attachment; filename="+nombreArchivo);

    ServletOutputStream os = response.getOutputStream();
    os.write(archivo);
%>