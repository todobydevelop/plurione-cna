<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
    }else{
        response.setContentType("text/html");
        %>
        <link rel="stylesheet" href="../general.css">
    <%
        }

	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    if(objUsuario != null){
		ObjGrupo objGrupo = new ObjGrupo();
                
                if(null != session.getAttribute("ObjGrupo")){
                    objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
                }else{
                    objGrupo =  new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt((String)request.getParameter("idGrupo"))) ;
                }


       String plan = "";
        if(null!=session.getAttribute("plan")){
            plan = (String) session.getAttribute("plan");
        }else{
            plan = request.getParameter("plan");
        }

       long fechaInicio = (sis.neg.HerramientasFecha.obtenPrimerDiaMes(new Date())).getTime();
       long fechaFin    = (sis.neg.HerramientasFecha.obtenUltimoDiaMes(new Date())).getTime();

       if((request.getParameter("fechaSeleccionada")) != null){
           fechaInicio = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaSeleccionada"));
       }
       if((request.getParameter("fechaSeleccionada2")) != null){
           fechaFin = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaSeleccionada2"));
       }

       Vector listaParticipantes = null;
       Vector listaParticipantes2 = null;

       listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerReporteDePrestamos2(objGrupo.getIdGrupo(), fechaInicio, fechaFin,plan,(String)session.getAttribute("PatronClasificacion"));
       listaParticipantes2 = listaParticipantes;

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String paramClasificacion = (String)parametros.get("93");
             String clasificacionActual;
             String cadenaClasificacion="";
             String clasificacionPrevia=" ";
             int contador=0;
             String identificadorSiguiente = " ";
             ObjReportePrestamosTotales orpAnterior = new ObjReportePrestamosTotales();

    
%>
<script src="../popcalendar.js" ></script>
<title>Reporte de Prestamos</title>
<%if(!("xls".equals(request.getParameter("descarga")))){%>
<table width="100%" height="1">

<tr>
    <td>
        <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38">
    </td>
</tr>

<TR>
    <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
</TR>
</table>
<%}%>
<CENTER>
<BR>
<%if(!("xls".equals(request.getParameter("descarga")))){%>
<form name="reporteDePrestamos" action="" method="POST">
<p class="lista"  style="text-align:center"> Fecha inicio
			  <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicio)%>" name="fechaSeleccionada" readonly="readonly" id="fechaSeleccionada">
								<SCRIPT> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
				Fecha Fin
			    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFin)%>" name="fechaSeleccionada2" readonly="readonly" id="fechaSeleccionada2">
								<SCRIPT> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
			</p><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar">
</form>
<%}else{%>
<table>
<TR>
    <TD width="18%" height="100" alt="">Fecha inicio: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicio)%>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Fecha Fin: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFin)%>
</TD>
</TR>
</table>
<%}%>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PRESTAMOS - <%=objGrupo.getNombre() %></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <%if(listaParticipantes.size()>0){%>
			<TR>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Solicitud</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Aplicación</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de pago</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total Préstamos</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses de Préstamo</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total Pagos</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo por Pagar</TD>
			</TR>
           <%}else{%>
              <BR>
              <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No hay solicitudes de participantes de acuerdo a la Clasificación seleccionada</TD></TR>
           <%}%>
           <%	for(int i=0;i<listaParticipantes.size();i++){
               ObjReportePrestamosTotales orp = (ObjReportePrestamosTotales)listaParticipantes.elementAt(i);
               
			%>

                        <%
if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
		cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(orp,paramClasificacion);
		clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia)){
			clasificacionPrevia = clasificacionActual;
                        contador = 0;
		%>
		<tr>
				<td colspan="30" style="padding-left: 15px">
					<%=clasificacionActual%>
				</td>
			</tr>
	<%}}
               contador++;%>

			<tr>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=contador%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orp.getIdentificador()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orp.getNombre()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(orp.getFechaSolicitud()))%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(orp.getFechaAplicacion()))%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=orp.getFormaDePago()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orp.getMontoPrestamo()-orp.getTotalPrepagos()+orp.getTotalInteresPrestamos())%></TD>
                                <%if(orp.getTotalPrestamos() < 1){%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">-</TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">-</TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">-</TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">-</TD>
                                <%}else{
                                orpAnterior.setTotalPrestamos(orp.getTotalPrestamos());
                                orpAnterior.setTotalInteresPrestamos(orp.getTotalInteresPrestamos());
                                orpAnterior.setTotalPrepagos(orp.getTotalPrepagos());
%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orp.getTotalPrestamos() )%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orp.getTotalInteresPrestamos())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orp.getTotalPrepagos() )%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orp.getTotalPrestamos()-orp.getTotalPrepagos()+orp.getTotalInteresPrestamos() )%></TD>
                                <%}%>
                                <%
                                try{
                                    identificadorSiguiente = ((ObjReportePrestamosTotales)listaParticipantes2.elementAt(i+1)).getIdentificador();
                                    }catch(Exception e){
                                        }
                                if(!(orp.getIdentificador().equals(identificadorSiguiente))){
                                   contador = 0;
                                %>
                                 <tr>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalPrestamos() )%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalInteresPrestamos())%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalPrepagos() )%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalPrestamos()-orpAnterior.getTotalPrepagos()+orpAnterior.getTotalInteresPrestamos() )%></TD>
                                </tr>
                                <tr>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                </tr>
                                <%if(!("xls".equals(request.getParameter("descarga")))){%>
                                <tr>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                </tr>
                                <%}}%>
                                <%if(i == (listaParticipantes.size()-1) ){
%>
                                 <tr>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalPrestamos() )%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalInteresPrestamos())%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalPrepagos() )%></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"><%=sis.neg.HerramientasFormato.formatoNumero(orpAnterior.getTotalPrestamos()-orpAnterior.getTotalPrepagos()+orpAnterior.getTotalInteresPrestamos() )%></TD>
                                </tr>
                                <tr>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                </tr>
                                <%if(!("xls".equals(request.getParameter("descarga")))){%>
                                <tr>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center" style="border-top: 1px solid #000000"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                    <TD BGCOLOR="#000000" CLASS="lista" align="center"></TD>
                                </tr>
                                <%}}%>

			<%

}%>
			</TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>