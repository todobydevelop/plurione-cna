<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
int tipoCuentaEmpresa = Integer.parseInt(request.getParameter("idTipoCuenta"));
long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));

String nombre ="";
if(tipoCuentaEmpresa == 1)nombre = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(),156);
else if(tipoCuentaEmpresa == 2)nombre = "Intereses por repartir al Final de Fondo";
else if(tipoCuentaEmpresa == 5)nombre = "Premio al Ahorro";
%>
<script src="../utileriasRetiros.js"></script>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form name="modificarCuentaEmpresa" action="../operacionCuentaEmpresa/modificarCuentaEmpresaConfirmado.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CUENTA EMPRESA - <%=nombre%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%" id="AutoNumber1">
				<tr>
                <td class="texto" align="left" width="100">Fecha :</td>
                  <td align="left">
                    <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fecha">
                      <SCRIPT type=""> <!--
                      if (!document.layers) {
                        document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, modificarCuentaEmpresa.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                      }//-->
                      </SCRIPT>
                  </td>
                </tr>
				<tr>
					<td class="texto" align="left" width="100">Cantidad :</td>
					<td class="texto" align="left"><input type="text" name="cantidad" size="15" onKeypress="validaFlotantes(this)"/> </td>
					<input type="hidden" name="idTipoCuenta" value="<%=tipoCuentaEmpresa%>">
				</tr>
				<tr>
					<td class="texto" align="left" width="100">Descripcion :</td>
					<td class="texto" align="left"><input type="text" name="descripcion" size="50" maxlength="150"/> </td>
				</tr>
				<tr>
					<td class="texto" align="center" colspan="2"><input type="image" src="../imagenes/botonModificar.gif"><A HREF="listaCuentasEmpresa.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
				</tr>
				</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER><%@ include file="../operacion/base.jsp" %>
