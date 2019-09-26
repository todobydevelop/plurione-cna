<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>
<script src="../popcalendar.js" type=""></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SALARIO MINIMO Y RELACIONADOS</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <BR>
            <FORM METHOD="POST" ACTION="reglasDelPlanAceptado.jsp" name="reglasDelPlan">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Salario Mínimo:</TD>
                    <TD><input type="text" value="<%=parametros.get("126")%>" name="salarioMin" size="10" maxlength="10"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Limite Salarios Minimos (Art 176 ISR):</TD>
                    <TD><input type="text" value="<%=parametros.get("127")%>" name="limiteSalariosMin" size="3" maxlength="3"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Días por mes:</TD>
                    <TD><input type="text" value="<%=parametros.get("128")%>" name="dias" size="3" maxlength="3"></TD>
		</TR>
		<TR>
                    <TD colspan="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD ALIGN="CENTER" colspan="2">
                        <A HREF="javascript:document.reglasDelPlan.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>
			<A HREF="../operacionIndices/menuIndices.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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