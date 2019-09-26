<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuFondodeAhorroParticipante_DoFSCommand(command, args) {
	var menuFondodeAhorroParticipanteObj = InternetExplorer ? menuFondodeAhorroParticipante : document.menuFondodeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}


// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuFondodeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuFondodeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');


}
//-->
</SCRIPT>

<%
long fechaSeleccionada=0;
String requestTituloFondo = "";
Vector archivosFormatos = new Vector();
if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
  Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
  requestTituloFondo=(String)parametrosB.get("99");

 fechaSeleccionada = HerramientasFecha.convierteCadenaALong((String)parametrosB.get("92"));

request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&idUsuario=1"+"&tasa="+(String)parametrosB.get("8")+"&solicitante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosB.get("2")))+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&requestTituloFondo="+requestTituloFondo);

//FORMATOS
sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
archivosFormatos = ebar.traerArchivosOrdenados(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo(), 105,0,9999999999999L);
}

%>

<%@ include file="../participantes/menu.jsp" %>


<script src="../popcalendar.js" type="text/javascript"></script>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var fecha1 = document.getElementById("fechaSeleccionadam1").value;
	var fecha2 = document.getElementById("fechaSeleccionadam2").value;
	recurso += "&descarga=" + type;
	if(nFechas==2){
		if(fecha1!="" && fecha2!=""){
			recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
		}
	}else{
		if(fecha!=""){
			recurso += "&fechaSeleccionada=" + fecha;
		}
	}
	//alert(recurso);
	parent.location=recurso;
}
//-->
</script>

<br><br>
<TABLE width="60%" BGCOLOR="#0089CF" align = "center">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCARGA DE REPORTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#C9E0ED">
						<span class="lista">RESUMEN DE ESTADO DE CUENTA</span>
					</TD>
					<td BGCOLOR="#C9E0ED" align="center">
					<span class="lista">Fecha
					<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" id="fechaSeleccionada" name="fechaSeleccionada" readonly="readonly">
					<SCRIPT type="text/javascript">
					<!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}
					//-->
					</SCRIPT>
					</span>
					</td>
					<TD BGCOLOR="#C9E0ED">
						<a href="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%= ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=1&ran=<%=Math.random()%>', 1, 'xls')")><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></a>
						<a href="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%= ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=1&ran=<%=Math.random()%>', 1, 'doc')")><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></a>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" colspan="2">
						<span class="lista">ESTADO DE CUENTA</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<a href="javascript:generaDescarga('../participantesReportes/pagReporteFiniquito.jsp?idParticipante=<%= ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=1&ran=<%=Math.random()%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></a>
						<a href="javascript:generaDescarga('../participantesReportes/pagReporteFiniquito.jsp?idParticipante=<%= ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=1&ran=<%=Math.random()%>', 1, 'doc')"><img alt="Excel" src="../imagenes/doc_icon.gif" border="0" /></a>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED">
						<span class="lista">DETALLE DE MOVIMIENTOS</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
					<span class="lista">
						Inicio: <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" id="fechaSeleccionadam1" name="fechaSeleccionadam1" readonly="readonly" />
						<script type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam1\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</script>
						Fin:
						<input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" id="fechaSeleccionadam2" name="fechaSeleccionadam2" readonly="readonly" />
						<script type="text/javascript">
						<!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionadam2\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}
						//-->
						</script>
					</span>
					</td>
					<TD BGCOLOR="#C9E0ED">
						<a href="javascript:generaDescarga('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante() %>&idUsuario=1&esParticipante=true&plan=1&ran=<%=Math.random()%>', 2, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></a>
						<a href="javascript:generaDescarga('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante() %>&idUsuario=1&esParticipante=true&plan=1&ran=<%=Math.random()%>', 2, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></a>
					</TD>
				</TR>
                                <% if(archivosFormatos.size()>0){%>
                                <TR><TD BGCOLOR="#FFFFFF" colspan="3">&nbsp;</TD></TR>
                                <TR><TD BGCOLOR="#FFFFFF" colspan="3">Favor de dar clic en el nombre del formato para comenzar su descarga</TD></TR>
                                <TR>
					<TD BGCOLOR="#C9E0ED">
						<span class="texto">FORMATOS</span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED" colspan="2">
                                            
                                            <%
                                            for(int i=0; i<archivosFormatos.size(); i++){
                    
                                                ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosFormatos.elementAt(i);
                                                ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                                                ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();

                                            %>
                                            
						<a href="../clientesFormatos/descargarArchivo.jsp?identificador=<%=oba.getIdBitacora()%>"><%=obd.getDescripcion()%></a><br />
					
                                            <%}%>
                                        </TD>
				</TR>
                                <%}%>
			</TABLE>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<%//}%>
<%@ include file="../participantes/base.jsp"%>
