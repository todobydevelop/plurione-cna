<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosIntereses =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosIntereses,10 * 1024 * 1024, "ISO-8859-1");
	String fechaIntereses	= multi.getParameter("fechaIntereses");
	File archivoIntereses 	= multi.getFile("archivo");

	if(!(archivoIntereses==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
        String nombreArchivoAux = "";
	String erroresNumeroCampos = "";
	String mensaje = "";

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

	if(archivoIntereses != null && objGrupo !=null){
		nombreArchivo = rutaArchivosIntereses + new String(archivoIntereses.getName().getBytes("ISO-8859-1"));
		NegVerificadorIntereses negVerificadorIntereses = new NegVerificadorIntereses();
		erroresNumeroCampos = negVerificadorIntereses.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			hayErrores = false;
                        nombreArchivoAux=new java.util.Date().getTime()+"_"+new String(archivoIntereses.getName().getBytes("ISO-8859-1"));
                        new sis.ejb.AccesoEJB().inicializaEjbArchivos().insertaArchivoTemporal(nombreArchivoAux, negVerificadorIntereses.getArchivo());
			//Vector elementoIntereses = HerramientasArchivo.obtenElementosArchivoIntereses(nombreArchivo);
			//session.setAttribute("ArchivoIntereses",elementoIntereses);
                        
		}
	}
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="interesesConfirmadosFACSV_2020.jsp" name="intereses">
<input type="hidden" name="nombreArchivoAux" value="<%=nombreArchivoAux%>"/>
<input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"/>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CALCULAR INTERESES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">Fecha</TD>
					<TD><input type="hidden" name="fechaIntereses" value="<%=fechaIntereses%>"><%=fechaIntereses%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Archivo de Intereses</TD>
					<TD><input type="hidden" name="nombreArchivo" value="<%=new String(archivoIntereses.getName().getBytes("ISO-8859-1"))%>"><%=new String(archivoIntereses.getName().getBytes("ISO-8859-1"))%></TD>
				</TR>
				<%if(hayErrores){%>
				<TR>
					<TD CLASS="campo">errores</TD>
					<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
				</TR>
				<%}else{%>
				<TR>
					<TD colspan="2" align="center"><input type="image" src="../imagenes/botonEnviar.gif" value="CalcularIntereses"></TD>
				</TR>
				<%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionIntereses/calcularInteresesFACSV_2020.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
