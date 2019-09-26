<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<script src="../participantesReportes/participantesReportes.js"></script>
<%
Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
int botMulti = 0;
int botPres  = 0;
int botRetiro  = 0;
int botDescuento  = 0;
int botDescuentoCuota  = 0;
int reportePrestamos = 0;

int bflex1 = 0;
int bflex2 = 0;
int bflex3 = 0;
int bflex4 = 0;

if(((String)parametrosB.get("59")).equals("3")){ //Si es la Caja de Ahorro Multiplan
botMulti = 1;
}
if(((String)parametrosB.get("10")).equals("Si") & ((String)parametrosB.get("190")).equals("Si")){ //Se admiten préstamos
botPres = 1;
}
if(((String)parametrosB.get("217")).equals("Si")){
    botRetiro = 1;
}
if(((String)parametrosB.get("212")).equals("Si")){//Empresa tipo Jabil
    botDescuento = 1;
}
if(((String)parametrosB.get("248")).equals("Si") | ((String)parametrosB.get("212")).equals("Si")){//Empresa admite descuentos
    botDescuentoCuota = 1;
}
if(((String)parametrosB.get("168")).equals("Si")){
    reportePrestamos = 4;
}

if(((String)parametrosB.get("240")).equals("Si")){
    bflex1 = 1;
}
if(((String)parametrosB.get("241")).equals("Si")){
    bflex2 = 1;
}
if(((String)parametrosB.get("242")).equals("Si")){
    bflex3 = 1;
}
if(((String)parametrosB.get("243")).equals("Si")){
    bflex4 = 1;
}

long fechaSeleccionada = HerramientasFecha.convierteCadenaALong((String)parametrosB.get("92"));
String requestTituloFondo =  requestTituloFondo=(String)parametrosB.get("99");;

String planS = request.getParameter("planS");

//FORMATOS
sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
Vector archivosFormatos = ebar.traerArchivosOrdenados(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo(), 105,0,9999999999999L);

%>
<% request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&tasa="+(String)parametrosB.get("8")+"&solicitante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosB.get("2")))+"&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&plan="+planS+"&requestTituloFondo="+requestTituloFondo); %>
<%@ include file="../participantes/menu.jsp" %>
<script src="../popcalendar.js" type="text/javascript"></script>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	recurso += "&descarga=" + type;
	if(fecha!=""){
		recurso += "&fechaSeleccionada=" + fecha;
	}
	//alert(recurso);
	parent.location=recurso;
}
//-->
</script>

<br><br>
<TABLE width="100%">
<TR><td>&nbsp;</td>
<td>
<TABLE width="60%" BGCOLOR="#0089CF">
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
						<a href="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=planS%>&ran=<%=Math.random()%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></a>
						<a href="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=planS%>&ran=<%=Math.random()%>', 1, 'doc')"><img alt="Excel" src="../imagenes/doc_icon.gif" border="0" /></a>
					</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" colspan="2">
						<span class="lista">ESTADO DE CUENTA</span>
					</TD>
					<TD BGCOLOR="#C9E0ED">
						<a href="../participantesReportes/pagReporteFiniquito.jsp?idParticipante=<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=planS%>&ran=<%=Math.random()%>&descarga=xls"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></a>
						<a href="../participantesReportes/pagReporteFiniquito.jsp?idParticipante=<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>&idUsuario=1&esParticipante=true&plan=<%=planS%>&ran=<%=Math.random()%>&descarga=doc"><img alt="Excel" src="../imagenes/doc_icon.gif" border="0" /></a>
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
</td></TR></table>
<%@ include file="../participantes/base.jsp"%>
