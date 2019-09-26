<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  request.setAttribute("swf", "../operacionOperativos/menuOperativosFA.swf");
%>
<%@ include file="../operacion/menu.jsp" %>

<%
Vector valoresConstantes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEFINIR CONSTANTES</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
	<FORM METHOD="POST" ACTION="definicionConstantesAceptado.jsp" name="definicionConstantes">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <%if(valoresConstantes.size()>0){%>
                <TR>
                    <TD CLASS="campo"><B>ID</B></TD>
                    <TD CLASS="campo"><B>Descripción</B></TD>
                    <TD CLASS="campo">&nbsp;</TD>
                    <TD CLASS="campo">&nbsp;</TD>
                </TR>
                <%}%>
                <%for(int i=0;i<valoresConstantes.size();i++){
                    ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)valoresConstantes.elementAt(i);
                %>
        	<TR>
                    <TD CLASS="campo"><%=objTipoPrestamo.getId()%></TD>
                    <TD CLASS="campo"><%=objTipoPrestamo.getDescripcion()%></TD>
                    <TD CLASS="campo"><A HREF="modificarConstantePrestamo.jsp?id=<%=objTipoPrestamo.getId()%>&descripcion=<%=objTipoPrestamo.getDescripcion()%>"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A></TD>
                    <TD CLASS="campo"><A HREF="eliminarConstantePrestamo.jsp?id=<%=objTipoPrestamo.getId()%>&descripcion=<%=objTipoPrestamo.getDescripcion()%>"><img src="../imagenes/botonEliminar.gif" border="0" alt=""/></A></TD>
                </TR>
                <%}%>
                <TR>
                    <TD ALIGN="CENTER" colspan="4">&nbsp;</TD>
                </TR>
        	<TR>
                    <TD ALIGN="CENTER" colspan="4">
                        <A HREF="agregarConstantePrestamo.jsp"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></A>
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