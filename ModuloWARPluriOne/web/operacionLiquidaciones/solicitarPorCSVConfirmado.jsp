<%@ page contentType="text/html" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*" session="true" %>
<script language="Javascript">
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

function comparaValor(modificado,origen,monto,montoMod,interesMas,interesMasMod,sinInteres,difInt,intMasDif,InteresFijo,InteresMasFijo,opc){
	var result=Number(origen.value)- Number(modificado.value);
	var difInteresFijo=(Number(InteresFijo.value)-Number(modificado.value));
	var intMod=Number(interesMas.value)- Number(interesMasMod.value);
	var difInteresMasFijo=(Number(InteresMasFijo.value)-Number(interesMasMod.value));

	intMasDif.value=difInteresMasFijo;

	if (roundTo(intMod,3)!=0.00) {
		interesMas.value=interesMasMod.value;
		montoMod.value=formatNumber(roundTo(Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value)),2),"$");
		monto.value=Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value));
		if (opc==1){
		sumar();
		}
		if (opc==0){
		sumarSI();
		}
	}


	difInt.value=roundTo(difInteresFijo,3);

		if (roundTo(result,3)==0.00) {
			if (opc==1){ sumar(); }
			if (opc==0){ sumarSI();	}
		}else{
		origen.value=modificado.value;
		montoMod.value=formatNumber(roundTo(Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value)),2),"$");
		monto.value=Number(sinInteres.value)+ (Number(modificado.value) + Number(interesMas.value));
			if (opc==1){ sumar(); }
			if (opc==0){ sumarSI();	}
		}

}

// Funciones para habilitar o deshabilitar los intereses
function habilitaInteres(opcion,indice,montoMod){
	if (opcion.options[opcion.selectedIndex].value=="0") {
		document.getElementById("interesModCI".concat(indice)).value="0.00";
		document.getElementById("interesCI".concat(indice)).value="0.00";
		document.getElementById("interesMasModCI".concat(indice)).value="0.00";
		document.getElementById("interesMasCI".concat(indice)).value="0.00";
		document.getElementById("interesMasDifCI".concat(indice)).value="0.00";
		document.getElementById("difIndCI".concat(indice)).value="0.00";
		document.getElementById("CI".concat(indice)).value=document.getElementById("sinInteresCI".concat(indice)).value;
		montoMod.value=formatNumber(roundTo(Number(document.getElementById("sinInteresCI".concat(indice)).value),2),"$");
		document.getElementById("interesModCI".concat(indice)).disabled =1;
		document.getElementById("interesMasModCI".concat(indice)).disabled=1;
		sumar();
	}else{
		document.getElementById("interesModCI".concat(indice)).value=document.getElementById("interesFijoCI".concat(indice)).value;
		document.getElementById("interesMasModCI".concat(indice)).value=document.getElementById("interesMasFijoCI".concat(indice)).value;
		document.getElementById("interesCI".concat(indice)).value=document.getElementById("interesFijoCI".concat(indice)).value;
		document.getElementById("interesMasCI".concat(indice)).value=document.getElementById("interesMasFijoCI".concat(indice)).value;
		document.getElementById("interesMasDifCI".concat(indice)).value="0.00";
		document.getElementById("difIndCI".concat(indice)).value="0.00";
		document.getElementById("CI".concat(indice)).value=Number(document.getElementById("sinInteresCI".concat(indice)).value)+ (Number(document.getElementById("interesFijoCI".concat(indice)).value) + Number(document.getElementById("interesMasFijoCI".concat(indice)).value));
		montoMod.value=formatNumber(roundTo(Number(document.getElementById("sinInteresCI".concat(indice)).value)+ (Number(document.getElementById("interesFijoCI".concat(indice)).value) + Number(document.getElementById("interesMasFijoCI".concat(indice)).value)),2),"$");
		document.getElementById("interesModCI".concat(indice)).disabled =0;
		document.getElementById("interesMasModCI".concat(indice)).disabled=0;
		sumar();


	}

}

