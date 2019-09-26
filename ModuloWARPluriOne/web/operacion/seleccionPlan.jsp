<%//@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,com.monex.infraestructura.aplicacion.*" session="true"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%//@ taglib uri="Aplicacion" prefix="Monex"%>
<!--
<Monex:FrmSesion funcion="778" permisos="true"/>
-->
<%
Hashtable permisosPlan = (Hashtable)session.getAttribute("permisosPlan");
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
int CALLCENTER=5;
int CONTRALORIA=6;

session.setAttribute("ObjGrupo", null);

%>
<!--
<Monex:FrmGetSession id="usuario" tipo="com.monex.infraestructura.aplicacion.UsuarioVO" nombre="Usuario" campo="sCveUsuario" imprime="false" incluir="true"/>
-->
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>Sistema</title>
</head>
<body bgcolor="#FFFFFF" topmargin="0">

<TABLE WIDTH="100%" HEIGHT="100%">
<TR>
	<TD HEIGHT="20"><object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="100%" height="192" id="menuArribaSolo" align="middle">
      <param name="allowScriptAccess" value="sameDomain" />
      <param name="movie" value="../operacion/menuArribaSolo.swf"/>
      <param name="quality" value="high" />
      <param name="salign" value="l" />
      <param name="bgcolor" value="#FFFFFF" />
      <embed src="../operacion/menuArribaSolo.swf" quality="high" salign="l" bgcolor="#FFFFFF" width="1024" height="192" name="menuArribaSolo" align="middle" allowscriptaccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
</object></TD>
</TR>
<%if(objUsuario.getTipo()==CALLCENTER||objUsuario.getTipo()==CONTRALORIA){%>
<% if(HerramientasStrings.contains(request.getHeader("Referer"),"menuArriba.swf")){ %>
<jsp:forward page="salir.jsp"></jsp:forward>
<% }else{%>
<jsp:forward page="entrada.jsp?plan=3"></jsp:forward>
<%} %>
<%}else{%>
<TR>
	<TD BGCOLOR="#FFFFFF">
		<CENTER>
			<TABLE CELLSPACING="1" CELLPADDING="0" BORDER="0">
				<TR>
					<TD><div align="center"><a CLASS="textoAmarillo" href="entrada.jsp?plan=1">Fondos de ahorro</a></div></TD>
				</TR>
				<TR>
					<TD><div align="center"><a CLASS="textoAmarillo" href="entrada.jsp?plan=2">Planes de pensi&oacute;n</a></div></TD>
				</TR>
				<TR>
					<TD><div align="center"><a CLASS="textoAmarillo" href="entrada.jsp?plan=3">Caja de Ahorro</a></div></TD>
				</TR>
                                <TR>
					<TD><div align="center"><a CLASS="textoAmarillo" href="entrada.jsp?plan=4">Plan Educacional</a></div></TD>
				</TR>
			</TABLE>
		</CENTER>
	</TD>
</TR>
<%}%>
<TR>
	<TD HEIGHT="10" COLSPAN="2">
      <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="32" id="menuAbajo" align="middle">
        <param name="allowScriptAccess" value="sameDomain" />
        <param name="movie" value="../operacion/menuAbajo.swf" />
        <param name="quality" value="high" />
        <param name="salign" value="l" />
        <param name="bgcolor" value="#0140A5" />
          <embed src="../operacion/menuAbajo.swf" quality="high" salign="l" bgcolor="#C9E0ED" width="1024" height="32" name="menuArriba" align="middle" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
      </object>    </TD>
</TR>
</TABLE>
</body>
</html>
