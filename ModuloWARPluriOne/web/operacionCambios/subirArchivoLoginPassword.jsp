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

		NegVerificadorInformacionParticipante negVerificadorInformacionParticipante=new NegVerificadorInformacionParticipante();
		erroresNumeroCampos=negVerificadorInformacionParticipante.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);
	/*	System.out.println(negVerificadorInformacionParticipante.getListadatInformacionParticipantes().size());
		for(int i=0;i<negVerificadorInformacionParticipante.getListadatInformacionParticipantes().size();i++){
		System.out.println(((DatInformacionParticipante)negVerificadorInformacionParticipante.getListadatInformacionParticipantes().get(i)).getClaveParticipante());
		System.out.println(((DatInformacionParticipante)negVerificadorInformacionParticipante.getListadatInformacionParticipantes().get(i)).getLogin());
		System.out.println(((DatInformacionParticipante)negVerificadorInformacionParticipante.getListadatInformacionParticipantes().get(i)).getPassword());
	}*/
		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			session.setAttribute("listaParticipantes",negVerificadorInformacionParticipante.getListadatInformacionParticipantes());
			hayErrores = false;
		}
		/*NegVerificadorPrestamo negVerificadorPrestamo = new NegVerificadorPrestamo();

		erroresNumeroCampos = negVerificadorPrestamo.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

		System.out.println("=" + erroresNumeroCampos);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			//Vector elementoPrestamo = HerramientasArchivo.obtenElementosArchivoPrestamo(nombreArchivo);
			long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
			Hashtable participantes =  new NegPrestamos().obtenDatosCSV(objGrupo.getIdGrupo(),nombreArchivo,plan,fechaUltimoCalculoLong);
			session.setAttribute("ArchivoPrestamos",participantes);
			hayErrores = false;
		}
	}else{*/
	}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarArchivoLoginPaswordConfirmado.jsp" name="actualizacionInformacionParticipante">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR CAMBIO DE LOGIN Y PASSWORD</B></TD>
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
				<TD colspan="4" align="right"><a href="../operacionCambios/cambiarLoginPassword.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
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
