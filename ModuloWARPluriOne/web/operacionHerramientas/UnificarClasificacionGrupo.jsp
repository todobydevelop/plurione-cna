<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.mbd.*,sis.ejb.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
boolean clasificacion = false;
String mensaje = "No se han actualizado los registros.";

if(request.getParameter("tipo") != null){
	int tipo = Integer.parseInt(request.getParameter("tipo"));
    int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
    String plan3 = request.getParameter("plan");
	if(tipo == 0 | tipo == 1){
		clasificacion = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().revisionClasificaciones(tipo,idGrupo,plan3);
	}
	if(clasificacion)mensaje = "Se ha actualizado correctamente";

}



%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#507286">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Unificación de Clasificaciones</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="UnificarClasificacion.jsp" name="Unificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD colspan="2">Estado actual de la operación:</TD>
				</TR>
				<TR>
					<TD colspan="2"><%=mensaje%></TD>
				</TR>
				<TR>
					<TD ALIGN="CENTER" colspan="2">
						<A HREF="../operacionHerramientas/UnificarClasificacion.jsp?tipo=0">Eliminar Datos Sobrantes</A>
						<A HREF="../operacionHerramientas/UnificarClasificacion.jsp?tipo=1">Ocultar Datos Sobrantes</A></TD>
				</TR>
			</TABLE>
			</CENTER>
			</FORM>
		</TD>
	</TR>
</TABLE>
</CENTER>
<BR><BR>
<CENTER>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
