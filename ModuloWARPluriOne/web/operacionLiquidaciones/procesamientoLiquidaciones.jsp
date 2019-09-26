<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*, java.text.*" session="true" %>
<script src="../utilerias.js" ></script>
<SCRIPT LANGUAGE="JavaScript">
function validaFlotantes(txtField){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 45 || key > 57 || key == 47 ){//si no es numero o punto
		window.event.keyCode=0;//anula la entrada de texto.
	}
	if (key == 46) //Si es punto
	{
		punto = txtField.value.indexOf('.');//¿Hay otro punto?
		if (punto != -1) { //Si hay otro punto
			window.event.keyCode=0;//anula la entrada de texto.
		}
	}
}

function comparaValor(modificado,origen,monto,montoMod,interesMas,interesMasMod,sinInteres,difInt,intMasDif,InteresFijo,InteresMasFijo){
	var result=Number(origen.value)- Number(modificado.value);
	var difInteresFijo=(Number(InteresFijo.value)-Number(modificado.value));
	var intMod=Number(interesMas.value)- Number(interesMasMod.value);
	var difInteresMasFijo=(Number(InteresMasFijo.value)-Number(interesMasMod.value));

	intMasDif.value=difInteresMasFijo;

	if (roundTo(intMod,3)!=0.00) {
		interesMas.value=interesMasMod.value;
		montoMod.value=formatNumber(roundTo(Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value)),2),"$");
		monto.value=Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value));
		sumar();
	}


	difInt.value=roundTo(difInteresFijo,3);


		if (roundTo(result,3)==0.00) {
		sumar();
		}else{
		origen.value=modificado.value;
		montoMod.value=formatNumber(roundTo(Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value)),2),"$");
		monto.value=Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value));
		sumar();
		}

}

// Funciones para habilitar o deshabilitar los intereses
function habilitaInteres(opcion,indice,montoMod){
	if (opcion.options[opcion.selectedIndex].text=="No") {
		document.getElementById("interesMod".concat(indice)).value="0.00";
		document.getElementById("interes".concat(indice)).value="0.00";
		document.getElementById("interesMasMod".concat(indice)).value="0.00";
		document.getElementById("interesMas".concat(indice)).value="0.00";
		document.getElementById("interesMasDif".concat(indice)).value="0.00";
		document.getElementById("difInd".concat(indice)).value="0.00";
		document.getElementById(indice).value=document.getElementById("sinInteres".concat(indice)).value;
		montoMod.value=formatNumber(roundTo(Number(document.getElementById("sinInteres".concat(indice)).value),2),"$");
		document.getElementById("interesMod".concat(indice)).disabled =1;
		document.getElementById("interesMasMod".concat(indice)).disabled=1;
		sumar();
	}else{
		document.getElementById("interesMod".concat(indice)).value=document.getElementById("interesFijo".concat(indice)).value;
		document.getElementById("interesMasMod".concat(indice)).value=document.getElementById("interesMasFijo".concat(indice)).value;
		document.getElementById("interes".concat(indice)).value=document.getElementById("interesFijo".concat(indice)).value;
		document.getElementById("interesMas".concat(indice)).value=document.getElementById("interesMasFijo".concat(indice)).value;
		document.getElementById("interesMasDif".concat(indice)).value="0.00";
		document.getElementById("difInd".concat(indice)).value="0.00";
		document.getElementById(indice).value=Number(document.getElementById("sinInteres".concat(indice)).value)+ (Number(document.getElementById("interesFijo".concat(indice)).value) + Number(document.getElementById("interesMasFijo".concat(indice)).value));
		montoMod.value=formatNumber(roundTo(Number(document.getElementById("sinInteres".concat(indice)).value)+ (Number(document.getElementById("interesFijo".concat(indice)).value) + Number(document.getElementById("interesMasFijo".concat(indice)).value)),2),"$");
		document.getElementById("interesMod".concat(indice)).disabled =0;
		document.getElementById("interesMasMod".concat(indice)).disabled=0;
		sumar();


	}

}


function sumar(){
  var a, total = 0;
  var cajas=Number(document.forms["listaLiquidaciones"].cajas.value);
  interesAcumulados();
   for(a=0; a<cajas; a++){
         total += (parseFloat(document.getElementById(a).value));
   }
   document.getElementById("resultado").value = formatNumber(roundTo(total,2),"$");
}

