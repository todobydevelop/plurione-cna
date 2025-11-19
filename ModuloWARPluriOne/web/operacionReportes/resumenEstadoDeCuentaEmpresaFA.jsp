<%@ page language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>

<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/word");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}

	//Para Obtener la direccion absoluta de las imagenes
	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

	ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
	if(objUsuario != null || objGrupo!= null){
	long hi=new Date().getTime();

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
        System.out.println("valoresReporte = " + valoresReporte);
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";
        System.out.println("valoresReporte = " + valoresReporte);
        valoresReporte = "00000000000000000000000000000000000000000000000000000000000000000";
        // Hecho por Ariel
        valoresReporte = "1111111111011111011111111111111111111100111111111111110000111111";
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");
    Hashtable parametrosEtiquetas = null;

	long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");
	if(fechaEnCalendario!=null) {
		fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
	}

	//int participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantes(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	int participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivosAFecha(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),fechaSeleccionada);
        
        ObjSaldosMovimientosFA osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosReporte(objGrupo.getIdGrupo(),0,HerramientasFecha.obtenFinDia(fechaSeleccionada));

	double saldoLiquidados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte(objGrupo.getIdGrupo(),1014,0,fechaSeleccionada);
	double saldoTransito   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoTodos(objGrupo.getIdGrupo(),1011,0,fechaSeleccionada);
	double cuentaVirtual = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),1);
    double fondoDeContingencia = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),4);
	double interesesPorRepartirAlFinalDeFondo = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),2);
	double premioAlAhorro = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);

	String movimientosExistentes = "";


%>
<html>
<head>

<script language="Javascript" type="">
	function imprSelec()
	{
		document.getElementById("panel").style.display = "none";
		document.getElementById("panel2").style.display = "none";
		window.print();
	}
