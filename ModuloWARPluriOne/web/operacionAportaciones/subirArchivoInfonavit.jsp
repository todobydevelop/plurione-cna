<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantesNuevos =  new Vector();
	Vector participantesQueNoAportan =  new Vector();
	Vector reingresos =  new Vector();
	Vector normales = new Vector();
	Vector conPrepago = new Vector();
	Hashtable verificaReingresos = new Hashtable();

	boolean archivoRepetido = false;
	Vector nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(),objGrupo.getIdGrupo());

	//Inician varibles para Prepagos
	NegPrepagos negPrepagos = new NegPrepagos();
	Vector participantesNormal 			= new Vector();
	Vector participantesExcedido		= new Vector();
	Vector participantesSinPrestamo 	= new Vector();
	//Terminan variables para Prepagos

	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1");

	String fechaAportacion	= multi.getParameter("fechaAportacion");
	String tipoArchivo		= multi.getParameter("tipoArchivo");
	File archivoAportacion 	= multi.getFile("archivo");
	if(!(archivoAportacion==null)){

	boolean hayErrores = true;
        boolean existe = true;
	String nombreArchivo = "";
	String nombreArchivoAux = "";
	String erroresNumeroCampos = "";
        String erroresCamposClave = "";
	String mensaje = "";

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	double sumaAportaciones = 0;
	double sumaPrepagos = 0;
        Vector elementosArchivo = new Vector();

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

	if(archivoAportacion != null && objGrupo !=null)
    {
		nombreArchivo = new String(archivoAportacion.getAbsolutePath().getBytes("ISO-8859-1"));

		nombreArchivoAux = new String(archivoAportacion.getName().getBytes("ISO-8859-1"));

        if(nombresArchivos.contains(nombreArchivoAux))
        {
            archivoRepetido = true;
        }

		NegVerificadorAportacion negVerificadorAportacion = new NegVerificadorAportacion();
		erroresNumeroCampos = negVerificadorAportacion.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan,tipoArchivo);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			hayErrores = false;
			elementosArchivo = HerramientasArchivo.obtenElementosArchivoInfonavit(nombreArchivo);

                        Hashtable hashTable = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(objGrupo.getIdGrupo(), plan, "1");
                        DatAportacionInfonavit datAportacionInfonavit = new DatAportacionInfonavit();
                        for (int i=0; i<elementosArchivo.size(); i++){
                            datAportacionInfonavit = (DatAportacionInfonavit)elementosArchivo.get(i);
                            if (hashTable.containsKey(datAportacionInfonavit.getNumeroDePrestamo())){
                                erroresCamposClave = erroresCamposClave + "Participante con Id Prestamo/Clave '"+datAportacionInfonavit.getNumeroDePrestamo()+"' YA se encuentra almacenado en la Base de Datos.\n";
                            }
                        }

                        if(erroresCamposClave.equals("") || erroresCamposClave.equals("\n")){
                            existe=false;
                            session.setAttribute("Nuevos",elementosArchivo);

                            File nuevoArchivo = new File(nombreArchivo);
                            byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                            ObjArchivo objArchivo = new ObjArchivo(new String(nuevoArchivo.getName().getBytes("ISO-8859-1")), archivoEnBytes);
                            session.setAttribute("ObjArchivo",objArchivo);
                            nuevoArchivo.delete();
                        }
		}
	}
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="aportacionConfirmadaInfonavitFA.jsp" name="apo">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APORTAR</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">Fecha</TD>
					<TD><input type="hidden" name="fechaAportacion" value="<%=fechaAportacion%>"><%=fechaAportacion%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Archivo de Aportación</TD>
					<input type="hidden" name="tipoArchivo" value="<%=tipoArchivo%>">
					<TD><input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"><%=new String(archivoAportacion.getName().getBytes("ISO-8859-1"))%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Actualizar nombres (Tiempo de aportación se incrementa)</TD>
					<TD><input type="checkbox" name="actualizarNombres"></TD>
				</TR>
				<%if(hayErrores){%>
				<TR>
					<TD CLASS="campo">errores</TD>
					<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
				</TR>
				<%}else if(existe){%>
				<TR>
					<TD CLASS="campo">errores</TD>
					<TD><BR><textarea rows="20" cols="100"><%=erroresCamposClave%></textarea></TD>
				</TR>
				<%}else{
                                if(elementosArchivo.size()>0){

                                %>


                                <TR>
					<TD colspan="3" BGCOLOR="#FFFFFF">
						<BR>
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
									<TR>
										<TD BGCOLOR="#0089CF" class="Subseccion">No</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Participantes Nuevos</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Identificador</TD>
									</TR>
									<%
									for(int i = 0; i < elementosArchivo.size(); i++){
										DatAportacionInfonavit datAportacionInfonavit = (DatAportacionInfonavit)elementosArchivo.elementAt(i);
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionInfonavit.getNombre()%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionInfonavit.getNumeroDePrestamo()%></TD>
									</TR>
									<%}%>
								</TABLE>
							</CENTER>
							<BR>
					</TD>
				</TR>
                                <%}%>

			<TR>
					<TD colspan="2">&nbsp;</TD>
			</TR>
			<TR>
                                <td colspan="2"><A HREF="javascript:document.apo.submit();"><img id="botonAportar" name="botonAportar" src="../imagenes/botonAportar.gif" border="0" alt=""/></A></td>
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
<jsp:forward page="../operacionAportaciones/aportacionFA.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
