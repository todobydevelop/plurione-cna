<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%
    if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")){
        request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");
    }
    if (((String) session.getAttribute("plan")).equals("2")){
        request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");
    }
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    if (objGrupo != null){
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        Date hoy = new Date(); 
        Hashtable parametrosEtiquetas = null;

        String aportacion1 = "de la Empresa";
        String aportacion2 = "del Empleado";
        String aportacion3 = "Voluntaria";
        String aportacion4 = "Extraordinaria";

        if(((String)parametros.get("59")).equals("3")){
            parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

            if((parametrosEtiquetas.get("1001"))!=null){
                aportacion1 = (String)parametrosEtiquetas.get("1001");
            } else {
                aportacion1 = "Patrimonial";
            }
            if((parametrosEtiquetas.get("1002"))!=null){
                aportacion2 = (String)parametrosEtiquetas.get("1002");
            } else {
                aportacion2 = "Ordinaria";
            }
            if((parametrosEtiquetas.get("1003"))!=null){
                aportacion3 = (String)parametrosEtiquetas.get("1003");
            } else {
                aportacion3 = "Universitaria";
            }
            if((parametrosEtiquetas.get("1026"))!=null){
                aportacion4 = (String)parametrosEtiquetas.get("1026");
            }
        }
%>
<script src="../resources/general.js" type="text/javascript"></script>
<script src="../popcalendar.js" type="text/javascript"></script>
<script language="Javascript" type="">
    function deshabilitarTodo()
    {
    if(document.reglasRetiros.admiteRetiros.options[document.reglasRetiros.admiteRetiros.selectedIndex].value =='No'){
    document.reglasRetiros.numeroDeRetiros.disabled = true;
    document.reglasRetiros.retirosMayores.disabled = true;
    }else{
    document.reglasRetiros.numeroDeRetiros.disabled = false;
    document.reglasRetiros.retirosMayores.disabled = false;
    }
    }

    function habilitarTodo()
    {
    document.reglasRetiros.numeroDeRetiros.disabled = false;
    document.reglasRetiros.retirosMayores.disabled = false;
    }
    function enviar(){
    habilitarTodo();
    document.reglasRetiros.submit();
    }
    function activaNumDiasEspecificos(){
    var tipo=document.all.tipo.value;
    if(tipo=="3"){
    document.all.numDiasEspecificos.style.visibility = 'visible';
    document.all.parteOpcional.style.visibility = 'visible';
    }else{
    document.all.numDiasEspecificos.style.visibility = 'hidden';
    document.all.parteOpcional.style.visibility = 'hidden';}
    }

</script>
<script type="text/javascript">
function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 47 || key > 57){//si no es numero
        return false;//anula la entrada de texto.
    }
}
function parametros(elem){
  if(elem.value == 'Si') {
    document.getElementById('regla2').style.display = "table-row";
    document.getElementById('regla3').style.display = "table-row";
    document.getElementById('regla4').style.display = "table-row";
    document.getElementById('regla56').style.display = "table-row";
    document.getElementById('regla78').style.display = "table-row";
    document.getElementById('regla910').style.display = "table-row";
    document.getElementById('regla1112').style.display = "table-row";
    document.getElementById('regla1314').style.display = "table-row";
    document.getElementById('regla1516').style.display = "table-row";
    document.getElementById('regla17').style.display = "table-row";
    document.getElementById('regla18').style.display = "table-row";
    document.getElementById('regla19').style.display = "table-row";
    document.getElementById('regla20').style.display = "table-row";
    document.getElementById('regla21').style.display = "table-row";
    document.getElementById('regla22').style.display = "table-row";
  } else {
    document.getElementById('regla2').style.display = "none";
    document.getElementById('regla3').style.display = "none";
    document.getElementById('regla4').style.display = "none";
    document.getElementById('regla56').style.display = "none";
    document.getElementById('regla78').style.display = "none";
    document.getElementById('regla910').style.display = "none";
    document.getElementById('regla1112').style.display = "none";
    document.getElementById('regla1314').style.display = "none";
    document.getElementById('regla1516').style.display = "none";
    document.getElementById('regla17').style.display = "none";
    document.getElementById('regla18').style.display = "none";
    document.getElementById('regla19').style.display = "none";
    document.getElementById('regla20').style.display = "none";
    document.getElementById('regla21').style.display = "none";
    document.getElementById('regla22').style.display = "none";
  }

}
</script>
<BR><BR>
<CENTER>
    <TABLE width="70%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE LOS RETIROS</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <FORM METHOD="POST" ACTION="definicionRetirosAceptado.jsp" name="reglasRetiros">
                    <CENTER>
                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                            <TR>
                                <TD CLASS="campo">Admite Retiros:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="admiteRetiros" onchange="deshabilitarTodo();">
                                        <OPTION value="<%=parametros.get("30")%>" selected><%=parametros.get("30")%></OPTION>
                                            <%if (((String) (parametros.get("30"))).equals("Si")){%>
                                        <OPTION value="No">No</OPTION>
                                            <%}else{%>
                                        <OPTION value="Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Cantidad de Retiros:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="numeroDeRetiros">
                                        <OPTION selected><%=parametros.get("31")%></OPTION>
                                        <%for (int j = 0; j <= 20; j++){%>
                                            <option value="<%=j%>"><%=j%></option>
                                        <%}%>
                                        <option value="9999">Sin Limite</option>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Retiros mayores a Saldo:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="retirosMayores">
                                        <OPTION selected><%=parametros.get("32")%></OPTION>
                                        <%if (((String) (parametros.get("32"))).equals("Si")){%>
                                            <OPTION>No</OPTION>
                                        <%}else{%>
                                            <OPTION>Si</OPTION>
                                        <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Cobrar comisión:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="cobrarComision">
                                        <OPTION selected><%=parametros.get("87")%></OPTION>
                                        <%if (((String) (parametros.get("87"))).equals("Si")){%>
                                            <OPTION>No</OPTION>
                                        <%}else{%>
                                            <OPTION>Si</OPTION>
                                        <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Comisi&oacute;n:</TD>
                                <TD><input type="text" value="<%=parametros.get("88")%>" name="comision" size="20" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
                            </TR>
                            <TR>
                                <TD CLASS="campo">Tipo:</TD>
                                <TD>
                                    <select name="tipo" onchange="activaNumDiasEspecificos()">
                                        <%
                                            String valor = (String) parametros.get("89");
                                            switch (Integer.parseInt(valor))
                                            {
                                                case 1:
                                                    out.print("<option value='1'>Anual</option>");
                                                    break;
                                                case 2:
                                                    out.print("<option value='2'>Mensual Mes Calendario</option>");
                                                    break;
                                                case 3:
                                                    out.print("<option value='3'>Número Dias especificos</option>");
                                                    break;

                                            }%>
                                        <option value="1">Anual</option>
                                        <option value="2">Mensual Mes Calendario</option>
                                        <option value="3">Número Dias especificos</option>
                                    </select>
                                </TD>
                            </TR>
                            <TR>
                             <TD CLASS="campo">Utilizar id Retiro en las solicitudes</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="utilizarIdretiro" >
                                        <OPTION value="<%=parametros.get("261")%>" selected><%=parametros.get("261")%></OPTION>
                                            <%if (((String) (parametros.get("261"))).equals("Si")){%>
                                        <OPTION value="No">No</OPTION>
                                            <%}else{%>
                                        <OPTION value="Si">Si</OPTION>
                                            <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <%if (valor.equals("3")){%>
                            <TR>
                                <TD CLASS="campo"><div id="parteOpcional" style="visibility:visible">Número Dias especificos:</div></TD>

                                <TD>
                                    <input type="text" name="numDiasEspecificos"  style="visibility:visible"  value="<%=parametros.get("90")%>"/>
                                </TD>
                            </TR>
                            <%}else{%>
                            <TR>
                                <TD CLASS="campo"><div id="parteOpcional" style="visibility:hidden">Número Dias especificos:</div></TD>

                                <TD>
                                    <input type="text" name="numDiasEspecificos"  style="visibility:hidden"  value="<%=parametros.get("90")%>"/>
                                </TD>
                            </TR>
                            <%}%>                         
                            <TR>
                                <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Solicitud de Retiros - Participantes</TD>
                            </TR>
                            <TR>
                                <TD>&nbsp;</TD>
                            </TR>
                            <%String style = "";%>
                            <TR>
                                <TD CLASS="campo">El participante podrá solicitar retiros:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="param217" id="param217" onchange="parametros(this);">
                                        <OPTION value="<%=((String)(parametros.get("217")))%>" selected><%=((String)(parametros.get("217")))%></OPTION>
                                        <%if (((String)(parametros.get("217"))).equals("Si")){%>
                                            <OPTION value="No">No</OPTION>
                                        <%}else{%>
                                            <OPTION value="Si">Si</OPTION>
                                        <% style = "style=\"display: none;\"";
                                        }%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR id="regla2" <%=style%>>
                                <TD CLASS="campo">El saldo disponible será con intereses:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="param218">
                                        <OPTION selected><%=parametros.get("218")%></OPTION>
                                        <%if (((String)(parametros.get("218"))).equals("Si")){%>
                                            <OPTION>No</OPTION>
                                        <%}else{%>
                                            <OPTION>Si</OPTION>
                                        <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR id="regla3" <%=style%>>
                                <TD CLASS="campo">Mostrar en retiros de participante - Interés recibido por préstamo:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="param219">
                                        <OPTION selected><%=parametros.get("219")%></OPTION>
                                        <%if (((String)(parametros.get("219"))).equals("Si")){%>
                                            <OPTION>No</OPTION>
                                        <%}else{%>
                                            <OPTION>Si</OPTION>
                                        <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR id="regla4" <%=style%>>
                                <TD CLASS="campo">Mostrar en retiros de participante - Pago excedido:</TD>
                                <TD width="200" align="left">
                                    <SELECT size="1" name="param220">
                                        <OPTION selected><%=parametros.get("220")%></OPTION>
                                        <%if (((String)(parametros.get("220"))).equals("Si")){%>
                                            <OPTION>No</OPTION>
                                        <%}else{%>
                                            <OPTION>Si</OPTION>
                                        <%}%>
                                    </SELECT>
                                </TD>
                            </TR>
                            <TR id="regla56" <%=style%>>
                                <TD class="lista" align="left" colspan="1">Fecha Inicial Retiro Aportación <%=aportacion1%>:<br/><input type="text" name="param221" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("221")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("221")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param221,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                                <TD class="lista" align="left" colspan="1">Fecha Final Retiro Aportación <%=aportacion1%>:<br/><input type="text" name="param222" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("222")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("222")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param222,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                            </TR>
                            <TR id="regla78" <%=style%>>
                                <TD class="lista" align="left" colspan="1">Fecha Inicial Retiro Aportación <%=aportacion2%>:<br/><input type="text" name="param223" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("223")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("223")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param223,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                                <TD class="lista" align="left" colspan="1">Fecha Final Retiro Aportación <%=aportacion2%>:<br/><input type="text" name="param224" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("224")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("224")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param224,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                            </TR>
                            <TR id="regla910" <%=style%>>
                                <TD class="lista" align="left" colspan="1">Fecha Inicial Retiro Aportación <%=aportacion3%>:<br/><input type="text" name="param225" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("225")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("225")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param225,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                                <TD class="lista" align="left" colspan="1">Fecha Final Retiro Aportación <%=aportacion3%>:<br/><input type="text" name="param226" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("226")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("226")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param226,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                            </TR>
                            <TR id="regla1112" <%=style%>>
                                <TD class="lista" align="left" colspan="1">Fecha Inicial Retiro Aportación <%=aportacion4%>:<br/><input type="text" name="param227" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("227")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("227")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param227,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                                <TD class="lista" align="left" colspan="1">Fecha Final Retiro Aportación <%=aportacion4%>:<br/><input type="text" name="param228" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("228")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("228")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param228,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                            </TR>
                            <TR id="regla1314" <%=style%>>
                                <TD class="lista" align="left" colspan="1">Fecha Inicial Retiro Intereses Recibidos por Préstamo:<br/><input type="text" name="param229" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("229")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("229")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param229,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                                <TD class="lista" align="left" colspan="1">Fecha Final Retiro Intereses Recibidos por Préstamo:<br/><input type="text" name="param230" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("230")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("230")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param230,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                            </TR>
                            <TR id="regla1516" <%=style%>>
                                <TD class="lista" align="left" colspan="1">Fecha Inicial Retiro Pago Excedido:<br/><input type="text" name="param231" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("231")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("231")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param231,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                                <TD class="lista" align="left" colspan="1">Fecha Final Retiro Pago Excedido:<br/><input type="text" name="param232" value="<%=HerramientasFecha.convierteLongACadenaCorta(((String)parametros.get("232")).equals("0")?hoy.getTime():Long.parseLong((String)parametros.get("232")))%>" size="8" readonly="readonly"/>
                                    <script type="text/javascript"> 
                                    if (!document.layers) {
                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasRetiros.param232,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }
                                    </script>
                                </TD>
                            </TR>
                            <TR id="regla17" <%=style%>>
                                <TD CLASS="campo">Máxima cantidad de retiros de la Aportación <%=aportacion1%>:</TD>
                                <TD class="lista" align="left">
                                    <input type="text" name="param233" value="<%=((String)parametros.get("233"))%>" size="8" onkeypress="return LP_data()"/>
                                </td>
                            </TR>
                            <TR id="regla18" <%=style%>>
                                <TD CLASS="campo">Máxima cantidad de retiros de la Aportación <%=aportacion2%>:</TD>
                                <TD class="lista" align="left">
                                    <input type="text" name="param234" value="<%=((String)parametros.get("234"))%>" size="8" onkeypress="return LP_data()"/>
                                </td>
                            </TR>
                            <TR id="regla19" <%=style%>>
                                <TD CLASS="campo">Máxima cantidad de retiros de la Aportación <%=aportacion3%>:</TD>
                                <TD class="lista" align="left">
                                    <input type="text" name="param235" value="<%=((String)parametros.get("235"))%>" size="8" onkeypress="return LP_data()"/>
                                </td>
                            </TR>
                            <TR id="regla20" <%=style%>>
                                <TD CLASS="campo">Máxima cantidad de retiros de la Aportación <%=aportacion4%>:</TD>
                                <TD class="lista" align="left">
                                    <input type="text" name="param236" value="<%=((String)parametros.get("236"))%>" size="8" onkeypress="return LP_data()"/>
                                </td>
                            </TR>
                            <TR id="regla21" <%=style%>>
                                <TD CLASS="campo">Máxima cantidad de retiros de Intereses Recibidos por Préstamo:</TD>
                                <TD class="lista" align="left">
                                    <input type="text" name="param237" value="<%=((String)parametros.get("237"))%>" size="8" onkeypress="return LP_data()"/>
                                </td>
                            </TR>
                            <TR id="regla22" <%=style%>>
                                <TD CLASS="campo">Máxima cantidad de retiros de Pago Excedido:</TD>
                                <TD class="lista" align="left">
                                    <input type="text" name="param238" value="<%=((String)parametros.get("238"))%>" size="8" onkeypress="return LP_data()"/>
                                </td>
                            </TR>
                            <TR>
                                <TD>&nbsp;</TD>
                                <TD></TD>
                            </TR>
                            <TR>
                                <TD ALIGN="CENTER" colspan="2">
                                    <A HREF="javascript:enviar();"><img src="../imagenes/botonModificar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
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
<%}
else{
    response.sendRedirect("../operacion/entradaUsuario.jsp");
%>
<%}%>
