<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
    
String rutaArchivosDispersion =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosLiquidaciones");
MultipartRequest multi = new MultipartRequest(request,rutaArchivosDispersion,10 * 1024 * 1024, "ISO-8859-1");
//MultipartRequest multi = new MultipartRequest(request,rutaArchivosIntereses,10 * 1024 * 1024, "ISO-8859-1");
String numPlan = multi.getParameter("plan");
String tipo = multi.getParameter("tipo");
String operacion = multi.getParameter("operacion");
String tipoLiq = multi.getParameter("tipoLiq");

    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	File archivoDispersion = multi.getFile("archivo");
    
	String mensajeArchivo = "Falta especificar el nombre del archivo.";
    

	if(!(archivoDispersion==null))
    {

	boolean hayErrores = true;
	String nombreArchivo = "";
    String nombreArchivoAux = "";
	String erroresNumeroCampos = "";

    boolean archivoRepetido = false;

	if(archivoDispersion != null && objUsuario !=null)
    {
		nombreArchivo = rutaArchivosDispersion + new String(archivoDispersion.getName().getBytes("ISO-8859-1"));
        nombreArchivoAux = new String(archivoDispersion.getName().getBytes("ISO-8859-1"));
		NegVerificadorDispersion negVerificadorDispersion = new NegVerificadorDispersion();
                if(tipo.equals("0")){
                    erroresNumeroCampos = negVerificadorDispersion.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),tipo,plan);
                }else{
                    erroresNumeroCampos = negVerificadorDispersion.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),tipo,plan);
                }
		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			//long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
			//Hashtable participantes =  new NegPrestamos().obtenDatosCSV(objGrupo.getIdGrupo(),nombreArchivo,plan,fechaUltimoCalculoLong);
			//session.setAttribute("ArchivoPrestamos",participantes);


            File nuevoArchivo = new File(nombreArchivo);
			byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
            Hashtable elementoDispersiones = null;

            if(tipo.equals("0")){

                       elementoDispersiones = HerramientasArchivo.obtenElementosArchivoDispersionLiq(nombreArchivo);
		}else{
                elementoDispersiones = HerramientasArchivo.obtenElementosArchivoDispersionPres(nombreArchivo);
                }
                       session.setAttribute("ArchivoDispersiones",elementoDispersiones);
            
			hayErrores = false;
		}
	}
    
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="seleccionarOpcionesParaDispersion.jsp" name="dispersion">
<TABLE width="60%" BGCOLOR="#0089CF">
    <input type="hidden" name="plan" value="<%=numPlan%>">
    <input type="hidden" name="tipo" value="<%=tipo%>">
    <input type="hidden" name="operacion" value="<%=operacion%>">
    <input type="hidden" name="tipoLiq" value="<%=tipoLiq%>">
    <input type="hidden" name="formaIngreso" value="0">
    <input type="hidden" name="formaIngresoReal" value="1">
    <input type="hidden" name="buscar" value="especifico">
        
	<TR><TD CLASS="Subseccion" COLSPAN="2">&nbsp;&nbsp;<B>DISPERSI&Oacute;N POR ARCHIVO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" COLSPAN="2">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			<TR>
				<TD CLASS="campo">Archivo de Dispersi&oacute;n</TD>
				<TD class="campo"><input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>"><%=nombreArchivo%></TD>
			</TR>
			<%if(hayErrores)
            {%>
			<TR>
				<TD CLASS="campo">errores</TD>
				<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
			</TR>
            <%}else if(archivoRepetido){%>
			<TR>
				<TD COLSPAN="2" class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de dispersi&oacute;n existente</strong></font></TD>
			</TR>
			<%}
            else
            {%>
			<TR>
    			<TD align="center" COLSPAN="2"><input type="image" src="../imagenes/botonContinuar.gif" value="SolicitarDispersion">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="../operacionReportes/menuCartasDispersion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			<%}%>
			</TABLE>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>