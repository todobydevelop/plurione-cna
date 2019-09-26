<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  request.setAttribute("swf", "../operacionOperativos/menuOperativosFA.swf");
%>
<%@ include file="../operacion/menu.jsp" %>

<%
Vector valoresConstantes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesSistema();
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEFINIR CONSTANTES SISTEMA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
	<FORM METHOD="POST" ACTION="definicionConstantesSistemaAceptado.jsp" name="definicionConstantesSistema">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <%if(valoresConstantes.size()>0){%>
                <TR>
                    <TD CLASS="campo"><B>ID</B></TD>
                    <TD CLASS="campo"><B>Descripción</B></TD>
                    <TD CLASS="campo"><B>Valor</B></TD>
                    <TD CLASS="campo">&nbsp;</TD>
                    <TD CLASS="campo">&nbsp;</TD>
                </TR>
                <%}%>
                <%for(int i=0;i<valoresConstantes.size();i++){
                    ObjConstanteSistema objConstanteSistema = (ObjConstanteSistema)valoresConstantes.elementAt(i);
                %>
        	<TR>
                    <TD CLASS="campo"><%=objConstanteSistema.getId()%></TD>
                    <TD CLASS="campo"><%=objConstanteSistema.getDescripcion()%></TD>
                    <TD CLASS="campo"><%=objConstanteSistema.getValor()%></TD>
                    <TD CLASS="campo"><A HREF="modificarConstanteSistema.jsp?id=<%=objConstanteSistema.getId()%>&descripcion=<%=objConstanteSistema.getDescripcion()%>&valor=<%=objConstanteSistema.getValor()%>"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A></TD>
                </TR>
                <%}%>
                <TR>
                    <TD ALIGN="CENTER" colspan="4">&nbsp;</TD>
                </TR>
        	<TR>
                    <TD ALIGN="CENTER" colspan="4">
                        <A HREF="agregarConstanteSistema.jsp"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></A>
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