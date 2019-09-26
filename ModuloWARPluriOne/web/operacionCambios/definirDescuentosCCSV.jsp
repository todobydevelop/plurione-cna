<%-- 
    Archivo   : definirDescuentosCSV
    Creado el : 7/08/2014, 11:35:53 AM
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
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    if(archivo!=null){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	if(archivo != null && objUsuario !=null){
            nombreArchivo = rutaArchivo + new String(archivo.getName().getBytes("ISO-8859-1"));
            
            String tipoArchivoAportacion = (String)parametrosA.get("59");

            NegVerificadorInformacionParticipante negVerificadorInformacionParticipante = new NegVerificadorInformacionParticipante();
            erroresNumeroCampos = negVerificadorInformacionParticipante.verificaDatosDescuentosC(nombreArchivo,objGrupo.getIdGrupo(),plan,tipoArchivoAportacion);

            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
                    session.setAttribute("listaParticipantes", negVerificadorInformacionParticipante.getListadatInformacionParticipantes());
                    hayErrores = false;
            }
	}
        archivo.delete();
        
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="definirDescuentosCCSVConfirmado.jsp">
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
				<TD colspan="2" align="right"><a href="../operacionCambios/definirDescuentosC.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			<%} else {%>
			<TR>
                            <TD align="center"><input type="image" src="../imagenes/botonEnviar.gif" value="Enviar"></TD>
                            <TD align="center"><a href="../operacionCambios/definirDescuentosC.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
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
<jsp:forward page="../operacionCambios/definirDescuentosC.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>