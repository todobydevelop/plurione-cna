<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*, java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantes = new Vector();
    participantes = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().obtenerParticipantesTransito(objGrupo.getIdGrupo(), Integer.parseInt(plan));
	double saldo=new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().verSaldoTransito(objGrupo.getIdGrupo(), Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionLiquidaciones/procesamientoLiquidacionesEnTransito.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MOVIMIENTOS EN TRANSITO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave Participante</TD>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Fecha</TD>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Cantidad</TD>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Liberar Movimiento</TD>
			</TR>
			<input type="hidden" name="numeroParticipantes" value="<%=participantes.size()%>">
			<%	for (int i=0; i<participantes.size(); i++){
				String[] valores= (String[])(participantes.elementAt(i));
				Date fecha = new Date(Long.parseLong(valores[2]));
				String strfecha = "" + HerramientasFecha.convierteFechaEspanol(fecha);
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=valores[0]%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=valores[1]%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=strfecha%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><b><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(valores[3]))%></b></A></TD>
					<input type="hidden" name="clave<%=valores[4]+"_"+i%>" value="<%=valores[0]%>">
					<input type="hidden" name="nombre<%=valores[4]+"_"+i%>" value="<%=valores[1]%>">
					<input type="hidden" name="idCuenta<%=valores[4]+"_"+i%>" value="<%=valores[4]%>">
					<input type="hidden" name="fecha<%=valores[4]+"_"+i%>" value="<%=strfecha%>">
					<input type="hidden" name="monto<%=valores[4]+"_"+i%>" value="<%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(valores[3]))%>">
                                      
					<TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="lista" value="<%=valores[4]+"_"+i%>" checked="checked"></TD>
                                <script>
                                    console.log("<%= valores[4]+"_"+i%>");
                                </script>
                                        
                                        
                                </TR>
			<%}%>
				<TR><TD colspan="5" align="right">&nbsp;</TD></TR>
				<TR>
					<TD><A CLASS="lista" HREF="#"></A></TD>
					<TD colspan="2" align="right"><A CLASS="lista" HREF="#">Total de Operaciones</A></TD>
					<TD><A CLASS="lista" HREF="#"><b><%=sis.neg.HerramientasFormato.formatoNumero(saldo)%></b></A></TD>
					<TD></TD>
				</TR>
				<TR><TD colspan="5" align="right">&nbsp;</TD></TR>
			</TABLE>
			<%if(saldo!=0){%>
			<input type="image" src="../imagenes/botonAplicar.gif" border="0" alt=""/>
			<%} else {%>
			<A CLASS="lista" HREF="#"><b>No hay movimientos en tránsito</b></A>
			<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>