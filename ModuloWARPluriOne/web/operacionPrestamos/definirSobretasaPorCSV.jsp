<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String rutaArchivo =  ResourceBundle.getBundle("sis.pro.rutas").getString("directorioArchivos");
    MultipartRequest multi = new MultipartRequest(request,rutaArchivo,10 * 1024 * 1024, "ISO-8859-1",null);
    File archivoSobretasa = multi.getFile("archivo");
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    if(archivoSobretasa!=null){
	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivoSobretasa != null && objUsuario !=null){
            nombreArchivo = rutaArchivo + new String(archivoSobretasa.getName().getBytes("ISO-8859-1"));            

            NegVerificadorPrestamo  negVerificadorSobretasa  = new NegVerificadorPrestamo();
            erroresNumeroCampos = negVerificadorSobretasa.verificaDatosSobretasa(nombreArchivo,objGrupo.getIdGrupo(),plan);
         
            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){              
                Vector datArchivoSobretasa = HerramientasArchivo.obtenElementosArchivoSobretasa(nombreArchivo);
                session.setAttribute("datArchivoSobretasa",datArchivoSobretasa); 
                hayErrores = false;
            }
	}
        archivoSobretasa.delete();
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="definirSobretasaCCSVConfirmado.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCUENTOS POR TIPO DE APORTACIÓN</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			<TR>
				<TD CLASS="campo">Archivo CSV:</TD>
				<TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
			</TR>
			<%if(hayErrores){%>
			<TR>
				<TD CLASS="campo">Errores:</TD>
				<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
			</TR>
                        <TR>
				<TD colspan="2" align="right"><a href="../operacionPrestamos/sobretasaPorCSV.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			<%} else {%>
			<TR>
                            <TD align="center"><input type="image" src="../imagenes/botonEnviar.gif" value="Enviar"></TD>
                            <TD align="center"><a href="../operacionPrestamos/sobretasaPorCSV.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			<%}%>

			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%}else{%>
<jsp:forward page="../operacionPrestamos/sobretasaPorCSV.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
