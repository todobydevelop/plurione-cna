<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,com.oreilly.servlet.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String salarioMin 			= request.getParameter("salarioMin");
	String limiteSalariosMin    = request.getParameter("limiteSalariosMin");
	String dias 				= request.getParameter("dias");

	String mensajeParametros = "";

 	mensajeParametros = new NegParametros().modificaSalarioYRelacionados(objGrupo.getIdGrupo(),salarioMin,limiteSalariosMin,dias);
    if(mensajeParametros == null){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DEL PLAN</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionIndices/menuIndices.jsp">Regresar</a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
