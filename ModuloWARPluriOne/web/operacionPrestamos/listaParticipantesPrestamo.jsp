<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;
        
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	String fechaPrestamo = request.getParameter("fechaPrestamo");
	long fecha = HerramientasFecha.convierteCadenaCortaALongReal(fechaPrestamo);
	String lista[] = request.getParameterValues("lista");
        
        Vector referenciasPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();

        
	if(lista!=null){

	NegPrestamos negPrestamos = new NegPrestamos();

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String tasa = (String) parametros.get("8");
        
	String comision = (String) parametros.get("9");
	boolean resultado = false;
	Hashtable validaPrestamo = new Hashtable();
	Vector idPartcicipantes = new Vector();
	Vector partcicipantes = new Vector();
	Vector validos = new Vector();
	Vector noValidos = new Vector();

	for (int i=0; i<lista.length; i++){
		idPartcicipantes.addElement(lista[i]);
	}
	partcicipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesSeleccionadaPorId(idPartcicipantes,objGrupo.getIdGrupo());

	validaPrestamo = negPrestamos.validaParticipantes(partcicipantes,objGrupo.getIdGrupo(),plan,fecha);
	validos = (Vector)validaPrestamo.get("validos");
	noValidos = (Vector)validaPrestamo.get("noValidos");

	String cadTipo = null;
	String encabezado="Tasa %";

	if(HerramientasStrings.contains(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))],"fija")){
		cadTipo=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))] + " - " + (String) parametros.get("49");
		if("Interés Diferente por Préstamo".equals((String) parametros.get("49"))) encabezado="Interés";
	}else{
		cadTipo=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))];
	}

	if(HerramientasStrings.contains(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))],"Monto por préstamo por anticipado"))
	encabezado="Monto Interes";
	if(lista==null){
	%>
	<jsp:forward page="../operacionPrestamos/listaParticipantes.jsp"></jsp:forward>
	<%}else{%>
<script language="javascript">
<!--
var error=0;
function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}
function enviaCronogramaLineal(id,nombre, monto, tasa, numeroDePagos, fecha,comision){
  cad="cronogramaLineal.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&monto="+monto.value+"&tasa="+tasa.value+"&numeroPagos="+numeroDePagos.value+"&fecha=<%=fecha%>"+"&comision=<%=comision%>";
  window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}
function enviaCronograma(id,nombre, monto, tasa, comision, numeroDePagos, formaDeDeposito,fecha){
  cad="cronogramas.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&monto="+monto.value+"&tasa="+tasa.value+"&comision="+comision.value+"&numeroPagos="+numeroDePagos.value+"&formaDeDeposito="+formaDeDeposito.value+"&fecha=<%=fecha%>";
  window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}

function enviaCronogramaAnticipado(id,nombre, monto, tasa, comision, numeroDePagos, formaDeDeposito,fecha){
  cad="cronogramasAnticipado.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&monto="+monto.value+"&tasa="+tasa.value+"&comision="+comision.value+"&numeroPagos="+numeroDePagos.value+"&formaDeDeposito="+formaDeDeposito.value+"&fecha=<%=fecha%>";
  window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}

function validaEnvio(){
if(error==0){
documet.listaPrestamos.submit();
}else{
alert("Verifique los campos");
return false;
}


}
function validaRetiro(retiro,id,saldo){
	try
	{
		var r =parseFloat(retiro.value);
		var num;
			//alert(id);
		 num=parseInt(id.substring(5,id.length));


		if(r > parseFloat(saldo)) //El retiro es mayor al saldo?
		{
			if(document.all.error[num]!=null){
			document.all.error[num].style.visibility="visible";
			error=error+1;
			}else{
			document.all.error.style.visibility="visible";
			error=error+1;
			}
			retiro.focus();//Pon el foco en el cuadro de texto
		}
		else //El retiro es menor al saldo?
		{
			if(document.all.error[num]!=null){
			document.all.error[num].style.visibility="hidden";
			}else{
			document.all.error.style.visibility="hidden";
			}

		}

	}catch(err){
		alert(err.description);
	}
}
-->
</script>
<BR><BR>
<CENTER>
<%
int colspan = 8;

if(((String)parametros.get("40")).equals("11")){
    colspan++;
}
if(Integer.parseInt((String)parametros.get("34")) == 8){
    colspan++;
}
%>
    
