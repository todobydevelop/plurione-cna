<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CIERRE DE EMPRESA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
	<FORM METHOD="POST" ACTION="realizarCierreConfirmado.jsp" name="realizaCierre">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo" BGCOLOR="#DDDDDD" ALIGN="center" style="color: blue" COLSPAN="2">¿ESTA SEGURO DE REALIZAR EL CIERRE DE LA EMPRESA - '<%=objGrupo.getNombre()%>'?</TD>
                </TR>
                <TR>
                    <TD CLASS="campo" ALIGN="center" style="color: red" COLSPAN="2">¡¡Esta operaci&oacute;n no se puede Deshacer!!</TD>
                </TR>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Forma de pasar los Saldos de los empleados al Cierre de la Empresa:</TD>
                    <TD>
                        <SELECT NAME="formaSaldos" SIZE=1>
                            <OPTION VALUE="0" selected>Seleccionar...</OPTION>
                            <OPTION VALUE="1">Ingresarlos como Aportaci&oacute;n</OPTION>
                            <OPTION VALUE="2">Traspasos Integros</OPTION>
                        </SELECT>
                    </TD>
                </TR>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
		</TR>
        	<TR>
                    <TD ALIGN="CENTER" colspan="2">
                        <A HREF="javascript:document.realizaCierre.submit();"><img src="../imagenes/botonAplicar.gif" border="0" alt=""/></A>
                        <A HREF="definicionValores.jsp?<%=Math.random()%>"><img src="../imagenes/botonCancelar.gif" border="0" alt=""/></A>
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