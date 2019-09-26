<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    double [] saldo = new double[12]; //Saldos a retirar
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

    String lista[] = request.getParameterValues("lista");
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String fecha = (String)request.getParameter("fecha");
    long fechaLong = HerramientasFecha.convierteCadenaCortaALongReal(fecha);

    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
    }

    if(lista==null){
%>
<jsp:forward page="../operacionRetiros/listaParticipantes.jsp"></jsp:forward>
<%}else{%>
<script src= "../ocultaComponentes.js" ></script>
<script src="../popcalendar.js" ></script>
<script src="../utileriasRetiros.js"></script>

<BR><BR>
<CENTER>
<form name="listaRetiros" method="post" action="../operacionRetiros/solicitaRetiro.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="5">&nbsp;</TD>
		</TR>
		<input type="hidden" name="fecha" value="<%=fecha%>"/>
		<TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                    <%if(!((String)parametros.get("59")).equals("3")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Empresa</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Participante Voluntaria</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Excedido</TD>
                    
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Empresa</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Participante Voluntaria</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Pago Excedido</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Recibidos por Pr&eacute;stamos</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Recibidos por Liquidaci&oacute;n</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Premio al Ahorro</TD>
                    <%}else{%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportaci&oacute;n <%=(String)parametrosEtiquetas.get("1001")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportaci&oacute;n <%=(String)parametrosEtiquetas.get("1002")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportaci&oacute;n <%=(String)parametrosEtiquetas.get("1003")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Motivo de Retiro de AU</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportaci&oacute;n <%=(String)parametrosEtiquetas.get("1026")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Excedido</TD>
                    
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. <%=(String)parametrosEtiquetas.get("1001")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. <%=(String)parametrosEtiquetas.get("1002")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. <%=(String)parametrosEtiquetas.get("1003")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Pago Excedido</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Recibidos por Pr&eacute;stamos</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Recibidos por Liquidaci&oacute;n</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Int. Premio al Ahorro</TD>
                    <%}%>
                </TR>
                <input type="hidden" name="numeroParticipantes" value="<%=lista.length%>">
		
                <%
		String parametro90=(String)parametros.get("90");
		String parametro89=(String)parametros.get("89");
                
                sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
                sis.ejb.EjbRetirosRemote err = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
                NegRetiros negRetiros = new NegRetiros();
		
                for(int i=0; i<lista.length; i++){
                    ObjParticipante objParticipante = new ObjParticipante();
                    ObjValidaRetiro objValidaRetiro = new ObjValidaRetiro();
                    objParticipante = epr.buscaParticipante(Integer.parseInt(lista[i]));
                    saldo = err.obtenSaldosEmpEmpl(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan);
		
                    if(parametro89.equals("1")){
                        objValidaRetiro = negRetiros.validaAnioCalendario(objGrupo.getIdGrupo(),objParticipante.getIdParticipante(),(String) session.getAttribute("plan"));
                    }else if(parametro89.equals("2")){
                        objValidaRetiro = negRetiros.validaMesCalendario(objParticipante.getIdParticipante(),fechaLong,objParticipante.getIdGrupo(),(String) session.getAttribute("plan"));
                    }else if(parametro89.equals("3")){
                        objValidaRetiro = negRetiros.validaDiasCalendario(objGrupo.getIdGrupo(),objParticipante.getIdParticipante(),(String) session.getAttribute("plan"),fechaLong);
                    }
%>
            <TR>
                <TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
		<input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                
		<%if(objValidaRetiro.montoEmpresa){%>
                <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[0]%><br /><input type="text" name="montoE<%=i%>" value="<%=saldo[0]%>" size="8" onKeypress="validaFlotantes(this)"  onkeyup="validaRetiro(this,'IDmontoE<%=i%>',<%=saldo[0]%>)" onblur="validaRetiro(this,'IDmontoE<%=i%>',<%=saldo[0]%>)" ><div id="IDmontoE<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
                <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
		<%if(objValidaRetiro.montoEmpleado){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[1]%><br /><input type="text" name="montoP<%=i%>" value="<%=saldo[1]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoP<%=i%>',<%=saldo[1]%>)" onblur="validaRetiro(this,'IDmontoP<%=i%>',<%=saldo[1]%>)" ><div id="IDmontoP<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
		<%if(objValidaRetiro.montoEmpleadoVoluntaria){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[2]%><br /><input type="text" name="montoPVol<%=i%>" value="<%=saldo[2]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoPVol<%=i%>',<%=saldo[2]%>)" onblur="validaRetiro(this,'IDmontoPVol<%=i%>',<%=saldo[2]%>)" ><div id="IDmontoPVol<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
                <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
		<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                    <select name="retiroUniversidad<%=i%>">
                        <option value="1" selected>Terminaci&oacute;n Educaci&oacute;n Media</option>
                        <option value="2">Inicio Educaci&oacute;n Superior o T&eacute;cnica</option>
			<option value="3">Hijo cumple 18 a&ntilde;os</option>
			<option value="4">Fallecimiento de Hijo</option>
                    </select>
                </TD>
		<%if(objValidaRetiro.montoExtraordinaria){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[4]%><br />
		<input type="text" name="montoPExtr<%=i%>" value="<%=saldo[4]%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoPExtr<%=i%>',<%=saldo[4]%>)" onblur="validaRetiro(this,'IDmontoPExtr<%=i%>',<%=saldo[4]%>)" >
		<div id="IDmontoPExtr<%=i%>" style="display: none"><br />
		<font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
		</TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}}%>
		
                <%
		if(objValidaRetiro.montoPExc){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[3]%><br /><input type="text" name="montoPExc<%=i%>" value="<%=saldo[3]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoPExc<%=i%>',<%=saldo[3]%>)" onblur="validaRetiro(this,'IDmontoPExc<%=i%>',<%=saldo[3]%>)" ><div id="IDmontoPExc<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoIntEmpresa){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[5]%><br /><input type="text" name="montoIntEmpresa<%=i%>" value="<%=saldo[5]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoIntEmpresa<%=i%>',<%=saldo[5]%>)" onblur="validaRetiro(this,'IDmontoIntEmpresa<%=i%>',<%=saldo[5]%>)" ><div id="IDmontoIntEmpresa<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoIntEmpleado){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[6]%><br /><input type="text" name="montoIntEmpleado<%=i%>" value="<%=saldo[6]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoIntEmpleado<%=i%>',<%=saldo[6]%>)" onblur="validaRetiro(this,'IDmontoIntEmpleado<%=i%>',<%=saldo[6]%>)" ><div id="IDmontoIntEmpleado<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoIntEmpleadoVol){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[7]%><br /><input type="text" name="montoIntEmpleadoVol<%=i%>" value="<%=saldo[7]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoIntEmpleadoVol<%=i%>',<%=saldo[7]%>)" onblur="validaRetiro(this,'IDmontoIntEmpleadoVol<%=i%>',<%=saldo[7]%>)" ><div id="IDmontoIntEmpleadoVol<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoIntPagoExcedido){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[8]%><br /><input type="text" name="montoIntPagoExcedido<%=i%>" value="<%=saldo[8]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoIntPagoExcedido<%=i%>',<%=saldo[8]%>)" onblur="validaRetiro(this,'IDmontoIntPagoExcedido<%=i%>',<%=saldo[8]%>)" ><div id="IDmontoIntPagoExcedido<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoIntRecXPres){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[9]%><br /><input type="text" name="montoIntRecXPres<%=i%>" value="<%=saldo[9]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoIntRecXPres<%=i%>',<%=saldo[9]%>)" onblur="validaRetiro(this,'IDmontoIntRecXPres<%=i%>',<%=saldo[9]%>)" ><div id="IDmontoIntRecXPres<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoIntRecXLiq){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[10]%><br /><input type="text" name="montoIntRecXLiq<%=i%>" value="<%=saldo[10]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoIntRecXLiq<%=i%>',<%=saldo[10]%>)" onblur="validaRetiro(this,'IDmontoIntRecXLiq<%=i%>',<%=saldo[10]%>)" ><div id="IDmontoIntRecXLiq<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
                <%
		if(objValidaRetiro.montoPremioAlAhorro){%>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=saldo[11]%><br /><input type="text" name="montoPremioAlAhorro<%=i%>" value="<%=saldo[11]%>" size="8" onKeypress="validaFlotantes(this)" onkeyup="validaRetiro(this,'IDmontoPremioAlAhorro<%=i%>',<%=saldo[11]%>)" onblur="validaRetiro(this,'IDmontoPremioAlAhorro<%=i%>',<%=saldo[11]%>)" ><div id="IDmontoPremioAlAhorro<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
		<%}else{%>
		<TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el m&aacute;ximo n&uacute;mero de retiros</font></TD>
		<%}%>
                
            </TR>
            <%}%>
            </TABLE>
            <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif" name="enviar">
            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>