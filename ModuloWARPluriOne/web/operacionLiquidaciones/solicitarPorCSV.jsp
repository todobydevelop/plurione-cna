<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan); %>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoLiquidaciones.jsp" enctype="multipart/form-data" name="liquidacion">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR LIQUIDACION</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha Liquidacion:</TD>
					<TD BGCOLOR="#C9E0ED">
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaAportacion">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, liquidacion.fechaAportacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Liquidacion:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
					<TD BGCOLOR="#C9E0ED"><input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="revisar">
						<a href="../operacionLiquidaciones/menuLiquidaciones.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
</form>
<%@ include file="../operacion/base.jsp"%>