function interesAcumulados(){
  var a, total = 0.00;
  var interesdif=0.00;
  var cajas=Number(document.forms["listaLiquidaciones"].cajas.value);
   for(a=0; a<cajas; a++){
   	   interesdif=(Number(document.getElementById("difInd".concat(a)).value))+(Number(document.getElementById("interesMasDif".concat(a)).value));
	     if(roundTo(interesdif,3)!=0.000){
			 total += (parseFloat(interesdif));
		 }
   }
   document.getElementById("interesAcumulado").value = roundTo(total,3);
}




// Funciones de utilerias.
// Fecha 02 de mayo de 2007
function roundTo(num,pow){
  if( isNaN( num ) )
  {
    num = 0;
  }
  num *= Math.pow(10,pow);
  num = (Math.round(num)/Math.pow(10,pow))+ "" ;
  if(num.indexOf(".") == -1)
    num += "." ;
  while(num.length - num.indexOf(".") - 1 < pow)
    num += "0" ;
  return num;
}

function formatNumber(num,prefix){
prefix = prefix || "";
num += "";
var splitStr = num.split(".");
var splitLeft = splitStr[0];
var splitRight = splitStr.length > 1 ? "." + splitStr[1] : "";
var regx = /(\d+)(\d{3})/;
while (regx.test(splitLeft)) {
splitLeft = splitLeft.replace(regx, "$1" + "," + "$2");
}
return prefix + splitLeft + splitRight;
}

function unformatNumber(num) {
return num.replace(/([^0-9\.\-])/g,"")*1;
}

function generaReporteFiniquitoIndividual(idParticipante,idUsuario,ran)
{
    var nombreGrupo = '<%= ((ObjGrupo)session.getAttribute("ObjGrupo")).getNombre() %>';
    var fechaSeleccionada=document.getElementById('fecha');

    javascript:window.open('pagPrevLiquidacion.jsp?nombreGrupo='+ nombreGrupo +'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
}

function checkSubmit() {
	document.getElementById("btsubmit").value = "Enviando...";
	document.getElementById("btsubmit").disabled = true;
	return true;
}


</SCRIPT>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	NumberFormat nfMod = NumberFormat.getNumberInstance(Locale.ENGLISH);
	NumberFormat nfInt = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	// para el monto a modificar
	DecimalFormat dfMod = (DecimalFormat) nfMod;
	dfMod.applyPattern("###########0.000");
	// para el monto a mostrar para el usuario
	DecimalFormat dfInt = (DecimalFormat) nfInt;
	dfInt.applyPattern("###########0.000");

	String fecha = request.getParameter("fecha");

	long fechaLiquidacion = (HerramientasFecha.convierteCadenaADate(fecha)).getTime();
	long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 2));

	HerramientasFecha herramientasFecha = new HerramientasFecha();
	String lista[] = request.getParameterValues("lista");

	double totalSaldo = 0.0, totalSaldoSinIntereses = 0.0,totalSaldoModificado=0.0;

	String text1 = "";

	if(lista==null){
%>

<jsp:forward page="../operacionLiquidaciones/liquidacion.jsp"></jsp:forward>
<%}else{%>
<script src="../popcalendar.js" ></script>
<BR><BR>
<CENTER>
<form name="listaLiquidaciones" method="POST" action="../operacionLiquidaciones/confirmaListaParticipantesLiquidaciones.jsp" onSubmit="return checkSubmit();">
<input type="hidden" id="interesAcumulado" name="interesAcumulado" value="0.00"/>
<input type="hidden" name="cajas" value="<%=lista.length%>"/>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LIQUIDACIONES (Confirmación de Liquidaciones)</B></TD></TR>
	<%if(((String)parametros.get("66")).equals("Si")){%>
	<TR><TD class="texto" bgcolor="#FF0000" ><font color="white"><strong>Nota: Se están descontando los intereses de préstamo.</strong></font></TD></TR>
	<%}%>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<input type="hidden" id="fecha" name="fecha" value="<%=fecha%>"/>
				<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto sin Intereses <%=parametros.get("25").equals("No")?"(seleccionado)":""%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto con Intereses <%=parametros.get("25").equals("Si")?"(seleccionado)":""%></TD>
				<%
//				if(parametros.get("25").equals("Si")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses por Prestamos</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto a liquidar</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de Liquidacion</TD>
				<%
//				if(((String)parametros.get("35")).equals("Si")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Cobrar Comisión</TD>
				<%
//				if(parametros.get("25").equals("Si")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Liquidar con Intereses</TD>  
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Previsualizar Estado de Cuenta</TD>
			</TR>
			<%
			for (int i=0; i<lista.length; i++)
            {
			ObjParticipante objParticipante = new ObjParticipante();
			objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(lista[i]));
			int idCuenta=-1;
			idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(),plan);
			ObjSaldosMovimientosFA ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipante(idCuenta);

		
