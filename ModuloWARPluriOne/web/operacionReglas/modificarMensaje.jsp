<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
		String idMensaje      = request.getParameter("idMensaje");
		String mensajeAterior = request.getParameter("mensaje");
		String mensajeNuevo   = request.getParameter("mensajeNuevo");
		String mensajeInforme = request.getParameter("mensajeInforme");
		String descripcion    = request.getParameter("descripcion");
		long fechaInicio      = HerramientasFecha.convierteCadenaALong(request.getParameter("fechaInicio"));
		long fechaFin         = HerramientasFecha.convierteCadenaALong(request.getParameter("fechaFin"));

		if(mensajeNuevo == null)mensajeNuevo = mensajeAterior;
%>
<script src="../popcalendar.js" ></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MENSAJES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>

			<BR><BR>
			<form name="modificarMensaje" method="POST" action="modificarMensajeConfirmado.jsp?idMensaje=<%=idMensaje+"&plan="+plan%>">
			<%if(mensajeInforme!=null){%>
				<p align="left">&nbsp;&nbsp;&nbsp;<%=mensajeInforme%></p>
			<%}%>
			<TABLE width="80%">
				<TR>
					<TD class="campo">Mensaje Anterior</TD>
					<TD><input type="text" name="mensajeAnterior" size="20" value="<%=mensajeAterior%>" readonly="readonly" maxlength="200"></TD>
				</TR>
				<TR>
					<TD class="campo">Cambiar a:</TD>
					<TD><input type="text" name="mensajeNuevo" size="20" value="<%=mensajeNuevo%>" maxlength="200"></TD>
				</TR>
				<TR>
					<TD class="campo">Descripci&oacute;n</TD>
					<TD><input type="text" name="descripcion" size="20" value="<%=descripcion%>" maxlength="200"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Fecha Inicio:</TD>
					<TD>
					<input size="10" name="fechaInicio" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaInicio))%>" readonly="readonly"><SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, modificarMensaje.fechaInicio,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD CLASS="campo">Fecha Fin:</TD>
					<TD>
					<input size="10" name="fechaFin" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaFin))%>" readonly="readonly"><SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, modificarMensaje.fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
			</TABLE>
			  <p><input type="image"  src="../imagenes/botonCambiar.gif" name="agregar" onclick="submit"></p>
			</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
