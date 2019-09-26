<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String fecha = request.getParameter("fecha");
    String idParticipante = request.getParameter("idParticipante");
    String tipo = request.getParameter("tipo");
    String monto = request.getParameter("monto");
%>
<script language="javascript">
<!--
var error=0;

function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

function validaEnvio(){
    documet.listaParticipantes.submit();
}
-->
</script>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form name="listaParticipantes" method="post" action="../operacionIntereses/ajusteInteresesRetroConfirmado.jsp">
<TABLE width="502" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES RETROACTIVOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="450">
                <TR>
                    <TD CLASS="lista"><b>Fecha anterior</b></TD>
                    <TD CLASS="lista"><b>Monto</b></TD>
                </TR>
                <TR>
                    <TD CLASS="lista" ><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(Long.parseLong(fecha)))%></TD>
                    <TD CLASS="lista" ><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(monto))%></TD>
                </TR>
                <input type="hidden" name="fecha" value="<%=fecha%>">
                <input type="hidden" name="idParticipante" value="<%=idParticipante%>">
                <input type="hidden" name="tipo" value="<%=tipo%>">
                <input type="hidden" name="monto" value="<%=monto%>">
                <TR>
                    <TD colspan="1">Fecha Nueva:</TD>
                    <TD colspan="2">
                        <INPUT size="20" readonly value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(Long.parseLong(fecha)))%> " name="fechaAjuste">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaParticipantes.fechaAjuste,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
                    </TD>
		</TR>
            </TABLE>
                                                <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
            <A HREF="../operacionIntereses/interesesRetroactivos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>