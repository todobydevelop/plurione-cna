<%@page import="sis.obj.*,java.util.*,java.text.*,java.io.*,sis.neg.*" session="true"%><%
    String identificador = (String) request.getParameter("identificador");

    sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
    byte[] archivo = ebar.leerArchivoBitacora(Integer.parseInt(identificador));

    response.setContentType("application/pdf;");
    response.setHeader("Content-Disposition", "attachment; filename=dispersion.pdf");

    ServletOutputStream os = response.getOutputStream();
    os.write(archivo);
%>