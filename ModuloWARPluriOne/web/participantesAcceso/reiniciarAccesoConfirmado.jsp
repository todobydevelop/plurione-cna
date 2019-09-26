<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
int idParticipante  = Integer.parseInt((String)request.getParameter("idParticipante"));
int idGrupo         = Integer.parseInt((String)request.getParameter("idGrupo"));

new sis.ejb.AccesoEJB().inicializaEjbParticipantes().reiniciarContrasenia(idParticipante, idGrupo);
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
            <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
            <CENTER>
            <TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
                <TR>
                    <TD CLASS="campo">La contraseña se ha actualizado correctamente.</TD>
                </TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD align="center"><a href="#" onclick="javascript:window.close()"><input type="image" src="../imagenes/close.gif" id="elBoton" name="elBoton" onclick="javascript:window.close()">&nbsp;Cerrar</a></TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</CENTER>
</body>