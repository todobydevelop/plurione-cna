<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
if(objGrupo!=null){
    Hashtable parametros                = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String tituloFondo                  = (String)parametros.get("99");
    String numeroEmpleado               = (String)parametros.get("82");
    String premioAlAhorro               = (String)parametros.get("83");
    String porcPremioAlAhorro           = (String)parametros.get("84");
    String formaDeRepartir              = (String)parametros.get("85");
    String liquidada                    = (String)parametros.get("163");
    String comisionAdministracion       = (String)parametros.get("247");
    String empresaMto                   = (String)parametros.get("169");
    String diasPorAnio                  = (String)parametros.get("181");
    long fechaFinDeFondo                = Long.parseLong((String)parametros.get("2"));
    long fechaInicioFondo               = Long.parseLong((String)parametros.get("3"));
    String movimientosInformativos      = (String)parametros.get("165");
    long fechaMovimientosInformativos   = Long.parseLong((String)parametros.get("166"));
%>
<script src="../popcalendar.js" ></script>
<script src="../resources/general.js" type="text/javascript"></script>
<script language="javascript">

function valida(){
var cajaTitulo=	document.getElementById('titulo_fondo');
var botonEnviar=	document.getElementById('enviar');
if(cajaTitulo.value.length==15){
botonEnviar.style.visibility="visible";
}else
if(cajaTitulo.value.length>=16){
	alert('El titulo a cambiar debe ser menor o igual a 15 caracteres');
	botonEnviar.style.visibility="hidden";
	}
else {
	botonEnviar.style.visibility="visible";
	}
}
</script>
<BR><BR>
<CENTER>
<TABLE width="40%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DEL FONDO </B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
            <FORM METHOD="POST" ACTION="reglasDelFondoAceptado.jsp" name="reglasDelFondo">
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <tr>
                        <td class="campo">Identificador del empleado utilizado</td>
			<td>
                            <select name="numeroEmpleado">
                                <option value="claveParticipante" selected> Clave de Empleado </option>
				<option value="idParticipante" <%if(numeroEmpleado.equals("idParticipante")) {%>selected<%}%>> Identificador de Empleado </option>
                            </select>
			</td>
                    </tr>
                    <TR>
                        <TD CLASS="campo" >Fecha de Inicio de Plan:</TD>
			<TD><input name="fechaInicioFondo" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaInicioFondo)%>" readonly="readonly"><SCRIPT> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasDelFondo.fechaInicioFondo,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <%
                    String tit="";
                    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {
                        tit="Fecha de Fin de Plan:";
                    }else{tit="Fecha de Proxima Aportación:";}
                    %>
                    <%if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {%>
                    <TR>
                        <TD CLASS="campo"><%=tit%></TD>
			<TD><input name="fechaFinDeFondo" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaFinDeFondo)%>" readonly="readonly"><SCRIPT> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasDelFondo.fechaFinDeFondo,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">Se utilizará el esquema de segmentación de movimientos:</TD>
                        <TD width="200" align="left">
                            <SELECT size="1" name="esquemaSegmentacion">
                                <OPTION selected><%=parametros.get("145")%></OPTION>
                                <%if(((String)(parametros.get("145"))).equals("Si")){%>
                                <OPTION>No</OPTION>
                                <%}else{%>
                                <OPTION>Si</OPTION>
                                <%}%>
                            </SELECT>
                        </TD>
                    </TR>
                    <tr>
                        <td class="campo">Premio al Ahorro</td>
			<td>
                            <select name="premioAlAhorro">
                                <option value="Si" selected>Si</option>
				<option value="No" <%if(premioAlAhorro.equals("No")) {%>selected<%}%>>No</option>
                            </select>
			</td>
                    </tr>
                    <tr>
                        <td class="campo">Porcentaje de Premio al Ahorro</td>
			<td><input name="porcPremioAlAhorro" size="10" type="text" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" value="<%=porcPremioAlAhorro%>"/></td>
                    </tr>
                    <tr>
                        <td class="campo">Forma de Repartir</td>
			<td>
                            <select name="formaDeRepartir">
                                <option value="Diario" selected>Diario</option>
				<option value="Al final del fondo" <%if(formaDeRepartir.equals("Al final del fondo")) {%>selected<%}%>>Al final del fondo</option>
                            </select>
			</td>
                    </tr>
                    <%}%>
                    <tr>
                        <td class="campo">Empresa Liquidada:</td>
			<td>
                            <select name="liquidada">
                                <option value="Si" selected>Si</option>
				<option value="No" <%if(liquidada.equals("No")) {%>selected<%}%>>No</option>
                            </select>
			</td>
                    </tr>
                    <tr>
                        <td class="campo">Se cobrará Comisión por Administración:</td>
			<td>
                            <select name="comisionAdministracion">
                                <option value="Si" selected>Si</option>
				<option value="No" <%if(comisionAdministracion.equals("No")) {%>selected<%}%>>No</option>
                            </select>
			</td>
                    </tr>
                    <TR>
                        <TD class="campo" colspan="2" align="left"><b>VISTA CLIENTES Y PARTICIPANTES</b></TD>
                    </TR>
                    <TR>
                        <TD class="campo">Titulo para plan</TD>
			<td><input type="text" name="titulo_fondo" id="titulo_fondo" value="<%=tituloFondo%>" onkeypress="return valida()" onkeydown="return valida()" onkeyup="return valida()"   onfocus="return valida()" /> </td>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD class="campo">Se ingresarán movimientos informativos</TD>
			<td>
                            <select name="movimientosInformativos">
                                <option value="Si" selected>Si</option>
				<option value="No" <%if(movimientosInformativos.equals("No")) {%>selected<%}%>>No</option>
                            </select>
			</td>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" >Fecha máxima de Fin de Movimientos informativos</TD>
			<TD><input name="fechaMovimientosInformativos" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaMovimientosInformativos)%>" readonly="readonly"><SCRIPT> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasDelFondo.fechaMovimientosInformativos,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD class="campo">Dias por año</TD>
			<td>
                            <select name="diasPorAnio">
                                <option value="360" selected>360</option>
				<option value="365" <%if(diasPorAnio.equals("365")) {%>selected<%}%>>365</option>
                            </select>
			</td>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD class="campo">La empresa se encuentra en Mantenimiento</TD>
			<td>
                            <select name="empresaMto">
                                <option value="Si" selected>Si</option>
				<option value="No" <%if(empresaMto.equals("No")) {%>selected<%}%>>No</option>
                            </select>
			</td>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD ALIGN="CENTER" colspan="2">
			<A  id="enviar"  HREF="javascript:document.reglasDelFondo.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
			<A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                        </TD>
                    </TR>
		</TABLE>
                </CENTER>
            </FORM>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
<%}else{
response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%} %>
