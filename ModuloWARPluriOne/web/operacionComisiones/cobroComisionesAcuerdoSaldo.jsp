<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String com = request.getParameter("com")==null?"":request.getParameter("com");
String comision = "";
if(parametrosA!=null) { //Este Hashtable viene del menu.jsp, son los parámetros del grupo
    if(com.equals("") || com.equals("1")) {
        comision = ((String)parametrosA.get("206"));
    } else if(com.equals("2")) {
        comision = ((String)parametrosA.get("207"));
    } else if(com.equals("3")) {
        comision = ((String)parametrosA.get("208"));
    } else if(com.equals("4")) {
        comision = ((String)parametrosA.get("209"));
    } else if(com.equals("5")) {
        comision = ((String)parametrosA.get("210"));
    }
}
%>
<script src="../utileriasRetiros.js"></script>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form name="admAcuerdoSaldo" action="../operacionComisiones/aplicarCobroComisionesAcuerdoSaldo.jsp">
<TABLE width="60%" BGCOLOR="#0089CF" align="center">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B><%=comision%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%" id="AutoNumber1">
				<TR>
					<TD CLASS="campo" align="right">Fecha: </TD>
					<TD >
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new java.util.Date())%>" name="fecha">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, admAcuerdoSaldo.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
                                <tr><td>&nbsp;</td></tr>
                                <%if(((String) session.getAttribute("plan")).equals("2")){%>
                                <input type="hidden" name="tipoSaldo" value="1" />
                                <%}else{%>
                                <tr>
                                    <td class="campo" align="right">Tipo de Saldo: </td>
                                    <td class="campo" align="left">
                                        <input type="radio" name="tipoSaldo" value="1" checked> Por Saldos Netos<br>
                                        <input type="radio" name="tipoSaldo" value="2"> Por Saldos Brutos<br>
                                        <input type="radio" name="tipoSaldo" value="3"> Por Saldos Compuestos<br>
                                    </td>
				</tr>
                                <tr><td>&nbsp;</td></tr>
                                <%}%>
                                <tr>
					<td class="campo" align="right">Cantidad: </td>
					<td><input type="text" name="cantidad" size="15" onKeypress="validaFlotantes(this)"/></td>
                                        <input type="hidden" name="com" value="<%=com%>">
				</tr>
				<tr>
                                    <td colspan="2" class="texto" align="center"><input type="image" src="../imagenes/botonAplicar.gif"><A HREF="listaComisiones.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
				</tr>
				</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER><%@ include file="../operacion/base.jsp" %>
