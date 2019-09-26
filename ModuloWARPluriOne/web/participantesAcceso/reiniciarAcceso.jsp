<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
String idParticipante = request.getParameter("idParticipante");
String nombre = request.getParameter("nombre");
String idGrupo = request.getParameter("idGrupo");
%>
<link rel="stylesheet" href="../general.css">
<body>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF"  >
    <TR><TD CLASS="Subseccion">  <B>Reiniciar Acceso</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <form name="reiniciarAcceso" action="reiniciarAccesoConfirmado.jsp" id="reiniciarAcceso" method="POST">
            <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
            <input type="hidden" name="nombre" value="<%=nombre%>" />
            <input type="hidden" name="idGrupo" value="<%=idGrupo%>" />
            <CENTER>
            <TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
                <TR>
                    <TD CLASS="campo">La contraseña de <%=nombre%> se reiniciará.</TD>
                </TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD align="center"><input type="image" src="../imagenes/botonAceptar.gif" id="elBoton" name="elBoton" onclick="submit()" ></TD>
                </TR>
            </TABLE>
            </CENTER>
            </form>
            <BR>
        </TD>
    </TR>
</TABLE>
</CENTER>
</body>