<%@page import="sis.ejb.EjbPrestamosRemote"%>
<%@page import="sis.ejb.EjbPrestamosHome"%>
<%@page import="sis.ejb.AccesoEJB"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String planUtilizado;
planUtilizado = request.getParameter("plan");
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
    
if(planUtilizado.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(planUtilizado.equals("3")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%      
        Hashtable listaBancos = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerLosBancos();
        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        String orden = "nombreParticipante ASC";
	Vector participantesConSolicitud = new Vector();
        
        if(((String) parametros.get("254")).equals("Si")){
            if (objUsuario.getNivel_autorizacion()==1){
            participantesConSolicitud = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().listaPrestamosSolicitadosParticipantesN1(objGrupo.getIdGrupo(),1,plan,(String)session.getAttribute("PatronClasificacion"));   
            }
            else if (objUsuario.getNivel_autorizacion()==2) {
            participantesConSolicitud = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().listaPrestamosSolicitadosParticipantesN2(objGrupo.getIdGrupo(),1,plan,(String)session.getAttribute("PatronClasificacion"));   
            }
            else if (objUsuario.getNivel_autorizacion()==3) {
            participantesConSolicitud = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().listaPrestamosSolicitadosParticipantesN3(objGrupo.getIdGrupo(),1,plan,(String)session.getAttribute("PatronClasificacion"));   
            }
        } else{
            participantesConSolicitud = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().listaPrestamosSolicitadosParticipantes(objGrupo.getIdGrupo(),1,plan,(String)session.getAttribute("PatronClasificacion"));   
        }

        sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
        sis.ejb.EjbBitacoraDescripcionRemote ebdes = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion();

        int numDePagos = 0;
        
    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"solicitudesParticipantes.xls\"");
    }else{
	response.setContentType("text/html");
    }

%>
<script src="../popcalendar.js" ></script>
<script language="javascript">
<!--
function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}
function enviaCronograma(id,nombre, monto, tasa, comision, numeroDePagos, formaDeDeposito,fecha){
  cad="cronogramas.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&monto="+monto.value+"&tasa="+tasa.value+"&comision="+comision.value+"&numeroPagos="+numeroDePagos.value+"&formaDeDeposito="+formaDeDeposito.value+"&fecha="+fecha.value;
  window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes');
}

    function enviaCronogramaEY(idParticipante,id,idGrupo){
        cad="../participantesPrestamo/cronogramaEYAnalista.jsp?estatus=1&idParticipante="+idParticipante+"&id="+id+"&idGrupo="+idGrupo;
        window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
    }

-->
</script>
<BR><BR>
<CENTER>

