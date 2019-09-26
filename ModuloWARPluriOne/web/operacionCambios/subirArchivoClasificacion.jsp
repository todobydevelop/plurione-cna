<%@page import="java.sql.Array"%>
<%@page import="sis.ejb.EjbUsuariosRemote"%>
<%@page import="sis.ejb.EjbGruposRemote"%>
<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
  
%>
<%@ include file="../operacion/menu.jsp" %>

<%
    try{
    ArrayList clasificacionArchivo =  new ArrayList();
    String rutaArchivosPrestamos =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrestamos");
    
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    Vector nombresArchivos = null;
    File listaDeClasificacion = null;
    try{
        MultipartRequest multi = new MultipartRequest(request,rutaArchivosPrestamos,10 * 1024 * 1024, "ISO-8859-1",null);
        nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(),objGrupo.getIdGrupo());
        listaDeClasificacion = multi.getFile("archivo");
    }catch(FileNotFoundException e){
        mensajeArchivo = "Ocurrió un error al guardar el archivo.";
    }

    if(!(listaDeClasificacion==null)){
        if (NegValidacion.cadenaContieneAcentos(listaDeClasificacion.getName())) {
                mensajeArchivo = "El archivo no debe de tener acentos";
%>
<jsp:forward page="../operacionCambios/definirClasificacionPorArchivo.jsp">
    <jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}

	boolean hayErrores = true;
	String nombreArchivo = "";
        String nombreArchivoAux = "";
	String erroresNumeroCampos = "";

        boolean archivoRepetido = false;

	if(listaDeClasificacion != null && objUsuario !=null){
            nombreArchivo = rutaArchivosPrestamos + new String(listaDeClasificacion.getName().getBytes("ISO-8859-1"));
            nombreArchivoAux = new String(listaDeClasificacion.getName().getBytes("ISO-8859-1"));
            NegVerificadorClasificacion negVerificadorClasificacion = new NegVerificadorClasificacion();

            if(nombresArchivos.contains(nombreArchivoAux)){
                archivoRepetido = true;
            }
                
            erroresNumeroCampos = negVerificadorClasificacion.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

            
            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
                
               
                 clasificacionArchivo = negVerificadorClasificacion.getDatosAGuardar();
		session.setAttribute("listaDeClasificacion",clasificacionArchivo);

                File nuevoArchivo = new File(nombreArchivo);
                byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                ObjArchivo objArchivo = new ObjArchivo(new String(nuevoArchivo.getName().getBytes("ISO-8859-1")), archivoEnBytes);
                session.setAttribute("ObjArchivo",objArchivo);
                nuevoArchivo.delete();

		hayErrores = false;
           
            }
	}
       
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="subirArchivoClasificacionConfirmado.jsp" name="prestamo">
<TABLE width="60%" BGCOLOR="#0089CF">
    
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CLASIFICACION POR ARCHIVO</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Archivo de Clasificaci&oacute;n :</TD>
                    <TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
		</TR>
		<%if(hayErrores){%>
                <TR>
                    <TD CLASS="campo">errores</TD>
                    <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
		</TR>
                <%}else if(archivoRepetido){%>
		<TR>
                    <TD COLSPAN="2" class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de prestamo existente</strong></font></TD>
		</TR>
		<%}else{%>
                <TR>
                    <TD COLSPAN="2">Se enviarán <%=clasificacionArchivo.size()%> elementos para agregarlos en la clasificación</TD>
		</TR>
                <TR>
                    <TD><input type="image" src="../imagenes/botonEnviar.gif"></TD>
		</TR>
		<%}%>
		<TR>
                    <TD colspan="4" align="right"><a href="../operacionCambios/definirClasificacionPorArchivo.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
		</TR>
            </TABLE>
            <BR>
	</TD>
    </TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionCambios/definirClasificacionPorArchivo.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}
    }catch(Exception e){
String mensajeDeError = "subirArchivoClasificacion.jsp";
mensajeDeError = e.getMessage()+"\n";
StackTraceElement elements[] = e.getStackTrace();
for (int i=0; i<elements.length; i++ ){
    mensajeDeError+=elements[i]+"\n";
}

sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),106,1,objGrupo.getIdGrupo(), new Date().getTime(),-999,mensajeDeError,new Date().getTime(),new Date().getTime(),plan);
%>
    
    <BR><BR>
<CENTER>
<FORM method="POST" action="subirArchivoClasificacionConfirmado.jsp" name="prestamo">
<TABLE width="60%" BGCOLOR="#0089CF">
    
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CLASIFICACION POR ARCHIVO</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="textoMensaje"><p>Ocurrió un error al subir el archivo.</p></TD>
                    <!--<%=e.getMessage()%>-->
		</TR>
            </TABLE>
            <BR>
	</TD>
    </TR>
</TABLE>
                <!--
                    <%
                    for (int i=0; i<elements.length; i++ ){
                        StackTraceElement element = elements[i];
                    %>
                    <%=element%>
                    <%}%>
                -->
</FORM>
</CENTER>
    <%}
%>
<%@ include file="../operacion/base.jsp" %>