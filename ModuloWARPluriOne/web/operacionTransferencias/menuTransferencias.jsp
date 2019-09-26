<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>

<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionTransferencias/seleccionaTiposMovimientos.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>TRANSFERENCIAS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Origen</TD>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Destino</TD>
			</TR>

				<TR>
					<TD BGCOLOR="#C9E0ED" align="center">
						<select name="origen">
							<option value="0">Un Participante</option>
							<option value="1">Todos los Participantes</option>
							<option value="2">Cuenta de Empresa</option>
						</select>
					</TD>
					<TD BGCOLOR="#C9E0ED" align="center">
						<select name="destino">
							<option value="0">Un Participante</option>
							<option value="1">Todos los Participantes</option>
							<option value="2">Cuenta de Empresa</option>
						</select>
					</TD>

				</TR>

			</TABLE>
			<a href="#" onClick="form1.submit()"><img src="../imagenes/botonEnviar.gif" border="0" alt=""/></a>
					&nbsp;
					&nbsp;
					&nbsp;
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
