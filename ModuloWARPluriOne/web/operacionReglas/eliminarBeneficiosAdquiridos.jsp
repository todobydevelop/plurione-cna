<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");
String resultado = request.getParameter("resultado");
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Vector ba = new NegGrupos().obtenBeneficiosAdquiridos(objGrupo.getIdGrupo());
if(new NegGrupos().eliminarBeneficioAdquirido(objGrupo.getIdGrupo(), Integer.parseInt(request.getParameter("tipo")))){
%>
<script src="../resources/prototype.js" type="text/javascript" ></script>
 <script src="../resources/general.js" type="text/javascript" ></script>
 <BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Beneficio Adquirido Eliminado</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionReglas/beneficiosAdquiridos.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
<%}%>