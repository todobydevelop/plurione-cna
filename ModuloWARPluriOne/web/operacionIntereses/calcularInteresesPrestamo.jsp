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
<form name="recalcularIntereses" action="../operacionIntereses/calcularInteresesPrestamoConf.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Intereses de Préstamo Diarios</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%" id="AutoNumber1">
                <tr>
                    <td class="texto" align="left" width="100">Fecha :</td>
                    <td align="left">
                        <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="fecha">
                        <SCRIPT type=""> <!--
                            if (!document.layers) {
                            document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, recalcularIntereses.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                        </SCRIPT>
                    </td>
                </tr>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD bgcolor="#C9E0ED" colspan="2" class="Nota"><FONT color="#90A38A"><strong>NOTA:</strong></FONT>
                    Esta operación modificará los intereses de Préstamo e Intereses Recibidos por Préstamo
                    en la fecha seleccionada (Su uso es solo para correcciones).
                    </TD>
                </TR>
                <TR><TD>&nbsp;</TD></TR>
		<tr>
                    <td class="texto" align="center" colspan="2"><input type="image" src="../imagenes/botonModificar.gif"><A HREF="menuIntereses.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
		</tr>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER><%@ include file="../operacion/base.jsp" %>