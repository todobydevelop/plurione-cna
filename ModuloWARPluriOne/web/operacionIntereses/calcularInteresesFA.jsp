<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long timeInit=System.currentTimeMillis();
if(objGrupo != null){
    String estatus = "No se habian calculado Intereses<BR>";
    String mensajeIntereses = request.getParameter("mensajeIntereses");
    String parametroMensajeMax=request.getParameter("parametroMensajeMax");
    String parametroMensajeMin=request.getParameter("parametroMensajeMin");

    if(parametroMensajeMax==null){
        parametroMensajeMax="0";
    }
    if(parametroMensajeMin==null){
        parametroMensajeMin="0";
    }

    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenUltimaFechaDeCalculoDeIntereses(objGrupo.getIdGrupo(),plan);
    String fechaUltimoCalculo = HerramientasFecha.fechaCortaDeHoy();
    String fechaReq = request.getParameter("fechaIntereses");

    if(fechaReq!=null){
        fechaUltimoCalculo = fechaReq;
        fechaUltimoCalculoLong = HerramientasFecha.convierteCadenaCortaALong(fechaReq);
    }

     String mensajeError = "";

    if(fechaUltimoCalculoLong != 0){
        estatus = "";
        if(fechaReq!=null){
            long fechaReqLong = HerramientasFecha.convierteCadenaCortaALong(fechaReq);
            if(HerramientasFecha.obtenInicioDia(fechaReqLong)<HerramientasFecha.obtenInicioDia(fechaUltimoCalculoLong)){
                mensajeError = "No pueden calcularse Intereses antes de la ultima fecha de cálculo";
            }else{
                fechaUltimoCalculoLong = fechaReqLong;
            }
        }
	fechaUltimoCalculo = HerramientasFecha.convierteLongACadenaCorta(fechaUltimoCalculoLong);
    }

    Vector totalesFondo = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenTotalesFondoFA(objGrupo.getIdGrupo(),plan,1);

    double cuentaVirtual = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),1);
    double interesesPorRepartirAlFinalDeFondo = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),2);
    double comisionesDispersion = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),3);
    double fondoDeContingencia = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),4);
    double premioAlAhorro = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
System.out.println("Validacion terminado en:"+(System.currentTimeMillis()-timeInit)/1000+" seg");
%>
<script src="../popcalendar.js"></script>
<script type="text/javascript">
<!--
    function enviar(modo){
        var fechaActual = "<%=fechaUltimoCalculo%>";
        if(modo==0){
            if(intereses.fechaIntereses.value!=fechaActual){
                document.intereses.action="calcularInteresesFA.jsp";
                document.intereses.submit();
            }
        }else if(modo==1){
                if(intereses.fechaIntereses.value==fechaActual){
                    document.intereses.action="calcularInteresesConfirmadoFA.jsp";
                    document.intereses.submit();
                }else{
                    alert("Modificó la fecha y no presionó el botón Actualizar");
                }
            }
	}

     function enviarSinVal(){
         document.intereses.action="calcularInteresesConfirmadoFA.jsp";
         document.intereses.submit();
     }
