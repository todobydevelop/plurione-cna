<%@ page language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true" %>
<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/HTML");
	}

	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        
	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
	ObjParticipante objParticipante = ejbParticipantes.buscaParticipante(idParticipante);
	double acumEgresos=0;
	String esParticipante = "false";
	if((request.getParameter("esParticipante"))!=null)esParticipante=request.getParameter("esParticipante");
	int idUsuario = 0;
	int tipoUsuario = 0;
	ObjUsuario objUsuario = null;
	if(request.getParameter("idUsuario") != null){
		idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
		objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
		tipoUsuario = objUsuario.getTipo();
	}else{
		tipoUsuario = 1;
	}        // Hecho por Ariel

	String plan = "";

	if(request.getParameter("plan")!=null) plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");

        ObjCuenta objCuenta = new ObjCuenta();
        int est = 0;
        objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante,plan);
        est = objCuenta.getEstatus();

	long hi=new Date().getTime();

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirInterno 			= texto.getString("dirInterno");
	long fechaSeleccionada =0;
	long parametroFechaFinDia=HerramientasFecha.convierteCadenaALong((String)parametros.get("92"));
	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	String ifparticipante=(String)request.getParameter("esParticipante");
	if(ifparticipante==null){
	ifparticipante="false";
	}

    if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){
		fechaSeleccionada =parametroFechaFinDia;
		}else{
			fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
	}
	if(fechaEnCalendario!=null) {
			if( HerramientasFecha.convierteCadenaALong(fechaEnCalendario)<=parametroFechaFinDia){
				fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
			}else{
				if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){
				fechaSeleccionada=parametroFechaFinDia;
				}
				fechaSeleccionada=HerramientasFecha.obtenFinDia((HerramientasFecha.convierteCadenaALong(fechaEnCalendario)));
                                fechaSeleccionada = new Date().getTime();
			}
		}
	long fechaSeleccionadaCalendario=new Date(fechaSeleccionada).getTime();
        
        fechaSeleccionada = new Date().getTime();


	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

        valoresReporte = "11111111111111111111111111111111111111111111111111111111111111111";
               // valoresReporte = "1111111111011111011111111111111111111100111111111111110000111111";
        valoresReporte = "1111111111011111011111111111111111111100111111111111110000111";

    Hashtable resultados = new sis.neg.NegReportes().obtenerDatosResumenEstadoDeCuentaIndividual(objParticipante.getIdGrupo(), plan, objParticipante.getIdParticipante(), tipoUsuario, fechaSeleccionada, esParticipante,""+objParticipante.getIdStatus());

    ArrayList movsSeccionIzq = (ArrayList)resultados.get("MovsIzq");
    ArrayList movsSeccionDer = (ArrayList)resultados.get("MovsDer");
    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)resultados.get("Osmfa");
    int numeroFilas = Math.max(movsSeccionIzq.size(),movsSeccionDer.size());

	acumEgresos = osmfa.getSaldoPrestamos() - osmfa.getSaldoExcedido()+ osmfa.getSaldoComisiones() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() - osmfa.intRecPorDifLiquidacion - osmfa.intRecibidosPorPrestamo ;

    Hashtable parametrosEtiquetas = null;

        String tipoArchivoAportacion = (String)parametros.get("59");
        boolean esCajaFlex = tipoArchivoAportacion.equals("3");
        
    if((plan.equals("3") & esCajaFlex)|plan.equals("4")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());
    }
        String nombreEmpresa = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtieneNombreEmpresa(objParticipante.getIdGrupo());
        
        
        boolean sePublicanExt = false;
        if(tipoUsuario==3 || tipoUsuario==4){
             if(((String)parametros.get("164")).equals("No")){//Si no hay confidencialidad
                sePublicanExt=true;
             }
        }else{
            sePublicanExt=true;
        }
        
DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
if(((String)parametros.get("59")).equals("6")){
    datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
}        
%>
<HTML>
<HEAD>
<TITLE>Estado de Cuenta Individual - Resumen</TITLE>
<SCRIPT language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</SCRIPT>
<SCRIPT src="../popcalendar.js" ></SCRIPT>
<% if(request.getParameter("descarga")==null){ %>
<link rel="stylesheet" href="../general.css">
<% }else{ %>
<STYLE type="text/css">
	.texto {
		font-size : 10px;
		font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
		color: #000000;
		padding: 3px;
	}
</STYLE>
<%}%>
<%if(!("xls".equals(request.getParameter("descarga")) || "doc".equals(request.getParameter("descarga")))){ %>
<link rel="stylesheet" href="../screen.css">
<%}%>
</HEAD>
<body>
    <TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
	<TR valign="top">
		<TD valign="top" colspan="3" height="40">
			<IMG src="<%=imagenesurl+"/logos/plecaSuperior.gif"%>" width="770" height="38" alt="">
		</TD>
	</TR>
		<TR>
            <TD>
                <TABLE border="0" cellpadding="0" cellspacing="0" STYLE="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
				<TR>
					<TD colspan="4" height="130">
						<IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt="">
					</TD>
					<TD align="right" ><IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt=""></TD>
				</TR>
				<TR>
					<TD colspan="5" align="center"><font face="Arial" size="3"><b><%if(((String)parametros.get("173")).equals("Si")){%><%=nombreEmpresa%><%}%><br>Estado de Cuenta Individual<br>Resumen</b></font></TD>
				</TR>
				<TR>
					<TD colspan="5" align="center"><font face="Arial" size="3"><b>&nbsp;</b></font></TD>
				</TR>
				<TR>
					<TD width="22%" class="texto">
						<B>Nombre:</B></TD>
					<TD width="23%" class="texto" align="right"><%=objParticipante.getNombre()%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></TD>
					<% if(request.getParameter("descarga")==null){ %>
					<TD width="36%" class="texto">
					<form name="estadoDeCuentaParticipanteFA" action="pagResumenEstadoDeCuentaFA.jsp" method="POST">
					<input type="hidden" name="esParticipante" value="<%=ifparticipante%>" />
                                        <input type="hidden" name="idParticipante" value="<%=idParticipante%>" />
                                        <input type="hidden" name="idUsuario" value="<%=idUsuario%>" />
                                        <input type="hidden" name="plan" value="<%=plan%>" />
					<%if(tipoUsuario==3|tipoUsuario==4|ifparticipante.equals("true")){%>
					<%if(fechaSeleccionadaCalendario<=parametroFechaFinDia){%>
						<INPUT id="fecha" size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
					<%}else{%>
						<INPUT id="fecha" size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(parametroFechaFinDia))%>" name="fechaSeleccionada">
					<%}}else{%>
					<INPUT id="fecha" size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
					<%}%>
						<SCRIPT type="text/javascript"> <!--
							if (!document.layers) {
								document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadoDeCuentaParticipanteFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' STYLE='font-size:11px' />")
							}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar">
					</form>
					</TD>
					<% } else { %>
					<TD width="36%" class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%></TD>
					<% } %>
				</TR>
                                <tr>
					<td width="22%" class="texto">
						<B>N&uacute;mero de empleado:</B></td>
					<td width="23%" class="texto" align="right"><%=objParticipante.getClave()%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"></td>
					<td width="36%" class="texto" align="right"></td>
				</tr>
                                
                                <%if(((String)parametros.get("59")).equals("6")){%>
                                <TR>
                                    <TD class="texto">Programa de inversión</TD>
                                    <TD class="texto" align="right"><%=(String)parametros.get("211")%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <TR>
                                    <TD class="texto">Tipo de plan:</TD>
                                    <TD class="texto" align="right"><%=datInformacionParticipante.getTipoDePlan()%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <TR>
                                    <TD class="texto">Contrato:</TD>
                                    <TD class="texto" align="right"><%=datInformacionParticipante.getContrato()%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <TR>
                                    <TD class="texto">Año de maduración:</TD>
                                    <TD class="texto" align="right"><%=datInformacionParticipante.getAnioDeMaduracion()%></TD>
                                    <TD class="texto" colspan="3">&nbsp;</TD>
				</TR>
                                <%}%>
                                
                                
				
				<%if(!(((String)parametros.get("59")).equals("4"))){%>
				<TR>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <%for(int i=0; i<numeroFilas; i++){
                        ObjPresentacionMovimiento objPreMovIzq = null;
                        ObjPresentacionMovimiento objPreMovDer = null;

                        try{
                            objPreMovIzq = (ObjPresentacionMovimiento)movsSeccionIzq.get(i);
                        }catch(Exception e){
                        }
                        try{
                            objPreMovDer = (ObjPresentacionMovimiento)movsSeccionDer.get(i);
                        }catch(Exception e){
                        }
                   %>
                    <TR>
                    <%if(objPreMovIzq != null){%>
					<TD width="22%" class="texto"><%=objPreMovIzq.getEtiqueta()%></TD>
					<TD width="23%" class="texto" ALIGN="right"><%=objPreMovIzq.getMontoConFormato()%></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
					<TD width="3%" class="texto">&nbsp;</TD>
					<%if(objPreMovDer != null){%>
                    <TD width="16%" class="texto"><%=objPreMovDer.getEtiqueta()%></TD>
					<TD width="36%" class="texto" ALIGN="right"><%=objPreMovDer.getMontoConFormato()%></TD>
                    <%}else{%>
                    <TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">&nbsp;</TD>
                    <%}%>
				</TR>
                <%}%>
                <TR>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <%if(objParticipante.getIdStatus() == 2){%>
                <TR>
					<TD width="22%" class="texto"><b>&nbsp;</b></TD>
					<TD width="23%" class="texto" align="right"><b>&nbsp;</b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="36%" class="texto" COLSPAN="2"><b><a href="#" style="color:#000000" onclick="javascript:window.open('../participantesReportes/detallePrestamos.jsp?id=<%=objParticipante.getIdParticipante()%>&idGrupo=<%=objParticipante.getIdGrupo()%>&plan=<%=plan%>&identificadorBase=<%=objParticipante.getRfc()%>&nombre=<%=objParticipante.getNombre()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=370 , left=10,top=10');"><u>Ver detalle de Pr&eacute;stamos</u></a></b></TD>
				</TR>
                <%}%>
                <TR>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <TR>
					<TD width="22%" class="texto"><b>Total Ingresos</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoFondo())%></b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>Total Egresos</b></TD>
					<TD width="36%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(acumEgresos)%></b></TD>
				</TR>
				<TR>
				  <TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
  					<TD width="50%" colspan="2" STYLE="border-top: solid 1px #000000">&nbsp;</TD>
				</TR>
                <TR>
					<TD COLSPAN="5" class="texto">&nbsp;</TD>
				</TR>
                <TR>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto" ALIGN="right">Saldo Neto</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="left"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldo())%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <tr>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right"><b>&nbsp;</b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" style="border-top: solid 1px #000000; border-bottom: solid 1px #000000">&nbsp;</td>
                    <TD width="36%" class="texto">&nbsp;</TD>
                </tr>
                <%if(((String)parametros.get("186")).equals("Si") & est==1){%>
                <TR>
                    <TD width="100%" class="texto" colspan="5">&nbsp;</TD>
                </TR>
                <TR>
                    <TD width="48%" class="texto" colspan="3">&nbsp;</TD>
                    <TD width="26%" class="texto" ALIGN="left">Si desea retirar el total del saldo neto:</TD>
                    <TD width="26%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldoTot())%></TD>
		</TR>
                <TR>
                    <TD width="48%" class="texto" colspan="3">&nbsp;</TD>
                    <TD width="26%" class="texto" ALIGN="left">Su pago menos la comisión:</TD>
                    <TD width="26%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble((String)parametros.get("80")))%></TD>
		</TR>
                <TR>
                    <TD width="48%" class="texto" colspan="3">&nbsp;</TD>
                    <TD width="26%" class="texto" ALIGN="left">Será de:</TD>
                    <TD width="26%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero((osmfa.getSaldoTot() - Double.parseDouble((String)parametros.get("80"))))%></TD>
		</TR>
                <%}%>
                <%if(((String)parametros.get("151")).equals("Si")){%>
                <tr>
                    <table width="100%">
                        <tr>
                            <td width="30%" class="texto"><b>Disponibilidad Aportaci&oacute;n NO Permanente:</b></td>
                            <td width="16%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoVoluntaria-osmfa.retiroParticipanteVol)%></b></td>
                            <td width="3%" class="texto">&nbsp;</td>
                            <td width="16%" class="texto">&nbsp;</td>
                            <TD width="36%" class="texto">&nbsp;</TD>
                        </tr>
                    </table>
                </tr>
                <%}%>
                <%if((esCajaFlex & ((String)parametros.get("183")).equals("Si"))){%>
                <TR>
					<TD class="texto" COLSPAN="5">&nbsp;</TD>
				</TR>
                <TR>
                    <TD width="25%" class="texto"></TD>
					<TD width="50%" bgcolor="#527AAE" colspan="3" class="imprimir_titulos" align="center">Saldos Disponibles</TD>
                    <TD width="25%" class="texto"></TD>
                </TR>
                <%if(valoresReporte.charAt(0)=='1'){%>
                <TR>
					<TD width="24%" class="texto">&nbsp;</TD>
					<TD width="24%" class="texto">En <%=(String)parametrosEtiquetas.get("1001")%></TD>
					<TD width="4%" class="texto">&nbsp;</TD>
                    <TD width="24%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa+osmfa.intApoEmpresa-osmfa.retiroEmpresa)%></TD>
					<TD width="24%" class="texto">&nbsp;</TD>
				</TR>
                <%}if(valoresReporte.charAt(2)=='1'){%>
                <TR>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">En <%=(String)parametrosEtiquetas.get("1002")%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpleado+osmfa.intApoEmpleado-osmfa.retiroParticipante)%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <%}if(valoresReporte.charAt(4)=='1'){%>
                <TR>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">En <%=(String)parametrosEtiquetas.get("1003")%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoVoluntaria+osmfa.intApoVoluntaria-osmfa.retiroParticipanteVol)%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <%}%>
                <%if((esCajaFlex && valoresReporte.charAt(23)=='1' && sePublicanExt)|(valoresReporte.charAt(23)=='1' & plan.equals("4"))){%>
                <%if(valoresReporte.charAt(23)=='1'){%>
                <TR>
					<TD width="22%" class="texto">&nbsp;</TD>
					<TD width="23%" class="texto">En <%=(String)parametrosEtiquetas.get("1026")%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
                    <TD width="16%" class="texto" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria+osmfa.intAportacionExtraordinaria-osmfa.retiroExtraordinarias-osmfa.comisionDepositosExtr)%></TD>
					<TD width="36%" class="texto">&nbsp;</TD>
				</TR>
                <%}}}%>
                <%}else{%>
				<TR>
					<TD width="22%" class="texto"><b>AportaciónTrabajador</b></TD>
					<TD width="23%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>Retiros Incidencias</b></TD>
					<TD width="36%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(0.0)%></TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Interés Aportación Trabajador</b></TD>
					<TD width="23%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>&nbsp;</b></TD>
					<TD width="36%" class="texto" align="right">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Aportación Sindicato</b></TD>
					<TD width="23%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>&nbsp;</b></TD>
					<TD width="36%" class="texto" align="right">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Interés Aportación Sindicato</b></TD>
					<TD width="23%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>&nbsp;</b></TD>
					<TD width="36%" class="texto" align="right">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Aportación Gobierno Federal</b></TD>
					<TD width="23%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>&nbsp;</b></TD>
					<TD width="36%" class="texto" align="right">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="27%" class="texto"><b>Interés Aportación Gobierno Federal</b></TD>
					<TD width="23%" class="texto" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>&nbsp;</b></TD>
					<TD width="36%" class="texto" align="right">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>&nbsp;Depositos Incidencias </b></TD>
					<TD width="23%" class="texto" align="right"><%="$0.00"%><b>&nbsp;</b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto"><b>&nbsp;</b></TD>
					<TD width="36%" class="texto" align="right"><b>&nbsp;</b></TD>
				</TR>
				<TR>
					<TD width="22%" class="texto" colspan="2" STYLE="border-top: 1px solid #000000">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto" colspan="2" STYLE="border-top: 1px solid #000000">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Total de Aportaciones</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria)%></b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto" align="right">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Total de Intereses</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto" align="right" colspan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto" colspan="2" STYLE="border-top: 1px solid #000000">&nbsp;</TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="16%" class="texto" colspan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD width="22%" class="texto"><b>Saldo Total</b></TD>
					<TD width="23%" class="texto" align="right"><b><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.apoEmpresa + osmfa.apoEmpleado + osmfa.apoVoluntaria+osmfa.intApoEmpresa + osmfa.intApoEmpleado + osmfa.intApoVoluntaria)%></b></TD>
					<TD width="3%" class="texto">&nbsp;</TD>
					<TD width="36%" class="texto" align="right" colspan="2">&nbsp;</TD>
				</TR>
