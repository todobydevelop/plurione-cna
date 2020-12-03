<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%String txtEnc="";
if(((String) session.getAttribute("plan")).equals("1")) txtEnc="FONDO DE AHORRO";
else if(((String) session.getAttribute("plan")).equals("3")) txtEnc="CAJA DE AHORRO";
%>
<%@ include file="../operacion/menu.jsp" %>
<%if(plan.equals("1")||plan.equals("3")||plan.equals("4")){%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES <%=txtEnc%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<%if(objGrupo == null){%>
			No se ha seleccionado empresa de trabajo...
			<%}else{%>
			<table border="0" cellpadding="0" cellspacing="0" width="60%">
                            <tr><td><a href="calcularInteresesFA.jsp">Dispersión de Intereses Diaria</a></td></tr>
                            <tr><td><a href="calcularInteresesFACSV.jsp">Dispersión de Intereses por Archivo</a></td></tr>
                            <tr><td><a href="calcularInteresesFACSV_2020.jsp">Nueva Dispersión de Intereses por Archivo (beta)</a></td></tr>
                            <tr><td><hr></td></tr>
                            <tr><td><a href="interesesRetroactivos.jsp">Ingresar intereses retroactivos</a></td></tr>
                            <tr><td><a href="interesesRetroactivosCSV.jsp">Ingresar intereses retroactivos por CSV</a></td></tr>
                            <!--
                            <tr><td><BR><hr></td></tr>
                            <tr><td><a href="menuRetroactivos.jsp">Intereses Retroactivos</a></td></tr>
                            -->
			</table>
			<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES PLAN DE PENSIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<%if(objGrupo == null){%>
			No se ha seleccionado empresa de trabajo...
			<%}else{%>
			<table border="0" cellpadding="0" cellspacing="0" width="60%">
				<tr><td><a href="calcularInteresesPP.jsp">Dispersión de Intereses Diaria</a></td></tr>
                                <tr><td><a href="calcularInteresesPPCSV.jsp">Dispersión de Intereses por Archivo</a></td></tr>
			</table>
			<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
