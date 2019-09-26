<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.mbd.*,java.util.*" session="true" %>
<%
String redireccion = "";
redireccion = "entradaParticipante.jsp";

%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>

<title>MONEX | Tu futuro. Nuestro presente.</title>

<link rel="stylesheet" href="../monex.css">
</head>

<BODY>
<TABLE cellSpacing=0 cellPadding=10 width=100% border=0>
           <TBODY>
		          <TR><TD class=Cred align=right bgColor=#0140A5><IMG height=9 width=9></TD></TR>
				  <%for(int i=0;i<5;i++){out.print("<TR><TD >&nbsp;</TD></TR>");}%>
				  <TR><TD class="Titulos"><BR><BR><div align="center">USUARIO NO VALIDO</div></TD></TR>
			      <TR><TD class="Titulos"><BR><div align="center">LOGIN O PASSWORD INCORRECTO</div></TD></TR>
				  <TR><TD ><BR><div align="center"><a href="<%=redireccion%>"> Regresar</a></div></TD></TR>
           </TBODY>
</TABLE>
</BODY>
</HTML>
