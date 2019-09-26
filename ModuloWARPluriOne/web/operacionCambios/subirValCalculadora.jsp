<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    String rutaArchivosPrestamos =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrestamos");
    MultipartRequest multi       = new MultipartRequest(request,rutaArchivosPrestamos,10 * 1024 * 1024, "ISO-8859-1");
    File archivoIntereses 	     = multi.getFile("archivo");

    if(!(archivoIntereses==null)){

    boolean hayErrores = true;
    String nombreArchivo = "";
    String erroresNumeroCampos = "";
    String mensaje = "";

    if(archivoIntereses != null && objGrupo !=null){
        nombreArchivo = rutaArchivosPrestamos + new String(archivoIntereses.getName().getBytes("ISO-8859-1"));
	NegVerificadorParticipantes negVerificadorParticipantes = new NegVerificadorParticipantes();
	erroresNumeroCampos = negVerificadorParticipantes.verificaInfoCalcuUniversal(nombreArchivo,objGrupo.getIdGrupo(),plan);

	if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
            hayErrores = false;
            Vector elementos = HerramientasArchivo.obtenElementosValCalculadoraUniversal(nombreArchivo);
            session.setAttribute("InformacionCalculadoraUniv",elementos);
            archivoIntereses.delete();
	}
    }
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="subirValCalculadoraConfirmado.jsp" name="intereses">
<input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"/>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRAR VALORES CALCULADORA UNIVERSAL</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD colspan="2" align="center">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Archivo:</TD>
                    <TD><input type="hidden" name="nombreArchivo" value="<%=new String(archivoIntereses.getName().getBytes("ISO-8859-1"))%>"><%=new String(archivoIntereses.getName().getBytes("ISO-8859-1"))%></TD>
		</TR>
		<%if(hayErrores){%>
		<TR>
                    <TD CLASS="campo">errores</TD>
                    <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
		</TR>
		<%}else{%>
		<TR>
                    <TD colspan="2" align="center"><input type="image" src="../imagenes/botonEnviar.gif" value="CalcularIntereses">&nbsp;&nbsp;&nbsp;&nbsp;<A HREF="definirValCalculadoraUniversal.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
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
<jsp:forward page="../operacionCambios/definirValCalculadoraUniversal.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>