function habilitaInteresSI(opcion,indice,montoMod){
	if (opcion.options[opcion.selectedIndex].value=="0") {
		document.getElementById("interesModSI".concat(indice)).value="0.00";
		document.getElementById("interesSI".concat(indice)).value="0.00";
		document.getElementById("interesMasModSI".concat(indice)).value="0.00";
		document.getElementById("interesMasSI".concat(indice)).value="0.00";
		document.getElementById("interesMasDifSI".concat(indice)).value="0.00";
		document.getElementById("difIndSI".concat(indice)).value="0.00";
		document.getElementById("SI".concat(indice)).value=document.getElementById("sinInteresSI".concat(indice)).value;
		montoMod.value=formatNumber(roundTo(Number(document.getElementById("sinInteresSI".concat(indice)).value),2),"$");
		document.getElementById("interesModSI".concat(indice)).disabled =1;
		document.getElementById("interesMasModSI".concat(indice)).disabled=1;
		sumarSI();
	}else{
		document.getElementById("interesModSI".concat(indice)).value=document.getElementById("interesFijoSI".concat(indice)).value;
		document.getElementById("interesMasModSI".concat(indice)).value=document.getElementById("interesMasFijoSI".concat(indice)).value;
		document.getElementById("interesSI".concat(indice)).value=document.getElementById("interesFijoSI".concat(indice)).value;
		document.getElementById("interesMasSI".concat(indice)).value=document.getElementById("interesMasFijoSI".concat(indice)).value;
		document.getElementById("interesMasDifSI".concat(indice)).value="0.00";
		document.getElementById("difIndSI".concat(indice)).value="0.00";
		document.getElementById("SI".concat(indice)).value=Number(document.getElementById("sinInteresSI".concat(indice)).value)+ (Number(document.getElementById("interesFijoSI".concat(indice)).value) + Number(document.getElementById("interesMasFijoSI".concat(indice)).value));
		montoMod.value=formatNumber(roundTo(Number(document.getElementById("sinInteresSI".concat(indice)).value)+ (Number(document.getElementById("interesFijoSI".concat(indice)).value) + Number(document.getElementById("interesMasFijoSI".concat(indice)).value)),2),"$");
		document.getElementById("interesModSI".concat(indice)).disabled =0;
		document.getElementById("interesMasModSI".concat(indice)).disabled=0;
		sumarSI();
}

}
function sumar(){
  var a, total = 0;
  var cajas=Number(document.forms["listaLiquidaciones"].cajasCI.value);
  interesAcumulados();
   for(a=0; a<cajas; a++){
         total += (parseFloat(document.getElementById("CI".concat(a)).value));
   }
   document.getElementById("resultadoCI").value = formatNumber(roundTo(total,2),"$");
}

function interesAcumulados(){
  var a, total = 0.00;
  var interesdif=0.00;
  var cajas=Number(document.forms["listaLiquidaciones"].cajasCI.value);
   for(a=0; a<cajas; a++){
   	   interesdif=(Number(document.getElementById("difIndCI".concat(a)).value))+(Number(document.getElementById("interesMasDifCI".concat(a)).value));
	     if(roundTo(interesdif,3)!=0.000){
			 total += (parseFloat(interesdif));
		 }
   }
   document.getElementById("interesAcumuladoCI").value = roundTo(total,3);
}

function sumarSI(){
  var a, total = 0;
  var cajas=Number(document.forms["listaLiquidaciones"].cajasSI.value);
  interesAcumulados();
   for(a=0; a<cajas; a++){
         total += (parseFloat(document.getElementById("SI".concat(a)).value));
   }
   document.getElementById("resultadoSI").value = formatNumber(roundTo(total,2),"$");
}

