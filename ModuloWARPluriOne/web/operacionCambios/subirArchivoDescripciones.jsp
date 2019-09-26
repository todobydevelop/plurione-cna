<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String rutaArchivo =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrestamos");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivo,10 * 1024 * 1024, "ISO-8859-1",null);
	File archivoLoginPassword = multi.getFile("archivo");
	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	if(!(archivoLoginPassword==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

        	if(archivoLoginPassword != null && objUsuario !=null){
		nombreArchivo = rutaArchivo + new String(archivoLoginPassword.getName().getBytes("ISO-8859-1"));
		//System.out.println("--"+nombreArchivo);

		NegDescripcionPrestamos negDescripcionPrestamos=new NegDescripcionPrestamos();
		erroresNumeroCampos=negDescripcionPrestamos.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			session.setAttribute("listaParticipantes",negDescripcionPrestamos.getListadatInformacionParticipantes());
			hayErrores = false;
		}
                }

%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarCambioDescripciones.jsp" name="actualizacionInformacionParticipante">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR ACTUALIZACION</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			
                        <%if(hayErrores){%>
			<TR>
				<TD CLASS="campo">errores</TD>
				<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
			</TR>
			<%}else{%>
                        <TR>
				<TD CLASS="campo">La información esta lista para registrarse</TD>
				<TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
			</TR>
			<TR>
				<TD>&nbsp;</TD>
				<TD><input type="image" src="../imagenes/botonEnviar.gif" value="SubirArchivo"></TD>
			</TR>
			<%}%>
			<TR>
				<TD colspan="4" align="right"><a href="../operacionCambios/actualizarDescripcion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%}else{%>
<jsp:forward page="../operacionCambios/cambiarLoginPassword.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
