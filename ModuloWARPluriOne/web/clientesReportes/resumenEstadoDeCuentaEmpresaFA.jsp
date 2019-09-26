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
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);

    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    String plan = "";

    if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
    else plan = (String)session.getAttribute("plan");

    if(request.getParameter("idGrupo")!=null){
        objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }

    if(objUsuario != null || objGrupo!= null){
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String valoresReporte  = (String)parametros.get("11");
	while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirInterno 		  = texto.getString("dirInterno");

	long parametroFechaFinDia=HerramientasFecha.obtenFinDia(HerramientasFecha.convierteCadenaALong((String)parametros.get("92")));
	long fechaSeleccionada =parametroFechaFinDia;
	String fechaBase=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
	String fechaEnCalendario 	= request.getParameter("fechaSeleccionada");

        if(fechaEnCalendario!=null) {
            if( HerramientasFecha.obtenFinDia(HerramientasFecha.convierteCadenaALong(fechaEnCalendario))<=parametroFechaFinDia){
                fechaSeleccionada =HerramientasFecha.obtenFinDia((HerramientasFecha.convierteCadenaALong(fechaEnCalendario)));
            }else{
                fechaSeleccionada=parametroFechaFinDia;
            }
	}
    sis.ejb.EjbParticipantesRemote ejbParticipantes         = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

                int numeroParticipantes = 0;
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
                numeroParticipantes = ejbParticipantes.obtenNumeroParticipantesDeSegmento(objGrupo.getIdGrupo(),plan,(String)session.getAttribute("PatronClasificacion"));
            }else{
                //numeroParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivos(objGrupo.getIdGrupo(), plan);
            numeroParticipantes = ejbParticipantes.numeroParticipantesActivosAFecha(objGrupo.getIdGrupo(), plan,fechaSeleccionada);
            }
        
	int participantes = 0;
        ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();

        //CUENTAS EMPRESA
        double cuentaVirtual = 0;
        double fondoDeContingencia = 0;
	double interesesPorRepartirAlFinalDeFondo = 0;
	double premioAlAhorro = 0, saldoLiquidados = 0, saldoTransito = 0;

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
            participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantesDeSegmento(objGrupo.getIdGrupo(),plan,(String)session.getAttribute("PatronClasificacion"));
            osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosSegReporte(objGrupo.getIdGrupo(),0,fechaSeleccionada,(String)session.getAttribute("PatronClasificacion"));

            saldoLiquidados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoLiquidadosReporteSeg(objGrupo.getIdGrupo(),1014,0,fechaSeleccionada,(String)session.getAttribute("PatronClasificacion"));
	    saldoTransito   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoTodosSeg(objGrupo.getIdGrupo(),1011,0,fechaSeleccionada,(String)session.getAttribute("PatronClasificacion"));

            }else{

            //participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenNumeroParticipantes(objGrupo.getIdGrupo(),plan);
            participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivosAFecha(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),fechaSeleccionada);

            osmfa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosReporte(objGrupo.getIdGrupo(),0,fechaSeleccionada);

            cuentaVirtual = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),1);
            fondoDeContingencia = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),4);
            interesesPorRepartirAlFinalDeFondo = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),2);
            premioAlAhorro = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);

            saldoLiquidados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoLiquidadosReporte(objGrupo.getIdGrupo(),1014,0,fechaSeleccionada);
	    saldoTransito   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoParcialGrupoPorPeriodoTodos(objGrupo.getIdGrupo(),1011,0,fechaSeleccionada);
        }


        String movimientosExistentes = "";

	String textoPlan = "";
        if(plan.equals("1")){
            textoPlan = "Fondos de Ahorro";
            if(((String)parametros.get("59")).equals("4")){
                textoPlan = "Fonac";
            }
	}else if(plan.equals("2"))textoPlan = "Pensiones";
         else if(plan.equals("3")){
            textoPlan = "Caja de Ahorro";
            if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
                textoPlan = "Caja de Ahorro Multiplan";
            }
	}else if(plan.equals("4")){
            textoPlan = "Plan Educacional";
	}

    Hashtable parametrosEtiquetas = null;

    String tituloSegmento = "";
    if(null != session.getAttribute("PatronClasificacion") & (objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)){
        tituloSegmento = " : " + new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerEtiquetaPatronSegmentacion(objGrupo.getIdGrupo(), objUsuario.getIdUsuario());
    }
%>
<html>
<head>
<script language="Javascript" type="">