<form name="listaPrestamos" method="post" action="../operacionPrestamos/verificaListaParticipantesPrestamo.jsp">
<TABLE width="90%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS <%=cadTipo%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<%if(validos.size()>0){%>
			<TR>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="<%=colspan%>">Participantes V&aacute;lidos</TD>
			</TR>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">M&aacute;ximo a prestar</TD>
                                <%if(Integer.parseInt((String)parametros.get("34")) == 8){ //Tasa Lineal Global%>
                                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha del préstamo</TD>
                                <%}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=encabezado%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n %</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                                <%if(((String)parametros.get("40")).equals("11")){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                                <%}%>
                                <%
                                //Si no es la Calculadora Universal de Nielsen
                                if(!((String)parametros.get("40")).equals("8")){
                                    if ( NegConstantes.MecanicaIntereses.mecanicasIntereses[Integer.parseInt((String) parametros.get("34"))] instanceof NegConstantes.tasaSobreSaldosInsolutos | ((String) parametros.get("34")).equals("3")) {
                                        if(!((String) parametros.get("34")).equals("4")){
                                %>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tabla Amortización</TD>
				<%}}}%>
			</TR>
			<input type="hidden" name="fechaPrestamo" value="<%=fechaPrestamo%>">
			<input type="hidden" name="numeroParticipantes" value="<%=validos.size()%>">
			<input type="hidden" name="encabezado" value="<%=encabezado%>">
			<%	for (int i=0; i<validos.size(); i++){
					ObjParticipanteDescripcion objParticipanteDescripcion = (ObjParticipanteDescripcion)validos.elementAt(i);
					ObjParticipante objParticipante = objParticipanteDescripcion.getObjParticipante();
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
					<input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                                        <input type="hidden" name="idCuenta<%=i%>" value="<%=objParticipante.getIdCuenta()%>">
					<input type="hidden" name="montoMaximo<%=i%>" value="<%=objParticipanteDescripcion.getMonto()%>">
					<input type="hidden" name="nombre<%=i%>" value="<%=objParticipante.getNombre()%>">
					<% String parametroCantidadValida=(String)parametros.get("60");%>
					<%if(objParticipanteDescripcion.getMonto()<=0){%>
					<TD BGCOLOR="#6699FF" align="center" class="lista"><%=df.format(objParticipanteDescripcion.getMonto())%>
					<div class="campo" id="error" style="visibility:hidden"><font color="#FF0000">Monto menor a cero</font></div>
					</TD>

					<%}else{%>
					<TD BGCOLOR="#C9E0ED" align="center" class="lista">
					<br>
					<%=df.format(objParticipanteDescripcion.getMonto()) %>
					<div class="campo" id="error" style="visibility:hidden"><font color="#FF0000">Cantidad mayor al saldo</font></div>
					</TD>
					<%}%>
                                        
                                        <%if(Integer.parseInt((String)parametros.get("34")) == 8){ //Tasa Lineal Global%>
                                            <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fecha)%></TD>
                                        <%}%>
					<%if(parametroCantidadValida.equals("Si")){%>
					<TD BGCOLOR="#C9E0ED">
					<input type="text" name="monto<%=i%>" value="0" size="8" onKeypress="LP_data()"  onblur="validaRetiro(this,'monto<%=i%>','<%=objParticipanteDescripcion.getMonto()%>')" onkeyup="validaRetiro(this,'monto<%=i%>','<%=objParticipanteDescripcion.getMonto()%>')">
					</TD>
					<%}else{%>
					<TD BGCOLOR="#C9E0ED" align="center">
					<input type="text" name="monto<%=i%>" value="0" size="8" onKeypress="LP_data()">
					</TD>
					<%}%>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="tasa<%=i%>" value="<%=tasa%>" size="8" onKeypress="LP_data()" ></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="comision<%=i%>" value="<%=comision%>" size="8" onKeypress="LP_data()"></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><select size="1" name="numeroDePagos<%=i%>">
												<%for(int j=1; j<100; j++){%>
															<option value="<%=j%>"><%=j%></option>
															<%}%>
															<option value="Descontar a fin de fondo">Descontar a fin de fondo</option>
														 </select>

					</TD>
					<TD BGCOLOR="#C9E0ED" align="center"><select name="formaDeDeposito<%=i%>">
															<option value="DEPOSITO" selected>DEPOSITO</option>
															<option value="CHEQUE">CHEQUE</option>
														 </select></TD>
                                                                                                                 
                                        <%if(((String)parametros.get("40")).equals("11")){%>
                                            <TD BGCOLOR="#C9E0ED" align="center" class="lista">
                                            <select name="tipoPrestamo<%=i%>">
                                        <%  
                                            for(int h=0; h<referenciasPrestamos.size(); h++){
                                                ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)referenciasPrestamos.elementAt(h);
                                        %>
						<option value="<%=objTipoPrestamo.getId() %>"><%=objTipoPrestamo.getDescripcion()%></option>
                                        <%}%>
                                            </select>
                                            </TD>
                                        <%}else{%>
                                        <input type="hidden" name="tipoPrestamo" value="0" />
                                        <%}%>
					<% 
                                        //Si no es la Calculadora Universal de Nielsen
                                        if(!((String)parametros.get("40")).equals("8")){
                                            
                                            if(!((String) parametros.get("34")).equals("4")){
                                            
                                        if(NegConstantes.MecanicaIntereses.mecanicasIntereses[Integer.parseInt((String) parametros.get("34"))] instanceof NegConstantes.tasaSobreSaldosInsolutos | ((String) parametros.get("34")).equals("3")) {%>
					
                                        <%if(Integer.parseInt((String)parametros.get("34")) == 8){ //Tasa Lineal Global%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="enviaCronogramaLineal('<%=objParticipante.getIdParticipante()%>','<%=objParticipante.getNombre()%>',document.listaPrestamos.monto<%=i%>,document.listaPrestamos.tasa<%=i%>,document.listaPrestamos.numeroDePagos<%=i%>,'<%=fecha%>','<%=comision%>')">...</a></TD>
                                        <%}else{%>
                                            <%if(!(((String) parametros.get("34")).equals("3"))){%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="enviaCronograma('<%=objParticipante.getIdParticipante()%>','<%=objParticipante.getNombre()%>',document.listaPrestamos.monto<%=i%>,document.listaPrestamos.tasa<%=i%>,document.listaPrestamos.comision<%=i%>,document.listaPrestamos.numeroDePagos<%=i%>,document.listaPrestamos.formaDeDeposito<%=i%>,'<%=fecha%>')">...</a></TD>
                                            <%}else{%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="enviaCronogramaAnticipado('<%=objParticipante.getIdParticipante()%>','<%=objParticipante.getNombre()%>',document.listaPrestamos.monto<%=i%>,document.listaPrestamos.tasa<%=i%>,document.listaPrestamos.comision<%=i%>,document.listaPrestamos.numeroDePagos<%=i%>,document.listaPrestamos.formaDeDeposito<%=i%>,'<%=fecha%>')">...</a></TD>
                                            <%}
                                          }
                                        }}}
                                            %>
				</TR>
				<%}}
				if(noValidos.size()>0){
					%>
					<TR>
				<TD align="center" colspan="8">&nbsp;</TD>
					</TR>
					<TR>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="8">Participantes que no pueden solicitar pr&eacute;stamo.</TD>
					</TR>
					<TR>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Nombre Participante</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="6">Causa</TD>
					</TR>
					<%	for (int i=0; i<noValidos.size(); i++){
						ObjParticipanteDescripcion objParticipanteDescripcion = (ObjParticipanteDescripcion)noValidos.elementAt(i);
						ObjParticipante objParticipante = objParticipanteDescripcion.getObjParticipante();
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" colspan="2"><%=objParticipante.getNombre()%></TD>
					<TD BGCOLOR="#C9E0ED" align="center" colspan="6" class="lista"><%=objParticipanteDescripcion.getDescripcion()%></TD>
				</TR>
				<%}}%>
			</TABLE>
			<%if(validos.size()>0){%>
			<!--<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">-->
			<input type="image" src="../imagenes/botonEnviar.gif" onclick="return validaEnvio()"/>
				<%}%>
			<A HREF="../operacionPrestamos/listaParticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>


