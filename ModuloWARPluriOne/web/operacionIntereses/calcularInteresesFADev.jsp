<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<script src="../popcalendar.js"></script>
<BR><BR>
<CENTER>
<form name="intereses" action="calcularInteresesFADevConfirmado.jsp" method="POST">
<TABLE width="60%">
    <TR>
        <TD>idGrupo</TD>
        <TD><input type="text" name="idGrupo" maxlength="5" size="5"/></TD>
    </TR>
    <TR>
        <TD>plan</TD>
        <TD><input type="text" name="plan" maxlength="5" size="5"/></TD>
    </TR>
    <TR>
        <TD>monto</TD>
        <TD><input type="text" name="monto" maxlength="10" size="10"/></TD>
    </TR>
    <tr>
        <td>Fecha</td>
        <td>
            <INPUT size="10" name="fecha"><SCRIPT> <!--
            if (!document.layers) {
                document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, intereses.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
            </SCRIPT>
        </td>
    </tr>
    <TR>
        <TD colspan="2"><input type="button" name="Aceptar" title="Aceptar" value="Aceptar" onclick="submit()"/> </TD>
    </TR>
</TABLE>
</form>
</CENTER>