</script>
	<script src="../popcalendar.js" type="text/javascript"></script>
	<%	if(request.getParameter("descarga")!=null){	%>
	<style type="text/css">
	.texto {
		font-size : 10px;
		font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
		color: 000000;
		padding: 3px;
	}
	</style>
	<%}else{%>
	<link rel="stylesheet" href="../general.css">
	<%} %>
	</head>
    <title>Resumen de Estado de Cuenta</title>
	<body>
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10"><SPAN class="texto">
	<TR valign="top">
		<%--TD valign="top" colspan="3"><IMG src="<%= dirWeb + "plecaSuperior.gif" %>" width="770" height="38" alt=""></TD--%>
		<TD valign="top" colspan="3" height="38">
			<IMG src="<%= imagenesurl + "/logos/plecaSuperior.gif" %>" width="770" height="38" alt="">
		</TD>
	</TR>
		<TR><TD>
			<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
				<TR>
					<TD colspan="3" height="130">
						<IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>"  alt="">
					</TD>
                    <TD >&nbsp;</TD>
					<TD align="right"><IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt=""></TD>
                </TR>
                                <%if(((String)parametros.get("173")).equals("Si")){%>
                                <tr>
					<td class="texto" colspan="5" align="center" size="3"><b><%=objGrupo.getNombre()%></b></td>
				</tr>
                                <%}%>
                                <tr>
					<td class="texto" colspan="5" align="center" size="3"><b>RESUMEN ESTADO DE CUENTA GLOBAL</b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><SPAN class="texto">
						<B>N&uacute;mero de Empleados:</B></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><%=participantes%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><SPAN class="texto">
						<B>&nbsp;</B></td>
					<td width="26%" class="texto"><SPAN class="texto"></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><SPAN class="texto">
						<B>Nombre:</B></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><%=objGrupo.getNombre()%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></td>
					<%	if(request.getParameter("descarga")!=null){	%>
						<td width="26%" class="texto">
						<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>
						</td>
					<%} else {%>
					<td width="26%" class="texto">
						<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
						<INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
						<SCRIPT> <!--
							if (!document.layers) {
								document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadoDeCuentaParticipanteFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
							}//-->
						</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit">
						</form>
					</td>
					<%} %>
				</tr>
                                

				<tr>
					<td width="22%" class="texto">&nbsp;</td>
					<td width="23%" class="texto">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto">&nbsp;</td>
					<td width="26%" class="texto">&nbsp;</td>
				</tr>
				<% //Cuando es Fonac
				if(!((String)parametros.get("59")).equals("4"))
				{%>
				<tr>
				<%
                String ap1="Aportaci&oacute;n Empresa";
                String ap2="Aportaci&oacute;n Empleado";
                String ap3="Aportaci&oacute;n Voluntaria";
                String ap4="Aportaci&oacute;n Extraordinaria";
                String tipoArchivoAportacion = (String)parametros.get("59");
                if((((String) session.getAttribute("plan")).equals("3") & tipoArchivoAportacion.equals("3")) | ((String) session.getAttribute("plan")).equals("4")){
                  
                  parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

                  ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
                  ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
                  ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                  ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
                }
                 System.out.println("valoresReporte = " + valoresReporte);

				String text = "";
				String value = "";
				if(valoresReporte.charAt(0)=='1'){
					text = ap1;
					value = df.format(osmfa.apoEmpresa);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoEmpresa>0) movimientosExistentes+=ap1+":"+ df.format(osmfa.apoEmpresa)+", ";
				}
				%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
						<%if(valoresReporte.charAt(8)=='1'){%>
					<td width="26%" class="texto"><b>Pr&eacute;stamos</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.prestamo)%></td>
						<%}else{
								if(osmfa.prestamo>0) movimientosExistentes+="Pr&eacute;stamos:"+ df.format(osmfa.prestamo)+", ";
				  			}%>
				</tr>
                                
				<tr>
				<%if(valoresReporte.charAt(1)=='1'){
					text = "Inter&eacute;s "+ap1;
					value = df.format(osmfa.intApoEmpresa);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoEmpresa>0) movimientosExistentes+="Inter&eacute;s "+ap1+":"+ df.format(osmfa.intApoEmpresa)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(9)=='1'){%>
					<td width="26%" class="texto"><b>Inter&eacute;s sobre Pr&eacute;stamos</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.intPrestamo)%></td>
				<%}else{
					if(osmfa.intPrestamo>0) movimientosExistentes+="Inter&eacute;s sobre Pr&eacute;stamos:"+ df.format(osmfa.intPrestamo)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(2)=='1'){
					text = ap2;
					value = df.format(osmfa.apoEmpleado);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoEmpleado>0) movimientosExistentes+=ap2+":"+ df.format(osmfa.apoEmpleado)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(10)=='1'){%>
					<td width="26%" class="texto"><b>Comisi&oacute;n</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comision)%></td>
				<%}else{
					if(osmfa.comision>0) movimientosExistentes+="Comisi&oacute;n:"+ df.format(osmfa.comision)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(3)=='1'){
					text = "Inter&eacute;s "+ap2;
					value = df.format(osmfa.intApoEmpleado);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoEmpleado>0) movimientosExistentes+="Inter&eacute;s "+ap2+":"+ df.format(osmfa.intApoEmpleado)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(13)=='1'){%>
					<td width="26%" class="texto"><b>Recuperaci&oacute;n del Pr&eacute;stamo</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.getSaldoPrepago())%></td>
				<%}else{
					if(osmfa.getSaldoPrepago()>0) movimientosExistentes+="Recuperaci&oacute;n del Pr&eacute;stamo:"+ df.format(osmfa.getSaldoPrepago())+", ";
				  }%>
				</tr>                              
				<tr>
				<%if(valoresReporte.charAt(4)=='1'){
					text = ap3;
					value = df.format(osmfa.apoVoluntaria);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.apoVoluntaria>0) movimientosExistentes+=ap3+":"+ df.format(osmfa.apoVoluntaria)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(21)=='1'){%>
					<td width="26%" class="texto"><b>Intereses Recibidos Por Pr&eacute;stamos</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.intRecibidosPorPrestamo)%></td>
				<%}else{
					if(osmfa.intRecibidosPorPrestamo>0) movimientosExistentes+="Intereses Recibidos Por Pr&eacute;stamos:"+ df.format(osmfa.intRecibidosPorPrestamo)+", ";
				  }%>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(5)=='1'){
					text = "Inter&eacute;s "+ap3;
					value = df.format(osmfa.intApoVoluntaria);
				}else{
					text = "&nbsp;";
					value = "&nbsp;";
					if(osmfa.intApoVoluntaria>0) movimientosExistentes+="Inter&eacute;s "+ap3+":"+ df.format(osmfa.intApoVoluntaria)+", ";
				}%>
					<td width="22%" class="texto"><b><%=text%></b></td>
					<td width="23%" class="texto" align="right"><%=value%></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(26)=='1'){%>
					<td width="26%" class="texto"><b>Interés Recibido por Diferencia en Liquidación</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.intRecPorDifLiquidacion)%></td>
				<%}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
					<%if(valoresReporte.charAt(34)=='1'){%>
					<td width="26%" class="texto"><b>Prima Seguro de vida</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comisionSeguro)%></td>
                                        <%}else{%>
					<td width="26%" class="texto">&nbsp;</td>
					<td width="26%" class="texto" align="right">&nbsp;</td>
                                        <%}%>
				<%}%>
				</tr>
				<tr>
				<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
					<td width="22%" class="texto"><b>Aportación <%=(String)parametrosEtiquetas.get("1026")%></b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.aportacionExtraordinaria)%></td>
				<%}else{%>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}%>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(25)=='1'){%>
					<td width="26%" class="texto"><b>Total Prestamos</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.getSaldoPrestamos())%></td>
				<%}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
					<td width="26%" class="texto"><b>Comision por Depósito <%=(String)parametrosEtiquetas.get("1026")%></b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comisionDepositosExtr)%></td>
				<%}%>
				</tr>
				<tr>
				<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
					<td width="22%" class="texto"><b>Interes Aportación <%=(String)parametrosEtiquetas.get("1026")%></b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
				<%}else{%>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}%>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(16)=='1'){%>
					<td width="26%" class="texto"><b>Retiros</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.getSaldoRetiro())%></td>
				<%}else{
					if(osmfa.getSaldoRetiro()>0) movimientosExistentes+="Retiros:"+ df.format(osmfa.getSaldoRetiro())+", ";
				  }%>
				</tr>                                
				<%if(valoresReporte.charAt(39)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b>Comisiones por Retiros</b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comisionRetiro)%></td>
				</tr>
				<%}%>
				<%if(valoresReporte.charAt(37)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b><%=(String)parametros.get("206")%></b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comisionAdministracion)%></td>
				</tr>
				<%}%>
				<%if(valoresReporte.charAt(54)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b><%=(String)parametros.get("207")%></b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comision2)%></td>
				</tr>
				<%}%>
				<%if(valoresReporte.charAt(55)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b><%=(String)parametros.get("208")%></b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comision3)%></td>
				</tr>
				<%}%>
				<%if(valoresReporte.charAt(56)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b><%=(String)parametros.get("209")%></b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comision4)%></td>
				</tr>
				<%}%>
				<%if(valoresReporte.charAt(57)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b><%=(String)parametros.get("210")%></b></td>
					<td width="26%" class="texto" align="right"><%=df.format(osmfa.comision5)%></td>
				</tr>
				<%}%>
				<tr>
				<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}else{%>
					<td width="22%" class="texto"><b></b></td>
					<td width="23%" class="texto" align="right"></td>
				<%}%>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(19)=='1'){%>
					<td width="26%" class="texto"><b>Pago Excedido</b></td>
					<td width="26%" class="texto" align="right"><SPAN class="texto"><%=df.format(osmfa.pagoExcedido)%></td>
				<%}else{
					if(osmfa.pagoExcedido>0) movimientosExistentes+="Pago Excedido:"+ df.format(osmfa.pagoExcedido)+", ";
				  }%>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
				<%if(valoresReporte.charAt(20)=='1'){%>
					<td width="26%" class="texto"><b>Inter&eacute;s Pago Excedido</b></td>
					<td width="26%" class="texto" align="right"><SPAN class="texto"><%=df.format(osmfa.intPagoExcedido) %></td>
				<%}else{
					if(osmfa.intPagoExcedido>0) movimientosExistentes+="Inter&eacute;s Pago Excedido:"+ df.format(osmfa.intPagoExcedido)+", ";
				  }%>
				</tr>
                                
				<tr>
					<td width="22%" class="texto"><b>&nbsp;</b></td>
					<td width="23%" class="texto" align="right">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b>&nbsp;</b></td>
					<td width="26%" class="texto" align="right"><SPAN class="texto">&nbsp;</td>
				</tr>
				<tr>
				<%if(valoresReporte.charAt(6)=='1'){%>
					<td width="22%" class="texto"><b>Total de Aportaciones</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoAportaciones())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
				<%}else{
					if(osmfa.getSaldoAportaciones()>0) movimientosExistentes+="Total de Aportaciones:"+ df.format(osmfa.getSaldoAportaciones())+", ";
				  }%>
					<td width="26%" class="texto"><b>Saldo Disponible</b></td>
					<td width="26%" class="texto" align="right"><b><%=df.format(osmfa.getSaldo())%></b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Total de Intereses</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoIntereses())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b>Total de Liquidaciones</b></td>
					<td width="26%" class="texto" align="right"><b><%=df.format(saldoLiquidados)%></b></td>
				</tr>
                                
				<tr>
					<td width="22%" class="texto"><b>Saldo Total</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(osmfa.getSaldoFondo())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b>Saldo en Tr&aacute;nsito</b></td>
					<td width="26%" class="texto" align="right"><b><%=df.format(saldoTransito)%></b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b><%=(String)parametros.get("156")%></b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(cuentaVirtual)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b>Saldo con Cuentas Empresa<b></td>
					<td width="26%" class="texto" align="right"><b><%=df.format(osmfa.getSaldo() + cuentaVirtual + interesesPorRepartirAlFinalDeFondo + premioAlAhorro + fondoDeContingencia)%><b></td>
				</tr>                              
                <%if(((String)(parametros.get("153"))).equals("Si")){%>
                <tr>
					<td width="22%" class="texto"><b><%if(((String)tipoArchivoAportacion).equals("3")){%>Fondo de Contingencia<%}else{%>Cuenta Reserva<%}%></b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(fondoDeContingencia)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto"><b>&nbsp;<b></td>
					<td width="26%" class="texto" align="right"><b>&nbsp;<b></td>
				</tr>
                <%}%>
                <%if(((String)(parametros.get("72"))).equals("Si")){%>
                <tr>
                  <td width="22%" class="texto"><b>Intereses por repartir al final de Fondo</b></td>
                  <td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(interesesPorRepartirAlFinalDeFondo)%></b></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto">&nbsp;</td>
                </tr><%}%>

				<%
				if(valoresReporte.charAt(38)=='1'){%>
				<tr>
					<td width="22%" class="texto"><b>Premio al Ahorro</b></td>
					<td width="23%" class="texto" align="right"><SPAN class="texto"><b><%=df.format(premioAlAhorro+osmfa.premioAlAhorro)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto">&nbsp;</td>
					<td width="26%" class="texto">&nbsp;</td>
				</tr>
				<%}%>
                                
                                <%if(((String)(parametros.get("215"))).equals("Si")){%>
				<tr>
					<td width="22%" class="texto">&nbsp;</td>
					<td width="23%" class="texto">&nbsp;</td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="26%" class="texto" align="left"><B>Saldo disponible para préstamos<B></td>
                                        <td width="26%" class="texto" align="right"><B><%=df.format((osmfa.getSaldoAportaciones()*(Double.parseDouble((String)parametros.get("216"))/100))-osmfa.getSaldoNetoPrestamos())%><B></td>
				</tr>
                                
                                
				<%}%>
                                
                                
                                <%} //if cuando no es fonac
						else{	%>
				<tr>
					<td width="22%" class="texto"><b>Capitalizable Ejercicios Anteriores</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.aportacionExtraordinaria)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Retiros incidencias </b></td>
					<td width="36%" class="texto" align="right"><%="$0.00"%></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Capitalizable Ejercicio Actual</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.pagoExcedido)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto"><b>Liquidaciones</b></td>
					<td width="36%" class="texto" align="right"><%=df.format(saldoLiquidados)%></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Aportaci&oacute;n Trabajador</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.apoEmpresa)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Inter&eacute;s Aportaci&oacute;n Trabajador</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intApoEmpresa)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Aportaci&oacute;n Sindicato</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.apoEmpleado)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Inter&eacute;s Aportaci&oacute;n Sindicato</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intApoEmpleado)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Aportaci&oacute;n Gobierno Federal</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.apoVoluntaria)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="27%" class="texto"><b>Interés Aportación Gobierno Federal</b></td>
					<td width="23%" class="texto" align="right"><%=df.format(osmfa.intApoVoluntaria)%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Depositos incidencias</b></td>
					<td width="23%" class="texto" align="right"><%="$0.00"%></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto" colspan="2" style="border-top: 1px solid #000000" >&nbsp;</td>
					<td width="3%" class="texto" >&nbsp;</td>
					<td width="16%" class="texto" colspan="2" style="border-top: 1px solid #000000">&nbsp;</td>
				</tr>

				<tr>
					<td width="22%" class="texto"><b>Total Capitalizable</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.aportacionExtraordinaria+osmfa.pagoExcedido)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto" align="right"><b><%//=df.format(saldoLiquidados)%></b></td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Total de Aportaciones</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.apoEmpleado+osmfa.apoEmpresa+osmfa.apoVoluntaria)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Total de Interes</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.intApoEmpleado+osmfa.intApoEmpresa+osmfa.intApoVoluntaria)%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto" colspan="2" style="border-top: 1px solid #000000" >&nbsp;</td>
					<td width="3%" class="texto" >&nbsp;</td>
					<td width="16%" class="texto" colspan="2" >&nbsp;</td>
				</tr>
				<tr>
					<td width="22%" class="texto"><b>Saldo Total</b></td>
					<td width="23%" class="texto" align="right"><b><%=df.format(osmfa.getSaldo())%></b></td>
					<td width="3%" class="texto">&nbsp;</td>
					<td width="16%" class="texto">&nbsp;</td>
					<td width="36%" class="texto">&nbsp;</td>
				</tr>
                                
				<%}
                                if (((String)parametros.get("253")).equals("Si")){%>
                                <tr>
                                    <td colspan="5" align="center"><label><p>&nbsp;</p></label></td>
                                </tr>
                                <tr>
                                    <td colspan="5" align="center"><label><p>&nbsp;</p></label></td>                                  
                                </tr>
                                <tr> 
                                    <%
                                       double saldoAhorrado = osmfa.getSaldoAportaciones() - osmfa.getSaldoRetiro();
                                       EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
                                       ObjConstanteSistema constanteSistema = ejbParametros.obtenerConstanteSistema(9);
                                       double porcentajeLimite = (Double.parseDouble(constanteSistema.getValor())) / 100;
                                       double saldoDisponiblePrestar = ((saldoAhorrado * (porcentajeLimite) - osmfa.getSaldoNetoPrestamos()))>0?(saldoAhorrado * (porcentajeLimite) - osmfa.getSaldoNetoPrestamos()):0;
                                   %>
                                    <td colspan="5" bgcolor="#C9E0ED" class="Nota" align="center">
                                     <b>Saldo disponible para prestar: <%=df.format(saldoDisponiblePrestar)%></b>
                                    </td>
				</tr>
                                <%}%>
				</table>
</TD>
</TR>              
<% if(request.getParameter("descarga")==null){ %>
<tr>
	<TD>
	<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
	<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV></td>
		</tr>
		<tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel2" style ="display: block" align="center"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" class="texto">Imprimir</font></DIV></td>
		</tr>
	</table>
	</TD>
</TR>

<% } %>
</span></table>
</body>
</html>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 65, 1, objGrupo.getIdGrupo(), hi, (String) session.getAttribute("plan"));
}else{
	out.print("<script>window.close ();</script>");}
%>
