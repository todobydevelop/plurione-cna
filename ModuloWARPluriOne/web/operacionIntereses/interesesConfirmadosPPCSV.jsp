<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		Date fechaIntereses = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaIntereses"));
		Vector elementoInteresesTemp = (Vector)session.getAttribute("ArchivoIntereses");
		String nombreArchivo = request.getParameter("nombreArchivo");
		double montoInicial= ((ObjSaldosMovimientosPP) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo())).getSaldoFondo();
		long hi= new Date().getTime();
		new sis.ejb.AccesoEJB().inicializaEjbIntereses().interesesPorCSVPP(objGrupo.getIdGrupo(),elementoInteresesTemp,fechaIntereses.getTime());
		session.removeAttribute("ArchivoIntereses");
		long hf= new Date().getTime();
		double montoFinal=((ObjSaldosMovimientosPP) new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo())).getSaldoFondo();
		int idUsuario = objUsuario.getIdUsuario();
		if(nombreArchivo != null)
		{
                    File nuevoArchivo = new File(nombreArchivo);
                    byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),7,1,objGrupo.getIdGrupo(),hf,montoFinal-montoInicial,"[Fondo de Ahorro] montoInicial:"+montoInicial+",montoFinal:"+montoFinal,fechaIntereses.getTime(),hi,nuevoArchivo.getName(),archivoEnBytes,plan); //Tipo mov. 7 Operacion. Dispersión de Intereses de Aportación por Archivo
		}
                new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#1369A2">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Resultado</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#DDDDDD">Intereses ingresados correctamente</TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp"%>