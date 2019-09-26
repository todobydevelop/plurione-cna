<%@page import="sis.ejb.EjbGruposRemote"%>
<%@page contentType="text/html; charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%@page import="java.util.Map.Entry"%>
<script src="../popcalendar.js" type="text/javascript"></script>
<script src="../resources/reportes.js" type="text/javascript" ></script>
<script src="../resources/general.js" type="text/javascript" ></script>
<script src="../resources/prototype.js" type="text/javascript" ></script>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');

	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha1 = document.getElementById("fechaSeleccionada1").value;
	var fecha2 = document.getElementById("fechaSeleccionada2").value;
	if(nFechas==2){
		recurso += "&fechaSeleccionada=" + fecha1 + "&fechaSeleccionada2=" + fecha2;
	}

	parent.location=recurso;
}

//-->
</script>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
Hashtable parametros = null;
if(grupo != null){
parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
if(((String)parametros.get("185")).equals("Si")){//Si se utilizará la clasificación por etiquetas
%>
<jsp:forward page="filtrosClasificacionEtiquetas.jsp"></jsp:forward>
<%
}
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
}
%>
<%@ include file="../operacion/menu.jsp" %>

<%	long longfechaUltimoMovineto=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(grupo.getIdGrupo(),plan);
	String FechaUltimoMovimiento=HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);

        EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
        Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
        ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
        ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
        ObjTipoClasificacion objTipoClasificacion3 = (ObjTipoClasificacion)htTipoClasificacion.get("3");
        ObjTipoClasificacion objTipoClasificacion4 = (ObjTipoClasificacion)htTipoClasificacion.get("4");
        ObjTipoClasificacion objTipoClasificacion5 = (ObjTipoClasificacion)htTipoClasificacion.get("5");
        ObjTipoClasificacion objTipoClasificacion6 = (ObjTipoClasificacion)htTipoClasificacion.get("6");
        Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(grupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);
        session.setAttribute("htTipoClasificacion", htTipoClasificacion);
        
        
        String etiquetaFecha1 = "Fecha";
        String etiquetaFecha2 = "Fecha Fin";
        
        if(((String)parametros.get("214")).equals("Si")){
            etiquetaFecha1 = "Fecha Inicio";
        }
        
	%>
<div id="divFiltros"  align="center"  style="margin:30px">
<div id="avance" style="display: none">
    <img alt="" src="../imagenes/ajax-loader.gif" />
</div>
<div id="etiqueta"></div>
<form  id="formCombosDinamicos" name="formCombosDinamicos" >
    <p align="center"><H5>Dar click en el segmento a generar.</H5></p>
<p class="lista" align="left"><%=etiquetaFecha1%>: <INPUT size="10"  readonly="readonly"  value="<%=FechaUltimoMovimiento%>" name="fechaSeleccionada1"  id="fechaSeleccionada1">
								<SCRIPT type="text/javascript"> <!--

								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada1,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
        <% if(((String)parametros.get("214")).equals("Si")){ %>
            &nbsp;&nbsp;<%=etiquetaFecha2%>: <INPUT size="10"  readonly="readonly"  value="<%=FechaUltimoMovimiento%>" name="fechaSeleccionada2"  id="fechaSeleccionada2">
								<SCRIPT type="text/javascript"> <!--

								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
        <% }else{%>
        <input type="hidden" name="fechaSeleccionada2" id="fechaSeleccionada2" value="<%=FechaUltimoMovimiento%>" />
        <%}%>
	&nbsp;&nbsp;Paginado por:
	<input type="text" value="100" id="paginadoPor" name="paginadoPor"  size="4">
	</p>
