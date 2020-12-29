<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    String plan = request.getParameter("plan");
    Hashtable parametrosB = null;
    sis.ejb.EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();

    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        parametrosB = ejbParametros.obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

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

        String requestTituloFondo=(String)parametrosB.get("99");

        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
        else if(plan.equals("2")||plan.equals("4"))request.setAttribute("swf", "menuPlanDePensionParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

        //FORMATOS
        sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
        Vector archivosFormatos = ebar.traerArchivosOrdenados(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo(), 105,0,9999999999999L);


%>
<%@ include file="../participantes/menu.jsp" %>
<script type="text/javascript">

var reportesFiniquito = 0;
var reportesEstadoCta = 0;

    function generaReporteFiniquitoIndividual(){

        var f = document.getElementById('estadoCta');
        window.open('','ReporteEstadoCta',"toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        f.submit();
    }
    
    function generaReporteFiniquitoIndividualPP(){

        var f = document.getElementById('estadoCtaPP');
        window.open('','ReporteEstadoCtaPP',"toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        f.submit();
    }

    function generaReporteResumenPP(){

        var f = document.getElementById('rEstadoCtaPP');
        window.open('','RReporteEstadoCtaPP',"toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        f.submit();
    }

    function generaReporteResumenIndividual(){
        var f = document.getElementById('resumen');
        window.open('','ReporteResumen',"toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        f.submit();
    }

    function generaReportePrestamos(){
        var f = document.getElementById('prestamos');
        window.open('','ReportePrestamos',"toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        f.submit();

    }
    
    function generaReporteDetalleIndividual(){
        var f = document.getElementById('detalle');
        window.open('','ReporteDetalle',"toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        f.submit();

    }
    
</script>
<body>
    <BR/>
    <BR/>
    <BR/>
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>REPORTES</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <%if(plan.equals("1") | plan.equals("3")){%>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left" colspan="2">
                            <form id="resumen" method="post" action="/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFA.jsp" target="ReporteResumen" >
                                <input type="hidden" name="idParticipante" value="<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>" />
                                <input type="hidden" name="idUsuario" value="1" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="esParticipante" value="true" />
                            </form>
                            <SPAN CLASS="lista"><A CLASS="lista" HREF="#" onClick="generaReporteResumenIndividual();return false">Resumen de Estado de Cuenta&nbsp;<img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></SPAN>
                        </TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left"  colspan="2">
                            <form id="estadoCta" method="post" action="/sistemaFondos/participantesReportes/pagReporteFiniquito.jsp" target="ReporteEstadoCta" >
                                <input type="hidden" name="idParticipante" value="<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>" />
                                <input type="hidden" name="idUsuario" value="1" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="esParticipante" value="true" />
                            </form>
                            <SPAN CLASS="lista"><A CLASS="lista" HREF="#" onClick="generaReporteFiniquitoIndividual();return false">Estado de Cuenta&nbsp;<img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></SPAN>
                        </TD>
                    </TR>
                    <%}else if(plan.equals("2")){%>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left" colspan="2">
                            <form id="rEstadoCtaPP" method="post" action="/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPP.jsp" target="RReporteEstadoCtaPP" >
                                <input type="hidden" name="idParticipante" value="<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>" />
                                <input type="hidden" name="idUsuario" value="1" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="esParticipante" value="true" />
                            </form>
                            <SPAN CLASS="lista"><A CLASS="lista" HREF="#" onClick="generaReporteResumenPP();return false">Resumen de Estado de Cuenta&nbsp;<img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></SPAN>
                        </TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left" colspan="2">
                            <form id="estadoCtaPP" method="post" action="/sistemaFondos/participantesReportes/estadoDeCuentaPP.jsp" target="ReporteEstadoCtaPP" >
                                <input type="hidden" name="idParticipante" value="<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>" />
                                <input type="hidden" name="idUsuario" value="1" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="esParticipante" value="true" />
                            </form>
                            <SPAN CLASS="lista"><A CLASS="lista" HREF="#" onClick="generaReporteFiniquitoIndividualPP();return false">Estado de Cuenta&nbsp;<img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></SPAN>
                        </TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left" colspan="2">
                            <form id="detalle" method="post" action="/sistemaFondos/participantesReportes/pagReporteDeMovimientosFA.jsp" target="ReporteDetalle" >
                                <input type="hidden" name="idParticipante" value="<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>" />
                                <input type="hidden" name="idUsuario" value="1" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="esParticipante" value="true" />
                            </form>
                            <SPAN CLASS="lista"><A CLASS="lista" HREF="#" onClick="generaReporteDetalleIndividual();return false">Detalle de Movimientos&nbsp;<img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></SPAN>
                        </TD>
                    </TR>
                    
                    <%if(((String)parametrosB.get("168")).equals("Si")){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left" colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left" colspan="2">
                            <form id="prestamos" method="post" action="/sistemaFondos/participantesReportes/reporteDePrestamos.jsp" target="ReportePrestamos" >
                                <input type="hidden" name="idParticipante" value="<%=((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()%>" />
                                <input type="hidden" name="idUsuario" value="1" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="esParticipante" value="true" />
                            </form>
                            <SPAN CLASS="lista"><A CLASS="lista" HREF="#" onClick="generaReportePrestamos();return false">Reporte de Pr&eacute;stamos<img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A></SPAN>
                        </TD>
                    </TR>
                    <%}%>
                    
                    
                    <% if(archivosFormatos.size()>0){%>
                                <TR><TD BGCOLOR="#FFFFFF" colspan="3">&nbsp;</TD></TR>
                                <TR><TD BGCOLOR="#FFFFFF" colspan="3">Favor de dar clic en el nombre del formato para comenzar su descarga</TD></TR>
                                <TR>
					<TD BGCOLOR="#C9E0ED" width="100px" >
						<span class="texto">FORMATOS</span>
					</TD>
                                        <TD BGCOLOR="#C9E0ED" colspan="2" class="texto" ><br/>
                                            
                                            <%
                                            for(int i=0; i<archivosFormatos.size(); i++){
                    
                                                ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosFormatos.elementAt(i);
                                                ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                                                ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();

                                            %>
                                            
						<a href="../clientesFormatos/descargarArchivo.jsp?identificador=<%=oba.getIdBitacora()%>"><%=obd.getDescripcion()%></a><br />
					
                                            <%}%>
                                            <br/>
                                        </TD>
				</TR>
                                <%}%>
                    
                </TABLE>
                                <br/>
                </center>
            </td>
        </tr>
    </table>
</body>
<%@ include file="../participantes/base.jsp" %>
<%} else {%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
