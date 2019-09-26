<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametrosFinancieros();
    Hashtable parametrosC = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String repartoIntereses = (String)parametrosC.get("172");
%>
<script src="../popcalendar.js" ></script>
<script src="../resources/general.js" type="text/javascript"></script>
<script language="javascript">
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE LOS INTERESES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <FORM METHOD="POST" ACTION="reglasDeLosInteresesAceptado.jsp" name="reglasDeLosIntereses">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Máxima Variación de Intereses (%anual):</TD>
                    <TD><input type="text" value="<%=parametros.get("3")%>" name="3" size="20" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Máxima Variación de Intereses Negativos (%anual):</TD>
                    <TD><input type="text" value="<%=parametros.get("4")%>" name="4" size="20" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
                <%if (((String) session.getAttribute("plan")).equals("2")){%>
		<input type="hidden" value="<%=parametrosC.get("74")%>" name="porcentaje" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>">
                <%}else{%>
                <TR>
                    <TD CLASS="campo">Porcentaje de los intereses ganados al Fondo de Contingencia:</TD>
                    <TD><input type="text" value="<%=parametrosC.get("74")%>" name="porcentaje" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>">%</TD>
		</TR>
                <%}%>
                <tr>
                    <td align="left" class="campo">Reparto de intereses de Inversión:</td>
                    <TD width="200" align="left">
                        <SELECT size="1" name="repartoIntereses">
                            <OPTION selected value = "<%=repartoIntereses%>"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[Integer.parseInt(repartoIntereses)]%></OPTION>
                            <%if(repartoIntereses.equals("0")){%>
                            <OPTION value="1"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[1]%></OPTION>
                            <OPTION value="2"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[2]%></OPTION>
                            <OPTION value="3"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[3]%></OPTION>
                            <%}else if(repartoIntereses.equals("1")){%>
                            <OPTION value="0"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[0]%></OPTION>
                            <OPTION value="2"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[2]%></OPTION>
                            <OPTION value="3"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[3]%></OPTION>
                            <%}else if(repartoIntereses.equals("2")){%>
                            <OPTION value="0"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[0]%></OPTION>
                            <OPTION value="1"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[1]%></OPTION>
                            <OPTION value="3"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[3]%></OPTION>
                            <%}else if(repartoIntereses.equals("3")){%>
                            <OPTION value="0"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[0]%></OPTION>
                            <OPTION value="1"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[1]%></OPTION>
                            <OPTION value="2"><%=sis.neg.NegConstantes.TIPO_REPARTO_INTERESES[2]%></OPTION>
                            <%}%>
			</SELECT>
                    </TD>
                </tr>
		<TR>
                    <TD colspan="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD ALIGN="CENTER" colspan="2">
                        <A HREF="javascript:document.reglasDeLosIntereses.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp;
			<A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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