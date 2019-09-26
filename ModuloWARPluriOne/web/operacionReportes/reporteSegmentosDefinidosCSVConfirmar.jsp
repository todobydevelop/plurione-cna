<%-- 
    Archivo   : reporteSegmentosDefinidosCSVConfirmar
    Creado el : 11/03/2013, 11:27:39 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());

if(grupo != null){

    if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
    if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String rutaArchivosPrestamos = ResourceBundle.getBundle("sis.pro.rutas").getString("directorioArchivos");
    MultipartRequest multi = new MultipartRequest(request, rutaArchivosPrestamos, 10 * 1024 * 1024, "ISO-8859-1", null);
    Vector nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(), objGrupo.getIdGrupo());
    File archivoPrestamo = multi.getFile("archivo");
    String mensajeArchivo = "Falta especificar el nombre del archivo.";

    if (!(archivoPrestamo == null))
    {
        boolean hayErrores = true;
        String nombreArchivo = "";
        String nombreArchivoAux = "";
        String erroresNumeroCampos = "";
        boolean archivoRepetido = false;
        if (archivoPrestamo != null && objUsuario != null)
        {
            nombreArchivo = rutaArchivosPrestamos + new String(archivoPrestamo.getName().getBytes("ISO-8859-1"));
            nombreArchivoAux = new String(archivoPrestamo.getName().getBytes("ISO-8859-1"));
            NegReportes negReportes = new NegReportes();

            if (nombresArchivos.contains(nombreArchivoAux))
            {
                archivoRepetido = true;
            }

            erroresNumeroCampos = negReportes.verificaCampos(nombreArchivo, objGrupo.getIdGrupo(), plan, ((String)parametros.get("82")),null);

            if (erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n"))
            {
                String participantes = negReportes.obtenerIdsParticipantes(objGrupo.getIdGrupo(), nombreArchivo, plan, ((String)parametros.get("82")));
                session.setAttribute("participantes", participantes);


                File nuevoArchivo = new File(nombreArchivo);
                byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                ObjArchivo objArchivo = new ObjArchivo(new String(nuevoArchivo.getName().getBytes("ISO-8859-1")), archivoEnBytes);
                session.setAttribute("ObjArchivo", objArchivo);
                nuevoArchivo.delete();

                hayErrores = false;
            }
        }
%>
<BR><BR>
<CENTER>

    <FORM method="POST" action="reporteSegmentosDefinidosMenu.jsp" >
        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES POR SEGMENTOS DEFINIDOS CSV</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                        <TR>
                            <TD CLASS="campo">Archivo de Reportes por Segmentos Definidos</TD>
                            <TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
                        </TR>
                        <input type="hidden" name="paginado" value="<%=request.getParameter("paginado")%>">
                        <input type="hidden" name="tipo" value="archivo">
                        <input type="hidden" name="fechaUltimoMovimiento" value="<%=request.getParameter("fechaUltimoMovimiento")%>">
                        <%if (hayErrores)
                            {%>
                        <TR>
                            <TD CLASS="campo">errores</TD>
                            <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
                        </TR>
                        <%}
            else if (archivoRepetido)
            {%>
                        <TR>
                            <TD COLSPAN="2" class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de Reportes por Segmentos Definidos existente</strong></font></TD>
                        </TR>
                        <%}
                        else
                        {%>
                        <TR>
                            <TD><input type="image" src="../imagenes/botonEnviar.gif" value="Enviar"></TD>
                        </TR>
                        <%}%>
                        <TR>
                            <TD colspan="4" align="right"><a href="reporteSegmentosDefinidosCSV.jsp?paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
                        </TR>
                    </table>
                    <BR>
                </TD>
            </TR>
        </TABLE>
    </FORM>

</CENTER>
<%}
else
{%>
<jsp:forward page="reporteSegmentosDefinidosCSV.jsp">
    <jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>

