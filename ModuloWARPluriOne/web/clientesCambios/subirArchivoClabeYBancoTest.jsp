<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String numPlan = request.getParameter("plan");
if(numPlan.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(numPlan.equals("3") | numPlan.equals("4")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%
	String rutaArchivo =  ResourceBundle.getBundle("sis.pro.rutas").getString("directorioArchivos");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivo,10 * 1024 * 1024, "ISO-8859-1",null);
	File archivoClabeYBanco = multi.getFile("archivo");
	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	if(!(archivoClabeYBanco==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivoClabeYBanco != null && objUsuario !=null){
		nombreArchivo = rutaArchivo + new String(archivoClabeYBanco.getName().getBytes("ISO-8859-1"));
		//System.out.println("--"+nombreArchivo);

		NegVerificadorInformacionParticipante negVerificadorInformacionParticipante=new NegVerificadorInformacionParticipante();
		erroresNumeroCampos=negVerificadorInformacionParticipante.verificaDatosClabeYBanco(nombreArchivo,objGrupo.getIdGrupo(),plan);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			session.setAttribute("listaParticipantes",negVerificadorInformacionParticipante.getListadatInformacionParticipantes());
			hayErrores = false;
		}
	}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarArchivoClabeYBancoConfirmadoTest.jsp?plan=<%=numPlan%>" name="actualizacionInformacionParticipante">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Solicitar cambio de CLABE y Banco</B></TD>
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
            <TR>
                <TD ALIGN="center" COLSPAN="2">
            <%}else{%>
            <TR>
                <TD ALIGN="center" COLSPAN="2">
				<input type="image" src="../imagenes/botonEnviar.gif" value="SubirArchivo">
			<%}%>
				&nbsp;&nbsp;&nbsp;&nbsp;<a href="../clientesCambios/cambiarClabeYBancoXArchivoTest.jsp?plan=<%=numPlan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%}else{%>
<jsp:forward page="../clientesCambios/cambiarClabeYBanco.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../clientes/base.jsp" %>