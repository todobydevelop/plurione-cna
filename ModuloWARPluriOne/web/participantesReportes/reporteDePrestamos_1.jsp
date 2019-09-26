<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    //Para Obtener la direccion absoluta de las imagenes
    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

    String plan ="";
        if((String)session.getAttribute("plan") != null){
            plan=(String)session.getAttribute("plan");
        }else{
            plan=(String)request.getParameter("plan");
        }

    double totalPrestamo = 0, totalIntPrestamo = 0, totalPrepagoCapital = 0, totalPrepagoInteres = 0, total = 0,
                totalPagoExcedidoCapital = 0, totalPagoExcedidoInteres = 0, totalPagoExcedido = 0;

    int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
    	ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);

        Vector tiposPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();
        Hashtable tiposDePrestamo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamosHash();
        
        String seleccionTipo = "";
        String [] TIPO_DE_PRESTAMO = new String[tiposPrestamos.size()+1];
        TIPO_DE_PRESTAMO[0] = "Sin asignar";
        seleccionTipo += "0,";

        for(int i=0; i<tiposPrestamos.size(); i++){
            ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)tiposPrestamos.get(i);
            TIPO_DE_PRESTAMO[i+1] = objTipoPrestamo.getDescripcion();
            seleccionTipo += "" + objTipoPrestamo.getId() + ",";
        }
        seleccionTipo = seleccionTipo.substring(0,seleccionTipo.length()-1);

    Vector informacion = new Vector();
    Vector informacionVigentes = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(objParticipante.getIdGrupo(), NegConstantes.SolicitudPrestamos.PAGADA,idParticipante, plan, "prestamos.id ASC",seleccionTipo);
    Vector informacionPagados = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(objParticipante.getIdGrupo(), NegConstantes.SolicitudPrestamos.APROBADA,idParticipante, plan, "prestamos.id ASC",seleccionTipo);
    informacion.addAll(informacionVigentes);
    informacion.addAll(informacionPagados);
    
    String segmentarPrestamo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 168);
    String idPrestamoAnterior = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objParticipante.getIdGrupo(), 254);
    NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Reporte de Préstamos</title>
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
<br>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE DE PRESTAMOS.</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<CENTER>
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
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><B>Saldo del préstamo</B></TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
			</TR>
                                   <%	for(int i=0;i<informacion.size();i++){
				ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)informacion.elementAt(i);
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
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=sis.neg.HerramientasFormato.formatoNumero(total)%></b></TD>
                            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">&nbsp;</TD>
                        </tr>
			</TABLE>
		</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>