<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantesNuevos = new Vector();
	Vector participantesQueNoAportan =  new Vector();
	Vector reingresos =  new Vector();
	Vector normales = new Vector();
	Hashtable verificaReingresos = new Hashtable();

	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosAportaciones =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");

	MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1",null);
	String fechaAportacion	= multi.getParameter("fechaAportacion");
	File archivoAportacion 	= multi.getFile("archivo");
	if(archivoAportacion != null && archivoAportacion.exists()){

		boolean hayErrores = true;
		String rutaArchivo = "";
		String erroresNumeroCampos = "";
		String mensaje = "";

		if(archivoAportacion != null && objGrupo !=null){
			rutaArchivo = rutaArchivosAportaciones + new String(archivoAportacion.getName().getBytes("ISO-8859-1"));

            /*Pasar el archivo de Aportacion a un blob*/
            //new sis.neg.NegAportacionPensiones().cargarArchivoAportacionABD(rutaArchivo);


			NegVerificadorAportacion negVerificadorAportacion = new NegVerificadorAportacion();
			erroresNumeroCampos = negVerificadorAportacion.verificarNumeroCampos(rutaArchivo,objGrupo.getIdGrupo(), plan, "1");

			if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
				hayErrores = false;
				Vector elementoAportacion = HerramientasArchivo.obtenElementosArchivoPP(rutaArchivo);
				/*CODIGO ANTERIOR
				participantesNuevos = new sis.ejb.AccesoEJB().inicializaEjbAportacion().verificarParticipantesNuevosPP(objGrupo.getIdGrupo(),elementoAportacion);
				participantesQueNoAportan = new sis.ejb.AccesoEJB().inicializaEjbAportacion().verificarParticipantesFaltantesPP(objGrupo.getIdGrupo(),elementoAportacion);
				mensaje = "-" + participantesNuevos.size();
				*/
				participantesQueNoAportan = new sis.ejb.AccesoEJB().inicializaEjbAportacion().verificarParticipantesFaltantes(objGrupo.getIdGrupo(),plan,elementoAportacion);
			verificaReingresos = new sis.ejb.AccesoEJB().inicializaEjbAportacion().verificarReingresos(objGrupo.getIdGrupo(),plan,elementoAportacion);
			reingresos = (Vector)verificaReingresos.get("reingresos");
			normales = (Vector)verificaReingresos.get("normales");
			participantesNuevos = (Vector)verificaReingresos.get("nuevos");
			mensaje = "-" + participantesNuevos.size();
			session.setAttribute("Reingresos",reingresos);
			session.setAttribute("Normales",normales);
			session.setAttribute("Nuevos",participantesNuevos);
			}
		}
%>
<BR><BR>
<CENTER>

<form method="POST" action="aportacionConfirmadaPP.jsp" name="apo">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APORTAR</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			<tr>
				<td CLASS="campo">Fecha</td>
				<td><input type="hidden" name="fechaAportacion" value="<%=fechaAportacion%>"><%=fechaAportacion%></td>
			</tr>
			<tr>
				<td CLASS="campo">Archivo de Aportación</td>
				<td><input type="hidden" name="nombreArchivo" value="<%=new String(archivoAportacion.getName().getBytes("ISO-8859-1"))%>"><%=new String(archivoAportacion.getName().getBytes("ISO-8859-1"))%></td>
			</tr>
                        <TR>
                            <TD CLASS="campo">Actualizar nombres (Tiempo de aportación se incrementa)</TD>
                            <TD><input type="checkbox" name="actualizarNombres"></TD>
			</TR>
			<%if(hayErrores){%>
			<tr>
				<td CLASS="campo">errores</td>
				<td><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></td>
			</tr>
			<%}else{%>
			<!-- <tr>
				<td colspan="2">
					<%=mensaje%>
				</td>
			</tr> -->
			<tr>
			<%	if(participantesNuevos != null){%>
				<TD colspan="3" BGCOLOR="#FFFFFF">
					<BR>
					<CENTER>
						<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
							<TR>
								<TD BGCOLOR="#0089CF" class="Subseccion">No</TD>
								<TD BGCOLOR="#0089CF" class="Subseccion">Participantes Nuevos</TD>
								<TD BGCOLOR="#0089CF" class="Subseccion">RFC</TD>
							</TR>
						<%	Vector participantesNuevosArchivo = (Vector)participantesNuevos.elementAt(0);
                            for(int i = 0; i < participantesNuevosArchivo.size(); i++){
								sis.dat.DatAportacionPP datAportacionPP = (sis.dat.DatAportacionPP)participantesNuevosArchivo.elementAt(i);
						%>
							<TR>
								<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
								<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionPP.getNombre()%></TD>
								<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionPP.getRFC()%></TD>
							</TR>
						<%	}%>
						</TABLE>
					</CENTER>
					<BR>
				</TD>
			<%	}%>
			</tr>
			<tr>
			<%	if(participantesQueNoAportan != null){%>
				<TD colspan="3" BGCOLOR="#FFFFFF">
					<BR>
					<CENTER>
						<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
							<TR>
								<TD BGCOLOR="#0089CF" class="Subseccion">No</TD>
								<TD BGCOLOR="#0089CF" class="Subseccion">Participantes que NO aportan</TD>
								<TD BGCOLOR="#0089CF" class="Subseccion">RFC</TD>
							</TR>
						<%	for(int i = 0; i < participantesQueNoAportan.size(); i++){
								ObjParticipante objParticipante = (ObjParticipante)participantesQueNoAportan.elementAt(i);
						%>
							<TR>
								<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
								<TD BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getNombre()%></TD>
								<TD BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getRfc()%></TD>
							</TR>
						<%	}%>
						</TABLE>
					</CENTER>
					<BR>
				</TD>
			<%	}%>
			</tr>
			<tr>
				<td colspan="2" align="center"><input type="image" src="../imagenes/botonAportar.gif" value="Aportar"></td>
			</tr>
			<%}%>
			</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>

</CENTER>
<%}else{%>
<jsp:forward page="../operacionAportaciones/aportacionPP.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