if(((String)parametros.get("66")).equals("Si")& (fechaLiquidacion < fechaFinFondo)){
			ofa.intPrestamo = 0;
		}else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
			ofa.intPrestamo = 0;
		}
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
                    <input type="hidden" name="numeroParticipantes" value="<%=lista.length%>" />
                    <input type="hidden" name="idCuenta<%=i%>" value="<%=idCuenta%>" />
                    <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>" />
                    <input type="hidden" name="nombreParticipante<%=i%>" value="<%=objParticipante.getNombre()%>" />
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getSaldoSinIntereses())%></b></TD>
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getSaldo())%></b></TD>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                    <input id="interesFijo<%=i%>" type="hidden" name="interesFijo<%=i%>" value="<%=dfMod.format(ofa.getSaldoIntereses())%>" />
                    <input id="interes<%=i%>"     type="hidden" name="interes<%=i%>"     value="<%=dfMod.format(ofa.getSaldoIntereses())%>" />
                    <input id="sinInteres<%=i%>"  type="hidden" name="sinInteres<%=i%>"  value="<%=dfMod.format(ofa.getSaldoSinIntereses())%>" />
				<%if(!parametros.get("25").equals("No"))
                  {%>
                <input type="text" name="interesMod<%=i%>" onblur="sumar();" onchange="comparaValor(interesMod<%=i%>,interes<%=i%>,monto<%=i%>,montoMod<%=i%>,interesMas<%=i%>,interesMasMod<%=i%>,sinInteres<%=i%>,difInd<%=i%>,interesMasDif<%=i%>,interesFijo<%=i%>,interesMasFijo<%=i%>);" onkeypress="validaFlotantes(interesMod<%=i%>);" value="<%=dfInt.format(ofa.getSaldoIntereses())%>">
				<%}
                  else
                  {%>
				<input disabled="disabled" type="text" name="interesMod<%=i%>" onblur="sumar();" onchange="comparaValor(interesMod<%=i%>,interes<%=i%>,monto<%=i%>,montoMod<%=i%>,interesMas<%=i%>,interesMasMod<%=i%>,sinInteres<%=i%>,difInd<%=i%>,interesMasDif<%=i%>,interesFijo<%=i%>,interesMasFijo<%=i%>);" onkeypress="validaFlotantes(interesMod<%=i%>);" value="0.000">
				<%}%>
				<input id="difInd<%=i%>" type="hidden" name="difInd<%=i%>" value="0.00"/>
				</TD>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                    <input id="interesMasFijo<%=i%>" type="hidden" name="interesMasFijo<%=i%>" value="<%=dfMod.format(ofa.intRecibidosPorPrestamo)%>" />
                    <input id="interesMas<%=i%>"     type="hidden" name="interesMas<%=i%>" value="<%=dfMod.format(ofa.intRecibidosPorPrestamo)%>" />
                    <input                           type="hidden" name="intRecibidosPorPrestamo<%=i%>" value="<%=ofa.intRecibidosPorPrestamo%>"/>
				<%if(!parametros.get("25").equals("No")){%>
					<input id="interesMasMod<%=i%>" type="text" name="interesMasMod<%=i%>" onblur="sumar();" onchange="comparaValor(interesMod<%=i%>,interes<%=i%>,monto<%=i%>,montoMod<%=i%>,interesMas<%=i%>,interesMasMod<%=i%>,sinInteres<%=i%>,difInd<%=i%>,interesMasDif<%=i%>,interesFijo<%=i%>,interesMasFijo<%=i%>);" onkeypress="validaFlotantes(interesMasMod<%=i%>);" value="<%=dfInt.format(ofa.intRecibidosPorPrestamo)%>" />
				<%}else{%>
					<input id="interesMasMod<%=i%>" disabled="disabled" type="text" name="interesMasMod<%=i%>" onblur="sumar();" onchange="comparaValor(interesMod<%=i%>,interes<%=i%>,monto<%=i%>,montoMod<%=i%>,interesMas<%=i%>,interesMasMod<%=i%>,sinInteres<%=i%>,difInd<%=i%>,interesMasDif<%=i%>,interesFijo<%=i%>,interesMasFijo<%=i%>);" onkeypress="validaFlotantes(interesMasMod<%=i%>);" value="0.000" />
				<%}%>
				<input id="interesMasDif<%=i%>" type="hidden" name="interesMasDif<%=i%>" value="0.00"/>
				</TD>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<%
				if(parametros.get("25").equals("No")){%>
				<input  id="<%=i%>" type="hidden" name="monto<%=i%>" value="<%=dfMod.format(ofa.getSaldoSinIntereses())%>">
				<input readonly="readonly" type="text" name="montoMod<%=i%>" value="<%=df.format(ofa.getSaldoSinIntereses())%>">
				<%}else{%>
				<input id="<%=i%>" type="hidden" name="monto<%=i%>" value="<%=dfMod.format(ofa.getSaldo())%>">
				<input readonly="readonly" type="text" name="montoMod<%=i%>" value="<%=df.format(ofa.getSaldo())%>">
				</TD>
				<%}%>
				<%
				totalSaldo += ofa.getSaldo();
				totalSaldoSinIntereses += ofa.getSaldoSinIntereses();
				%>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">

				<input type="hidden" name="tipoArchivo" value="<%=(String)(parametros.get("59"))%>"/>

					<select name="tipoLiquidacion<%=i%>">
						<%if(((String)parametros.get("59")).equals("4")){%>
						<option value="3" selected>Normal</option>
						<option value="311"> Fallecimiento </option>
						<option value="301"> Baja en la entidad donde presta servicios </option>
						<option value="302"> Transferencia a otra entidad </option>
						<option value="303"> Renuncia al Plan </option>
						<option value="304"> Promoción a nivel mas alto </option>
						<option value="305"> Licencia sin goce de sueldo </option>
						<option value="306"> Enfermedad que cauce que el trabajador deje de percibir salario </option>
						<option value="307"> Incorporación al Plan de Retiro Voluntario </option>
						<option value="308"> Disolución o extinción de la entidad donde presta servicios el participante </option>
						<option value="309"> Incapacidad total y permanente </option>
						<%} else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
						<option value="3" selected>Normal</option>
						<option value="310"> Baja Voluntaria</option>
						<option value="313"> Baja Obligatoria </option>
						<option value="312"> Jubilación </option>
						<%} else {%>
						<option value="3" selected>Normal</option>
						<%}%>
					</select>
				</TD>
				<%
				//if(((String)parametros.get("35")).equals("Si")){%>
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<SELECT size="1" name="descontarComision<%=i%>">
					<OPTION selected><%=parametros.get("35")%></OPTION>
					<%if(((String)(parametros.get("35"))).equals("Si")){%>
					<OPTION>No</OPTION>
					<%}%>
					<%if(((String)(parametros.get("35"))).equals("No")){%>
					<OPTION>Si</OPTION>
					<%}%>
				</SELECT>
				</TD>

				<%
