<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%if(objGrupo!=null){
        
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String titulo_fondo=(String)request.getParameter("titulo_fondo");
	String mensajeParametros = "";

    String fechaFinDeFondo = "01/01/1970";
    if(null!=request.getParameter("fechaFinDeFondo")){
        fechaFinDeFondo = request.getParameter("fechaFinDeFondo");
    }

    String esquemaSegmentacion = "No";
    if(null != request.getParameter("esquemaSegmentacion")){
        esquemaSegmentacion = request.getParameter("esquemaSegmentacion");
    }


	mensajeParametros = new NegParametros().modificaGrupoSeccionReglasDelFondo(objGrupo.getIdGrupo(),fechaFinDeFondo,request.getParameter("fechaInicioFondo"),request.getParameter("numeroEmpleado"),request.getParameter("premioAlAhorro"),request.getParameter("porcPremioAlAhorro"),request.getParameter("formaDeRepartir"),titulo_fondo,esquemaSegmentacion,request.getParameter("liquidada"),request.getParameter("comisionAdministracion"),request.getParameter("movimientosInformativos"),request.getParameter("fechaMovimientosInformativos"),request.getParameter("empresaMto"),request.getParameter("diasPorAnio"));

        //Se verifica si este valor ha cambiado
        String comisionAdministracionP = ((String)parametros.get("247")).trim(); 
        String comisionAdministracion = (String)request.getParameter("comisionAdministracion").trim();
        
        String descripcionParametrosBitacora = "Parámetros Actualizados:\n\n";
        
        if(!comisionAdministracion.equals(comisionAdministracionP)) {
            descripcionParametrosBitacora += "Comisión por administración : Valor anterior -> \"" + comisionAdministracionP + "\" - Valor Actual -> \"" + comisionAdministracion + "\"\n";
        }
        
        
        if(!descripcionParametrosBitacora.equals("Parámetros Actualizados:\n\n")){
            sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 44, 1, objGrupo.getIdGrupo(),new Date().getTime(),-999,descripcionParametrosBitacora,-999,-999,plan);
        }

%>
<%if(mensajeParametros == null){


new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, (String) session.getAttribute("plan"), objUsuario, session);

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DEL FONDO</B></TD></TR>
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
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%} %>
