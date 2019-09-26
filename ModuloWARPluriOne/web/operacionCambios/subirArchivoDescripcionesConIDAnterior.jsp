<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
    if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")) {
        request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
    }
    if (((String) session.getAttribute("plan")).equals("2")) {
        request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
    }
%>
<%@ include file="../operacion/menu.jsp" %>
<%    String rutaArchivo = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrestamos");
    MultipartRequest multi = new MultipartRequest(request, rutaArchivo, 10 * 1024 * 1024, "ISO-8859-1", null);
    File archivoLoginPassword = multi.getFile("archivo");
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    if (!(archivoLoginPassword == null)) {

        boolean hayErrores = true;
        String nombreArchivo = "";
        String nombreArchivoConRuta = "";
        String erroresNumeroCampos = "";

        if (archivoLoginPassword != null && objUsuario != null) {
            nombreArchivo = new String(archivoLoginPassword.getName().getBytes("ISO-8859-1"));
            nombreArchivoConRuta = rutaArchivo + nombreArchivo;

            NegDescripcionPrestamos negDescripcionPrestamos = new NegDescripcionPrestamos();
            erroresNumeroCampos = negDescripcionPrestamos.verificarNumeroCamposIDAnterior(nombreArchivoConRuta, objGrupo.getIdGrupo(), plan);

            if (erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")) {
                session.setAttribute("listaParticipantes", negDescripcionPrestamos.getListadatInformacionParticipantes());
                hayErrores = false;
            }
        }

%>
<BR><BR>
<CENTER>

    <FORM method="POST" action="solicitarCambioDescripcionesConIDAnterior.jsp" name="actualizacionInformacionParticipante">
        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR>
                <TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR ACTUALIZACION</B></TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                        <TR>
                            <TD colspan="4" align="right">&nbsp;</TD>
                        </TR>    
                        <%if (hayErrores) {%>
                        <TR>
                            <TD CLASS="campo">errores</TD>
                            <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
                        </TR>
                        <TR>
                            <TD colspan="4" align="right"><a href="../operacionCambios/actualizarDescripcion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
                        </TR>
                        <%} else {%>
                        <TR>
                            <TD CLASS="campo">La información esta lista para registrarse</TD>
                            <TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivoConRuta%>"><%=nombreArchivo%></TD>
                        </TR>
                        <TR>
                            <TD colspan="4" align="right">&nbsp;</TD>
                        </TR>  
                        <TR>
                            <TD colspan="2" align="center"><input type="image" src="../imagenes/botonEnviar.gif" value="SubirArchivo"></TD>
                            <TD colspan="2" align="center"><a href="../operacionCambios/actualizarDescripcion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
                        </TR>
                        <%}%>
                        
                    </table>
                    <BR>
                </TD>
            </TR>
        </TABLE>
    </FORM>

</CENTER>
<%} else {%>
<jsp:forward page="../operacionCambios/cambiarLoginPassword.jsp">
    <jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