<%if(participantesConSolicitud.size()>0){%>
<FORM name="form1" method="post" action="../clientesPrestamos/confirmaSolicitudesParticipantes.jsp?plan=<%=planUtilizado%>">
<input type="hidden" name="tipoLiq" value="<%=(String)parametros.get("25")%>" />
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS SOLICITADOS</B></TD></TR>
	<TR>
		<TD colspan="2" bgcolor="#FFFFFF" CLASS="campo" >Fecha Pr&eacute;stamos:
				<INPUT size="8" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="fecha">
					<SCRIPT> <!--
					if (!document.layers) {
						document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, form1.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
		</TD>
	</TR>
	<TR>
		<TD colspan="2" BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Solicitud</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Folio</TD>
                    <%if(((String)parametros.get("40")).equals("11")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Banco</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clabe</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aceptar</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Rechazar</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Motivos</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Posponer</TD>
                    
                    <%if(((String)parametros.get("40")).equals("8")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Reporte de<BR>Préstamos Univ</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus autorización</TD>
                </TR>
                <%	                     
                    NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
                        for (int i=0; i<participantesConSolicitud.size(); i++){
                        
                            
                            
    			ObjPrestamo objPrestamo = new ObjPrestamo();
    			ObjParticipante objParticipante = new ObjParticipante();
    			objPrestamo = (ObjPrestamo)(participantesConSolicitud.elementAt(i));
    			objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(objPrestamo.getIdCuenta());
                        
                        EjbPrestamosRemote prestamosRemote= new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
                        
                        String idBanco = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenerValorBanco(objParticipante.getIdParticipante());
                        String clabe   = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenerClabeParticipante(objParticipante.getIdParticipante());
                        

                        int obtenerStatus = 0;
                        String estatusPrestamoX = "" ;
                        if(objUsuario.getNivel_autorizacion()==1){
                        obtenerStatus = prestamosRemote.obtieneEstatusPretamos(objPrestamo.getIdPrestamo(), estatusPrestamoX="ESTATUSPRESTAMO_N1");   
                        }else if(objUsuario.getNivel_autorizacion()==2){
                        obtenerStatus = prestamosRemote.obtieneEstatusPretamos(objPrestamo.getIdPrestamo(), estatusPrestamoX="ESTATUSPRESTAMO_N2");   
                        }
                        
                        if(obtenerStatus != 1 || obtenerStatus == 0){
    			%>
    		<TR>
                    <input type="hidden" name="lista" value="<%= objParticipante.getIdParticipante()+"_"+objPrestamo.getFecha()+"_"+i %>" />
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getNombre()%></A></TD>
                    <input type="hidden" name="nombre<%=i%>" value="<%=objParticipante.getNombre()%>">
                    <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                    <input type="hidden" name="idPrestamo<%=i%>" value="<%=objPrestamo.getIdPrestamo()%>">
                    <input type="hidden" name="folio<%=i%>" value="<%=objPrestamo.getFolio()%>">
                    <input type="hidden" name="clave<%=i%>" value="<%=objParticipante.getClave()%>" />
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=HerramientasFecha.convierteLongACadenaCorta(objPrestamo.getFecha()) %></A></TD>
                    <input type="hidden" name="fechaSolicitud<%=i%>" value="<%=objPrestamo.getFecha()%>">
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getIdPrestamo()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getFolio()%></A></TD>
                    <%if(((String)parametros.get("40")).equals("11")){%>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=negPrestamos.obtenValorIdDescripcion(objPrestamo.getIdDescripcion())%></A></TD>
                    <input type="hidden" name="descTipo<%=i%>" value="<%=objPrestamo.getIdDescripcion()%>" />
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getMonto()%></A></TD>
                    <input type="hidden" name="monto<%=i%>" value="<%=objPrestamo.getMonto()%>">
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getTasa()%></A></TD>
                    <input type="hidden" name="tasa<%=i%>" value="<%=objPrestamo.getTasa()%>">
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getComision()%></A></TD>
                    <input type="hidden" name="comision<%=i%>" value="<%=objPrestamo.getComision()%>">
                    <%if(((String)parametros.get("40")).equals("10")){
                    
                        try{
                            numDePagos = Integer.parseInt(objPrestamo.getNumeroDePagos());
                            numDePagos--;
                        }catch (Exception e){
                            numDePagos = 0;
                        }
                        
                    %>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=numDePagos%></A></TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getNumeroDePagos()%></A></TD>
                    <%}%>
                    <input type="hidden" name="numeroDePagos<%=i%>" value="<%=objPrestamo.getNumeroDePagos()%>">
                    
                    
                    <%if (listaBancos.get(idBanco) == null) {%>
                    <td BGCOLOR="#FFE0ED" class="lista" id="banco<%=i%>"><A href="../clientesReportes/modificarClabeYBancoSP.jsp?plan=<%=plan%>&idParticipante=<%=objParticipante.getIdParticipante() %>&nombre=<%=objParticipante.getNombre() %>&tipo=1&operacion=0&tipoLiq=<%=String.valueOf(parametros.get("25"))%>&orden=<%=orden%>&buscar=especifico&criterio=&formaIngreso=1&solicitudPrestamo=1">SIN ESPECIFICAR</A></td>
                    <%}else{%>                  
                    <TD BGCOLOR="#C9E0ED" id="banco<%=i%>"><A href="../clientesReportes/modificarClabeYBancoSP.jsp?plan=<%=plan%>&idParticipante=<%=objParticipante.getIdParticipante() %>&nombre=<%=objParticipante.getNombre() %>&tipo=1&operacion=0&tipoLiq=<%=String.valueOf(parametros.get("25"))%>&orden=<%=orden%>&buscar=especifico&criterio=&formaIngreso=1&solicitudPrestamo=1"><%=listaBancos.get(idBanco)%></A></TD>
                    <%}if (clabe == null) {%>
                    <td BGCOLOR="#FFE0ED" class="lista" id="clabe<%=i%>"><A href="../clientesReportes/modificarClabeYBancoSP.jsp?plan=<%=plan%>&idParticipante=<%=objParticipante.getIdParticipante() %>&nombre=<%=objParticipante.getNombre() %>&tipo=1&operacion=0&tipoLiq=<%=String.valueOf(parametros.get("25"))%>&orden=<%=orden%>&buscar=especifico&criterio=&formaIngreso=1&solicitudPrestamo=1">SIN ESPECIFICAR</A></td>
                    <%}else{%>                  
                    <TD BGCOLOR="#C9E0ED" id="clabe<%=i%>"><A href="../clientesReportes/modificarClabeYBancoSP.jsp?plan=<%=plan%>&idParticipante=<%=objParticipante.getIdParticipante() %>&nombre=<%=objParticipante.getNombre() %>&tipo=1&operacion=0&tipoLiq=<%=String.valueOf(parametros.get("25"))%>&orden=<%=orden%>&buscar=especifico&criterio=&formaIngreso=1&solicitudPrestamo=1"><%=clabe%></A></TD>
                    <%}%>
                    
                    <input type="hidden" name="formaDeDeposito<%=i%>" value="<%=objPrestamo.getFormaDeposito()%>">

                    
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="2" onClick="bloqMotivos('<%=i%>');  <%if (objUsuario.getNivel_autorizacion()==3){%> verificarNivelAut_3('<%=i%>')<%}%>"></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="3" onclick="desbloqMotivos('<%=i%>')"></TD>
                    <TD align="center"><input type="text"  class="textocombo" name="motivos<%=i%>" id="motivos<%=i%>" disabled="disabled" placeholder="escribe"></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus1<%=i%>" value="1" onClick="bloqMotivos('<%=i%>');" checked></TD>
                   

                    <%if(((String)parametros.get("40")).equals("8")){
                        Vector archivosPrestamos = ebar.traerDatoArchPrestamo(objGrupo.getIdGrupo(), 101,objParticipante.getIdParticipante());
                    %>
                    <TD BGCOLOR="#C9E0ED" align="center">
                    <%
                        for(int s=0; s<archivosPrestamos.size(); s++){
                            ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosPrestamos.elementAt(s);
                            ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                            ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                            if(HerramientasFecha.convierteLongACadenaCorta(objPrestamo.getFecha()).equals(sis.neg.HerramientasFecha.convierteLongACadenaCorta(obd.getHoraInicioReal()))){

                    %>
                    <a href="../clientesReportes/publicarExcel.jsp?identificador=<%=oba.getIdBitacora()%>"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(obd.getHoraInicioReal())%></a><br>
                    <%}}%>
                    </TD>
                    <%}%>
                    
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#">
                        <% 
                            if(obtenerStatus ==1  ){%>    
                                En proceso                           
                        <%}else{
                        %>
                            En espera
                        <%}%>
                        </A>
                    </TD>
                </TR>
                <script>
                    function verificarNivelAut_3(identificador) {    
                        if (document.getElementById("banco"+identificador).innerText == "SIN ESPECIFICAR" || document.getElementById("clabe"+identificador).innerText == "SIN ESPECIFICAR"){
                             alert("Falta BANCO o CLABE");
                             document.getElementById("estatus1"+identificador).checked = true;
                        }                      
                    }
                    function bloqMotivos(identificador) {                    
                        document.getElementById("motivos"+identificador).disabled = true; 
                    }
                    function desbloqMotivos(identificador) {                    
                        document.getElementById("motivos"+identificador).disabled = false;
                    }
                                    
                </script>
                
                <%}}%>
    		</TABLE>
                <INPUT TYPE="image" SRC="../imagenes/botonAplicar.gif" >
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
<%}else{%>
<FORM name="form1" method="post" action="">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS SOLICITADOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#">No hay ninguna solicitud de Pr&eacute;stamo</A></TD>
				</TR>
			</TABLE>

			<INPUT TYPE="image" SRC="../imagenes/botonRegresar.gif">
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
<%}%>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
