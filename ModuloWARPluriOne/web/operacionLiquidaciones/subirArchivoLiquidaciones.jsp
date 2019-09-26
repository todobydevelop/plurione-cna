<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  String destino = "solicitarPorCSVConfirmado.jsp";
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf"); destino = "solicitarPorCSVConfirmadoPP.jsp";}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String rutaArchivosLiquidaciones =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosLiquidaciones");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosLiquidaciones,10 * 1024 * 1024, "ISO-8859-1",null);
    Vector nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(),objGrupo.getIdGrupo());
	File archivoLiquidacion = multi.getFile("archivo");
	String mensajeArchivo = "Falta especificar el nombre del archivo.";

	if(!(archivoLiquidacion==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
    String nombreArchivoAux = "";
	String erroresNumeroCampos = "";

    boolean archivoRepetido = false;

	String fechaAportacion	= multi.getParameter("fechaAportacion");

	if(archivoLiquidacion != null && objUsuario !=null)
    {
		nombreArchivo = rutaArchivosLiquidaciones + new String(archivoLiquidacion.getName().getBytes("ISO-8859-1"));
        nombreArchivoAux = new String(archivoLiquidacion.getName().getBytes("ISO-8859-1"));
		NegVerificadorLiquidacion negVerificadorLiquidacion = new NegVerificadorLiquidacion();

        if(nombresArchivos.contains(nombreArchivoAux))
        {
            archivoRepetido = true;
        }

		erroresNumeroCampos = negVerificadorLiquidacion.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan);

		//System.out.println("=" + erroresNumeroCampos);
		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n"))
        {
            Hashtable participantesConLiquidacion	=	new Hashtable();
            participantesConLiquidacion				=	new NegLiquidacion().retiroPorCSV(objGrupo.getIdGrupo(),nombreArchivo,plan);
            session.setAttribute("ArchivoLiquidaciones",participantesConLiquidacion);

            File nuevoArchivo = new File(nombreArchivo);
            byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
            ObjArchivo objArchivo = new ObjArchivo(new String(nuevoArchivo.getName().getBytes("ISO-8859-1")), archivoEnBytes);
            session.setAttribute("ObjArchivo",objArchivo);
            nuevoArchivo.delete();

			hayErrores = false;
		}
	}else{
	}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="<%= destino %>" name="retiro">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR LIQUIDACION</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			<TR>
				<TD CLASS="campo">Archivo de Liquidación</TD>
				<TD><input type="hidden" name="nombreArchivo" value="<%=new String(archivoLiquidacion.getName().getBytes("ISO-8859-1"))%>"><%=new String(archivoLiquidacion.getName().getBytes("ISO-8859-1"))%></TD>
				<input type="hidden" name="fecha" value="<%=fechaAportacion%>">
			</TR>
			<TR>
			<%if(hayErrores)
            {%>
                <tr>
                    <TD CLASS="campo">errores</TD>
                    <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
                </tr>
            <%}else if(archivoRepetido){%>
			<TR>
				<TD COLSPAN="2" class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de liquidacion existente</strong></font></TD>
			</TR>
			<%}
            else{%>
				<TD>&nbsp;</TD>
				<TD><input type="image" src="../imagenes/botonEnviar.gif" value="SolicitarLiquidacion"></TD>
			<%}%>
				<TD colspan="4" align="right"><a href="../operacion/menuOperacion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
			</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionLiquidaciones/solicitarPorCSV.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