//-->
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF"><BR>
	<CENTER>
            <FORM method="post" name="intereses" action="calcularInteresesConfirmadoFA.jsp">
                <table border="0" cellpadding="0" cellspacing="0" width="90%" id="AutoNumber1">
                    <tr>
                        <td colspan="3" CLASS="instruccion"><%=estatus%></td>
                        <input type="hidden" name="estatus" value="<%=estatus%>">
                    </tr>
                    <%if(mensajeIntereses != null){  %>
                    <tr>
                        <td colspan="3" CLASS="instruccion" align="center"><font color="#FF0000"><%=mensajeIntereses%></font></td>
                    </tr>
                    <%}%>
                    <tr>
                        <td CLASS="campo">Fecha de actualizaci&oacute;n</td>
			<td>
                            <INPUT size="10" value="<%=fechaUltimoCalculo%>" name="fechaIntereses"><SCRIPT> <!--
                            if (!document.layers) {
                                document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, intereses.fechaIntereses,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                            </SCRIPT>
			</td>
                        <%if(((String)parametros.get("161")).equals("Si")){%>
                        <td><A HREF="javascript:enviar(0);"><img id="botActualizar" name="botActualizar" src="../imagenes/botonActualizar.gif" border="0" alt=""/></A></td>
                        <%}%>
                    </tr>
                    <tr>
                        <td COLSPAN="3">&nbsp;</td>
                    </tr>
                    <tr>
                        <td CLASS="instruccion">Fondo</td>
			<td CLASS="instruccion">Movimientos</td>
			<td CLASS="instruccion">Saldo</td>
                    </tr>
                    <% if(totalesFondo.size() != 0){ %>
                        <%for(int i=0;i<totalesFondo.size();i++){
                            ObjDetalleFondo detalleFondo = (ObjDetalleFondo)totalesFondo.elementAt(i);
			%>
                    <tr>
                        <td CLASS="campo"><%=detalleFondo.objFondo.getDetalleFondo()%></td>
			<td CLASS="campo">
			<%for(int j=0;j<detalleFondo.movimientosAsociados.size();j++){
                            ObjFondoMovimiento fondoMovimiento = (ObjFondoMovimiento)detalleFondo.movimientosAsociados.elementAt(j);
                            if(!(plan.equals("3") && HerramientasStrings.contains(fondoMovimiento.objTipoMovimiento.getTipoMovimiento(),"Empr"))){
			%>
			<%=fondoMovimiento.objTipoMovimiento.getTipoMovimiento()%><BR>
			<%}}%>
			</td>
			<input type="hidden" name="fondoAnterior" value="<%=detalleFondo.totalAnterior%>">
			<input type="hidden" name="fondoAnterior<%=detalleFondo.objFondo.getIdFondo()%>" value="<%=detalleFondo.totalAnterior%>">
			<input type="hidden" name="cuentaVirtual" value="<%=cuentaVirtual%>">
			<input type="hidden" name="interesesPorRepartirAlFinalDeFondo" value="<%=interesesPorRepartirAlFinalDeFondo%>">
			<input type="hidden" name="comisionesDispersion" value="<%=comisionesDispersion%>">
			<input type="hidden" name="fondoDeContingencia" value="<%=fondoDeContingencia%>">
			<input type="hidden" name="premioAlAhorro" value="<%=premioAlAhorro%>">
			<input type="hidden" name="divisor" value="<%=detalleFondo.totalAnterior+cuentaVirtual+interesesPorRepartirAlFinalDeFondo+comisionesDispersion+fondoDeContingencia+premioAlAhorro%>">
			<%
                        double saldoAPublicar = detalleFondo.totalAnterior + cuentaVirtual + interesesPorRepartirAlFinalDeFondo + comisionesDispersion + fondoDeContingencia + premioAlAhorro;

                        if(((String) parametros.get("161")).equals("Si")){
                            double valorEnTabla = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenerSaldoFechaVW_FAHO_SALDO(fechaUltimoCalculoLong, (String) parametros.get("7"));
                            if(valorEnTabla>=0) saldoAPublicar=valorEnTabla;
                        }
                        if(((String) parametros.get("59")).equals("4")){%>
                        <td CLASS="campo"><input type="text" name="fondo" value="<%=saldoAPublicar%>"/></td>
                        <%}else{%>
                        <td CLASS="campo"><input type="text" name="fondo<%=detalleFondo.objFondo.getIdFondo()%>" value="<%=new java.math.BigDecimal(saldoAPublicar)%>"/></td>
                        <%}%>
                    </tr>
                    <%}}else{%>
                    <tr>
                        <td>
                            Aun no se han creado Fondos
                        </td>
                    </tr>
                    </tr>
                <%}%>
		<TR>
                    <TD colspan="4">
                    </TD>
		</TR>
		<TR>
                	<td colspan="4">&nbsp;</td>
		</TR>
		<tr>
                    <td colspan="4">
                        <table>
                            <TR>
				<td class="lista" colspan="4" align="center">&nbsp;</td>
                            </TR>
                            <%
                            if(parametroMensajeMax.equals("1")){%>
                            <TR>
                                <td width="154" class="lista" colspan="2">¿Desea aplicar el cálculo sin validar la Máxima Variación Positiva de Intereses?</td>
				<td width="152" class="lista"  colspan="2" align="center" >Si
				<input type="radio" name="radiobutton" value="Si"/>  No<input type="radio" name="radiobutton" value="No" checked="checked" /></td>
                            </TR>
                            <%}%>
                            <%if(parametroMensajeMin.equals("1")){%>
                            <TR>
                                <td width="154" class="lista" colspan="2">¿Desea aplicar el cálculo sin validar la Máxima Variación Negativa de Intereses?</td>
				<td width="152" class="lista"  colspan="2" align="center" >Si
				<input type="radio" name="radiobutton2" value="Si"/>  No<input type="radio" name="radiobutton2" value="No" checked="checked"/></td>
                            </TR>
                            <%}%>
                            <td colspan="4">&nbsp;</td>
			</table>
                    </td>
		</tr>
		<tr>
                    <td>&nbsp;</td>
                    <% if(totalesFondo.size() != 0){
                            if(mensajeError.length()<=0){ %>
                              <td><%if(((String)parametros.get("161")).equals("No")){%><A HREF="javascript:enviarSinVal();"><%}else{%><A HREF="javascript:enviar(1);"><%}%><img id="botAplicar" name="botAplicar" src="../imagenes/botonAplicar.gif" border="0" alt=""/></A></td>
                            <%}else{%>
                                <td class="red">
                                    <%=mensajeError%>
                                </td>
                            <%}
                        }%>
                    <td>
                        <A HREF="menuIntereses.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </td>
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