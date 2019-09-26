<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjGrupo) session.getAttribute("ObjGrupo")).getIdGrupo());

        String estatus = "No se habian calculado Intereses<BR>";
        String mensajeIntereses = request.getParameter("mensajeIntereses");
        String parametroMensajeMax = request.getParameter("parametroMensajeMax");
        String parametroMensajeMin = request.getParameter("parametroMensajeMin");

        if (parametroMensajeMax == null){
            parametroMensajeMax = "0";
        }

        if (parametroMensajeMin == null){
            parametroMensajeMin = "0";
        }

		long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenUltimaFechaDeCalculoDeIntereses(objGrupo.getIdGrupo(),plan);
		String fechaUltimoCalculo = HerramientasFecha.fechaCortaDeHoy();

		if(fechaUltimoCalculoLong != 0){
			estatus = "";
			fechaUltimoCalculo = HerramientasFecha.convierteLongACadenaCorta(fechaUltimoCalculoLong);
		}
        
        if (fechaUltimoCalculoLong != 0){
            estatus = "";
        }

        List totalesFondo  = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenTotalesFondoPP(objGrupo.getIdGrupo(), plan);
        long fechaInicioFondo=Long.parseLong((String)parametros.get("3"));
        
    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaPP(objGrupo.getIdGrupo(), plan,new java.util.Date().getTime()  );
    ObjSaldosMovimientosPP osmpp = (ObjSaldosMovimientosPP)resultados.get("Osmpp");

%>
<script src="../popcalendar.js"></script>
<script LANGUAGE="JavaScript">
function validaFlotantes(txtField){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 45 || key > 57 || key == 47 ){//si no es numero o punto
		window.event.keyCode=0;//anula la entrada de texto.
	}
	if (key == 46) //Si es punto
	{
		punto = txtField.value.indexOf('.');//¿Hay otro punto?
		if (punto != -1) { //Si hay otro punto
			window.event.keyCode=0;//anula la entrada de texto.
		}
	}
}
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#1369A2">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<FORM method="POST" name="intereses" action="calcularInteresesConfirmadoPP.jsp">
			<table border="0" cellpadding="0" cellspacing="0" width="90%" id="AutoNumber1">
				<tr>
					<td colspan="3" CLASS="instruccion"><%=estatus%></td>
					<input type="hidden" name="estatus" value="<%=estatus%>">
				</tr>
				<%if(mensajeIntereses != null){  %>
				<tr>
					<td colspan="3" CLASS="instruccion"><font color="#FF0000"><%=mensajeIntereses%></font></td>
				</tr>
				<%} %>
				<tr>
                    <input type="hidden" id="fechaHoy" name="fechaHoy"  value="<%=HerramientasFecha.fechaAnioMesDia(new Date())%>"/>
                    <input type="hidden" id="fechaInicioFondo" name="fechaInicioFondo"  value="<%=HerramientasFecha.fechaAnioMesDia(new Date(fechaInicioFondo))%>"/>
                    <input type="hidden" id="fechaUltimoCalculo" name="fechaUltimoCalculo"  value="<%=HerramientasFecha.fechaAnioMesDia(new Date(fechaUltimoCalculoLong))%>"/>
					<td CLASS="campo">Fecha de actualizaci&oacute;n</td>
					<td>
						<INPUT size="10" value="<%=fechaUltimoCalculo%>" name="fechaIntereses"><SCRIPT> <!--
						if (!document.layers) {
							document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, intereses.fechaIntereses,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</td>
					<td></td>
				</tr>
                <tr>
                    <td COLSPAN="3">&nbsp;</td>
                </tr>
                <tr>
                    <td CLASS="tabla2subtitulo">Fondo</td>
                    <td CLASS="tabla2subtitulo">Movimientos</td>
                    <td CLASS="tabla2subtitulo">Saldo</td>
                </tr>
                <%for (int i = 0; i < totalesFondo.size(); i++){
                    ObjDetalleFondo detalleFondo = (ObjDetalleFondo) totalesFondo.get(i);
                %>
                <tr>
                    <td CLASS="instruccion"><%=detalleFondo.objFondo.getDetalleFondo()%></td>
                    <td CLASS="instruccion">
                    <%for (int j = 0; j < detalleFondo.movimientosAsociados.size(); j++){
                            ObjFondoMovimiento fondoMovimiento = (ObjFondoMovimiento) detalleFondo.movimientosAsociados.elementAt(j);
                            if (!(plan.equals("3") && HerramientasStrings.contains(fondoMovimiento.objTipoMovimiento.getTipoMovimiento(), "Empr"))){
                    %>
                    <%=fondoMovimiento.objTipoMovimiento.getTipoMovimiento()%><BR>
                            <%}
                      }%>
                    </td>
                        <input type="hidden" id="fondoAnterior"                       name="fondoAnterior" value="<%=detalleFondo.totalAnterior%>">
                        <input type="hidden" id="fondoAnterior<%=detalleFondo.objFondo.getIdFondo()%>" name="fondoAnterior<%=detalleFondo.objFondo.getIdFondo()%>" value="<%=detalleFondo.totalAnterior%>">
                        <input type="hidden" id="cuentaVirtual"                       name="cuentaVirtual" value="0">
                        <input type="hidden" id="intCuentaVirtual"                    name="intCuentaVirtual" value="0">
                        <input type="hidden" id="interesesPorRepartirAlFinalDeFondo"  name="interesesPorRepartirAlFinalDeFondo" value="0">
                        <input type="hidden" id="comisionesDispersion"                name="comisionesDispersion" value="0">
                        <input type="hidden" id="fondoDeContingencia"                 name="fondoDeContingencia" value="0">
                        <input type="hidden" id="premioAlAhorro"                      name="premioAlAhorro" value="0">
                        <input type="hidden" id="comisionAdministracion"                      name="comisionAdministracion" value="<%=osmpp.comisionPorAdministracion%>">
                        <input type="hidden" id="divisor"                             name="divisor" value="<%=detalleFondo.totalAnterior%>">
                     <%double monto = detalleFondo.totalAnterior;
                     %>
                     <td CLASS="textobold">
                        <input type="text" class="textocombo" id="fondo<%= detalleFondo.objFondo.getIdFondo()%>" name="fondo<%=detalleFondo.objFondo.getIdFondo()%>" value="<%=new java.math.BigDecimal(monto)%>" onKeypress="validaFlotantes(this)" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"/>
                     </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <%}%>
				<tr>
					<td>&nbsp;</td>
					<td><input type="image" src="../imagenes/botonAplicar.gif"></td>
				</tr>
			</table>
			</FORM>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
