<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  request.setAttribute("swf", "../operacionOperativos/menuOperativosFA.swf");
  String descripcion = request.getParameter("descripcion");
  String id = request.getParameter("id");
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEFINIR CONSTANTES - Eliminar</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
	<FORM METHOD="POST" ACTION="eliminarConstantePrestamoAceptado.jsp" name="eliminarConstantePresamo">
            <input type="hidden" name="id" value="<%=id%>"/>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
        	<TR>
                    <TD CLASS="campo" colspan="2">¿Esta seguro que desea eliminar la siguiente definición?</TD>
                </TR>
                <TR>
                    <TD CLASS="campo">Descripción</TD>
                    <TD CLASS="campo"><%=descripcion%></TD>
                </TR>
        	<TR>
                    <TD ALIGN="CENTER" colspan="2">
                        <A HREF="javascript:document.eliminarConstantePresamo.submit();"><img src="../imagenes/botonEliminar.gif" border="0" alt=""/></A>&nbsp;&nbsp;&nbsp;<A HREF="definicionConstantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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