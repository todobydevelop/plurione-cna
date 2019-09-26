<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

    if(objUsuario != null){
		ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
                Vector clientesA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());
		String plan=(String)session.getAttribute("plan");
		int idGrupo = objGrupo.getIdGrupo();
		int pagina = Integer.parseInt(request.getParameter("pagina"));
		int tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                
                ArrayList arrayIds = (ArrayList)session.getAttribute("idparticipantesFiltrados");
                String queryEjecutar= (String)session.getAttribute("consultaParticipantesFiltrados");

		Vector listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnaListaN(objGrupo.getIdGrupo(), plan, arrayIds, pagina, 100000,queryEjecutar);
                ResourceBundle texto 	= ResourceBundle.getBundle("sis.pro.rutas");
		String dirWeb 			= texto.getString("dirWeb");
		String dirInterno 			= texto.getString("dirInterno");

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

		Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Reporte de Login y Password</title>
<table width="100%" height="1">
<tr>
    <td>
        <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
    </td>
</tr>
<TR>
    <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
</TR>
</table>
<CENTER>
    <TABLE width="80%" BGCOLOR="#0089CF">
        <tr>
            <TD rowspan="<%=clientesA.size()*2+1%>" BGCOLOR="#FFFFFF" CLASS="lista" align="center"><IMG SRC="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" WIDTH="80" HEIGHT="40" BORDER=0 ALT="">					</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">EMPRESA</TD>
			<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objGrupo.getNombre()%></TD>
		</tr>
        <%for (int i = 0; i < clientesA.size(); i++){
    		ObjUsuario objUsuarioAux = (ObjUsuario)clientesA.elementAt(i);
		%>
		<tr>
    		<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="left">Login:</TD>
			<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objUsuarioAux.getLogin()%></TD>
		</tr>
		<tr>
        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="left">Password:</TD>
            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objUsuarioAux.getPassword()%></TD>
		</tr>
        <%}%>
    </TABLE>
</CENTER>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PARTICIPANTES - <%=objGrupo.getNombre() %></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">ID</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">RFC</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Login</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Password</TD>
			</TR>
           <%	for(int i=0;i<listaParticipantes.size();i++){
				ObjParticipante op = (ObjParticipante)listaParticipantes.elementAt(i);
			%>
			<tr>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i+1 %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getIdParticipante()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getClave() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getNombre() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getRfc() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getPassword() %></TD>
			</tr>
			<%}%>
			</TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>