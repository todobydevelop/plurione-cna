<%@page import="sis.obj.*,java.util.*,java.text.*,java.io.*,sis.neg.*" session="true"%><%
    String identificador = (String) request.getParameter("identificador");
    String nombre = (String) request.getParameter("nombre");
    
    sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
    byte[] archivo = ebar.leerArchivoBitacora(Integer.parseInt(identificador));

    String variableSemaforo = "attachment; filename="+nombre;
    
    response.setContentType("application/xls;");
    response.setHeader("Content-Disposition", variableSemaforo);

    ServletOutputStream os = response.getOutputStream();
    os.write(archivo);
%>