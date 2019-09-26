<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
    int folio = Integer.parseInt(request.getParameter("folio"));
    int idPrestamo = Integer.parseInt(request.getParameter("idPrestamo"));
    long fecha = Long.parseLong(request.getParameter("fecha"));
    double monto = Double.parseDouble(request.getParameter("monto"));
    String plan = request.getParameter("plan");
    
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Solicitudes de Préstamos</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>

			<form method="POST" action="cancelarSolicitudPrestamoConfirmado.jsp">
                            <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
                            <input type="hidden" name="folio" value="<%=folio%>" />
                            <input type="hidden" name="idPrestamo" value="<%=idPrestamo%>" />
                            <input type="hidden" name="fecha" value="<%=fecha%>" />
                            <input type="hidden" name="monto" value="<%=monto%>" />
                            <input type="hidden" name="plan" value="<%=plan%>" />
                            <p class="texto"><b>¿Está seguro que desea cancelar la siguiente solicitud?</b></p>
			<p class="texto" align="left">Folio: <%=folio%></p>
                        <p class="texto" align="left">Monto: <%=sis.neg.HerramientasFormato.formatoNumero(monto)%></p>
                        <p class="texto" align="left">Fecha solicitud: <%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha))%></p>
			  <p><input type="image"  src="../imagenes/botonAceptar.gif" name="eliminar" onclick="submit()"></p>
			</form>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>