<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
String requestTituloFondo=(String)request.getParameter("requestTituloFondo");
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?requestTituloFondo="+requestTituloFondo);

String parametrosFlash=(String)session.getAttribute("parametrosMenu");
request.setAttribute("swf", "menuCajadeAhorroCliente.swf"+parametrosFlash); %>
<%@ include file="../clientes/menu.jsp" %>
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
<jsp:forward page="../clientesFormatos/menuFormatos.jsp"></jsp:forward>
<%}else{%>
<jsp:forward page="../clientesFormatos/agregarFormato.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../clientes/base.jsp" %>