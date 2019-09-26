<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../clientes/validaSession.jsp" %>
<%
Hashtable permisosPlan = (Hashtable)session.getAttribute("permisosPlan");
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

%>
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>Sistema</title>
</head>
<body bgcolor="#FFFFFF">

<TABLE CELLSPACING="1" CELLPADDING="0" BORDER="0" BGCOLOR="#999999" WIDTH="100%" HEIGHT="100%">
<TR>
	<TD HEIGHT="20" BGCOLOR="#C9E0ED" CLASS="Titulos">&nbsp;&nbsp;&nbsp;&nbsp;<I><b><FONT SIZE="4" face="'Trebuchet MS', Arial, Helvetica, sans-serif" COLOR="#000099">mnet finanzas OPERATIVOS</FONT></b></I></TD>
</TR>
<TR>
	<TD BGCOLOR="#FFFFFF">
		<%if(objUsuario.getTipo()==3){%>
		<CENTER>
		<TABLE CELLSPACING="1" CELLPADDING="0" BORDER="0">
		<TR>
			<TD CLASS="texto"><a href="entrada.jsp?plan=1"><IMG SRC="../imagenes/plan1.gif" WIDTH="50" HEIGHT="50" BORDER="0" ALT=""></a></TD>
			<TD CLASS="texto">Fondos de ahorro</TD>
		</TR>
		<TR>
			<TD CLASS="texto"><a href="entrada.jsp?plan=3"><IMG SRC="../imagenes/plan1.gif" WIDTH="50" HEIGHT="50" BORDER="0" ALT=""></a></TD>
			<TD CLASS="texto">Cajas de ahorro</TD>
		</TR>
		<TR>
			<TD CLASS="texto"><a href="entrada.jsp?plan=2"><IMG SRC="../imagenes/plan2.gif" WIDTH="50" HEIGHT="50" BORDER="0" ALT=""></a></TD>
			<TD CLASS="texto">Planes de pensi&oacute;n</TD>
		</TR>
		</TABLE>
		</CENTER>
		<%}%>
	<%if(objUsuario.getTipo()==4){
		if(permisosPlan.get("1")!=null && permisosPlan.get("2")==null && permisosPlan.get("3")==null){
			%><jsp:forward page="entrada.jsp?plan=1"></jsp:forward><%
		}
		if(permisosPlan.get("2")!=null && permisosPlan.get("1")==null && permisosPlan.get("3")==null){
			%><jsp:forward page="entrada.jsp?plan=2"></jsp:forward><%
		}
		if(permisosPlan.get("3")!=null && permisosPlan.get("1")==null && permisosPlan.get("2")==null){
			%><jsp:forward page="entrada.jsp?plan=3"></jsp:forward><%
		}
	%>
		<CENTER>
		<TABLE CELLSPACING="1" CELLPADDING="0" BORDER="0">
			<%if(permisosPlan.get("1")!=null){%>
			<TR>
				<TD CLASS="texto"><a href="entrada.jsp?plan=1"><IMG SRC="../imagenes/plan1.gif" WIDTH="50" HEIGHT="50" BORDER="0" ALT=""></a></TD>
				<TD CLASS="texto">Fondos de ahorro</TD>
			</TR><%}%>
			<%if(permisosPlan.get("2")!=null){%>
			<TR>
				<TD CLASS="texto"><a href="entrada.jsp?plan=2"><IMG SRC="../imagenes/plan2.gif" WIDTH="50" HEIGHT="50" BORDER="0" ALT=""></a></TD>
				<TD CLASS="texto">Planes de pensi&oacute;n</TD>
			</TR><%}%>
			<%if(permisosPlan.get("3")!=null){%>
			<TR>
				<TD CLASS="texto"><a href="entrada.jsp?plan=3"><IMG SRC="../imagenes/plan1.gif" WIDTH="50" HEIGHT="50" BORDER="0" ALT=""></a></TD>
				<TD CLASS="texto">Cajas de ahorro</TD>
			</TR><%}%>
		</TABLE>
		</CENTER>
	<%}%>

	</TD>
</TR>
<TR>
	<TD HEIGHT="10" BGCOLOR="#C9E0ED" CLASS="Titulos" COLSPAN="2">&nbsp;</TD>
</TR>
</TABLE>
</body>
</html>
