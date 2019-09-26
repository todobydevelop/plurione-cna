<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		Date fechaPagoExc = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaPagoExc"));
		Vector elementoPagoExcTemp = (Vector)session.getAttribute("ArchivoPagoExcedido");
		String nombreArchivo = request.getParameter("nombreArchivo");

		new sis.ejb.AccesoEJB().inicializaEjbPrepagos().PagoExcedidoPorCSV(objGrupo.getIdGrupo(),elementoPagoExcTemp,fechaPagoExc.getTime(),(String) session.getAttribute("plan"));
		session.removeAttribute("ArchivoPagoExcedido");
                new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Resultado</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Intereses ingresados correctamente</TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp"%>
