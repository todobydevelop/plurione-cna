<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
    if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<script src="../utileriasRetiros.js"></script>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form name="recalcularIntereses" action="../operacionIntereses/guardarHistoricoInteresesConfirmado.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Guardar Historico Intereses de Préstamo</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%" id="AutoNumber1">
                <TR>
                    <TD class="texto" align="center" colspan="2">Especifique el rango o periodo que se respaldará</TD>
                </TR>
                <TR><TD>&nbsp;</TD></TR>
                <tr>
                    <td class="texto" align="left" width="100">Fecha Inicio Periodo:</td>
                    <td align="left">
                        <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="fecha1">
                        <SCRIPT type=""> <!--
                            if (!document.layers) {
                            document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, recalcularIntereses.fecha1,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                        </SCRIPT>
                    </td>
                </tr>
                <TR><TD>&nbsp;</TD></TR>
                <tr>
                    <td class="texto" align="left" width="100">Fecha Fin Periodo:</td>
                    <td align="left">
                        <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="fecha2">
                        <SCRIPT type=""> <!--
                            if (!document.layers) {
                            document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, recalcularIntereses.fecha2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                        </SCRIPT>
                    </td>
                </tr>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD bgcolor="#C9E0ED" colspan="2" class="Nota"><FONT color="#90A38A"><strong>NOTA:</strong></FONT>
                    En caso de Deshacer Movimientos, también serán eliminados estos históricos puesto que, al ingresar nuevamente los movimientos se generarán nuevamente.
                    </TD>
                </TR>
                <TR><TD>&nbsp;</TD></TR>
		<tr>
                    <td class="texto" align="center" colspan="2"><input type="image" src="../imagenes/botonModificar.gif"><A HREF="menuRetroactivos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
		</tr>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER><%@ include file="../operacion/base.jsp" %>