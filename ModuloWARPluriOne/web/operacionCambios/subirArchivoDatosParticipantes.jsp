<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantes =  new Vector();
	String mensaje = "";

	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("directorioArchivos");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1");

	File archivoAportacion 	= multi.getFile("archivo");
	if(archivoAportacion!=null){

	boolean hayErrores = true;
	String nombreArchivo = rutaArchivosAportaciones+new String(archivoAportacion.getName().getBytes("ISO-8859-1"));
	String erroresNumeroCampos = "";

	NegVerificadorParticipantes negVerificadorParticipantes = new NegVerificadorParticipantes();
        try{
              mensaje = negVerificadorParticipantes.verificaDatos(nombreArchivo, objGrupo.getIdGrupo());
              if(mensaje.equals("")){ 
                  participantes = negVerificadorParticipantes.getDatosAGuardar();
                  session.setAttribute("participantesAct",participantes);
              }
        } catch (NumberFormatException nfe) {
              nfe.printStackTrace();
	}
        
        if(mensaje.equals("")) System.out.println("vacio");

%>
<BR><BR>
<CENTER>
<FORM method="POST" action="datosParticipantesConfirmados.jsp" name="subpart">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ACTUALIZAR PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">Archivo de Participantes</TD>
				</TR>
				<%if(!mensaje.equals("")){%>
				<TR>
					<TD CLASS="campo">Errores</TD>
					<TD><BR><textarea rows="20" cols="100"><%=mensaje%></textarea></TD>
				</TR>
				<%}else{
            
					if(participantes.size()>0){
				%>
				<TR>
					<TD colspan="3" BGCOLOR="#FFFFFF">
						<BR>
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
									<TR>
										<TD BGCOLOR="#0089CF" class="Subseccion">ID</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Fecha</TD>
									</TR>
									<%
									for(int i = 0; i < participantes.size(); i++){
										String[] linea = (String[])participantes.elementAt(i);
									%>
									<TR>
										<TD BGCOLOR="#DDDDDD" class="lista"><%=linea[0]%></TD>
										<TD BGCOLOR="#DDDDDD" class="lista"><%=linea[1]%></TD>
										<TD BGCOLOR="#DDDDDD" class="lista"><%=linea[2]%></TD>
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
				<TD colspan="2" align="center"><input type="image" src="../imagenes/botonActualizar.gif" value="Actualizar"></TD>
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
<jsp:forward page="../operacionCambios/actualizarDatosParticipantesXArchivo.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