<%}%>
				</TABLE>
</TD></TR>
<% if(request.getParameter("descarga")==null){ %>
<TR>
  <TD>
	<TABLE border="0" cellpadding="0" cellspacing="0" STYLE="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
	<TR>
			<TD width="22%" class="texto">&nbsp;</TD>
			<TD width="23%" class="texto">&nbsp;</TD>
			<TD width="3%" class="texto">&nbsp;</TD>
			<TD width="43%" class="texto">&nbsp;</TD>
			<TD width="9%" class="texto"><DIV id="panel" STYLE ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV></TD>
		</TR>
		<TR>
			<TD width="22%" class="texto">&nbsp;</TD>
			<TD width="23%" class="texto">&nbsp;</TD>
			<TD width="3%" class="texto">&nbsp;</TD>
			<TD width="43%" class="texto">&nbsp;</TD>
			<TD width="9%" class="texto"><DIV id="panel2" STYLE ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV></TD>
		</TR>
	</TABLE>
	</TD>
</TR>
<% } %>
<%
long hf=new Date().getTime();
String descripcion = "Se consulto el resumen de cuenta del participante "+objParticipante.getNombre();
sis.neg.NegBitacora.insertaBitacora(idUsuario, 68, 1,objParticipante.getIdGrupo(), hi, -999, descripcion, hi, hf,plan);
%>
</TABLE>
</body>
</HTML>