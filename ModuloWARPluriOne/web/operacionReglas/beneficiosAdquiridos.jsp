<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");
String resultado = request.getParameter("resultado");
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Vector ba = new NegGrupos().obtenBeneficiosAdquiridosPorTipo(objGrupo.getIdGrupo(),1);
boolean completo = false;
%>
<script src="../resources/prototype.js" type="text/javascript" ></script>
 <script src="../resources/general.js" type="text/javascript" ></script>
 <BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Beneficios Adquiridos</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>				
			<CENTER>
                <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <tr >
                        <td colspan="2">&nbsp;</td>
                        <td colspan="2"></td>
                    </tr>
                    <%if(ba.isEmpty()){ %>
                        <tr>
                            <td colspan="4">
                                No se han dado de alta beneficios para Aportaciones Empresa B&aacute;sica.
                            </td>
                        </tr>
                    <%}else{%>
                    <tr class="tabla2subtitulo">
                        <td BGCOLOR="#1369A2" CLASS="Subseccion2">Antig&uuml;edad (a&ntilde;os)</td>
                        <td BGCOLOR="#1369A2" CLASS="Subseccion2">Aportaciones Empresa B&aacute;sica</td>
                       <td BGCOLOR="#1369A2" CLASS="Subseccion2">Intereses</td>
                    </tr>
                    <% for(int i = ba.size()-1;i>=0;i--){
                    ObjBeneficioAdquirido a = (ObjBeneficioAdquirido)ba.elementAt(i);
                    if(a.getTipoMovimiento() != 1)
                        continue;
                        %>
                    <tr class="tabla2textob">
                        <td  align="center" >
                            <%= a.getInicio()+"-"+((completo=(a.getFin()<0))?"En adelante":(""+a.getFin())) %>
                        </td>                        
                        <td align="center"><%= a.getPorcentajeMonto() %>%</td>
                        <td align="center"><%= a.getPorcentajeIntereses() %>%</td>
                       <td>
                           <%if(i == 0) {%>
                           <input type="image" src="../imagenes/botonEliminar.gif" id="idEliminar" value="Eliminar" onclick="if(confirm('Se eliminará este rango de forma definitiva.'))document.location.href = 'eliminarBeneficiosAdquiridos.jsp?tipo=1';"/>
                           <%} else {%>
                           &nbsp;
                           <%}%>
                       </td>
                    </tr>
                    <%}}if(!completo){%>
                    <tr>
                        <td colspan="3" align="center"> <input type="image" src="../imagenes/botonAgregar.gif" value="Agregar" id="idAgregar" onclick="$('agregarBeneficios_td').style.display = 'block';$('idAgregar').style.display = 'none';" /></td>
                    </tr>
                    <%}%>
                </table> 
             </CENTER>
		</TD>
	</TR>
    <TR  BGCOLOR="#FFFFFF" ID="agregarBeneficios_td" style="display: none" ALIGN="center">
        <TD>
            <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
        <tr class="tabla2subtitulo">
            <td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="2" width="30%">Antig&uuml;edad (a&ntilde;os)</td>
            <td colspan="2" rowspan="2" BGCOLOR="#1369A2" CLASS="Subseccion2" width="30%">Aportaciones Empresa</td>
           <td colspan="2" rowspan="2" BGCOLOR="#1369A2" CLASS="Subseccion2" width="30%">Intereses Empresa</td>
        </tr>
         <tr class="tabla2subtitulo">
            <td BGCOLOR="#1369A2" CLASS="Subseccion2">Inicial</td>
            <td BGCOLOR="#1369A2" CLASS="Subseccion2">Final</td>
        </tr>
        <tr class="tabla2textob">
            <form action="agregarBeneficiosAdquiridos.jsp" id="agregar1" name="agregar1">
                <input type="hidden" name="tipo" value="1">
                <td  align="left" ><input type="text" align="left" maxlength="2" size="3" name="AntInicial" value="0"/></td>
                <td  align="right" ><input type="text" align="right" maxlength="2" size="3" name="AntFinal"/></td>
                <td align="right"><input type="text" align="right" maxlength="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" name="ApEmpresa" value="0"/></td>
                <td>%</td>
                <td align="right"><input type="text" align="right" maxlength="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" name="IntEmpresa" value="0"/></td>
                <td>%</td>
            </form>
        </tr>
        <tr>
            <td colspan="6" class="nota" align="left">NOTA: Si deja la antigüedad final vacia, estará indicando que ese periodo ya no tiene fin. Ejemplo: de 12 en adelante. </td>
        </tr>
        <tr>
            <td colspan="6" align="center"> <input type="image" src="../imagenes/botonAgregar.gif" value="Agregar" id="confirmar" onclick="document.agregar1.submit();" /></td>
        </tr>
    </table>
        </TD>
    </TR>
    <TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
                <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <tr >
                        <td colspan="2">&nbsp;</td>
                        <td colspan="2"></td>
                    </tr>
                    <%
                    completo = false;
                    ba = new NegGrupos().obtenBeneficiosAdquiridosPorTipo(objGrupo.getIdGrupo(),2);
                    if(resultado != null){ %>
                        <tr>
                            <td colspan="4">
                                <%= resultado %>
                            </td>
                        </tr>
                    <%}if(ba.isEmpty()){ %>
                        <tr>
                            <td colspan="4">
                                No se han dado de alta beneficios para Aportaciones Empresa Adicional. 
                            </td>
                        </tr>
                    <%}else{%>
                    <tr class="tabla2subtitulo">
                        <td BGCOLOR="#1369A2" CLASS="Subseccion2">Antig&uuml;edad (a&ntilde;os)</td>
                        <td BGCOLOR="#1369A2" CLASS="Subseccion2">Aportaciones Empresa Adicional</td>
                       <td BGCOLOR="#1369A2" CLASS="Subseccion2">Intereses</td>
                    </tr>
                    <% 
                    for(int i = ba.size()-1;i>=0;i--){
                    ObjBeneficioAdquirido a = (ObjBeneficioAdquirido)ba.elementAt(i);
                    if(a.getTipoMovimiento() != 2)
                        continue;
                        %>
                    <tr class="tabla2textob">
                        <td  align="center" >
                            <%= a.getInicio()+"-"+((completo=(a.getFin()<0))?"En adelante":(""+a.getFin())) %>
                        </td>
                        <td align="center"><%= a.getPorcentajeMonto() %>%</td>
                        <td align="center"><%= a.getPorcentajeIntereses() %>%</td>
                       <td>
                           <%if(i == 0) {%>
                           <input type="image" src="../imagenes/botonEliminar.gif" id="idEliminar2" value="Eliminar" onclick="if(confirm('Se eliminará este rango de forma definitiva.'))document.location.href = 'eliminarBeneficiosAdquiridos.jsp?tipo=2';"/>
                           <%} else {%>
                           &nbsp;
                           <%}%>
                       </td>
                    </tr>
                    <%}}if(!completo){%>
                    <tr>
                        <td colspan="3" align="center"> <input type="image" src="../imagenes/botonAgregar.gif" value="Agregar" id="idAgregar2" onclick="$('agregarBeneficios_td2').style.display = 'block';$('idAgregar2').style.display = 'none';" /></td>
                    </tr>
                    <%}%>
                </table>
             </CENTER>
		</TD>
	</TR>
    <TR  BGCOLOR="#FFFFFF" ID="agregarBeneficios_td2" style="display: none" ALIGN="center">
        <TD>
            <table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
        <tr class="tabla2subtitulo">
            <td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="2" width="30%">Antig&uuml;edad (a&ntilde;os)</td>
            <td colspan="2" rowspan="2" BGCOLOR="#1369A2" CLASS="Subseccion2" width="30%">Aportaciones Empresa</td>
           <td colspan="2" rowspan="2" BGCOLOR="#1369A2" CLASS="Subseccion2" width="30%">Intereses Empresa</td>
        </tr>
         <tr class="tabla2subtitulo">
            <td BGCOLOR="#1369A2" CLASS="Subseccion2">Inicial</td>
            <td BGCOLOR="#1369A2" CLASS="Subseccion2">Final</td>
        </tr>
        <tr class="tabla2textob">
            <form action="agregarBeneficiosAdquiridos.jsp" id="agregar2" name="agregar2">
                <input type="hidden" name="tipo" value="2">
                <td  align="left" ><input type="text" align="left" maxlength="2" size="3" name="AntInicial" value="0"/></td>
                <td  align="right" ><input type="text" align="right" maxlength="2" size="3" name="AntFinal"/></td>
                <td align="right"><input type="text" align="right" maxlength="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" name="ApEmpresa" value="0"/></td>
                <td>%</td>
                <td align="right"><input type="text" align="right" maxlength="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" size="<%= NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL %>" name="IntEmpresa" value="0"/></td>
                <td>%</td>
            </form>
        </tr>
        <tr>
            <td colspan="6" class="nota" align="left">NOTA: Si deja la antigüedad final vacia, estará indicando que ese periodo ya no tiene fin. Ejemplo: de 12 en adelante. </td>
        </tr>
        <tr>
            <td colspan="6" align="center"> <input type="image" src="../imagenes/botonAgregar.gif" value="Agregar" id="confirmar" onclick="document.agregar2.submit();" /></td>
        </tr>
    </table>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
<%}%>