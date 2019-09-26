<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoPrestamos2.jsp" enctype="multipart/form-data" name="prestamo">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR PRESTAMO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%
				String mensajeArchivo = request.getParameter("mensajeArchivo");
				if(mensajeArchivo!=null){%>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
					</TR>
					<%}%>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Pr&eacute;stamos:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
                                    <%if(((String)parametrosA.get("40")).equals("11")){%>
					<TD colspan="2" CLASS="campo"BGCOLOR="#C9E0ED">Layout: Id Participante, Fecha, Monto, Número de pagos, Tipo de pago, Tasa, Tipo de Prestamo</TD>
                                    <%}else{%>
					<TD colspan="2" CLASS="campo"BGCOLOR="#C9E0ED">Layout: Id Participante, Fecha, Monto, Número de pagos, Tipo de pago, Tasa</TD>
                                    <%}%>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" colspan="3" align="center"><input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="revisar">
						<a href="../operacionPrestamos/menuPrestamos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>