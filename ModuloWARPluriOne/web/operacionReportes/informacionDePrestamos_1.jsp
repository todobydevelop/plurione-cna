<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
        ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
        int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));


        String plan ="";
        if((String)session.getAttribute("plan") != null){
            plan=(String)session.getAttribute("plan");
        }else{
            plan=(String)request.getParameter("plan");
        }

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

        //Fecha de inicio de fondo
        String fechaInicioFondo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3);
        
        String segmentarPrestamo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 168);
        String idPrestamoAnterior = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 254);

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
        //String seleccionTipo = "0,1,2,3,4";

        ////////////////////////////////////////////////////////////////////////
        String seleccionTipo = "";

        //Tipos de prestamos seleccionados de los nuevos que se agregaron
        Vector tiposPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();
        Hashtable tiposDePrestamo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamosHash();
        
        String [] TIPO_DE_PRESTAMO = new String[tiposPrestamos.size()+1];
        TIPO_DE_PRESTAMO[0] = "Sin asignar";
        seleccionTipo += "0,";

        for(int i=0; i<tiposPrestamos.size(); i++){
            ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)tiposPrestamos.get(i);
            TIPO_DE_PRESTAMO[i+1] = objTipoPrestamo.getDescripcion();
            seleccionTipo += "" + objTipoPrestamo.getId() + ",";
        }
        seleccionTipo = seleccionTipo.substring(0,seleccionTipo.length()-1);
        ////////////////////////////////////////////////////////////////////////

        double totalPrestamo = 0, totalIntPrestamo = 0, totalPrepagoCapital = 0, totalPrepagoInteres = 0, total = 0,
                totalPagoExcedidoCapital = 0, totalPagoExcedidoInteres = 0, totalPagoExcedido = 0;

        long fechaSeleccionada = Long.parseLong(fechaInicioFondo);
        long fechaSeleccionada2 = new Date().getTime();

        if(request.getParameter("seleccionTipo")!=null){
            seleccionTipo = (String)request.getParameter("seleccionTipo");
        }
        if(request.getParameter("fechaSeleccionada")!=null){
            fechaSeleccionada = sis.neg.HerramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaSeleccionada"));
        }
        if(request.getParameter("fechaSeleccionada2")!=null){
            fechaSeleccionada2 = sis.neg.HerramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaSeleccionada2"));
        }

        Vector informacion = new Vector();
        Vector informacionVigentes = new Vector();
        Vector informacionPagados = new Vector();
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
            informacionVigentes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamosSeg(idGrupo, NegConstantes.SolicitudPrestamos.APROBADA, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2,(String)session.getAttribute("PatronClasificacion"));
            informacionPagados  = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamosSeg(idGrupo, NegConstantes.SolicitudPrestamos.PAGADA, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2,(String)session.getAttribute("PatronClasificacion"));
            informacion.addAll(informacionVigentes);
            informacion.addAll(informacionPagados);
        }else{
            informacionVigentes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(idGrupo, NegConstantes.SolicitudPrestamos.APROBADA, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2);
            informacionPagados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(idGrupo, NegConstantes.SolicitudPrestamos.PAGADA, plan,seleccionTipo,fechaSeleccionada,fechaSeleccionada2);
            informacion.addAll(informacionVigentes);
            informacion.addAll(informacionPagados);
        }
        
        Hashtable pagosRealizados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().countPagosPrestamos(idGrupo, plan);

        int pagos = 0;
        NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
        
    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"informacionPrestamosID.xls\"");
    }else{
	response.setContentType("text/html");
    }

        %>
        
<%if(request.getParameter("descarga")==null){%>
<link rel="stylesheet" href="../general.css">
<%}%>
<script src="../popcalendar.js" ></script>
<title>Reporte General de Prestamos</title>
<head>
    <script src="../popcalendar.js"></script>