<TABLE width="70%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SELECCIONE NIVEL DE CLASIFICACION</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD>
                <%if (nivelUno.size()>0){%>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                        <TR>
                            <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Nivel Region</TD>
                        </TR>
                        <%for (int i1 = 0; i1 < nivelUno.size(); i1++) {
                            ObjClasificacion objClasificacion1 = new ObjClasificacion();
                            objClasificacion1 = (ObjClasificacion) (nivelUno.elementAt(i1));%>
                        <TR valign="top">
                            <TD BGCOLOR="#DDDDDD"><A href="#" onclick="javascript:realizaFiltrado('<%=objClasificacion1.getCodigo()%>','0','<%=objClasificacion1.getDescripcion()%>',' ')" CLASS="lista"><%=objClasificacion1.getCodigo()+"-"+objClasificacion1.getDescripcion()%></A></TD>
                            <%Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), objClasificacion1.getId());
                            if (nivelDos.size()>0){%>
                            <TD>
                                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                    <%for (int i2 = 0; i2 < nivelDos.size(); i2++) {
                                        ObjClasificacion objClasificacion2 = new ObjClasificacion();
                                        objClasificacion2 = (ObjClasificacion) (nivelDos.elementAt(i2));%>
                                    <TR valign="top">
                                        <TD BGCOLOR="#DDDDDD"><A href="#" onclick="javascript:realizaFiltrado('<%=objClasificacion1.getCodigo()%>','<%=objClasificacion2.getCodigo()%>','<%=objClasificacion1.getDescripcion()%>',' - <%=objClasificacion2.getDescripcion()%>')" CLASS="lista"><%=objClasificacion2.getCodigo()+"-"+objClasificacion2.getDescripcion()%></A></TD>
                                        <%Vector nivelTres = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion3.getId(), objClasificacion2.getId());
                                        if (nivelTres.size()>0){%>
                                        <TD>
                                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                <%for (int i3 = 0; i3 < nivelTres.size(); i3++) {
                                                     ObjClasificacion objClasificacion3 = new ObjClasificacion();
                                                                objClasificacion3 = (ObjClasificacion) (nivelTres.elementAt(i3));
                                                                if (objClasificacion3.getCodigo() == null) {
                                                                    objClasificacion3.setCodigo("");

                                                                }

                                                                if (objClasificacion3.getCodigo().equals("0")) {
                                                                    objClasificacion3.setCodigo("");

                                                                }

                                                                if (objClasificacion3.getDescripcion().equals("0")) {
                                                                    objClasificacion3.setDescripcion("");

                                                                }

                                                                if (objClasificacion3.getDescripcion()== null) {
                                                                    objClasificacion3.setCodigo("");

                                                                }
                                                     %>
                                                <TR valign="top">
                                                    <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion3.getCodigo()+"-"+objClasificacion3.getDescripcion()%></A></TD>
                                                    <%Vector nivelCuatro = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion4.getId(), objClasificacion3.getId());
                                                    if (nivelCuatro.size()>0){%>
                                                    <TD>
                                                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                            <%for (int i4 = 0; i4 < nivelCuatro.size(); i4++) {
                                                                ObjClasificacion objClasificacion4 = new ObjClasificacion();
                                                                objClasificacion4 = (ObjClasificacion) (nivelCuatro.elementAt(i4));%>
                                                            <TR valign="top">
                                                                <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion4.getCodigo()+"-"+objClasificacion4.getDescripcion()%></A></TD>
                                                                <%Vector nivelCinco = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion5.getId(), objClasificacion4.getId());
                                                                if (nivelCinco.size()>0){%>
                                                                <TD>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                                        <%for (int i5 = 0; i5 < nivelCinco.size(); i5++) {
                                                                            ObjClasificacion objClasificacion5 = new ObjClasificacion();
                                                                            objClasificacion5 = (ObjClasificacion) (nivelCinco.elementAt(i5));%>
                                                                        <TR valign="top">
                                                                            <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion5.getCodigo()+"-"+objClasificacion5.getDescripcion()%></A></TD>
                                                                            <%Vector nivelSeis = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion6.getId(), objClasificacion5.getId());
                                                                            if (nivelSeis.size()>0){%>
                                                                            <TD>
                                                                                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                                                    <%for (int i6 = 0; i6 < nivelSeis.size(); i6++) {
                                                                                        ObjClasificacion objClasificacion6 = new ObjClasificacion();
                                                                                        objClasificacion6 = (ObjClasificacion) (nivelSeis.elementAt(i6));%>
                                                                                    <TR valign="top">
                                                                                        <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion6.getCodigo()+"-"+objClasificacion6.getDescripcion()%></A></TD>
                                                                                        <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion6.getId()%>&idUsuario=<%=objClasificacion6.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion6.getId()%>">-</A></TD>
                                                                                        <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion6.getId()%>">M</A></TD>
                                                                                    </TR>
                                                                                    <%}%>
                                                                                </TABLE>
                                                                            </TD>
                                                                            <%}%>
                                                                        </TR>
                                                                        <%}%>
                                                                    </TABLE>
                                                                </TD>
                                                                <%}%>
                                                            </TR>
                                                            <%}%>
                                                        </TABLE>
                                                    </TD>
                                                    <%}%>
                                                </TR>
                                                <%}%>
                                            </TABLE>
                                        </TD>
                                        <%}%>
                                    </TR>
                                    <%}%>
                                </TABLE>
                            </TD>
                            <%}%>
                        </TR>
                        <%}%>
                        <TR><TD>&nbsp;</TD></TR>
                    </TABLE>
                <%}else{%>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                        <TR>
                            <TD CLASS="instruccion" BGCOLOR="#DDDDDD">No hay Niveles por Region!</TD>
                        </TR>
                        <TR><TD>&nbsp;</TD></TR>
                    </TABLE>
                <%}%>
                </TD></TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>

<!--Resultado de los filtros por Ajax-->
	<div id="divResultadoCombosDinamicos" style="clear:left" align="left" >
	</div>
	<!-- Codigo para enviar combos por ajax-->
       
	<script  type="text/javascript" >
                
            function realizaFiltrado(selectClasificacion1,selectClasificacion2,etiqueta1,etiqueta2){
          
        parametros='selectClasificacion1='+selectClasificacion1+'&selectClasificacion2='+selectClasificacion2+'&etiqueta1='+etiqueta1+'&etiqueta2='+etiqueta2+'&paginadoPor='+formCombosDinamicos.paginadoPor.value+'&fechaSeleccionada1='+formCombosDinamicos.fechaSeleccionada1.value+'&fechaSeleccionada2='+formCombosDinamicos.fechaSeleccionada2.value+'&Filtrar=Filtrar';
        document.getElementById('etiqueta').innerHTML = etiqueta1 + etiqueta2;
       
       
		visualizaURL('resultadoFiltrosClasificacion.jsp',{'parametros': parametros, contenedor: 'divResultadoCombosDinamicos', loading: 'avance'});
    }
    
    </script>
   
</div>
                <%@ include file="../operacion/base.jsp" %>