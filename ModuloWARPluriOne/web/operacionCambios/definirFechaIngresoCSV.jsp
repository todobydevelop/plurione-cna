<%-- 
    Archivo   : definirFechaIngresoCSV
    Creado el : 25/07/2014, 10:32:30 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String rutaArchivo =  ResourceBundle.getBundle("sis.pro.rutas").getString("directorioArchivos");
    MultipartRequest multi = new MultipartRequest(request,rutaArchivo,10 * 1024 * 1024, "ISO-8859-1",null);
    File archivo = multi.getFile("archivo");
    String tipo = multi.getParameter("tipo");
    String calculadora = multi.getParameter("cal");
    String titulo = "";
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    if(archivo!=null){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivo != null && objUsuario !=null){
            nombreArchivo = rutaArchivo + new String(archivo.getName().getBytes("ISO-8859-1"));

            NegVerificadorInformacionParticipante verificador = new NegVerificadorInformacionParticipante();
            erroresNumeroCampos = verificador.verificaDatosFechaIngreso(nombreArchivo, objGrupo.getIdGrupo(), plan, tipo, calculadora);

            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
                    session.setAttribute("listaParticipantes", verificador.getListadatInformacionParticipantes());
                    hayErrores = false;
            }
	}
        archivo.delete();
        
        if(tipo != null) {
            if(tipo.equals("1")) {
                titulo = "(Agregar - Modificar)";
            } else if(tipo.equals("2")) {
                titulo = "(Eliminar)";
            }
        }
        String descripcion = "";
        if(calculadora != null && calculadora.equals("10")) {
            descripcion = " Y SALARIOS";
        }
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="definirFechaIngresoCSVConfirmado.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRO DE INFORMACION <%=descripcion + " " + titulo%></B></TD>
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
				<TD CLASS="campo">errores</TD>
				<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
			</TR>
			<%}else{%>
			<TR>
				<TD>&nbsp;</TD>
                                <input type="hidden" name="tipo" value="<%=tipo%>"/>
                                <input type="hidden" name="cal" value="<%=calculadora%>"/>
				<TD><input type="image" src="../imagenes/botonEnviar.gif" value="Enviar"></TD>
			</TR>
			<%}%>
			<TR>
				<TD colspan="4" align="right"><a href="../operacionCambios/agregarModificarEliminarFechaIngreso.jsp?ran=<%=Math.random()%>&tipo=<%=tipo%>&cal=<%=calculadora%>"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%}else{%>
<jsp:forward page="../operacionCambios/agregarModificarEliminarFechaIngreso.jsp">
	<jsp:param name="tipo" value="<%=tipo%>"/>
	<jsp:param name="cal" value="<%=calculadora%>"/>
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>