</head>
<%if(request.getParameter("descarga")==null){%>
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
<%}%>
<CENTER>
<form name="reporteDePrestamos" action="informacionDePrestamos.jsp" method="POST">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE PRESTAMOS DE PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<CENTER>
                        <%if(request.getParameter("descarga")==null){%>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <input type="hidden" name="plan" value="<%=plan%>"/>
                            <input type="hidden" name="idGrupo" value="<%=idGrupo%>"/>
                        <TR>
                            <TD width="600">Tipo de Pago</TD>
                            <TD>
                                <SELECT size="1" name="seleccionTipo">
                                    <OPTION selected value="0,<%=seleccionTipo%>">Todos</OPTION>
                                    <%
                                    for(int i=0; i<TIPO_DE_PRESTAMO.length; i++){
                                    %>

                                    <%if(seleccionTipo.equals(""+i)){%>
                                    <OPTION selected value="<%=i%>"><%=TIPO_DE_PRESTAMO[i]%></OPTION>
                                    <%}else{%>
                                    <OPTION value="<%=i%>"><%=TIPO_DE_PRESTAMO[i]%></OPTION>
                                    <%}%>
                                    <%}%>
				</SELECT>
                            </TD>
                            <td  class="lista" align="center" colspan="2">Inicio:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDePrestamos.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>                          </td>
                        <td class="lista" align="center">Fin:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                                <script> <!--
                                                                if (!document.layers) {
                                                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDePrestamos.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                                }
                                </script>                          
                        </td>
                          <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" />                          </td>
                        </TR>
                        </TABLE>
                        <%}else{%>
                              Fecha inicio: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada)%>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Fecha Fin: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaSeleccionada2)%>

                        <%}%>
                              
                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
                                <%if(idPrestamoAnterior.equals("Si")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo Empresa</TD>
                                <%}%>
                                <%if(((String)parametros.get("40")).equals("11")){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                                <%}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de pago</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Excedido</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Interés de Pago Excedido</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><B>Total Pago Excedido</B></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. de Prestamo</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Capital</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Interes</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pagos realizados</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><B>Saldo del préstamo</B></TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
			</TR>
           <%	for(int i=0;i<informacion.size();i++){
				ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)informacion.elementAt(i);
                                
                                try{
                                pagos = Integer.parseInt((String)pagosRealizados.get(""+oip.getIdPrestamo()));
                                }catch (Exception e){
                                    pagos = 0;
                                }
                                
                                ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo) tiposDePrestamo.get(""+oip.getIdTipoPrestamo());
			%>
			<tr>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=i+1 %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=oip.getIdPrestamo()%></TD>
                                <%if(idPrestamoAnterior.equals("Si")){%>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=oip.getIdPrestamoAnterior()!=null?oip.getIdPrestamoAnterior():"-"%></TD>
                                <%}%>
                                <%if(((String)parametros.get("40")).equals("11")){%>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=negPrestamos.obtenValorIdDescripcion(oip.getIdTipoPrestamo())%></TD>
                                <%}%>          
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=oip.getClaveParticipante() %></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="left"><%=oip.getNombreParticipante() %></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(oip.getFecha())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objTipoPrestamo.getDescripcion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=oip.getTasa()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMontoPagoExcedidoCapital())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMontoPagoExcedidoInteres())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><B><%=sis.neg.HerramientasFormato.formatoNumero(oip.getSaldoPagoExcedido())%></B></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMonto())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getSaldoIntPrestamo())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMontoPagoCapital())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMontoPagoInteres())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(pagos + "/" + oip.getNumeroDePagos() )%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><B><%=sis.neg.HerramientasFormato.formatoNumero(oip.getMonto()+oip.getSaldoIntPrestamo()-oip.getSaldoPrepagos())%></B></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%if((oip.getMonto()+oip.getSaldoIntPrestamo()-oip.getSaldoPrepagos()) > 0.01){%>Activo<%}else{%>Liquidado<%}%></TD>
                        </tr>
			<%

                        totalPagoExcedidoCapital += oip.getMontoPagoExcedidoCapital();
                        totalPagoExcedidoInteres += oip.getMontoPagoExcedidoInteres();
                        totalPagoExcedido += oip.getSaldoPagoExcedido();

                        totalPrestamo += oip.getMonto();
                        totalIntPrestamo += oip.getSaldoIntPrestamo();
                        totalPrepagoCapital += oip.getMontoPagoCapital();
                        totalPrepagoInteres += oip.getMontoPagoInteres();
                        total += (oip.getMonto() + oip.getSaldoIntPrestamo() - (oip.getMontoPagoCapital() + oip.getMontoPagoInteres()));
                        }%>
                        <tr>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="7"><b>Totales</b></TD>
                            <%if(idPrestamoAnterior.equals("Si")){%>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                            <%}%>
                            <%if(((String)parametros.get("40")).equals("11")){%>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                            <%}%>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalPagoExcedidoCapital)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalPagoExcedidoInteres)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalPagoExcedido)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalPrestamo)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalIntPrestamo)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalPrepagoCapital)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(totalPrepagoInteres)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(total)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                        </tr>
			</TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>