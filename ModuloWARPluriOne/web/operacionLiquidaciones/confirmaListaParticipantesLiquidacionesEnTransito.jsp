<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
        long hi=new Date().getTime();

	int numeroParticipantes = Integer.parseInt(request.getParameter("numeroParticipantes"));
	Vector participantesOk= new Vector();
	Vector participantesError= new Vector();
	long fecha = new java.util.Date().getTime();
        String descripcion = "numeroParticipantes="+numeroParticipantes; //Para la bitacora
	for (int i=0; i<numeroParticipantes; i++){
		String idCuenta = request.getParameter("idCuenta"+i);
		String nombreParticipante = request.getParameter("nombreParticipante"+i);
                descripcion = descripcion+",idCuenta="+idCuenta+",nombreParticipante="+nombreParticipante; // Para la bitacora
		if(new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().retiraTransitoParticipantes(Integer.parseInt(idCuenta), Integer.parseInt(plan))){
			participantesOk.addElement(nombreParticipante);
		}
		else{
			participantesError.addElement(nombreParticipante);
		}
	}
        long hf=new Date().getTime();
     //   sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 37, 1, objGrupo.getIdGrupo(),hf, -999, descripcion, hi,hi,plan);
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionLiquidaciones/">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MOVIMIENTOS EN TRANSITO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
				<CENTER>
				<BR>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<%if(participantesError.size()==0){%>
				<TR><TD class="texto" align="center">Proceso realizado con éxito.</TD></TR>
				<%}%>
				</TABLE>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="Titulos" align="center">Los siguientes movimientos se liberaron adecuadamente.</TD></TR><BR>
				<%
						for(int i=0; i<participantesOk.size(); i++){%>
					    <TR><TD class="texto"><center><%=participantesOk.elementAt(i)%></center></TD></TR>
				<%}%>
				</TABLE>
				<%if(participantesError.size()!=0){%>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="Titulos" align="center">Los siguientes tuveron error al realizar su liberación.</TD></TR><BR>
				<%
						for(int i=0; i<participantesError.size(); i++){%>
					    <TR><TD class="texto"><%=participantesError.elementAt(i)%></TD></TR>
				<%}%>
				</TABLE>
				<%}%>
				</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
