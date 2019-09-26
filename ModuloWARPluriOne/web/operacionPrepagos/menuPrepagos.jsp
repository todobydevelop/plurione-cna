<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
  String segmentarInformacionPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(),168);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PAGOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(objGrupo != null){%>
                                <%if(segmentarInformacionPrestamos.equals("No")){%>
                                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrepagos/listaParticipantes.jsp">Herramienta de Pagos</A></TD></TR>
                                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrepagos/solicitarPorCSV.jsp">Archivo CSV</A></TD></TR>
                                <%}%>
                                <%if(segmentarInformacionPrestamos.equals("Si")){%>
                                    <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrepagos/solicitarPorCSV.jsp">Archivo CSV <%if(segmentarInformacionPrestamos.equals("Si")){%>(Definiendo Id Préstamo)<%}%></A></TD></TR>
                                    <!--<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrepagos/solicitarPorCSV2.jsp">Archivo CSV <%//if(segmentarInformacionPrestamos.equals("Si")){%>(Sin definir Id Préstamo)<%//}%></A></TD></TR>-->
                                <%}%>
                                <TR><TD CLASS="instruccion">&nbsp;</TD></TR>
                                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrepagos/solicitarPEPorCSV.jsp">Archivo CSV Para Pagos Excedidos</A></TD></TR>
                                <%}else{%>
                                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
				<%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