function imprSelec(){
    document.getElementById("panel").style.display = "none";
    document.getElementById("panel2").style.display = "none";
    window.print();
}

function validaFecha(fecha){
    var toDay = new Date();
    var dia=toDay.getDate();
    var mes=toDay.getMonth()+1;
    var anio=toDay.getYear();
    toDay=dia +"/" + mes + "/" + anio;

    if(!Comparar_Fecha(fecha, toDay)){
        alert("La fecha no es valida");
	document.getElementById("fecha").value =document.getElementById("fechaBase").value;
	return false
    }else{
        document.estadoDeCuentaParticipanteFA.submit();
    };
}

function Comparar_Fecha(String1,String2){
    if (String1.substring(1,2)=="/") {
        String1="0"+String1
    }
    if (String1.substring(4,5)=="/"){
        String1=String1.substring(0,3)+"0"+String1.substring(3,9)
    }
    if (String2.substring(1,2)=="/") {
        String2="0"+String2
    }
    if (String2.substring(4,5)=="/"){
	String2=String2.substring(0,3)+"0"+String2.substring(3,9)
    }

    dia1=String1.substring(0,2);
    mes1=String1.substring(3,5);
    anyo1=String1.substring(6,10);
    dia2=String2.substring(0,2);
    mes2=String2.substring(3,5);
    anyo2=String2.substring(6,10);

    if(dia1 == "08")
        dia1 = "8";
    if(dia1 == '09')
        dia1 = "9";
    if(mes1 == "08")
        mes1 = "8";
    if(mes1 == "09")
        mes1 = "9";
    if(dia2 == "08")
        dia2 = "8";
    if(dia2 == '09')
        dia2 = "9";
    if(mes2 == "08")
        mes2 = "8";
    if(mes2 == "09")
	mes2 = "9";

    dia1=parseInt(dia1);
    dia2=parseInt(dia2);
    mes1=parseInt(mes1);
    mes2=parseInt(mes2);
    anyo1=parseInt(anyo1);
    anyo2=parseInt(anyo2);

    if(anyo1>anyo2){
        return false;
    }

    if((anyo1==anyo2) && (mes1>mes2)){
        return false;
    }
    if((anyo1==anyo2) && (mes1==mes2) && (dia1>dia2)){
        return false;
    }
    return true;
}
</script>
<script src="../popcalendar.js" ></script>
<%if(request.getParameter("descarga")!=null){%>
<style type="text/css">
.texto{
    font-size : 10px;
    font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
    color: 000000;
    padding: 3px;
}
</style>
<%}else{%>
<link rel="stylesheet" href="../general.css">
<%}%>
<title>Resumen Estado de Cuenta</title>
</head>
<body>
<TABLE width="90%" border="0" cellspacing="0" cellpadding="10" align="center"><SPAN class="texto">
    <TR valign="top">
        <TD valign="top" colspan="5" height="38">
            <IMG src="<%=imagenesurl+"/logos/plecaSuperior.gif"%>" width="770" height="38" alt="">
	</TD>
    </TR>
    <TR>
        <TD>
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
                <TR>
                    <TD colspan="3" height="130" width="370">
                        <IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>"  alt="">
                    </TD>
                    <TD align="right"  colspan="2">
                        <IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt="">
                    </TD>
		</TR>
		<tr>
                    <td class="texto" colspan="5" align="center" size="3"><b><%if(((String)parametros.get("173")).equals("Si")){%><%=objGrupo.getNombre()%><%=tituloSegmento%><%}%><br/>RESUMEN ESTADO DE CUENTA GLOBAL</b> </td>
		</tr>
		<tr>
                    <td width="22%" class="texto"><SPAN class="texto"><B>N&uacute;mero de Empleados:</B></td>
                    <td width="23%" class="texto" align="right"><SPAN class="texto"><%=numeroParticipantes%></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto"><SPAN class="texto"><B>&nbsp;</B></td>
                    <td width="26%" class="texto"><SPAN class="texto"></td>
		</tr>
		<tr>
                    <td width="22%" class="texto"><SPAN class="texto"><B>Nombre:</B></td>
                    <td width="23%" class="texto" align="right"><SPAN class="texto"><%=objGrupo.getNombre()%></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto"><B>Fecha de actualizaci&oacute;n:</B></td>
                    <%if(request.getParameter("descarga")!=null){%>
                    <td width="26%" class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%></td>
                    <%}else{%>
                    <td width="36%" class="texto">
                        <form name="estadoDeCuentaParticipanteFA" action="" method="POST">
                            <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada">
                                <SCRIPT type="text/javascript"> <!--
                                    if(!document.layers){
                                        document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, estadoDeCuentaParticipanteFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                    }//-->
				</SCRIPT>&nbsp;&nbsp;<input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onClick="submit">
			</form>
                    </td>
                    <%}%>
		</tr>
		<tr>
                    <td width="22%" class="texto">&nbsp;</td>
                    <td width="23%" class="texto">&nbsp;</td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto">&nbsp;</td>
		</tr>
		<%//Cuando es Fonac
		if(!((String)parametros.get("59")).equals("4")){%>
		<tr>
                    <%
                    String ap1="Aportaci&oacute;n Empresa";
                    String ap2="Aportaci&oacute;n Empleado";
                    String ap3="Aportaci&oacute;n Voluntaria";
                    String ap4="Aportaci&oacute;n Extraordinaria";
                    String tipoArchivoAportacion = (String)parametros.get("59");
                    
                    if((((String) request.getParameter("plan")).equals("3") & tipoArchivoAportacion.equals("3")) | ((String) request.getParameter("plan")).equals("4")){
                        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

			ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
			ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
			ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                        ap4=ap4.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
                    }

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
                    <td width="22%" class="texto"><b><%=ap4%></b></td>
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
                    <td width="22%" class="texto"><b>Interés <%=ap4%></b></td>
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
		<%if(valoresReporte.charAt(39)=='1'){%>
		<tr>
                    <td width="22%" class="texto"><b></b></td>
                    <td width="23%" class="texto" align="right"></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="26%" class="texto"><b>Comisiones por Retiros</b></td>
                    <td width="26%" class="texto" align="right"><%=df.format(osmfa.comisionRetiro)%></td>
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
               </tr>
               <%}%>
                <%if(valoresReporte.charAt(38)=='1'){ %>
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
                
                <%} /*if cuando no es fonac*/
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
                    <td width="27%" class="texto"><b>Aportaci&oacute;n Gobierno Federal</b></td>
                    <td width="23%" class="texto" align="right"><%=df.format(osmfa.apoVoluntaria)%></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="16%" class="texto">&nbsp;</td>
                    <td width="36%" class="texto">&nbsp;</td>
		</tr>
		<tr>
                    <td width="22%" class="texto"><b>Interés Aportación Gobierno Federal</b></td>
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
                    <td width="16%" class="texto" colspan="2" style="border-top: 1px solid #000000" >&nbsp;</td>
		</tr>
		<tr>
                    <td width="22%" class="texto"><b>Total Capitalizable</b></td>
                    <td width="23%" class="texto" align="right"><b><%=df.format(osmfa.aportacionExtraordinaria+osmfa.pagoExcedido)%></b></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="16%" class="texto">&nbsp;</td>
                    <td width="36%" class="texto" align="right"><b><%/*=df.format(saldoLiquidados)*/%></b></td>
		</tr>
		<tr>
                    <td width="22%" class="texto"><b>Total de Aportaciones</b></td>
                    <td width="23%" class="texto" align="right"><b><%=df.format(osmfa.apoEmpleado+osmfa.apoEmpresa+osmfa.apoVoluntaria)%></b></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="16%" class="texto">&nbsp;</td>
                    <td width="36%" class="texto">&nbsp;</td>
		</tr>
		<tr>
                    <td width="22%" class="texto"><b>Total de Intereses</b></td>
                    <td width="23%" class="texto" align="right"><b><%=df.format(osmfa.intApoEmpleado+osmfa.intApoEmpresa+osmfa.intApoVoluntaria)%></b></td>
                    <td width="3%" class="texto">&nbsp;</td>
                    <td width="16%" class="texto">&nbsp;</td>
                    <td width="36%" class="texto">&nbsp;</td>
		</tr>
		<tr>
                    <td width="22%" class="texto" colspan="2"  style="border-top: 1px solid #000000" >&nbsp;</td>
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
    <%if(request.getParameter("descarga")==null){%>
    <TR>
        <TD>
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
                <tr>
			<td width="22%" class="texto">&nbsp;</td>
			<td width="23%" class="texto">&nbsp;</td>
			<td width="3%" class="texto">&nbsp;</td>
			<td width="43%" class="texto">&nbsp;</td>
			<td width="9%" class="texto"><DIV id="panel" style ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();"></DIV></td>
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
    <%}%>
</body>
</body>
</html>
<%}%>
