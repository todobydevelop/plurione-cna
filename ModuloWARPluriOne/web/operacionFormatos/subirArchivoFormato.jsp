<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
    MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1");

    File archivoAportacion 	= multi.getFile("archivo");
    String descripcion          = multi.getParameter("descripcion");
    
    if(!(archivoAportacion==null)){

        if(archivoAportacion != null && objGrupo !=null){
            String nombreArchivo = "";
            
            nombreArchivo = new String(archivoAportacion.getAbsolutePath().getBytes("ISO-8859-1"));
            
            byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
            sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),105,1,objGrupo.getIdGrupo(),new java.util.Date().getTime(),0,descripcion, new java.util.Date().getTime(),new java.util.Date().getTime(),archivoAportacion.getName(),archivoEnBytes,plan);
        }
%>
<jsp:forward page="../operacionFormatos/menuFormatos.jsp"></jsp:forward>
<%}else{%>
<jsp:forward page="../operacionFormatos/agregarFormato.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>