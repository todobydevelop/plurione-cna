<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeArchivo = request.getParameter("mensajeArchivo");
	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
	if(fechaUltimoCalculoLong == 0) fechaUltimoCalculoLong = new Date().getTime();

%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoPagosExc.jsp" enctype="multipart/form-data" name="PagosExcCSV">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INGRESAR PAGOS EXCEDIDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<%if(mensajeArchivo!=null){%>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
					</TR>
					<%}%>
					<TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha:</TD>
					<TD BGCOLOR="#C9E0ED">
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaPagosExc">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, PagosExcCSV.fechaPagosExc,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD>&nbsp;</TD>
					<TD>
						<input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="">
						<A HREF="menuPrepagos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
					</TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
</form>
<%@ include file="../operacion/base.jsp" %>
