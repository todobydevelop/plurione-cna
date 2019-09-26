<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupo(objGrupo.getIdGrupo(), plan);%>
<BR>
<BR>
<CENTER>
    <FORM name="form1" method="post" action="../operacionLiquidaciones/procesamientoLiquidaciones.jsp">
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">&nbsp;&nbsp;
                <B>CAMBIOS</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <CENTER>
                <table>
                <%
                Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                if(!(((String) session.getAttribute("plan")).equals("2"))){
                %>
                     <tr>
                        <td class="lista">1.-<a href="unificaParticipante.jsp" target="_blank">Unificar Participantes</a></td>
                    </tr>
                    <tr>
                        <td class="lista">2.-<a href="cambiarLoginPassword.jsp">Cambiar login y password</a></td>
                    </tr>
                    <tr>
                        <td class="lista">3.-<a href="actualizarDatosParticipantesXArchivo.jsp">Actualizar Participantes por Archivo</a></td>
                    </tr>
                    <tr>
                        <td class="lista">4.-<a href="cambiarClabeYBanco.jsp">Cambiar CLABE y Banco</a></td>
                    </tr>
                    <tr>
                        <td class="lista">5.-<a href="cambiarClabeYBancoXArchivo.jsp">Cambiar CLABE y Banco por Archivo</a></td>
                    </tr>
                    <tr>
                        <td class="lista">6.-<a href="unificarParticipantesPrestamos.jsp">Unificar participantes con préstamos segmentados</a></td>
                    </tr>
                    <tr>
                        <td class="lista">7.-<a href="subirArchivoIdentificadores.jsp">Actualizar identificadores de participantes (Clave Anterior,Clave Nueva)</a></td>
                    </tr>
                    <tr>
                        <td class="lista">8.-<a href="../operacionCambios/actualizarDescripcion.jsp">Actualizar Tipo de Préstamo</a></td>
                    </tr>
                    <tr>
                        <td class="lista">9.-<a href="actualizarAguinaldoParticipantesXArchivo.jsp">Actualizar Aguinaldo por Participantes</a></td>
                    </tr>
                    <%if(((String)(parametros.get("59"))).equals("5")){%>
                    <tr>
                        <td class="lista">10.-<a href="../operacionInfonavit/menuInfonavit.jsp">Actualizar Información Tipo Infonavit</a></td>
                    </tr>
                    <%} else if(((String)(parametros.get("59"))).equals("3")){ %>
                    <tr>
                        <td class="lista">10.-<a href="../operacionCajaFlexible/menuCajaFlexibleCSV.jsp">Control de Información Caja Flexible</a></td>
                    </tr>
                    <%}else if(((String)(parametros.get("59"))).equals("6")){ %>
                    <tr>
                        <td class="lista">10.-<a href="../operacionPlanEducacional/menuPlanEducacional.jsp">Control de Información Plan Educacional</a></td>
                    </tr>
                    <%}%>
                    
                    
                    
                    <%if(objUsuario.getTipo() == 1){%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/eliminarParticipantes.jsp">Eliminar Participantes</a></td>
                    </tr>
                    <%}%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/definirClasificacion.jsp">Definir Clasificaci&oacute;n</a></td>
                    </tr>
                    <%if(((String)parametros.get("40")).equals("9") || ((String)parametros.get("40")).equals("10")){ // Límite calculadora por descuentos mensuales o Calculadora E|Y
                        String descripcion = "";
                        if(((String)parametros.get("40")).equals("10")) {
                            descripcion = " y Salarios";
                        }%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/definirFechaIngreso.jsp?ran=<%=Math.random()%>&cal=<%=((String)parametros.get("40"))%>">Registro de Información Calculadora <%=descripcion%></a></td>
                    </tr>
                    <%}%>
                    <%if((((String)(parametros.get("212"))).equals("Si"))){ //Empresa tipo Jabil %>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/definirDescuentos.jsp">Descuentos por tipo de aportación</a></td>
                    </tr>
                    <%}%>
                    <%}%>
                    <%if(((String) session.getAttribute("plan")).equals("2")){%>
                        <%if(objUsuario.getTipo() == 1){%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/eliminarParticipantes.jsp">Eliminar Participantes</a></td>
                    </tr>
                        <%}%>
                    <%}%>
                    <%if(Integer.parseInt((String)parametros.get("40")) == 8){%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/definirValCalculadoraUniversal.jsp">Agregar información para la calculadora de pagos universal</a></td>
                    </tr>
                    <%}%>
                    <%if(((String)parametros.get("248")).equals("Si")){%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/definirDescuentosC.jsp">Descuentos de aportaciones</a></td>
                    </tr>
                    <%}%>
                    <%if(((String)parametros.get("40")).equals("11")){%>
                    <tr>
                        <td class="lista">•  <a href="../operacionCambios/definirValoresOrdinarios.jsp">Informaci&oacute;n validaci&oacute;n pr&eacute;stamos (Ordinarios) </a></td>
                    </tr>
                    <%}%>
		</table>
		<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Cambiar datos Participante</TD>
			<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
			<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>
                    </TR>
                    <%
                    for(int i=0; i<participantes.size(); i++){
                        ObjParticipante objParticipante = new ObjParticipante();
			objParticipante = (ObjParticipante) (participantes.elementAt(i));
                    %>
                    <TR>
                        <TD BGCOLOR="#EAF4FF">
                            <A CLASS="lista" HREF="modificarDatosParticipante.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getNombre()%>								</A>
			</TD>
			<TD BGCOLOR="#EAF4FF">
                            <A CLASS="lista" HREF="modificarDatosParticipante.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getClave()%>								</A>
			</TD>
			<TD BGCOLOR="#EAF4FF">
                            <A CLASS="lista" HREF="modificarDatosParticipante.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getRfc()%>								</A>
			</TD>
                    </TR>
                    <%}%>
		</TABLE>
		</CENTER>
		<BR>
            </TD>
	</TR>
    </TABLE>
</FORM>
</CENTER>
<%@include file="../operacion/base.jsp"%>