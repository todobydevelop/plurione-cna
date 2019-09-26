<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}

%>
<%@include file="../operacion/menu.jsp"%>
<%
  if (objGrupo != null) {
    String idGrupoNuevo = request.getParameter("idGrupoNuevo");
    String lista[] = request.getParameterValues("lista");
    new sis.ejb.AccesoEJB().inicializaEjbParticipantes().cambiarParticipantesAGrupo(lista, idGrupoNuevo);
%>
<BR>
<BR>
<CENTER>
<FORM action="" name="Cambiar">
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>CAMBIOS</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<TR>
							<TD BGCOLOR="#EAF4FF" CLASS="instruccion">
								<CENTER>El cambio fué realizado, gracias.</CENTER>
							</TD>
						</TR>


			</TD>
		</TR>
	</TABLE>
</FORM></CENTER>
<%}%>
<%@include file="../operacion/base.jsp"%>
