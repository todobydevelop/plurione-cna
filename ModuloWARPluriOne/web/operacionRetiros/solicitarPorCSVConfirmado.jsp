<%@ page contentType="text/html" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

  int erroresEnArchivo = 0;
    String nombreArchivo = request.getParameter("nombreArchivo");
    Vector participantesConRetiro=new Vector();
    HerramientasFormato hf= new HerramientasFormato();
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);

    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

    double [] saldo = new double[4]; //Empresa, Empleado, Pago excedido
    
    double  saldoEmpresa = 0.0, saldoEmpresaSel = 0.0,
            saldoEmpleado = 0.0, saldoEmpleadoSel = 0.0,
            saldoEmpleadoVol = 0.0, saldoEmpleadoVolSel = 0.0,
            saldoPagoExcedido = 0.0, saldoPagoExcedidoSel =0.0,
            saldoExtraordinarias = 0.0, saldoExtraordinariasSel = 0.0,
            saldoIntEmpresa = 0.0, saldoIntEmpresaSel = 0.0,
            saldoIntEmpleado = 0.0, saldoIntEmpleadoSel = 0.0,
            saldoIntEmpleadoVol = 0.0, saldoIntEmpleadoVolSel = 0.0,
            saldoIntPagoExcedido = 0.0, saldoIntPagoExcedidoSel = 0.0,
            saldoIntRecXPres = 0.0, saldoIntRecXPresSel = 0.0,
            saldoIntRecXLiq = 0.0, saldoIntRecXLiqSel = 0.0,
            saldoPremioAlAhorro = 0.0, saldoPremioAlAhorroSel = 0.0;
            

    if(nombreArchivo != null){
        if(!nombreArchivo.equals("")){
            participantesConRetiro = new sis.neg.NegRetiros().retiroPorCSV(objGrupo.getIdGrupo(),nombreArchivo,plan);
	}
    }

    HerramientasFecha herramientasFecha = new HerramientasFecha();
    String fecha = (String)request.getParameter("fecha");
    long fechaLong = HerramientasFecha.convierteCadenaCortaALongReal(fecha);
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
    }
    
    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    sis.ejb.EjbRetirosRemote err = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
    sis.neg.NegRetiros negRetiros = new NegRetiros();

    if(participantesConRetiro.size()<0){
%>
<jsp:forward page="../operacionRetiros/solicitarPorCSV.jsp"></jsp:forward>
<%}else{%>
<script src="../popcalendar.js"></script>
<script src="../utileriasRetiros.js"></script>
<script src="../ocultaComponentes.js"></script>

<script>

    var modificaciones = false;
    
    function existenModificaciones(txtField,valorInicial){
    
        if(modificaciones == false){
            if(txtField.value != valorInicial){
                document.all("modificacion").value = "true";
                modificaciones = true;
            }
        }
    }
</script>

<BR><BR>
<CENTER>
<form name="listaRetiros" method="post" action="../operacionRetiros/solicitaRetiro.jsp" >
<input type="hidden" name="tipoEnvio" value="porCSV"/>
<input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"/>
<input type="hidden" name="modificacion" value="false"/>

<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
	<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="9">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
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
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportación <%=(String)parametrosEtiquetas.get("1001")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportación <%=(String)parametrosEtiquetas.get("1002")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportación <%=(String)parametrosEtiquetas.get("1003")%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Motivo de Retiro de AU</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportación <%=(String)parametrosEtiquetas.get("1026")%></TD>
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
		
                <input type="hidden" name="numeroParticipantes" value="<%=participantesConRetiro.size()%>">
		<input type="hidden" name="fecha" value="<%=fecha%>">
		
                <%
		String parametro90=(String)parametros.get("90");
		String parametro89=(String)parametros.get("89");

		for(int i=0; i<participantesConRetiro.size(); i++){
                    ObjRetiro objRetiro = (ObjRetiro)(participantesConRetiro.elementAt(i));
                    ObjParticipante objParticipante = new ObjParticipante();
                    ObjValidaRetiro objValidaRetiro = new ObjValidaRetiro();
		
                    if(((String)parametros.get("82")).equals("idParticipante")){
                        objParticipante   = epr.buscaParticipante(Integer.parseInt(objRetiro.getClaveParticipante()));
                    }else{
                        objParticipante   = epr.buscaParticipantePorClave(objRetiro.getClaveParticipante(),objGrupo.getIdGrupo());
                    }
		
                    saldo = err.obtenSaldosEmpEmpl(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan);
		
                    if(parametro89.equals("1")){
                        objValidaRetiro = negRetiros.validaAnioCalendario(objGrupo.getIdGrupo(),objParticipante.getIdParticipante(),plan);
                    }else if(parametro89.equals("2")){
                        objValidaRetiro = negRetiros.validaMesCalendario(objParticipante.getIdParticipante(),fechaLong,objParticipante.getIdGrupo(),plan);
                    }else if(parametro89.equals("3")){
                        objValidaRetiro = negRetiros.validaDiasCalendario(objGrupo.getIdGrupo(),objParticipante.getIdParticipante(),plan,fechaLong);
                    }
                    %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
                        <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
			<%
			String estiloMensaje;
			if(objRetiro.getMontoE() > saldo[0]){
                            erroresEnArchivo++;
                            estiloMensaje="display: block";
			}else{
                            estiloMensaje = "display: none";}
			%>
		<%if(objValidaRetiro.montoEmpresa){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[0])%><br />
                        <input type="text" name="montoE<%=i%>" value="<%= objRetiro.getMontoE()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoE<%=i%>',<%=saldo[0]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoE()%>)">
			<div id="IDmontoE<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>						</TD>
		<%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font>
                    </TD>
		<%}%>

                    
                    
		<%if(objRetiro.getMontoP()>saldo[1]){
                    erroresEnArchivo++;
                    estiloMensaje="display: block";
                  }else{
                    estiloMensaje = "display: none";}%>
		
                    <%if(objValidaRetiro.montoEmpleado){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[1])%><br />
                        <input type="text" name="montoP<%=i%>" value="<%= objRetiro.getMontoP()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoP<%=i%>',<%=saldo[1]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoP()%>)">
			<div id="IDmontoP<%=i%>" style="<%=estiloMensaje%>"><br />
                            <font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font>
                        </div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objRetiro.getMontoPVol()>saldo[2]){
                        erroresEnArchivo++; estiloMensaje="display: block";}
                     else{
                        estiloMensaje = "display: none";}
                    %>
                    <%if(objValidaRetiro.montoEmpleadoVoluntaria){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[2])%><br />
                        <input type="text" name="montoPVol<%=i%>" value="<%= objRetiro.getMontoPVol()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoPVol<%=i%>',<%=saldo[2]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoPVol()%>)">
			<div id="IDmontoPVol<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
                    <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[4])%><br />
                        <select name="retiroUniversidad<%=i%>">
                            <option value="1" selected>Terminación Educación Media</option>
                            <option value="2">Inicio Educación Superior o Técnica</option>
                            <option value="3">Hijo cumple 18 años</option>
                            <option value="4">Fallecimiento de Hijo</option>
			</select>				</TD>
                    <%
                    if(objValidaRetiro.montoExtraordinaria){%>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoPExtr<%=i%>" value="<%= objRetiro.getMontoExtraordinaria()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoPExtr<%=i%>',<%=saldo[4]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoExtraordinaria()%>)"><div id="IDmontoPExtr<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div></TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoPExc){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[3])%><br />
                        <input type="text" name="montoPExc<%=i%>" value="<%= objRetiro.getMontoPExc()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoPExc<%=i%>',<%=saldo[3]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoPExc()%>)">
			<div id="IDmontoPExc<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoIntEmpresa){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[5])%><br />
                        <input type="text" name="montoIntEmpresa<%=i%>" value="<%=objRetiro.getMontoIntEmpresa()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoIntEmpresa<%=i%>',<%=saldo[5]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoIntEmpresa()%>)">
			<div id="IDmontoIntEmpresa<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoIntEmpleado){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[6])%><br />
                        <input type="text" name="montoIntEmpleado<%=i%>" value="<%=objRetiro.getMontoIntEmpleado()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoIntEmpleado<%=i%>',<%=saldo[6]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoIntEmpleado()%>)">
			<div id="IDmontoIntEmpleado<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoIntEmpleadoVol){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[7])%><br />
                        <input type="text" name="montoIntEmpleadoVol<%=i%>" value="<%=objRetiro.getMontoIntEmpleadoVol()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoIntEmpleadoVol<%=i%>',<%=saldo[7]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoIntEmpleadoVol()%>)">
			<div id="IDmontoIntEmpleadoVol<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoIntPagoExcedido){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[8])%><br />
                        <input type="text" name="montoIntPagoExcedido<%=i%>" value="<%=objRetiro.getMontoIntPagoExcedido()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoIntPagoExcedido<%=i%>',<%=saldo[8]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoIntPagoExcedido()%>)">
			<div id="IDmontoIntPagoExcedido<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoIntRecXPres){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[9])%><br />
                        <input type="text" name="montoIntRecXPres<%=i%>" value="<%=objRetiro.getMontoIntRecXPres()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoIntRecXPres<%=i%>',<%=saldo[9]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoIntRecXPres()%>)">
			<div id="IDmontoIntRecXPres<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoIntRecXLiq){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[10])%><br />
                        <input type="text" name="montoIntRecXLiq<%=i%>" value="<%=objRetiro.getMontoIntRecXLiq()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoIntRecXLiq<%=i%>',<%=saldo[10]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoIntRecXLiq()%>)">
			<div id="IDmontoIntRecXLiq<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
                    
                    <%if(objValidaRetiro.montoPremioAlAhorro){%>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista">M&aacute;x:<br /><%=df.format(saldo[11])%><br />
                        <input type="text" name="montoPremioAlAhorro<%=i%>" value="<%=objRetiro.getMontoPremioAlAhorro()%>" size="8" onKeypress="validaFlotantes(this)" onKeyUp="validaRetiro(this,'IDmontoPremioAlAhorro<%=i%>',<%=saldo[11]%>)" onBlur="existenModificaciones(this,<%= objRetiro.getMontoPremioAlAhorro()%>)">
			<div id="IDmontoPremioAlAhorro<%=i%>" style="<%=estiloMensaje%>"><br /><font color="#FF0000" size="1">El saldo no esta disponible para esta cantidad</font></div>
                    </TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><font color="#FF0000" size="1">Ya se ha solicitado el máximo número de retiros</font></TD>
                    <%}%>
                    
		</TR>

                <%
		saldoEmpresa            += saldo[0];
		saldoEmpleado           += saldo[1];
		saldoEmpleadoVol        += saldo[2];
		saldoPagoExcedido       += saldo[3];
                
                saldoExtraordinarias    += saldo[4];
                saldoIntEmpresa         += saldo[5];
                saldoIntEmpleado        += saldo[6];
                saldoIntEmpleadoVol     += saldo[7];
                saldoIntPagoExcedido    += saldo[8];
                saldoIntRecXPres        += saldo[9];
                saldoIntRecXLiq         += saldo[10];
                saldoPremioAlAhorro     += saldo[11];
                
                
		saldoEmpresaSel         += objRetiro.getMontoE();
		saldoEmpleadoSel        += objRetiro.getMontoP();
		saldoEmpleadoVolSel     += objRetiro.getMontoPVol();
		saldoPagoExcedidoSel    += objRetiro.getMontoPExc();
                
                saldoExtraordinariasSel += objRetiro.getMontoExtraordinaria();
                saldoIntEmpresaSel      += objRetiro.getMontoIntEmpresa();
                saldoIntEmpleadoSel     += objRetiro.getMontoIntEmpleado();
                saldoIntEmpleadoVolSel  += objRetiro.getMontoIntEmpleadoVol();
                saldoIntPagoExcedidoSel += objRetiro.getMontoIntPagoExcedido();
                saldoIntRecXPresSel     += objRetiro.getMontoIntRecXPres();
                saldoIntRecXLiqSel      += objRetiro.getMontoIntRecXLiq();
                saldoPremioAlAhorroSel  += objRetiro.getMontoPremioAlAhorro();
		}
		%>
            </TABLE>
            <br>
            <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif" name="enviar" <%if(erroresEnArchivo > 0) {%> <%}%>>
        </CENTER>
	<BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>