/*				if(((String)parametros.get("25")).equals("Si")){*/%>
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
					<SELECT size="1" name="liquidarConIntereses<%=i%>"  onchange="habilitaInteres(liquidarConIntereses<%=i%>,<%=i%>,montoMod<%=i%>)" >
						<OPTION selected><%=parametros.get("25")%></OPTION>
						<%if(((String)(parametros.get("25"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                    <a href="javascript:generaReporteFiniquitoIndividual(<%= objParticipante.getIdParticipante() %>, 1, <%= Math.random() %> )">Ver</a>
                </TD>
			</TR>
			<%}%>
				<TR>
					<TD CLASS="lista" align="center"><B>Total Liquidaciones</B></TD>
					<%if(parametros.get("25").equals("No")){%>
					<TD align="center"  CLASS="lista"><b><%=df.format(totalSaldoSinIntereses)%></b></TD>
					<td align="center"  CLASS="lista"></td>
					<TD align="center"  CLASS="lista"><b></b></TD>
					<TD align="center"  CLASS="lista"><b></b></TD>
					<td> <input readonly="readonly" type="text" name="resultado" id="resultado" value="<%=df.format(totalSaldoSinIntereses)%>"/> </td>
					<% }else{ %>
					<TD align="center"  CLASS="lista"></TD>
					<TD align="center"  CLASS="lista"><b><%=df.format(totalSaldo)%></b></TD>
					<td align="center"  CLASS="lista"></td>
					<td align="center"  CLASS="lista"></td>
					<td> <input readonly="readonly" type="text" name="resultado" id="resultado" value="<%=df.format(totalSaldo)%>"/> </td>
					<TD align="center"  CLASS="lista"><b></b></TD>
					<%}%>
				</TR>
			</TABLE>
                                <input type="submit" id="btsubmit" value="Aplicar" />
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