<%}}else{

Vector participantesPrestamo = (Vector)session.getAttribute("listaParticipantesPrestamo");
session.removeAttribute("listaParticipantesPrestamo");
if(participantesPrestamo!=null){
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

String cadTipo=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))] + " - " + (String) parametros.get("49");
String encabezado="Tasa %";
if("Interés Diferente por Préstamo".equals((String) parametros.get("49"))) encabezado="Interés";

%>
<script language="javascript">
<!--
function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}
function enviaCronograma(id,nombre, monto, tasa, comision, numeroDePagos, formaDeDeposito,fecha){
  cad="cronogramas.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&monto="+monto.value+"&tasa="+tasa.value+"&comision="+comision.value+"&numeroDePagos="+numeroDePagos.value+"&formaDeDeposito="+formaDeDeposito.value+"&fecha=<%=fecha%>";
  window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
}
-->
</script>
<%
String colspan = "9";

if(((String)parametros.get("40")).equals("11")){
    colspan = "10";
}
%>
<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/verificaListaParticipantesPrestamo.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS <%=cadTipo%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
                            <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="<%=colspan%>" >Participantes v&aacute;lidos</TD>
			</TR>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">M&aacute;ximo a prestar</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=encabezado%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n %</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                                <%if(((String)parametros.get("40")).equals("11")){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                                <%}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tabla Amortización</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Mensaje de Error</TD>
			</TR>
			<input type="hidden" name="fechaPrestamo" value="<%=fechaPrestamo%>">
			<input type="hidden" name="numeroParticipantes" value="<%=participantesPrestamo.size()%>">
			<input type="hidden" name="encabezado" value="<%=encabezado%>">
			<%
            double maximoTotal = 0;
            double montoTotal = 0;
            for (int i=0; i<participantesPrestamo.size(); i++){
					ObjValidaPrestamo objValidaPrestamo = (ObjValidaPrestamo)participantesPrestamo.elementAt(i);
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objValidaPrestamo.getNombre()%></TD>
					<input type="hidden" name="idParticipante<%=i%>" value="<%=objValidaPrestamo.getIdParticipante()%>">
					<input type="hidden" name="montoMaximo<%=i%>" value="<%=objValidaPrestamo.getMontoMaximo()%>">
					<input type="hidden" name="nombre<%=i%>" value="<%=objValidaPrestamo.getNombre()%>">
					<%if(Double.parseDouble(objValidaPrestamo.getMontoMaximo())<=0){%>
					<TD BGCOLOR="#6699FF" align="center" class="lista"><%=df.format(Double.parseDouble(objValidaPrestamo.getMontoMaximo())) %></TD>
					<%}else{%>
					<TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=df.format(Double.parseDouble(objValidaPrestamo.getMontoMaximo())) %></TD>
					<%}%>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="monto<%=i%>" value="<%=objValidaPrestamo.getMonto()%>" size="8" onKeypress="LP_data()" ></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="tasa<%=i%>" value="<%=objValidaPrestamo.getTasa()%>" size="8" onKeypress="LP_data()" ></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="comision<%=i%>" value="<%=objValidaPrestamo.getComision()%>" size="8" onKeypress="LP_data()"></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><select size="1" name="numeroDePagos<%=i%>">
						<option selected value="<%=objValidaPrestamo.getNumeroDePagos()%>"><%=objValidaPrestamo.getNumeroDePagos()%></option>
												<%for(int j=1; j<23; j++){%>
															<option value="<%=j%>"><%=j%></option>
													<%}%>
															<option value="Fin de fondo">Fin de fondo</option>
														 </select></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><select name="formaDeDeposito<%=i%>">
						<option selected><%=objValidaPrestamo.getFormaDeposito()%></option>
						<%if((objValidaPrestamo.getFormaDeposito()).equals("DEPOSITO")){%>
															<option value="CHEQUE">CHEQUE</option>
															<%}else{%>
															<option value="DEPOSITO">DEPOSITO</option>
															<%}%>
														 </select></TD>
                                        <%if(((String)parametros.get("40")).equals("11")){%>
                                            <TD BGCOLOR="#C9E0ED" align="center" class="lista">
                                            <select name="tipoPrestamo<%=i%>">
                                        <%  
                                            for(int h=0; h<referenciasPrestamos.size(); h++){
                                                ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)referenciasPrestamos.elementAt(h);
                                        %>
						<option value="<%=objTipoPrestamo.getId() %>"><%=objTipoPrestamo.getDescripcion()%></option>
                                        <%}%>
                                            </select>
                                            </TD>
                                        <%}else{%>
                                        <input type="hidden" name="tipoPrestamo" value="0" />
                                        <%}%>
					<TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="enviaCronograma('<%=objValidaPrestamo.getIdParticipante()%>','<%=objValidaPrestamo.getNombre()%>',document.listaPrestamos.monto<%=i%>,document.listaPrestamos.tasa<%=i%>,document.listaPrestamos.comision<%=i%>,document.listaPrestamos.numeroDePagos<%=i%>,document.listaPrestamos.formaDeDeposito<%=i%>,'<%=fecha%>')">...</a></TD>
					<TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=objValidaPrestamo.getMensaje()%></TD>
				</TR>
				<%
                maximoTotal+=Double.parseDouble(objValidaPrestamo.getMontoMaximo());
                montoTotal+=Double.parseDouble(objValidaPrestamo.getMonto());
                }%>
                <TR>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=df.format(maximoTotal)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=df.format(montoTotal)%></TD>
				</TR>
			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
				<A HREF="../operacionPrestamos/listaParticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
				<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}else{//No hay Vector participantesPrestamo%>
<jsp:forward page="../operacionPrestamos/listaParticipantes.jsp"></jsp:forward>
<%}
}%>
<%@ include file="../operacion/base.jsp" %>