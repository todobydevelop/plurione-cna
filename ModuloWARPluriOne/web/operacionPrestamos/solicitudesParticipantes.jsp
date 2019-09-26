<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%> 
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantesConSolicitud = new Vector();
	participantesConSolicitud = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().listaPrestamosSolicitadosParticipantes(objGrupo.getIdGrupo(),1,plan,(String)session.getAttribute("PatronClasificacion"));
        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
        sis.ejb.EjbBitacoraDescripcionRemote ebdes = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion();

        NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
        int numDePagos = 0;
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

    function selectAll() {
        var check = document.getElementsByName("allRadio"),
                radios = document.form1.elements;
        //If the first radio is checked
        if (check[0].checked) {
            for (i = 0; i < radios.length; i++) {
                //And the elements are radios
                if (radios[i].type == "radio") {
                    //And the radio elements's value are X
                    if (radios[i].value == 2) {
                        //Check all radio elements with value = X
                        radios[i].checked = true;
                    }
                }//if
            }//for
        }//If the second radio is checked
        else if (check[1].checked) {
            for (i = 0; i < radios.length; i++) {
                if (radios[i].type == "radio") {
                    if (radios[i].value == 3) {
                        radios[i].checked = true;
                    }
                }
            }
        } else {
            for (i = 0; i < radios.length; i++) {
                //And the elements are radios
                if (radios[i].type == "radio") {
                    //And the radio elements's value are Y
                    if (radios[i].value == 1) {
                        //Check all radio elements with value = Y
                        radios[i].checked = true;
                    }
                }//if
            }//for
        }
        ;//if
        return null;
    }


-->
</script>
<BR><BR>
<CENTER>
<%if(participantesConSolicitud.size()>0){%>
<FORM name="form1" method="post" action="../operacionPrestamos/confirmaSolicitudesParticipantes.jsp">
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
	</TR>
	<TR>
		<TD colspan="2" BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Solicitud</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Folio</TD>
                    <%if(((String)parametros.get("40")).equals("11")){%>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                    <%}%>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                    <TD colspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Selecciona todos</TD>
                    <%if(!((String)parametros.get("40")).equals("10")){%>  
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tabla Amortización</TD>
                    <%}%>
                    <%if(((String)parametros.get("40")).equals("8")){%>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Reporte de<BR>Préstamos Univ</TD>
                    <%}%>
                    <TD rowspan="3" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Editar Tasa</TD>
                </TR>
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aceptar</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Rechazar</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Posponer</TD>
                </TR>
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><input type="radio" name="allRadio" value="2" onClick="selectAll(form1);"></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><input type="radio" name="allRadio" value="3" onClick="selectAll(form1);"></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><input type="radio" name="allRadio" value="1" onClick="selectAll(form1);"></TD>
                </TR>
                <%	for (int i=0; i<participantesConSolicitud.size(); i++){
    					ObjPrestamo objPrestamo = new ObjPrestamo();
    					ObjParticipante objParticipante = new ObjParticipante();
    					objPrestamo = (ObjPrestamo)(participantesConSolicitud.elementAt(i));
    					objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(objPrestamo.getIdCuenta());
    			%>
    		<TR>
                    <input type="hidden" name="lista" value="<%= objParticipante.getIdParticipante()+"_"+objPrestamo.getFecha()+"_"+i %>" />
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getClave()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getNombre()%></A></TD>
                    <input type="hidden" name="nombre<%=i%>" value="<%=objParticipante.getNombre()%>">
                    <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                    <input type="hidden" name="idPrestamo<%=i%>" value="<%=objPrestamo.getIdPrestamo()%>">
                    <input type="hidden" name="folio<%=i%>" value="<%=objPrestamo.getFolio()%>">
                    <input type="hidden" name="idDescripcion<%=i%>" value="<%=objPrestamo.getIdDescripcion()%>">
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=HerramientasFecha.convierteLongACadenaCorta(objPrestamo.getFecha()) %></A></TD>
                    <input type="hidden" name="fechaSolicitud<%=i%>" value="<%=objPrestamo.getFecha()%>">
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getIdPrestamo()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getFolio()%></A></TD>
                    <%if(((String)parametros.get("40")).equals("11")){%>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=negPrestamos.obtenValorIdDescripcion(objPrestamo.getIdDescripcion())%></A></TD>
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
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objPrestamo.getFormaDeposito()%></A></TD>
                    <input type="hidden" name="formaDeDeposito<%=i%>" value="<%=objPrestamo.getFormaDeposito()%>">
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="2"></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="3"></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="1" checked></TD>
                    <%if(!((String)parametros.get("40")).equals("10")){%>        
                    <TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="enviaCronograma('<%=objParticipante.getIdParticipante()%>','<%=objParticipante.getNombre()%>',document.form1.monto<%=i%>,document.form1.tasa<%=i%>,document.form1.comision<%=i%>,document.form1.numeroDePagos<%=i%>,document.form1.formaDeDeposito<%=i%>,document.form1.fecha)">...</a></TD>
                    <%}%>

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

                                <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('editarPrestamo.jsp?idCuenta=<%=objPrestamo.getIdCuenta()%>&fechaPrestamo=<%=objPrestamo.getFecha()%>&lista=<%=objParticipante.getIdParticipante()%>&monto=<%=objPrestamo.getMonto()%>&numeroDePagos=<%=objPrestamo.getNumeroDePagos()%>&formaDeDeposito=<%=objPrestamo.getFormaDeposito()%>')">Editar</A></TD>
                </TR>
                <%}%>
    		</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonAplicar.gif">
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
<%}else{%>
<FORM name="form1" method="post" action="../operacionPrestamos/menuPrestamos.jsp">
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
<%@ include file="../operacion/base.jsp" %>