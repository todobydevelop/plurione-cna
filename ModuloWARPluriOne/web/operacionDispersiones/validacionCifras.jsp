<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String numPlan = (String) session.getAttribute("plan");
%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR>
<BR>
<CENTER>
<%
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
Calendar calendario = new GregorianCalendar();
calendario.setTime(new Date());
int horaActual = calendario.HOUR_OF_DAY;
String inicioDisp = (String)parametros.get("158");
String finDisp = (String)parametros.get("159");
int horaMayorParametro = Integer.parseInt(finDisp);
int horaMenorParametro = Integer.parseInt(inicioDisp);
//TEMPORAL boolean publicar=(horaActual>=horaMenorParametro && horaActual<horaMayorParametro);
boolean publicar = false;
if(publicar){
%>
<form name="validacionDatos" id="validacionDatos" action="menuCartasDispersion.jsp" method="POST">
    <TABLE width="40%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">&nbsp;&nbsp;<B>PROCESO DE DISPERSI&Oacute;N</B></TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <table align="center">
                    <tr>
                        <td class="lista" align="left" colspan="2" ><A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDispersiones.jsp?plan=<%=plan%>&rev=true','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />Ver Dispersiones/Traspasos solicitados</A></td>
                    </tr>
                    <tr>
                        <td class="lista" align="left" colspan="2" ><A HREF="#" onclick="javascript:window.open('../clientesReportes/consultaEstatusDispersiones.jsp?plan=<%=plan%>&rev=true','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=300 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />Ver Resultado de las Dispersiones</A></td>
                    </tr>
                    <tr>
                        <td class="lista" align="center" style="border-top: 1px solid #000000" colspan="2">&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="lista" align="center" colspan="2"><A HREF="#" onclick="javascript:window.open('../clientesReportes/estadoDeCuentaEmpresaFA.jsp?plan=<%=plan%>&rev=true','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />Validar Cifras de la Empresa</A></td>
                    </tr>
                    <tr><td colspan="2">&nbsp;</td></tr>
                    <tr>
                        <td class="lista">Tipo de Operaci&oacute;n :</td>
                        <td><select name="operacion">
                                <option value="0" label="Dispersi&oacute;n">Dispersi&oacute;n</option>
                                <option value="1" label="Traspaso">Traspaso</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td class="lista">Tipo de movimiento :</td>
                        <td><select name="tipo" id="tipo">
                                <option value="0" label="Liquidaci&oacute;n">Liquidaci&oacute;n</option>
                                <option value="1" label="Pr&eacute;stamo">Pr&eacute;stamo</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td class="lista">Forma de ingreso :</td>
                        <td><select name="formaIngreso" id="formaIngreso">
                                <option value="0" label="Selecci&oacute;n">Selecci&oacute;n</option>
                                <option value="1" label="Archivo">Archivo</option>
                            </select>
                        </td>
                    </tr>
                    <input type="hidden" name="tipoLiq" value="<%=(String)(parametros.get("25"))%>">
                    <!--
                    <tr>
                        <td class="lista"><div id="mostrarIntereses" style="position:relative">Con intereses :</div></td>
                        <td><div id="mostrarIntereses2" style="position:relative"><select name="tipoLiq">
                                                                                    <option value="Si" label="Si">Si</option>
                                                                                    <option value="No" label="No">No</option>
                                                                                  </select>
                                </div>
                        </td>
                    </tr>
                    -->
                    <tr><td>&nbsp;</td></tr>
                    <TR>
                        <TD bgcolor="#0089CF" class="textoMensaje" COLSPAN="2"><strong>NOTA:</strong>
                            El proceso solo podr&aacute; continuar  siempre y cuando haya aceptado las cifras del Estado de Cuenta Monex.
                        </TD>
                    </TR>
                    <input type="hidden" name="aceptar" value="ok">
                    <input type="hidden" name="plan" value="<%=numPlan%>">
                    <tr><td align="center" colspan="2">
                        <div id="confirmacion" style="visibility:hidden; position:relative" align="center">
                        <input type="image" src="../imagenes/botonContinuar.gif" onclick="submit()">
                        </div>
                        </td>
                    </tr>
		</table>
            </TD>
	</TR>
    </TABLE>
</form>
<%}else{
    String mensaje = (String)parametros.get("157");
%>
<TABLE width="40%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;
            <B>PROCESO DE DISPERSI&Oacute;N</B>
        </TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <table align="center">
                <TR><td>&nbsp;</td></TR>
                <TR>
                    <TD COLSPAN="2" class="texto">
                        Utilizar perfil de Clientes (sección actualizada).
                    </TD>
                </TR>
                <TR><td>&nbsp;</td></TR>
            </table>
        </TD>
    </TR>
</TABLE>
<%}%>
</CENTER>
<%@ include file="../operacion/base.jsp" %>