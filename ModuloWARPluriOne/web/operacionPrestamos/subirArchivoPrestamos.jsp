<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%if(((String)parametrosA.get("40")).equals("11")){%>
<jsp:forward page="../operacionPrestamos/subirArchivoPrestamos2.jsp"></jsp:forward>
<%}%>
<%
    String rutaArchivosPrestamos =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrestamos");
    MultipartRequest multi = new MultipartRequest(request,rutaArchivosPrestamos,10 * 1024 * 1024, "ISO-8859-1",null);
    Vector nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(),objGrupo.getIdGrupo());
    File archivoPrestamo = multi.getFile("archivo");
    String mensajeArchivo = "Falta especificar el nombre del archivo.";

    if(!(archivoPrestamo==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
        String nombreArchivoAux = "";
	String erroresNumeroCampos = "";

        boolean archivoRepetido = false;

	if(archivoPrestamo != null && objUsuario !=null){
            nombreArchivo = rutaArchivosPrestamos + new String(archivoPrestamo.getName().getBytes("ISO-8859-1"));
            nombreArchivoAux = new String(archivoPrestamo.getName().getBytes("ISO-8859-1"));
            NegVerificadorPrestamo negVerificadorPrestamo = new NegVerificadorPrestamo();

            if(nombresArchivos.contains(nombreArchivoAux)){
                archivoRepetido = true;
            }
                
            erroresNumeroCampos = negVerificadorPrestamo.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

            
            if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
                long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
                Hashtable participantes =  new NegPrestamos().obtenDatosCSV(objGrupo.getIdGrupo(),nombreArchivo,plan,fechaUltimoCalculoLong);
		session.setAttribute("ArchivoPrestamos",participantes);

                File nuevoArchivo = new File(nombreArchivo);
                byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                ObjArchivo objArchivo = new ObjArchivo(new String(nuevoArchivo.getName().getBytes("ISO-8859-1")), archivoEnBytes);
                session.setAttribute("ObjArchivo",objArchivo);
                nuevoArchivo.delete();

		hayErrores = false;
            }
	}
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="solicitarPorCSVConfirmado.jsp" name="prestamo">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR PRESTAMO</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Archivo de Pr&eacute;stamo</TD>
                    <TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
		</TR>
		<%if(hayErrores){%>
                <TR>
                    <TD CLASS="campo">errores</TD>
                    <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
		</TR>
                <%}else if(archivoRepetido){%>
		<TR>
                    <TD COLSPAN="2" class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de prestamo existente</strong></font></TD>
		</TR>
		<%}else{%>
                <TR>
                    <TD><input type="image" src="../imagenes/botonEnviar.gif" value="SolicitarPrestamo"></TD>
		</TR>
		<%}%>
		<TR>
                    <TD colspan="4" align="right"><a href="../operacionPrestamos/solicitarPorCSV.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
		</TR>
            </TABLE>
            <BR>
	</TD>
    </TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionPrestamos/solicitarPorCSV.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>