function interesAcumuladosSI(){
  var a, total = 0.00;
  var interesdif=0.00;
  var cajas=Number(document.forms["listaLiquidaciones"].cajasSI.value);
   for(a=0; a<cajas; a++){
   	   interesdif=(Number(document.getElementById("difIndSI".concat(a)).value))+(Number(document.getElementById("interesMasDifSI".concat(a)).value));
	     if(roundTo(interesdif,3)!=0.000){
			 total += (parseFloat(interesdif));
		 }
   }
   document.getElementById("interesAcumuladoSI").value = roundTo(total,3);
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
    var fechaSeleccionada=document.getElementById('fechaAportacion');

    javascript:window.open('pagPrevLiquidacion.jsp?nombreGrupo='+ nombreGrupo +'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
}

</script>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%


	String rutaArchivosLiquidaciones =  ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosLiquidaciones");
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


	double montoCI = 0.0, montoSI = 0.0, montoCIFinal = 0.0, montoSIFinal = 0.0;
	String fechaAportacion = request.getParameter("fecha");




	HerramientasFormato hf					=	new HerramientasFormato();
	Hashtable parametros 					=	new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String nombreArchivo					=	request.getParameter("nombreArchivo");

	Hashtable participantesConLiquidacion = (Hashtable)session.getAttribute("ArchivoLiquidaciones");
	Vector conIntereses 					=	(Vector)participantesConLiquidacion.get("conIntereses");
	String numeroEmpleado					=	(String)parametros.get("82"); //Selene21-05-07
	Vector sinIntereses						=	(Vector)participantesConLiquidacion.get("sinIntereses");
	session.removeAttribute("ArchivoLiquidaciones");


	String [][] bajaFonac = {{"3","Normal"},
	{"301","Baja en la entidad donde presta servicios"},
	{"302","Transferencia a otra entidad"},
	{"303"," Renuncia al Plan"},
	{"304","Promoción a nivel mas alto"},
	{"305","Licencia sin goce de sueldo"},
	{"306","Enfermedad que cauce que el trabajador deje de pecibir salario"},
	{"307","Incorporación al Plan de Retiro Voluntario"},
	{"308","Disolución o extinción de la entidad donde presta servicios el participante"},
	{"309","Incapacidad total y permanente"},
	{"311","Fallecimiento"}};

	String[][] bajaMultiplan ={{"3","Normal"},
	{"310","Baja Voluntaria"},
	{"312","Jubilación"},
	{"313","Baja Obligatoria"}};

	String [][] banderaIteres={{"0","Sin Intereses"},{"1","Con Intereses"}};

	boolean buscaParticipantePorClave = numeroEmpleado.equals("claveParticipante"); //Selene21-05-07

	HerramientasFecha herramientasFecha		=	new HerramientasFecha();
	int idCuenta	=	-1;

if(conIntereses.size()<0 || sinIntereses.size()<0){
%>
<jsp:forward page="../operacionRetiros/solicitarPorCSV.jsp"></jsp:forward>
<%}else{%>
<script src="../popcalendar.js" ></script>

<BR><BR>
<CENTER>
<form name="listaLiquidaciones" method="post" action="../operacionLiquidaciones/confirmaListaParticipantesLiquidaciones2.jsp">
<%--<input type="hidden" name="nombreArchivo" value="<%=rutaArchivosLiquidaciones+nombreArchivo%>"/>--%>

<input type="hidden" id="interesAcumuladoCI" name="interesAcumuladoCI" value="0.00"/>
<input type="hidden" name="cajasCI" value="<%=conIntereses.size()%>"/>

<input type="hidden" id="interesAcumuladoSI" name="interesAcumuladoSI" value="0.00"/>
<input type="hidden" name="cajasSI" value="<%=sinIntereses.size()%>"/>
<TABLE width="80%" BGCOLOR="#0089CF">
<input type="hidden" id="fechaAportacion" name="fechaAportacion" value="<%=fechaAportacion%>">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LIQUIDACIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<input type="hidden" name="participantesCI" value="<%=conIntereses.size()%>">
			<input type="hidden" name="participantesSI" value="<%=sinIntereses.size()%>">
			<%if(conIntereses.size()>0){%>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto con Intereses (seleccionado)</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Archivo Con Intereses</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses por Prestamos</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto a liquidar</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de Liquidación</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de Liquidación</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Cobro de comisión</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Previsualizar Estado de Cuenta</TD>
			</TR>

			<%	for (int i=0; i<conIntereses.size(); i++){

				ObjLiquidacion objLiquidacion = (ObjLiquidacion)(conIntereses.elementAt(i));
				ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(objGrupo.getIdGrupo(), objLiquidacion.getClaveParticipante(), buscaParticipantePorClave); //Selene21-05-07
				idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(),plan);
				ObjSaldosMovimientosFA ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipante(idCuenta);
				%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
					<input type="hidden" name="idParticipanteCI<%=i%>" value="<%=objLiquidacion.getClaveParticipante()%>">
					<input type="hidden" name="idCuentaCI<%=i%>" value="<%=idCuenta%>">
					<input type="hidden" name="nombreParticipanteCI<%=i%>" value="<%=objParticipante.getNombre()%>">
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getSaldo())%></b></TD>
						<%if(objLiquidacion.getMonto() > ofa.getSaldo()){
							if(ofa.getSaldo()<=0){%>
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(0)%></b></TD>
							<%}else{%>
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getSaldo())%></b></TD>
					<%montoCIFinal += ofa.getSaldo();}}else{%>
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(objLiquidacion.getMonto())%></b></TD>
					<%montoCIFinal += objLiquidacion.getMonto();}%>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<input id="interesFijoCI<%=i%>" type="hidden" name="interesFijoCI<%=i%>" value="<%=dfMod.format(ofa.getSaldoIntereses())%>" />
				<input id="interesCI<%=i%>" type="hidden" name="interesCI<%=i%>" value="<%=dfMod.format(ofa.getSaldoIntereses())%>" />
				<input id="sinInteresCI<%=i%>" type="hidden" name="sinInteresCI<%=i%>" value="<%=dfMod.format(ofa.getSaldoSinIntereses())%>" />
				<%if(objLiquidacion.getTipo().equals("0")){%>
					<input readonly="readonly" type="text" name="interesModCI<%=i%>" onblur="sumar();" onchange="comparaValor(interesModCI<%=i%>,interesCI<%=i%>,montoCI<%=i%>,montoModCI<%=i%>,interesMasCI<%=i%>,interesMasModCI<%=i%>,sinInteresCI<%=i%>,difIndCI<%=i%>,interesMasDifCI<%=i%>,interesFijoCI<%=i%>,interesMasFijoCI<%=i%>,1);" onkeypress="validaFlotantes(interesModCI<%=i%>);" value="0.000">
				<%}else{%>
					<input id = "interesModCI<%=i%>" type="text" name="interesModCI<%=i%>"  onblur="sumar();" onkeypress="validaFlotantes(interesModCI<%=i%>);"  value="<%=dfInt.format(ofa.getSaldoIntereses())%>"  onchange="comparaValor(interesModCI<%=i%>,interesCI<%=i%>,montoCI<%=i%>,montoModCI<%=i%>,interesMasCI<%=i%>,interesMasModCI<%=i%>,sinInteresCI<%=i%>,difIndCI<%=i%>,interesMasDifCI<%=i%>,interesFijoCI<%=i%>,interesMasFijoCI<%=i%>,1);" onclick="comparaValor(interesModCI<%=i%>,interesCI<%=i%>,montoCI<%=i%>,montoModCI<%=i%>,interesMasCI<%=i%>,interesMasModCI<%=i%>,sinInteresCI<%=i%>,difIndCI<%=i%>,interesMasDifCI<%=i%>,interesFijoCI<%=i%>,interesMasFijoCI<%=i%>,1);" >

                    <script language="Javascript" type="">
                    document.getElementById("interesModCI<%=i%>").value="<%=ofa.getSaldoIntereses() - (ofa.getSaldo() - objLiquidacion.getMonto())%>";
                    </script>
				<%}%>
				<input id="difIndCI<%=i%>" type="hidden" name="difIndCI<%=i%>" value="<%=(ofa.getSaldo() - objLiquidacion.getMonto())%>"/>
				</TD>
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<input id="interesMasFijoCI<%=i%>" type="hidden" name="interesMasFijoCI<%=i%>" value="<%=dfMod.format(ofa.intRecibidosPorPrestamo)%>" />
				<input id="interesMasCI<%=i%>" type="hidden" name="interesMasCI<%=i%>" value="<%=dfMod.format(ofa.intRecibidosPorPrestamo)%>" />
				<input type="hidden" name="intRecibidosPorPrestamo<%=i%>" value="<%=ofa.intRecibidosPorPrestamo%>"/>
				<%if(objLiquidacion.getTipo().equals("0")){%>
					<input  disabled="disabled" id="interesMasModCI<%=i%>" type="text" name="interesMasModCI<%=i%>" onblur="sumar();" onchange="comparaValor(interesModCI<%=i%>,interesCI<%=i%>,montoCI<%=i%>,montoModCI<%=i%>,interesMasCI<%=i%>,interesMasModCI<%=i%>,sinInteresCI<%=i%>,difIndCI<%=i%>,interesMasDifCI<%=i%>,interesFijoCI<%=i%>,interesMasFijoCI<%=i%>,1);" onkeypress="validaFlotantes(interesMasModCI<%=i%>);" value="0.000" />
				<%}else{%>
					<input id="interesMasModCI<%=i%>"  type="text" name="interesMasModCI<%=i%>" onblur="sumar();" onchange="comparaValor(interesModCI<%=i%>,interesCI<%=i%>,montoCI<%=i%>,montoModCI<%=i%>,interesMasCI<%=i%>,interesMasModCI<%=i%>,sinInteresCI<%=i%>,difIndCI<%=i%>,interesMasDifCI<%=i%>,interesFijoCI<%=i%>,interesMasFijoCI<%=i%>,1);" onkeypress="validaFlotantes(interesMasModCI<%=i%>);" value="<%=dfInt.format(ofa.intRecibidosPorPrestamo)%>" />
				<%}%>
				<input id="interesMasDifCI<%=i%>" type="hidden" name="interesMasDifCI<%=i%>" value="0.00"/>
				</TD>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<%
				if(parametros.get("25").equals("No")){%>
				<input  id="CI<%=i%>" type="hidden" name="montoCI<%=i%>" value="<%=dfMod.format(ofa.getSaldoSinIntereses() - (ofa.getSaldoSinIntereses() - objLiquidacion.getMonto() ))%>">
				<input disabled="disabled" type="text" name="montoModCI<%=i%>" value="<%=df.format(ofa.getSaldoSinIntereses() - (ofa.getSaldoSinIntereses() - objLiquidacion.getMonto() ))%>">
				<%}else{%>
				<input id="CI<%=i%>" type="hidden" name="montoCI<%=i%>" value="<%=dfMod.format(ofa.getSaldo() - (ofa.getSaldo() - objLiquidacion.getMonto()))%>">
				<input readonly="readonly" type="text" name="montoModCI<%=i%>" value="<%=df.format(ofa.getSaldo() - (ofa.getSaldo() - objLiquidacion.getMonto()))%>">
				</TD>
				<%} %>

					<td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                        <input type="hidden" name="tipoArchivo" value="<%=(String)(parametros.get("59"))%>">
                        <select name="tipoLiquidacionCI<%=i%>">
                            <%if(((String)parametros.get("59")).equals("4")){%>
                            <%for(int j=0;j<bajaFonac.length;j++){
                            if (bajaFonac[j][0].equals(String.valueOf(objLiquidacion.getTipoLiquidacion()))) {%>
                            <option value="<%=bajaFonac[j][0]%>" selected><%=bajaFonac[j][1] %></option>
                            <%}else{%>
                            <option value="<%=bajaFonac[j][0]%>"><%=bajaFonac[j][1] %></option>
                            <%}%>
                            <%}%>
                            <%}else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
                            <%for(int j=0;j<bajaMultiplan.length;j++){
							if (bajaMultiplan[j][0].equals(String.valueOf(objLiquidacion.getTipoLiquidacion()))) {%>
                            <option value="<%=bajaMultiplan[j][0]%>" selected><%=bajaMultiplan[j][1] %></option>
							<%}else{%>
                            <option value="<%=bajaMultiplan[j][0]%>"><%=bajaMultiplan[j][1] %></option>
							<%}%>
							<%}%>
                            <%}else{%>
                            <option value="3" selected>Normal</option>
                            <%}%>
                        </select>
					</td>
					<td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                        <select name="liquidarConInteresesCI<%=i%>" onchange="habilitaInteres(liquidarConInteresesCI<%=i%>,<%=i%>,montoModCI<%=i%>)" >
                            <%for(int j=0;j<banderaIteres.length;j++){
                            if (banderaIteres[j][0].equals(objLiquidacion.getTipo())){%>
                            <option value="<%=banderaIteres[j][0]%>" selected><%=banderaIteres[j][1] %></option>
                            <%}else{%>
                            <option value="<%=banderaIteres[j][0]%>"><%=banderaIteres[j][1] %></option>
                            <%}%>
                            <%}%>
                        </select>
					</td>
					<td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                        <SELECT size="1" name="descontarComisionCI<%=i%>">
                            <OPTION selected><%=objLiquidacion.getCobrarComision()%></OPTION>
                            <%if(objLiquidacion.getCobrarComision().equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </SELECT>
					</td>
                    <td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                        <a href="javascript:generaReporteFiniquitoIndividual(<%= objParticipante.getIdParticipante() %>, 1, <%= Math.random() %> )">Ver</a>
                    </td>
				</TR>
				<%montoCI += ofa.getSaldo();%>
              <%
              }%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b>Monto</b></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=df.format(montoCI)%></b></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=df.format(montoCIFinal)%></b></TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<td> <input readonly="readonly" type="text" name="resultadoCI" id="resultadoCI"/> </td>
				</TR>
				<%}%>
				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
				</TR>

				<%if(sinIntereses.size()>0){
					%>
				<TR>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto sin Intereses (seleccionado)</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Archivo Sin intereses</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Intereses por Prestamos</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto a liquidar</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de Liquidación</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de Liquidación</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Cobro de comisión</TD>
				</TR>
				<%	for (int i=0; i<sinIntereses.size(); i++){

				ObjLiquidacion objLiquidacion = (ObjLiquidacion)(sinIntereses.elementAt(i));
				ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(objGrupo.getIdGrupo(), objLiquidacion.getClaveParticipante(), buscaParticipantePorClave); //Selene21-05-07
				idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(),plan);
				ObjSaldosMovimientosFA ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipante(idCuenta);
				%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
					<input type="hidden" name="idParticipanteSI<%=i%>" value="<%=objLiquidacion.getClaveParticipante()%>">
					<input type="hidden" name="idCuentaSI<%=i%>" value="<%=idCuenta%>">
					<input type="hidden" name="nombreParticipanteSI<%=i%>" value="<%=objParticipante.getNombre()%>">
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getSaldoSinIntereses())%></b></TD>
					<%if(objLiquidacion.getMonto() > ofa.getSaldoSinIntereses()){
						if(ofa.getSaldoSinIntereses()<=0){%>
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(0)%></b></TD>
					<%}else{%>
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getSaldoSinIntereses())%></b></TD>
					<input type="hidden" name="montoSI<%=i%>" value="<%=ofa.getSaldoSinIntereses()%>">
						<%montoSIFinal += ofa.getSaldoSinIntereses();}}else{%>
					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(objLiquidacion.getMonto())%></b></TD>
					<%montoSIFinal += objLiquidacion.getMonto();}%>

					<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<input id="interesFijoSI<%=i%>" type="hidden" name="interesFijoSI<%=i%>" value="<%=dfMod.format(ofa.getSaldoIntereses())%>" />
				<input id="interesSI<%=i%>" type="hidden" name="interesSI<%=i%>" value="<%=dfMod.format(ofa.getSaldoIntereses())%>" />
				<input id="sinInteresSI<%=i%>" type="hidden" name="sinInteresSI<%=i%>" value="<%=dfMod.format(ofa.getSaldoSinIntereses())%>" />
				<%if(objLiquidacion.getTipo().equals("0")){%>
					<input disabled="disabled" type="text" name="interesModSI<%=i%>" onblur="sumar();" onchange="comparaValor(interesModSI<%=i%>,interesSI<%=i%>,montoSI<%=i%>,montoModSI<%=i%>,interesMasSI<%=i%>,interesMasModSI<%=i%>,sinInteresSI<%=i%>,difIndSI<%=i%>,interesMasDifSI<%=i%>,interesFijoSI<%=i%>,interesMasFijoSI<%=i%>,0);" onkeypress="validaFlotantes(interesModSI<%=i%>);" value="0.000">
				<%}else{%>
					<input id="interesModSI<%=i%>" type="text" name="interesModSI<%=i%>" onblur="sumar();" onclick="comparaValor(interesModSI<%=i%>,interesSI<%=i%>,montoSI<%=i%>,montoModSI<%=i%>,interesMasSI<%=i%>,interesMasModSI<%=i%>,sinInteresSI<%=i%>,difIndSI<%=i%>,interesMasDifSI<%=i%>,interesFijoSI<%=i%>,interesMasFijoSI<%=i%>,0);" onchange="comparaValor(interesModSI<%=i%>,interesSI<%=i%>,montoSI<%=i%>,montoModSI<%=i%>,interesMasSI<%=i%>,interesMasModSI<%=i%>,sinInteresSI<%=i%>,difIndSI<%=i%>,interesMasDifSI<%=i%>,interesFijoSI<%=i%>,interesMasFijoSI<%=i%>,0);" onkeypress="validaFlotantes(interesModSI<%=i%>);" value="0.00">
				<%}%>

                <%--script language="Javascript" type="">
                    document.getElementById("interesModSI<%=i%>").value="<%=ofa.getSaldoIntereses() - (ofa.getSaldoSinIntereses() - objLiquidacion.getMonto())%>";
                </script--%>

				<input id="difIndSI<%=i%>" type="hidden" name="difIndSI<%=i%>" value="<%=(ofa.getSaldo() - objLiquidacion.getMonto())%>"/>
				</TD>
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<input id="interesMasFijoSI<%=i%>" type="hidden" name="interesMasFijoSI<%=i%>" value="<%=dfMod.format(ofa.intRecibidosPorPrestamo)%>" />
				<input id="interesMasSI<%=i%>" type="hidden" name="interesMasSI<%=i%>" value="<%=dfMod.format(ofa.intRecibidosPorPrestamo)%>" />
                <input type="hidden" name="intRecibidosPorPrestamo<%=i%>" value="<%=ofa.intRecibidosPorPrestamo%>"/>
				<%if(objLiquidacion.getTipo().equals("0")){%>
					<input  disabled="disabled" id="interesMasModSI<%=i%>" type="text" name="interesMasModSI<%=i%>" onblur="sumar();" onchange="comparaValor(interesModSI<%=i%>,interesSI<%=i%>,montoSI<%=i%>,montoModSI<%=i%>,interesMasSI<%=i%>,interesMasModSI<%=i%>,sinInteresSI<%=i%>,difIndSI<%=i%>,interesMasDifSI<%=i%>,interesFijoSI<%=i%>,interesMasFijoSI<%=i%>,0);" onkeypress="validaFlotantes(interesMasModSI<%=i%>);" value="0.000" />
				<%}else{%>
					<input id="interesMasModSI<%=i%>"  type="text" name="interesMasModSI<%=i%>" onblur="sumar();" onchange="comparaValor(interesModSI<%=i%>,interesSI<%=i%>,montoSI<%=i%>,montoModSI<%=i%>,interesMasSI<%=i%>,interesMasModSI<%=i%>,sinInteresSI<%=i%>,difIndSI<%=i%>,interesMasDifSI<%=i%>,interesFijoSI<%=i%>,interesMasFijoSI<%=i%>,0);" onkeypress="validaFlotantes(interesMasModSI<%=i%>);" value="<%=dfInt.format(ofa.intRecibidosPorPrestamo)%>" />
				<%}%>
				<input id="interesMasDifSI<%=i%>" type="hidden" name="interesMasDifSI<%=i%>" value="0.00"/>
				</TD>

				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
				<%
				if(parametros.get("25").equals("No")){
					%>
				<input  id="SI<%=i%>" type="hidden" name="montoSI<%=i%>" value="<%=dfMod.format(ofa.getSaldoSinIntereses() - (ofa.getSaldoSinIntereses() - objLiquidacion.getMonto() ) )%>">

				<input readonly="readonly" type="text" name="montoModSI<%=i%>" value="<%=df.format(ofa.getSaldoSinIntereses() - (ofa.getSaldoSinIntereses() - objLiquidacion.getMonto() ))%>">
				<%}else{%>
				<input id="SI<%=i%>" type="hidden" name="montoSI<%=i%>" value="<%=dfMod.format(ofa.getSaldo() - (ofa.getSaldo() - objLiquidacion.getMonto() ))%>">
				<input readonly="readonly" type="text" name="montoModSI<%=i%>" value="<%=df.format(ofa.getSaldo() - (ofa.getSaldo() - objLiquidacion.getMonto() ))%>">
				</TD>
				<%} %>
				<input type="hidden" name="tipoArchivo" value="<%=(String)(parametros.get("59"))%>">
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
					<select name="tipoLiquidacionSI<%=i%>">
					<%if(((String)parametros.get("59")).equals("4")){%>
						<%for(int j=0;j<bajaFonac.length;j++){
						if (bajaFonac[j][0].equals(String.valueOf(objLiquidacion.getTipoLiquidacion()))) {%>
						<option value="<%=bajaFonac[j][0]%>" selected><%=bajaFonac[j][1] %></option>
						<%}else{%>
						<option value="<%=bajaFonac[j][0]%>"><%=bajaFonac[j][1] %></option>
						<%}%>
						<%}%>

					 <%} else if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
 						<%	for(int j=0;j<bajaMultiplan.length;j++){
							if (bajaMultiplan[j][0].equals(String.valueOf(objLiquidacion.getTipoLiquidacion()))) {%>
								<option value="<%=bajaMultiplan[j][0]%>" selected><%=bajaMultiplan[j][1] %></option>
							<%}else{%>
								<option value="<%=bajaMultiplan[j][0]%>"><%=bajaMultiplan[j][1] %></option>
							<%}%>
							<%}%>
					<%}else{%>
					<option value="3" selected>Normal</option>
					<%}%>
					</select>
					</TD>
					<td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
					<select name="liquidarConInteresesSI<%=i%>" onchange="habilitaInteresSI(liquidarConInteresesSI<%=i%>,<%=i%>,montoModSI<%=i%>)" >
					<%for(int j=0;j<banderaIteres.length;j++){
						if (banderaIteres[j][0].equals(objLiquidacion.getTipo())) {%>
						<option value="<%=banderaIteres[j][0]%>" selected><%=banderaIteres[j][1] %></option>
						<%}else{%>
						<option value="<%=banderaIteres[j][0]%>"><%=banderaIteres[j][1] %></option>
						<%}%>
						<%}%>
					</select>
					</td>

					<td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                        <SELECT size="1" name="descontarComisionSI<%=i%>">
                            <OPTION selected><%=objLiquidacion.getCobrarComision()%></OPTION>
                            <%if(objLiquidacion.getCobrarComision().equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </SELECT>
                    </td>

                    <td BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
                        <a href="javascript:generaReporteFiniquitoIndividual(<%= objParticipante.getIdParticipante() %>, 1, <%= Math.random() %> )">Ver</a>
                    </td>

				</TR>
				<%montoSI += ofa.getSaldoSinIntereses();}%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b>Monto</b></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=df.format(montoSI)%></b></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=df.format(montoSIFinal)%></b></TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<td> <input readonly="readonly" type="text" name="resultadoSI" id="resultadoSI"/> </td>
				</TR>
				<%}%>
				<%if(montoCI>0 & montoSI>0){%>
				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b>Total</b></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=df.format(montoSI+montoCI)%></b></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><b><%=df.format(montoSIFinal+montoCIFinal)%></b></TD>

				</TR>
				<%}%>
			</TABLE>

			<input type="image" src="../imagenes/botonAplicar.gif" value="Aportar">
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
