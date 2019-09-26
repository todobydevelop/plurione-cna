<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String requestTituloFondo="Fondo de Ahorro";
request.setAttribute("swf", "../operacion/centroVacio.swf"); %>
<%@ include file="../clientes/menu.jsp" %>
<%
String parametroFechaFinDia= new sis.neg.HerramientasFecha().convierteLongACadenaCorta(new Date().getTime());
int rowspan1 = 3;
int rowspan2 = 2;

%>

<script src="../popcalendar.js" type="text/javascript"></script>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	var hiddenfecha=document.getElementById("hiddenfechaSeleccionada").value;
	var fechaParametro = Date.parse(hiddenfecha);
	var fechaCampo=Date.parse(fecha);
	var fechaCampo2=Date.parse(fecha2);

	recurso += "&descarga=" + type;
	if(nFechas==2){
		if(fecha1!="" && fecha2!=""){
			if(fechaCampo<=fechaCampo2){
			recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
			}else{
			recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + hiddenfecha;
			document.getElementById("fechaSeleccionadam2").value=hiddenfecha;
			}
		}
	}else{
		if(fecha!=""){
			//if(fechaCampo<=fechaParametro){
			recurso += "&fechaSeleccionada=" + fecha;
			//}else{
			//recurso += "&fechaSeleccionada=" + hiddenfecha;
			//document.getElementById("fechaSeleccionada").value=hiddenfecha;
			//}
		}
	}
	parent.location=recurso;
}

function generaReportePrepagos(idGrupo,plan){
    parent.location='../operacionReportes/reporteDePrepagos.jsp?idGrupo='+idGrupo+'&plan='+plan;
}
//-->
</script>

