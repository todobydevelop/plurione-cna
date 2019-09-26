<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbRetirosRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>
<%
    String descarga = request.getParameter("descarga")==null?"web":request.getParameter("descarga");
    if("xls".equals(descarga)){ 
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
    }else if("doc".equals(descarga)){
        response.setContentType("application/msword");
	response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
    }else{
        response.setContentType("text/html");
    }
    EjbRetirosRemote er = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
    EjbParticipantesRemote ep = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    EjbParametrosRemote eParam = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

    int idGrupo = request.getParameter("idGrupo")==null?0:Integer.parseInt(request.getParameter("idGrupo"));
    String fechaSeleccionada = request.getParameter("fechaSeleccionada");
    String fechaSeleccionada2 = request.getParameter("fechaSeleccionada2");
    Date hoy = new Date();
    long fechaInicio = HerramientasFecha.obtenPrimerDiaMes(hoy).getTime();
    long fechaFin = HerramientasFecha.obtenFinDia(hoy.getTime());
    String fechaInicioCadena = HerramientasFecha.convierteLongACadenaCorta(fechaInicio);
    String fechaFinCadena = HerramientasFecha.convierteLongACadenaCorta(fechaFin);
    
    if(fechaSeleccionada != null || fechaSeleccionada2 != null) {
        fechaInicio = HerramientasFecha.obtenInicioDia(HerramientasFecha.convierteCadenaALong(fechaSeleccionada));
        fechaFin = HerramientasFecha.obtenFinDia(HerramientasFecha.convierteCadenaALong(fechaSeleccionada2));
        fechaInicioCadena = fechaSeleccionada;
        fechaFinCadena = fechaSeleccionada2;
    }
    
    String aportacion1 = "de la Empresa";
    String aportacion2 = "del Empleado";
    String aportacion3 = "Voluntaria";
    String aportacion4 = "Extraordinaria";
    
    String parametro = eParam.obtenParametroComercial(idGrupo, 59);

    if(parametro.equals("3")){
        Hashtable parametrosEtiquetas = eParam.obtenerParametrosEtiquetas(idGrupo);

        if((parametrosEtiquetas.get("1001"))!=null){
            aportacion1 = (String)parametrosEtiquetas.get("1001");
        } else {
            aportacion1 = "Patrimonial";
        }
        if((parametrosEtiquetas.get("1002"))!=null){
            aportacion2 = (String)parametrosEtiquetas.get("1002");
        } else {
            aportacion2 = "Ordinaria";
        }
        if((parametrosEtiquetas.get("1003"))!=null){
            aportacion3 = (String)parametrosEtiquetas.get("1003");
        } else {
            aportacion3 = "Universitaria";
        }
        if((parametrosEtiquetas.get("1026"))!=null){
            aportacion4 = (String)parametrosEtiquetas.get("1026");
        }
    }
    String[] aportaciones = {"", "Aportación " + aportacion1, "Aportación " + aportacion2, "Aportación " + aportacion3, "Aportación " + aportacion4, "Interés recibido por préstamo", "Pago Excedido"};
    
                                            //Estatus = 0: Todas  // Tipo = "": Tomará todos los tipos.
    List solicitudes = er.getSolicitudesRetiro(idGrupo, 0, fechaInicio, fechaFin, "");
    Hashtable idsRetiro = er.obtenerIdRetiroPorGrupo(idGrupo);
    
%>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Solicitudes de Retiros</title>
<%if(descarga.equals("web")){%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js"></script>
<%}else{%>
<style type="text/css">
    <jsp:include flush="" page="../general.css"></jsp:include>
</style>
<%}%>
</head>
<br/>
<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">
<form>
<table width="100%">
    <tr>
        <td width="70%" valign="top">
        <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
          <tr>
          <td width="100%">
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
              <tr>
                <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha Inicio:</td>
                <td width="25%" CLASS="lista">
                    <%if(descarga.equals("web")) {%>
                    <input size="10" value="<%=fechaInicioCadena%>" id="fechaInicio" name="fechaSeleccionada" type="text" readonly="readonly"/>
                    <script type="text/javascript">
                    if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaInicio\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                    }
                    </script>
                    <%} else {%>
                    <b><%=fechaInicioCadena%></b>
                    <%}%>
                </td>
                <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha Fin:</td>
                <td width="25%" CLASS="lista">
                    <%if(descarga.equals("web")) {%>
                    <input size="10" value="<%=fechaFinCadena%>" id="fechaFin" name="fechaSeleccionada2" type="text" readonly="readonly"/>
                    <script type="text/javascript">
                    if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaFin\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                    }
                    </script>
                    <%} else {%>
                    <b><%=fechaFinCadena%></b>
                    <%}%>
                </td>
                <td width="10%">&nbsp;</td>
              </tr>
            </table>
          </td>
          </tr>
        </table>
        </td>
    </tr>
    <%if(descarga.equals("web")) {%>
    <input type="hidden" name="idGrupo" value="<%=idGrupo%>"/>
    <input type="hidden" name="descarga" value="<%=descarga%>"/>
    <tr><td align="right"><input type="image"src="../imagenes/botonActualizar.gif" value="Actualizar"></td></tr>
    <%}%>
</table>
</form>

<CENTER>
<TABLE width="100%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion" align="center">&nbsp;&nbsp;<B>SOLICITUDES DE RETIROS</B></TD></TR>
    <%if(solicitudes.size() > 0) {%>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <%    String parametro261 = eParam.obtenParametroComercial(idGrupo, 261);

                         if(parametro261.equals("Si")){
                    
                    %>
                    
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Retiro</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Solicitud</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave de Empleado</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Concepto</TD>                    
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>                    
		</TR>
                <%
                for(int i=0; i<solicitudes.size(); i++){
                    ObjRetiro retiro = (ObjRetiro)solicitudes.get(i);
                    ObjParticipante participante = ep.buscaParticipantePorCuenta(retiro.getIdCuenta());
                    String estatus = "";
                    if(retiro.getEstatus() == 1) {
                        estatus = "Pendiente";
                    } else if(retiro.getEstatus() == 2) {
                        estatus = "Aplicada";
                    } else if(retiro.getEstatus() == 3) {
                        estatus = "Rechazada";
                    }
                %>
    		<TR>
                    <%    String parametr261 = eParam.obtenParametroComercial(idGrupo, 261);

                         if(parametr261.equals("Si")){
                            String idRetiroConsecutivo = (String)idsRetiro.get(""+retiro.getIdRetiro());
                    %>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=idRetiroConsecutivo%></TD>
                    
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFecha.convierteLongACadenaCorta(retiro.getFecha())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=participante.getClave()%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="left"><%=participante.getNombre()%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=df.format(retiro.getMonto())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=aportaciones[retiro.getTipo()]%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=estatus%></TD>
		</TR>
                <%}%>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
    <%}%>
</TABLE>
</CENTER>
</font>
</html>