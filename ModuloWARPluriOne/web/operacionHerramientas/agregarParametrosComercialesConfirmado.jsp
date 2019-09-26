<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%@ include file="../operacion/menu.jsp"%>
<%
	int idParametro = Integer.parseInt(request.getParameter("idParametro"));
    String descripcion = request.getParameter("descripcion");
    String valorDefault = request.getParameter("valorDefault");
    new sis.neg.NegParametros().agregarTipoParametroComercial(idParametro, descripcion, valorDefault);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#507286">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETRO COMERCIAL AGREGADO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<TABLE width="80%">
				<TR>
					<TD CLASS="campo">Descripción del tipo de parámetros:</TD>
					<TD CLASS="texto"><%=descripcion%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Id tipo parámetro comercial:</TD>
					<TD CLASS="texto"><%=idParametro%></TD>
				</TR>
                <TR>
					<TD CLASS="campo">Valor por Default:</TD>
					<TD CLASS="texto"><%=valorDefault%></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="consultaParametrosComerciales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></A>
					</TD>
				</TR>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
