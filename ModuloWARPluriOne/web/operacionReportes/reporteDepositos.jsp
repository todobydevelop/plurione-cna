<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    
    String plan = "";
    if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
    else plan = (String)session.getAttribute("plan");
    
    if(objUsuario != null){
        ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }

       long fechaInicio = (sis.neg.HerramientasFecha.obtenPrimerDiaMes(new Date())).getTime();
       long fechaFin    = (sis.neg.HerramientasFecha.obtenUltimoDiaMes(new Date())).getTime();

       if((request.getParameter("fechaInicio")) != null){
           fechaInicio = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaInicio"));
       }
       if((request.getParameter("fechaFin")) != null){
           fechaFin = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaFin"));
       }

       Vector informacion = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().getDepositos(objGrupo.getIdGrupo(), plan, fechaInicio, fechaFin);

       StringBuffer url = request.getRequestURL();
       url.delete(url.lastIndexOf("/"),url.length());
       url.delete(url.lastIndexOf("/"),url.length());
       String imagenesurl = url + "/imagenes/";
       imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");
       
        Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
        String color="";
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Reporte Depósitos</title>
<table height="1">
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
<BR>
<form name="reporteDepositos" action="" method="POST">
<p class="lista"  style="text-align:center"> Fecha inicio
    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicio)%>" name="fechaInicio" readonly="readonly" id="fechaInicio">
        <SCRIPT> <!--
            if(!document.layers){
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaInicio,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
	</SCRIPT>
	Fecha Fin
    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFin)%>" name="fechaFin" readonly="readonly" id="fechaFin">
	<SCRIPT> <!--
            if(!document.layers){
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
	</SCRIPT>
</p><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar">
</form>
<TABLE BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DEPOSITOS - <%=objGrupo.getNombre() %></B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" >
                    <%if(informacion.size()>0){%>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2" width="700">Nombre</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Fecha</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2" width="200">Hora</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Cuenta</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Monto</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2" width="700">Forma</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2" width="700">Procedencia</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Procedencia - Otra</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" colspan="3">Telefono</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2">Email</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" rowspan="2" width="350">Nota</TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Lada</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Número</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Extensión</TD>
                    </TR>
                    <%}else{%>
                    <BR>
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No hay depósitos de acuerdo a las fechas seleccionadas</TD></TR>
                    <%}%>
                    <%for(int i=0;i<informacion.size();i++){
                        
                        if(i%2==0){
				color="bgcolor=\"#C9E0ED\"";
			}else{
				color="bgcolor=\"#dddddd\"";
			}
                        
                        ObjDeposito objDeposito = (ObjDeposito)informacion.elementAt(i);
                    %>
                    <tr>
                        <TD <%=color%> CLASS="lista" align="left"  width="700"><%=objDeposito.getNombre()%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=objDeposito.getEtiquetaFecha()%></TD>
                        <TD <%=color%> CLASS="lista" align="center" width="200"><%=objDeposito.getHoraDeposito()%> - <%=objDeposito.getHorario()%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=(String)parametrosEtiquetas.get(""+objDeposito.getTipoAportacion())%></TD>
                        <TD <%=color%> CLASS="lista" align="right"><%=objDeposito.getEtiquetaMonto()%></TD>
                        <TD <%=color%> CLASS="lista" align="left" width="700"><%=objDeposito.getEtiquetaForma()%></TD>
                        <TD <%=color%> CLASS="lista" align="left" width="700"><%=objDeposito.getEtiquetaProcedencia()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=objDeposito.getEtiquetaOtraProcedencia()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=objDeposito.getTelefonoLada()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=objDeposito.getTelefonoNumero()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=objDeposito.getTelefonoExtension()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=objDeposito.getEmail()%></TD>
                        <TD <%=color%> CLASS="lista" align="left" width="350"><%=objDeposito.getNota()%></TD>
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