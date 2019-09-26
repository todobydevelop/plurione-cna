<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1");

	String fechaAportacion	= multi.getParameter("fechaMovimiento");
	File archivoAportacion 	= multi.getFile("archivo");
	if(!(archivoAportacion==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String erroresNumeroCampos = "";

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	if(archivoAportacion != null && objGrupo !=null)
    {
		nombreArchivo = new String(archivoAportacion.getAbsolutePath().getBytes("ISO-8859-1"));

		NegVerificadorMovimientos negVerificadorMovimientos = new NegVerificadorMovimientos();
		erroresNumeroCampos = negVerificadorMovimientos.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			hayErrores = false;
                        
			Vector participantes = new Vector();
			participantes = sis.neg.HerramientasArchivo.obtenElementosArchivoMovimientosInformativos(nombreArchivo, objGrupo.getIdGrupo(), plan);
			session.setAttribute("ArchivoMovimientos",participantes);
		}
	}
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="movimientosConfirmado.jsp" name="apo">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MOVIMIENTOS INFORMATIVOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Fecha</TD>
                    <TD><input type="hidden" name="fechaAportacion" value="<%=fechaAportacion%>"><%=fechaAportacion%></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Archivo de Movimientos</TD>
                    <TD><input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"><%=new String(archivoAportacion.getName().getBytes("ISO-8859-1"))%></TD>
		</TR>
		<%if(hayErrores){%>
		<TR>
                    <TD CLASS="campo">errores</TD>
                    <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
		</TR>
                <TR>
                    <!--<TD colspan="2" align="center"><input type="image" src="../imagenes/botonAportar.gif" value="Aportar"></TD>-->
                    <td colspan="2"><A HREF="movimientosInformativos.jsp"><img id="botonAportar" name="botonAportar" src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
		</TR>
		<%}else{%>
                <TR>
                    <!--<TD colspan="2" align="center"><input type="image" src="../imagenes/botonAportar.gif" value="Aportar"></TD>-->
                    <td colspan="2"><A HREF="javascript:document.apo.submit();"><img id="botonAportar" name="botonAportar" src="../imagenes/botonAceptar.gif" border="0" alt=""/></A></td>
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
<jsp:forward page="../operacionAportaciones/movimientosInformativos.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
