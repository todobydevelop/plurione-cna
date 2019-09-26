<%@page import="sis.neg.HerramientasStrings"%>
<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.mbd.*,java.util.*,sis.dat.*" session="true" %>
<%
String usr                  = (String)request.getParameter("usr");
String idParticipante       = (String)request.getParameter("idParticipante");
String pass                 = (String)request.getParameter("pass");

//Actualizar la contraseña
sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
ejbParticipantes.actualizarContrasenia(Integer.parseInt(idParticipante),pass);
%>
<html>
<link rel="stylesheet" href="../general.css">
<head>
<title>Sistema</title>
</head>
<body bgcolor="#FFFFFF" topmargin="0">

<TABLE WIDTH="100%" HEIGHT="100%">
<TR>
    <TD HEIGHT="20">
        <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="100%" height="192" id="menuArribaSolo" align="middle">
        <param name="allowScriptAccess" value="sameDomain" />
        <param name="movie" value="../operacion/menuArribaSolo.swf"/>
        <param name="quality" value="high" />
        <param name="salign" value="l" />
        <param name="bgcolor" value="#FFFFFF" />
        <embed src="../operacion/menuArribaSolo.swf" quality="high" salign="l" bgcolor="#FFFFFF" width="1024" height="192" name="menuArribaSolo" align="middle" allowscriptaccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
        </object>
    </TD>
</TR>
<TR>
    <TD BGCOLOR="#FFFFFF">
        <CENTER>
        <form name="cambioAceptado" action="accesar.jsp" method="POST">
        <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
        <input type="hidden" name="usr" value="<%=usr%>" />
        <input type="hidden" name="psw" value="<%=pass%>" />
	<TABLE CELLSPACING="1" CELLPADDING="0" BORDER="0">
            <TR>
                <TD><div align="center">La contraseña se ha actualizado correctamente.</div></TD>
            </TR>
            <TR>
                <TD><div align="center"><input type="image" VALUE="Aceptar" src="../imagenes/botonAceptar.gif" onclick="submit()"></div></TD>
            </TR>
	</TABLE>
        </form>
        </CENTER>
    </TD>
</TR>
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
