<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*, java.text.*" session="true" %>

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



</SCRIPT>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<script src="../resources/prototype.js" type="text/javascript" ></script>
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

	HerramientasFecha herramientasFecha = new HerramientasFecha();
    Hashtable participantesConLiquidacion = (Hashtable)session.getAttribute("ArchivoLiquidaciones");
	Vector conIntereses	=	(Vector)participantesConLiquidacion.get("conIntereses");

	double totalSaldo = 0.0, totalSaldoSinIntereses = 0.0,totalSaldoModificado=0.0;

	String text1 = "";



    String[][] bajaPensiones ={{""+NegConstantes.IdentificadoresLiquidacion.Pensiones.JUBILACION,"Jubilación"},
	{""+NegConstantes.IdentificadoresLiquidacion.Pensiones.RETIRO_EDAD_Y_TIEMPO_SERVICIOS,"Retiro por edad y tiempo de servicios"},
	{""+NegConstantes.IdentificadoresLiquidacion.Pensiones.INVALIDEZ,"Invalidez"},
    {""+NegConstantes.IdentificadoresLiquidacion.Pensiones.CESANTIA_EN_EDAD_AVANZADA,"Cesantía en edad avanzada"},
	{""+NegConstantes.IdentificadoresLiquidacion.Pensiones.MUERTE,"Muerte"}};

	if(conIntereses==null||conIntereses.isEmpty()){
%>

<jsp:forward page="../operacionLiquidaciones/liquidacion.jsp"></jsp:forward>
<%}else{%>
<script src="../popcalendar.js" ></script>

<BR><BR>
<CENTER>
<form name="listaLiquidaciones" method="post" action="../operacionLiquidaciones/confirmaListaParticipantesLiquidacionesPP.jsp">
<input type="hidden" id="interesAcumulado" name="interesAcumulado" value="0.00"/>
<input type="hidden" name="cajas" value="<%=conIntereses.size()%>"/>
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
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Nombre Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" COLSPAN="2">Monto Aportaci&oacute;n Empresa B&aacute;sica</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" COLSPAN="2">Monto Aportaci&oacute;n Empresa Adicional</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" COLSPAN="2">Intereses Aportaci&oacute;n Empresa B&aacute;sica</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" COLSPAN="2">Intereses Aportaci&oacute;n Empresa Adicional</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Monto Aportaciones Empleado</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Intereses Empleado</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Monto a liquidar</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Comisión Liquidación</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Comisión Administración</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Tipo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" ROWSPAN="2">Total a Liquidar</TD>
                </TR>
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">A liquidar:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">A liquidar:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">A liquidar:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo:</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">A liquidar:</TD>
                </TR>
			<%
            boolean bien = false;
			for (int i=0; i<conIntereses.size(); i++)
            {
                double porcentajeAEBL = 0;
                double porcentajeIAEBL= 0;
                double porcentajeAEAL= 0;
                double porcentajeIAEAL= 0;
			ObjParticipante objParticipante = new ObjParticipante();
            if(((String)parametros.get("82")).equals("idParticipante"))
                objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(((ObjLiquidacion)(conIntereses.elementAt(i))).getClaveParticipante()));
            else
                objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorClave(((ObjLiquidacion)(conIntereses.elementAt(i))).getClaveParticipante(),objGrupo.getIdGrupo());
			int idCuenta=-1;
			idCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(),plan);
            ObjSaldosMovimientosPP ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipantePP(idCuenta);
            Hashtable BAs = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().obtenBeneficiosAdquiridosParticipanteAfecha(objParticipante.getIdParticipante(), fechaLiquidacion);
            try{
                ObjBeneficioAdquirido baEmpresaBasica = (ObjBeneficioAdquirido)BAs.get(new Integer(1));
                ObjBeneficioAdquirido baEmpresaAdicional = (ObjBeneficioAdquirido)BAs.get(new Integer(2));
                porcentajeAEBL = ofa.apoEmprBas*baEmpresaBasica.getPorcentajeMonto()/100.0;
                porcentajeIAEBL = ofa.intApoEmprBas*baEmpresaBasica.getPorcentajeIntereses()/100.0;
                porcentajeAEAL = ofa.apoEmprAdi*baEmpresaAdicional.getPorcentajeMonto()/100.0;
                porcentajeIAEAL = ofa.intApoEmprAdi*baEmpresaAdicional.getPorcentajeIntereses()/100.0;
                bien = true;
            }catch(NullPointerException e){
                bien = false;
                %>
                <TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" COLSPAN="14">No se han definido todos los beneficios Adquiridos</TD>
                </TR>
                <%
                break;
            }
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
                    <input type="hidden" name="numeroParticipantes" value="<%=conIntereses.size()%>" />
                    <input type="hidden" name="idCuenta<%=i%>" value="<%=idCuenta%>" />
                    <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>" />
                    <input type="hidden" name="nombreParticipante<%=i%>" value="<%=objParticipante.getNombre()%>" />
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.apoEmprBas)%></b></TD>
                <input type="hidden" name="apoEmprBas<%=i%>" value="<%=dfMod.format(ofa.apoEmprBas)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(porcentajeAEBL)%></b></TD>
                <input type="hidden" name="porcentajeAEBL<%=i%>" value="<%=dfMod.format(porcentajeAEBL)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.apoEmprAdi)%></b></TD>
                <input type="hidden" name="apoEmprAdi<%=i%>" value="<%=dfMod.format(ofa.apoEmprAdi)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(porcentajeAEAL)%></b></TD>
                <input type="hidden" name="porcentajeAEAL<%=i%>" value="<%=dfMod.format(porcentajeAEAL)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.intApoEmprBas)%></b></TD>
                <input type="hidden" name="intApoEmprBas<%=i%>" value="<%=dfMod.format(ofa.intApoEmprBas)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(porcentajeIAEBL)%></b></TD>
                <input type="hidden" name="porcentajeIAEBL<%=i%>" value="<%=dfMod.format(porcentajeIAEBL)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.intApoEmprAdi)%></b></TD>
                <input type="hidden" name="intApoEmprAdi<%=i%>" value="<%=dfMod.format(ofa.intApoEmprAdi)%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(porcentajeIAEAL)%></b></TD>
                <input type="hidden" name="porcentajeIAEAL<%=i%>" value="<%=dfMod.format(porcentajeIAEAL)%>"/>
				<TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getAportacionesEmpleado())%></b></TD>
                <input type="hidden" name="AportacionesEmpleado<%=i%>" value="<%=dfMod.format(ofa.getAportacionesEmpleado())%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.getInteresesEmpleado())%></b></TD>
                <input type="hidden" name="InteresesEmpleado<%=i%>" value="<%=dfMod.format(ofa.getInteresesEmpleado())%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(porcentajeAEBL+porcentajeAEAL+porcentajeIAEBL+porcentajeIAEAL+ofa.getAportacionesEmpleado()+ofa.getInteresesEmpleado())%></b></TD>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><%= ((((ObjLiquidacion)(conIntereses.elementAt(i))).getCobrarComision()).equals("Si"))?Double.parseDouble(((String)parametros.get("80"))):0.0 %></TD>
                <input type="hidden" name="descontarComision<%=i%>" value="<%= ((ObjLiquidacion)(conIntereses.elementAt(i))).getCobrarComision() %>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(ofa.comisionPorAdministracion)%></b></TD>
                <input type="hidden" name="comisionAdministracion<%=i%>" value="<%=ofa.comisionPorAdministracion%>"/>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista">
					<select name="tipoLiquidacion<%=i%>">
 						<%	for(int j=0;j<bajaPensiones.length;j++){
							if (bajaPensiones[j][0].equals(String.valueOf(((ObjLiquidacion)(conIntereses.elementAt(i))).getTipoLiquidacion()))) {%>
								<option value="<%=bajaPensiones[j][0]%>" selected><%=bajaPensiones[j][1] %></option>
							<%}else{%>
								<option value="<%=bajaPensiones[j][0]%>"><%=bajaPensiones[j][1] %></option>
							<%}}%>
					</select>
					</TD>
                <SCRIPT LANGUAGE="JavaScript">
                    $('comision<%=i%>').size = $('comision<%=i%>').value.length;
                </SCRIPT>
                <TD BGCOLOR="#C9E0ED" align="center"  CLASS="lista"><b><%=df.format(porcentajeAEBL+porcentajeAEAL+porcentajeIAEBL+porcentajeIAEAL+ofa.getAportacionesEmpleado()+ofa.getInteresesEmpleado()-ofa.comisionPorAdministracion-(((((ObjLiquidacion)(conIntereses.elementAt(i))).getCobrarComision()).equals("Si"))?Double.parseDouble(((String)parametros.get("80"))):0.0))%></b></TD>
			</TR>
			                                              <%totalSaldo+=porcentajeAEBL+porcentajeAEAL+porcentajeIAEBL+porcentajeIAEAL+ofa.getAportacionesEmpleado()+ofa.getInteresesEmpleado()-ofa.comisionPorAdministracion-(((((ObjLiquidacion)(conIntereses.elementAt(i))).getCobrarComision()).equals("Si"))?Double.parseDouble(((String)parametros.get("80"))):0.0);
            }if(bien){%>
				<TR>
					<TD CLASS="lista" align="center"><B>Total Liquidaciones</B></TD>
					<TD align="center"  CLASS="lista"></TD>
					<TD align="center"  CLASS="lista" COLSPAN="2"><b><%=df.format(totalSaldo)%></b></TD>
					<td align="center"  CLASS="lista"></td>
					<td align="center"  CLASS="lista"></td>
					<TD align="center"  CLASS="lista"><b></b></TD>
				</TR>
			</TABLE>
			<input type="image" src="../imagenes/botonAplicar.gif" border="0" alt="aplicar"/>
                <%}else{
                %></TABLE><%
                }%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
