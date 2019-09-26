<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,com.oreilly.servlet.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String porcentaje = request.getParameter("porcentaje");
	boolean error=false;
	error=error||(!new sis.ejb.AccesoEJB().inicializaEjbParametros().guardaParametroFinanciero("3",request.getParameter("3")));
	error=error||(!new sis.ejb.AccesoEJB().inicializaEjbParametros().guardaParametroFinanciero("4",request.getParameter("4")));

        String repartoIntereses = request.getParameter("repartoIntereses");

	String mensajeParametros		= "";
	mensajeParametros				= new NegParametros().modificaGrupoSeccionIntereses(objGrupo.getIdGrupo(),porcentaje,repartoIntereses);
%>
<%if(!error){
String descripcion="parametro3:"+request.getParameter("3")+", parametro4:"+request.getParameter("4");
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),39,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),plan);
	%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE LOS INTERESES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionReglas/menuReglas.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
