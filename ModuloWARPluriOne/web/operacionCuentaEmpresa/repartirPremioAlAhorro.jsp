<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}

String monto = request.getParameter("monto");
long fecha = (sis.neg.HerramientasFecha.convierteCadenaADate(request.getParameter("fecha"))).getTime();

%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION REPARTIR PREMIO AL AHORRO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<P class="texto">¿Repartir Premio Al Ahorro en este momento?</P>
			<TABLE>
				<TR>
					<FORM method="POST" action="confirmaRepartirPremioAlAhorro.jsp">
					<input type="hidden" name="monto" value="<%=monto%>">
					<input type="hidden" name="fecha" value="<%=fecha%>">
						<TD><INPUT type="image"  src="../imagenes/botonAplicar.gif" name="aplicar" onclick="submit"></TD>
						<TD><A HREF="../operacionCuentaEmpresa/confirmaRepartirPremioAlAhorro.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
					</FORM>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
