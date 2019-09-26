<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,java.io.*,com.oreilly.servlet.MultipartRequest" session="true"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp"%>
<%
Date fecha = new Date();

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
			<form method="POST" action="agregarMensajeConfirmado.jsp?plan=<%=plan%>" name="agregarMensaje">
				<table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="40%">
			<TR>
				<TD CLASS="campo">Descripci&oacute;n:</TD>
				<TD>
					<input type="text" name="descripcion" maxlength="200" size="20">
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Mensaje:</TD>
				<TD>
					<input type="text" name="mensaje" maxlength="200" size="20">
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Fecha Inicio:</TD>
				<TD>
					<input size="10" name="fechaInicio" value="<%=HerramientasFecha.fechaDiaMesAnio(fecha)%>" readonly="readonly"><SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, agregarMensaje.fechaInicio,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Fecha Fin:</TD>
				<TD>
					<input size="10" name="fechaFin" value="<%=HerramientasFecha.fechaDiaMesAnio(fecha)%>" readonly="readonly"><SCRIPT> <!--
						if (!document.layers) {
						  document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, agregarMensaje.fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
				</TD>
			</TR>
			<TR>
				<TD></TD>
				<TD><input type="image" src="../imagenes/botonEnviar.gif" VALUE="submit" name="B1"></TD>
			</TR>
				</table>
			</form>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
