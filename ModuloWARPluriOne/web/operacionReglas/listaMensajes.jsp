<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
 //   String plan = request.getParameter("plan");
    Vector mensajes = new sis.ejb.AccesoEJB().inicializaEjbMensajes().obtieneMensajesCliente(objGrupo.getIdGrupo(),Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MENSAJES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<TABLE border="0" width="80%">
					<TR>
						<TD align="center" class="texto" colspan="3">Mensajes en el Sitio:</TD>
					</TR>
						<TR>
							<TD class="texto">Mensaje</TD>
							<TD class="texto">Descripci&oacute;n</TD>
							<TD></TD>
						</TR>
					<%if(mensajes.size()>0){
						for(int i=0;i<mensajes.size();i++){
							ObjMensaje objMensaje = new ObjMensaje();
							objMensaje = (ObjMensaje)mensajes.elementAt(i);
						%>
						<TR>
							<TD class="texto"><%=objMensaje.getMensaje()%></TD>
							<TD class="texto"><%=objMensaje.getDescripcion()%></TD>
							<TD class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaInicio()))%></TD>
							<TD class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaFin()))%></TD>
							<TD><a href="eliminarMensaje.jsp?idMensaje=<%=objMensaje.getIdMensaje()+"&mensaje="+objMensaje.getMensaje()+"&plan="+plan%>"><img src="../imagenes/botonEliminar.gif" border="0" alt=""/></a>&nbsp;&nbsp;<a href="modificarMensaje.jsp?idMensaje=<%=objMensaje.getIdMensaje()+"&mensaje="+objMensaje.getMensaje()+"&descripcion="+objMensaje.getDescripcion()+"&fechaInicio="+HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaInicio()))+"&fechaFin="+HerramientasFecha.fechaDiaMesAnio(new Date(objMensaje.getFechaFin()))+"&plan="+plan%>"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></a></TD>
						</TR>
						<%}}%>
						<BR>
						<TR>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD><a href="agregarMensaje.jsp?plan=<%=plan%>"><img src="../imagenes/botonAgregar.gif" border="0" alt="Agregar Mensaje"/></a></TD>
						</TR>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
