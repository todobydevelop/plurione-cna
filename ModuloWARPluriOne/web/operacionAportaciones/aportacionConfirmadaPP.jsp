<%@page contentType="text/html" import="sis.obj.*,java.io.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		String rutaArchivosAportaciones =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
		Date fechaAportacion = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"));
		Vector normales = (Vector)session.getAttribute("Normales");
		Vector reingresos = (Vector)session.getAttribute("Reingresos");

		Vector nuevosTodo = (Vector)session.getAttribute("Nuevos");

		String nombreArchivo= request.getParameter("nombreArchivo");
                String actualizarNombres = request.getParameter("actualizarNombres");

		double montoInicial= (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo())).getSaldoFondo();
		long hi= new Date().getTime();
		new sis.ejb.AccesoEJB().inicializaEjbAportacion().aportarNormal(objGrupo.getIdGrupo(),normales,reingresos,nuevosTodo,fechaAportacion,plan,actualizarNombres);

        long hf= new Date().getTime();
		double montoFinal= (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo())).getSaldoFondo();

		int idUsuario = objUsuario.getIdUsuario();
		File nuevoArchivo = new File(nombreArchivo);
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
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Aportaci&oacute;n realizada</TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%	}%>
<%@ include file="../operacion/base.jsp" %>