<BR><BR>
<CENTER>
<TABLE width="65%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="center">
						<span class="lista"><b>REPORTES EN LINEA</b></span>
					</TD>
					<TD BGCOLOR="#C9E0ED"  colspan="2" align="center">
						<span class="lista"><b>DESCARGA DE REPORTES</b></span>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">RESUMEN DE ESTADO DE CUENTA<br>
                                                <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                %>

                                                    <A HREF="#" onclick="javascript:window.open('../clientesReportes/resumenEstadoDeCuentaEmpresaFA.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><%=objGrupoT.getNombre()%><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span><br>
                                                <%}%>
                                        </TD>
					<TD BGCOLOR="#C9E0ED" rowspan="<%=rowspan1%>" align="center">
						<INPUT value="<%=parametroFechaFinDia%>" id="hiddenfechaSeleccionada" name="hiddenfechaSeleccionada" type="hidden">
						<span class="lista">Fecha
						<INPUT size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionada" name="fechaSeleccionada" readonly="readonly"  type="text">
						<SCRIPT type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</SCRIPT>
						</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
                                                <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                %>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/resumenEstadoDeCuentaEmpresaFA.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/resumenEstadoDeCuentaEmpresaFA.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A><br>
                                                <%}%>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span class="lista">ESTADO DE CUENTA<br>
                                                    <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <A HREF="#" onclick="javascript:window.open('../clientesReportes/estadoDeCuentaEmpresaFA.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><%=objGrupoT.getNombre()%><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span><br>
                                                    <%}%>
					</TD>
					<TD BGCOLOR="#C9E0ED">
                                                <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                %>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/estadoDeCuentaEmpresaFA.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/estadoDeCuentaEmpresaFA.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A><br>
                                                <%}%>
					</TD>
				</TR>
                                
                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >CIFRAS CONTROL<br>
                                                    <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <A HREF="#" onclick="javascript:window.open('../clientesReportes/cifrasControl.jsp?plan=1&idUsuario=<%=objUsuario.getIdUsuario()%>&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><%=objGrupoT.getNombre()%><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span><br>
                                                    <%}%>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
                                            <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                %>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/cifrasControl.jsp?plan=1&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A><br>
                                                <%}%>
					</TD>
                                </TR>
                                
				<TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >DETALLE DE MOVIMIENTOS<br>
                                                    <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <A HREF="#" onclick="javascript:window.open('../clientesReportes/pagDetalleMovimientosFA.jsp?plan=1&idUsuario=<%=objUsuario.getIdUsuario()%>&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><%=objGrupoT.getNombre()%><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span><br>
                                                    <%}%>
					</TD>
                                        <TD BGCOLOR="#C9E0ED" align="center" rowspan="<%=rowspan2%>">
					<span class="lista">
						Inicio: <input size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionadam1" name="fechaSeleccionadam1"type="text"  readonly="readonly"/>
						<script type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam1\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</script>
						Fin:
						<input size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionadam2" name="fechaSeleccionadam2" readonly="readonly" />
						<script type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam2\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</script>
					</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
                                                <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/pagDetalleMovimientosFA.jsp?plan=1&idUsuario=<%=objUsuario.getIdUsuario()%>&idGrupo=<%=objGrupoT.getIdGrupo()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="javascript: generaDescarga('../clientesReportes/pagDetalleMovimientosFA.jsp?plan=1&idUsuario=<%=objUsuario.getIdUsuario()%>&idGrupo=<%=objGrupoT.getIdGrupo()%>', 2, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A><br>
                                                <%}%>
					</TD>
				</TR>
                                    
                                    <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE PRESTAMOS<br>
                                                    <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDePrestamos2.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>&requestTituloFondo=<%=requestTituloFondo%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><%=objGrupoT.getNombre()%><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span><br>
                                                    <%}%>
					</TD>
                                        <TD BGCOLOR="#C9E0ED">
						<A CLASS="lista" HREF="javascript: generaDescarga('../operacionReportes/reporteDePrestamos2.jsp?plan=1&idUsuario=<%=objUsuario.getIdUsuario()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
					</TD>
                                    </TR>
                                    
                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
						<span CLASS="lista" >REPORTE DE ACUMULADOS </span>
					</TD>
					<TD BGCOLOR="#C9E0ED" colspan="2" ALIGN="center">
                                                <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <A HREF="../operacionReportes/reporteDeAcumulados.jsp?idGrupo=<%=objGrupoT.getIdGrupo()%>" CLASS="lista" >Descargar - <%=objGrupoT.getNombre()%></A><br>
                                                <%}%>
					</TD>
				</TR>
                
                <TR>
					<TD BGCOLOR="#C9E0ED" align="center" COLSPAN="3">
						<span CLASS="lista" >REPORTE DE SOLICITUDES DE PRESTAMOS<br>
                                                    <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <A HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDePrestamos.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>&requestTituloFondo=<%=requestTituloFondo%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><%=objGrupoT.getNombre()%><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></span><br>
                                                    <%}%>
					</TD>
				</TR>
                <TR>
					<TD BGCOLOR="#C9E0ED" align="center" COLSPAN="3">
                                            <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
                                                    <span CLASS="lista"><A HREF="../clientesReportes/filtrosClasificacionCorporativo.jsp?requestTituloFondo=<%=requestTituloFondo%>&idGrupo=<%=objGrupoT.getIdGrupo()%>" CLASS="lista">REPORTE DE SOLICITUDES DE PRESTAMOS (Con Clasificación) - <%=objGrupoT.getNombre()%></A></span><br>
                                                <%}%>
					</TD>
				</TR>
                
                <TR>
					<TD BGCOLOR="#C9E0ED" align="center" COLSPAN="3">
                                                <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>
						<span CLASS="lista" ><A HREF="#" CLASS="lista" onClick="generaReportePrepagos('<%=objGrupoT.getIdGrupo()%>','1');return false">REPORTE DE PREPAGOS - <%=objGrupoT.getNombre()%></A></span><br>
                                                <%}%>
					</TD>
				</TR>
                

                                <TR>
					<TD BGCOLOR="#C9E0ED" align="right">
                                            <span CLASS="lista" >REPORTES INDIVIDUALES<br>
                                            <%for(int i=0; i<vecFondos.size(); i++ ){
                                                    ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                                                    %>    
                                            <A HREF="../clientesReportes/menuReportesParticipantesCorpo.jsp?plan=1&idGrupo=<%=objGrupoT.getIdGrupo()%>"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /><%=objGrupoT.getNombre()%></A></span><br>
                                            <%}%>
					</TD>
					<TD BGCOLOR="#C9E0ED" colspan="2">
						&nbsp;
					</TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
