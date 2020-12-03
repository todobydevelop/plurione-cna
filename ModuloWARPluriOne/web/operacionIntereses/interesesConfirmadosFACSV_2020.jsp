<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
		Date fechaIntereses = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaIntereses"));
		Vector elementoInteresesTemp = (Vector)session.getAttribute("ArchivoIntereses");
		String nombreArchivo = request.getParameter("nombreArchivo");
		double montoInicial= (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosReconstruido(objGrupo.getIdGrupo(),0,new Date().getTime())).getSaldoConLiquidacion();
		long hi= new Date().getTime();
		new sis.ejb.AccesoEJB().inicializaEjbIntereses().interesesPorCSV(objGrupo.getIdGrupo(),elementoInteresesTemp,fechaIntereses.getTime(),(String) session.getAttribute("plan"));
		session.removeAttribute("ArchivoIntereses");
		long hf= new Date().getTime();
		double montoFinal=(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosReconstruido(objGrupo.getIdGrupo(),0,hf)).getSaldoConLiquidacion();
		int idUsuario = objUsuario.getIdUsuario();
		if(nombreArchivo != null)
		{
                    File nuevoArchivo = new File(nombreArchivo);
                    byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),7,1,objGrupo.getIdGrupo(),hf,montoFinal-montoInicial,"[Fondo de Ahorro] montoInicial:"+montoInicial+",montoFinal:"+montoFinal,fechaIntereses.getTime(),hi,new String(nuevoArchivo.getName().getBytes("ISO-8859-1")),archivoEnBytes,plan); //Tipo mov. 7 Operacion. Dispersión de Intereses de Aportación por Archivo
                    nuevoArchivo.delete();
		}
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
