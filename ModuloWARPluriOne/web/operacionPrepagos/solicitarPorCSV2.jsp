<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String mensajeArchivo = request.getParameter("mensajeArchivo");
%>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoPrepagos2.jsp" enctype="multipart/form-data" name="prepago">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRAR PREPAGOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<%if(mensajeArchivo!=null){%>
				<TR>
					<TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
				</TR>
			<%}%>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Prepagos:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
					<TD BGCOLOR="#C9E0ED"><input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="revisar">
					<a href="../operacionPrepagos/menuPrepagos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></a></TD>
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