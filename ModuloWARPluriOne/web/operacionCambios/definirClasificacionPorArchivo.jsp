<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
  Hashtable htTipoClasificacion = (Hashtable)session.getAttribute("htTipoClasificacion");
  ObjTipoClasificacion objTipoClasificacion = (ObjTipoClasificacion)htTipoClasificacion.get("1");
   int idTipoClasificacion = (request.getParameter("idTipoClasificacion")!=null?Integer.parseInt(request.getParameter("idTipoClasificacion")):objTipoClasificacion.getId());
    int idDependencia = (request.getParameter("idDependencia")!=null?Integer.parseInt(request.getParameter("idDependencia")):0);
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoClasificacion.jsp" enctype="multipart/form-data" name="prestamo">
<TABLE width="60%" BGCOLOR="#0089CF">
    <input type="hidden" name="idTipoClasificacion" value="<%=idTipoClasificacion%>">
    <input type="hidden" name="idDependencia" value="<%=idDependencia%>">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEFINIR CLASIFICACION POR ARCHIVO</B></TD></TR>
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
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de clasificaci&oacute;n:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" colspan="3" align="center"><input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="revisar">
						<a href="../operacionCambios/listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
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