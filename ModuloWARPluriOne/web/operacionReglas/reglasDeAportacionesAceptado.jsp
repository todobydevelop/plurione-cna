<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
if(objGrupo!=null){
	String fechaProximaAportacion 	= request.getParameter("fechaProximaAportacion");
	String periodicidad				= request.getParameter("periodicidad");

	String tipoArchivoUtilizado		= request.getParameter("tipoArchivoUtilizado");

	String porcentajeMaximo			= request.getParameter("porcentajeMaximo");
	String porcentajeMaximoRespecto	= request.getParameter("porcentajeMaximoRespecto");
	String valorPorcentajeMaximo	= request.getParameter("valorPorcentajeMaximo");
	String mecanicaAportacionMax	= request.getParameter("mecanicaAportacionMax");
	String montoMaximo				= request.getParameter("montoMaximo");

	String porcentajeMinimo			= request.getParameter("porcentajeMinimo");
	String porcentajeMinimoRespecto	= request.getParameter("porcentajeMinimoRespecto");
	String valorPorcentajeMinimo	= request.getParameter("valorPorcentajeMinimo");
	String mecanicaAportacionMin	= request.getParameter("mecanicaAportacionMin");
	String montoMinimo				= request.getParameter("montoMinimo");

	String primerDia				= request.getParameter("primerDia");
	String segundoDia				= request.getParameter("segundoDia");

        String clasificacionCodigos = request.getParameter("clasificacionCodigos");
        String empresaTipoJabil = request.getParameter("empresaTipoJabil");
        String param216 = request.getParameter("param216");
        String param239 = request.getParameter("param239");
        String param248 = request.getParameter("param248");
        String param249 = request.getParameter("param249");
        String param250 = request.getParameter("param250");
        String param251 = request.getParameter("param251");
        String param252 = request.getParameter("param252");

	String mensajeParametros		= "";

	String ap1 = request.getParameter("ap1");
	String ap2 = request.getParameter("ap2");
	String ap3 = request.getParameter("ap3");
	String ap4 = request.getParameter("ap4");
	String ap5 = request.getParameter("ap5");
	String ao1 = request.getParameter("ao1");
	String ao2 = request.getParameter("ao2");
	String ao3 = request.getParameter("ao3");
	String ao4 = request.getParameter("ao4");
	String au1 = request.getParameter("au1");
	String au2 = request.getParameter("au2");
	String au3 = request.getParameter("au3");
	String au4 = request.getParameter("au4");
	String ae1 = request.getParameter("ae1");
	String ae2 = request.getParameter("ae2");
	String ae3 = request.getParameter("ae3");
	String ae4 = request.getParameter("ae4");
	String ae5 = request.getParameter("ae5");

	String comDepExtr = request.getParameter("comDepExtr");
        
        String mPersonasDesignadas          = request.getParameter("mPersonasDesignadas");
        String mBeneficiariosAportaciones   = request.getParameter("mBeneficiariosAportaciones");
        String mBeneficiariosSeguros        = request.getParameter("mBeneficiariosSeguros");
        String mAseguradora                 = request.getParameter("mAseguradora");
        String mResumenUniversitarias       = request.getParameter("mResumenUniversitarias");


	mensajeParametros				= new NegParametros().modificaGrupoSeccionAportacionesDelFondo(objGrupo.getIdGrupo(),fechaProximaAportacion,periodicidad,porcentajeMaximo,porcentajeMaximoRespecto,valorPorcentajeMaximo,mecanicaAportacionMax,montoMaximo,porcentajeMinimo,porcentajeMinimoRespecto,valorPorcentajeMinimo,mecanicaAportacionMin,montoMinimo,primerDia,segundoDia,tipoArchivoUtilizado, ap1,ap2,ap3,ap4,ap5,ao1,ao2,ao3,ao4,au1,au2,au3,au4,ae1,ae2,ae3,ae4,ae5,comDepExtr,clasificacionCodigos,empresaTipoJabil,param216,param239,
                                                        mPersonasDesignadas,mBeneficiariosAportaciones,mBeneficiariosSeguros,mAseguradora,mResumenUniversitarias,param248,param249,param250,param251,param252);

    /*Para poner las etiquetas en los tipos de movimientos para monex multiplan*/
    if(tipoArchivoUtilizado.equals("Monex Multiplan")||tipoArchivoUtilizado.equals("Educacional")){
        new NegParametros().modificaEtiquetasMonexMultiplan(objGrupo.getIdGrupo(), request.getParameter("patrimonial"), request.getParameter("ordinaria"), request.getParameter("universitaria"), request.getParameter("extraordinaria"));
    }

    %>
<%if(mensajeParametros == null){
String descripcion = "fechaProximaAportacion:"+fechaProximaAportacion+", periodicidad:"+periodicidad+", tipoArchivoUtilizado:"+tipoArchivoUtilizado+", porcentajeMaximo:"+porcentajeMaximo;
descripcion += ", porcentajeMaximoRespecto:"+porcentajeMaximoRespecto+", valorPorcentajeMaximo:"+valorPorcentajeMaximo+", mecanicaAportacionMax:"+mecanicaAportacionMax+", montoMaximo:"+montoMaximo;
descripcion += ", porcentajeMinimo:"+porcentajeMinimo+", porcentajeMinimoRespecto:"+porcentajeMinimoRespecto+", valorPorcentajeMinimo:"+valorPorcentajeMinimo+", mecanicaAportacionMin:"+mecanicaAportacionMin+", montoMinimo:"+montoMinimo;
descripcion += ", primerDia:"+primerDia+", segundoDia:"+segundoDia+", mensajeParametros:"+mensajeParametros;

	%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETROS</B></TD></TR>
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
