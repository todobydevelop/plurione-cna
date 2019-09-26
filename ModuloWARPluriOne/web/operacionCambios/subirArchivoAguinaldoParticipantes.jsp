<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String rutaArchivo =  ResourceBundle.getBundle("sis.pro.rutas").getString("directorioArchivos");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivo,10 * 1024 * 1024, "ISO-8859-1",null);
	File archivoAguinaldo = multi.getFile("archivo");
	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	if(!(archivoAguinaldo==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivoAguinaldo != null && objUsuario !=null){
		nombreArchivo = rutaArchivo + new String(archivoAguinaldo.getName().getBytes("ISO-8859-1"));
		//System.out.println("--"+nombreArchivo);

		NegVerificadorInformacionParticipante negVerificadorInformacionParticipante=new NegVerificadorInformacionParticipante();
		erroresNumeroCampos=negVerificadorInformacionParticipante.verificaDatosAguinaldo(nombreArchivo,objGrupo.getIdGrupo(),plan);
  
		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			session.setAttribute("listaParticipantes",negVerificadorInformacionParticipante.getListadatInformacionParticipantes());
			hayErrores = false;
		}
	}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="datosAguinaldoParticipantesConfirmado.jsp" name="actualizacionInformacionParticipante">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR ACTUALIZACIÓN AGUINALDO PARTICIPANTE</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			<TR>
				<TD CLASS="campo">Archivo de cambio</TD>
				<TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
			</TR>
			<%if(hayErrores){%>
			<TR>
				<TD CLASS="campo">errores</TD>
				<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
			</TR>
			<%}else{%>
			<TR>
				<TD>&nbsp;</TD>
				<TD><input type="image" src="../imagenes/botonEnviar.gif" value="SubirArchivo"></TD>
			</TR>
			<%}%>
			<TR>
				<TD colspan="4" align="right"><a href="../operacionCambios/actualizarAguinaldoParticipantesXArchivo.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%}else{%>
<jsp:forward page="../operacionCambios/cambiarClabeYBanco.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
