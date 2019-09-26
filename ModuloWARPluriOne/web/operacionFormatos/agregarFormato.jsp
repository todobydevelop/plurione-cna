<%@ page contentType="text/html;charset=ISO-8859-1" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

%>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoFormato.jsp" enctype="multipart/form-data" name="formato">    
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FORMATOS - Agregar</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <table border="0" cellpadding="0" cellspacing="0" width="80%">
                <tr>
                    <td class="texto">Descripción</td>
                    <td class="texto">Archivo</td>
		</tr>
                <TR>
                    <TD CLASS="campo"BGCOLOR="#C9E0ED"><INPUT type="text" name="descripcion" size="30" maxlength="200" /></TD>
                    <TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
		</TR>
		<tr>
                    <td>&nbsp;</td>
                    <td><a href="#" onclick="submit()"><img src="../imagenes/botonAgregar.gif" border="0" onclick="submit()" /></a></td>
                    <td>&nbsp;</td>
		</tr>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>    
</CENTER>
<%@ include file="../operacion/base.jsp" %>