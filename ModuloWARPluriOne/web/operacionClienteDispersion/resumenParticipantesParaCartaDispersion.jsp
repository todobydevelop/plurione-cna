<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String lista[] = null;
String montoPrestamos [] = null;
String montoPrestamosValidos [] = null;
String idParticipantes[] = null;

String saldosMaximos [] = null;
String saldosMax [] = null;

String tipo = request.getParameter("tipo");
String operacion = request.getParameter("operacion");
String tipoLiq = request.getParameter("tipoLiq");

String orden = request.getParameter("orden");
String buscar = request.getParameter("buscar");
String criterio = request.getParameter("criterio");
String formaIngreso = request.getParameter("formaIngreso");

/*
System.out.println("tipo: " + tipo);
System.out.println("operacion: " + operacion);
System.out.println("tipoLiq : " + tipo);
System.out.println("orden : " + tipo);
System.out.println("buscar : " + tipo);
System.out.println("criterio : " + tipo);
System.out.println("formaIngreso : " + tipo);
*/

NegPrestamos negPrestamos = new NegPrestamos();
NegPrestamos.VerificaPosibilidadPrestamo verifica = negPrestamos.new VerificaPosibilidadPrestamo();

String participante[] = null;
if(null != request.getParameterValues("participante")){
    participante = request.getParameterValues("participante");
}

NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");

double acumulado = 0;
int contador = 0;
boolean mostrarBotonAceptacion = true;



if(lista==null && participante==null){
    lista = (String []) session.getAttribute("lista");
    participante = (String []) session.getAttribute("participante");
}else{
    session.setAttribute("participante",participante);
    session.setAttribute("lista",lista);
}

if(null != request.getParameterValues("checkbuton")){
    lista = request.getParameterValues("checkbuton");
    session.setAttribute("lista",lista);
    montoPrestamos = request.getParameterValues("montoPrestamos");
    saldosMaximos = request.getParameterValues("saldoMax");
    idParticipantes = request.getParameterValues("idParticipante");
    
    if(tipo.equals("1")){
        montoPrestamosValidos = new String[lista.length - 1];
        saldosMax = new String[lista.length - 1];

        for (int i = 0; i < lista.length - 1; i++) {
            for (int j = 0; j < montoPrestamos.length; j++) {
                if (lista[i + 1] != null && lista[i + 1].equals(idParticipantes[j])) {
                    if (null != montoPrestamos[i] && !montoPrestamos[j].equals("")) {
                        montoPrestamosValidos[i] = montoPrestamos[j];
                    } else {
                        montoPrestamosValidos[i] = "0";
                    }
                    if (null != saldosMaximos[j]) {
                        saldosMax[i] = saldosMaximos[j];
                    } else {
                        saldosMax[i] = "0";
                    }
                }
            }
        }
    /*int j = 0;
    montoPrestamosValidos = new String[lista.length];
    saldosMax = new String[lista.length];
    
    for(int i=0; i<montoPrestamos.length; i++){
        if(montoPrestamos[i].length() >0){
            
            if(null != montoPrestamos[i]){
                montoPrestamosValidos[j] = montoPrestamos[i];
            }else{
                montoPrestamosValidos[j] = "0";
            }
            
            if(null != saldosMaximos[i]){
                saldosMax[j] = saldosMaximos[i];
            }else{
                saldosMax[j] = "0";
            }
            
            j++;
            
        }
    }*/
    }

}

sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

double comision = 0, comisionParticipante = 0;
int contadorNegativos = 0;
if(((String)parametros.get("146")).equals("Si")){
    comision = (Double.parseDouble((String) parametros.get("147")));
 }
if( ((String)parametros.get("160")).equals("Si") ) {
    comisionParticipante = comision;
}
String tipoCarta = (String)parametros.get("147");

if(session.getAttribute("montoPrestamo")!=null) session.removeAttribute("montoPrestamo");
if(session.getAttribute("listaNombre")!=null) session.removeAttribute("listaNombre");
if(session.getAttribute("listaPromotor")!=null) session.removeAttribute("listaPromotor");

%>
<script src="../utilerias.js"></script>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script language="javascript">

function validaEnvio(){
    var tMonto =/^[0-9]\d*$/               //solo numeros
	var enviar = true;
        var url = "confirmaProcesoDispersion.jsp?";

	if(enviar){

            var claveA=document.getElementById("claveA").value;
            var arraye=document.getElementsByName("checks");
            var arrayPromotor=document.getElementsByName("checksPromotor");
            if(arraye.length>0){
                for(var i=0;i<arraye.length;i++){
                    if(arraye[i].checked){
			url+="nombre="+arraye[i].value;
			if(i<arraye.length){
				url+="&";
			}
                    }
		}
            }else{//si no tiene personas pone 1 por default
                url+="nombre=1&";
            }
	if(arrayPromotor.length>0){
            for(var i=0;i<arrayPromotor.length;i++){
		if(arrayPromotor[i].checked){
			url+="promotor="+arrayPromotor[i].value;
			if(i<arrayPromotor.length){
				url+="&";
			}
		}
            }
	}else{//si no tiene personas pone 1 por default
            url+="promotor=1&";
        }
        url+="plan="+<%=request.getParameter("plan")%>;
        url+="&tipo="+<%=tipo%>;
        url+="&operacion="+<%=operacion%>;
        url+="&tipoLiq="+"<%=tipoLiq%>";
        url+="&tipoCarta="+<%=tipoCarta%>;
        
        //url+="&claveA="+claveA;
        
        var input = document.createElement("input");
        input.setAttribute("type","password");
        input.setAttribute("name","claveA");
        input.setAttribute("value",claveA);
        document.form.appendChild(input);

        document.form.action=url;
        document.form.method="POST";
        document.form.submit();
    }
}

</script>
<br>
<br>
<form name="form">
<table BGCOLOR="#0089CF" width="70%">
<tr>
<td CLASS="Subseccion"><b>PARTICIPANTES PARA DISPERSION</b></td>
</tr>
<tr>
	<td BGCOLOR="#FFFFFF"  align="center" >
		<br>
		<table border="0" width="70%">
		<tr>
                        <td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">#</div></td>
			<td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">Clave</div></td>
			<td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">Nombre</div></td>
            <%if(tipo.equals("1")){%>
            <td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">Monto prestado</div></td>
            <%}else{%>
            <td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Monto&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</div></td>
            <%}%>
                        <td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">CLABE</div></td>
                        <td  BGCOLOR="#1369A2" CLASS="Subseccion2" ><div align="center">Banco</div></td>
		</tr>
		<%String existenRepetidos = "";
                String existenIrregulares = "";
                String existenSaldosMayores = "";
                String existenDispersionesNegativas = "";
                String problemas = "";
                
                if(lista!=null){
			Hashtable bancos = epr.traerBancos();
                        double saldoParticipante = 0;
                        int j=0;
			for(int i=1;i<lista.length;i++){
                            
                                String revision = "";
                                boolean tieneProblemas = false;
				ObjSaldosMovimientosFA  objSaldosMovimientosFA=emr.obtenSaldosParticipanteFA(Integer.parseInt((String)lista[i]),objGrupo.getIdGrupo());
                                ObjParticipante objParticipante=epr.buscaParticipante(Integer.parseInt((String)lista[i]));
                                sis.dat.DatInformacionParticipante dip = (sis.dat.DatInformacionParticipante)epr.traeInformacionParticipante(objParticipante.getIdParticipante());
                                boolean tieneDispersion = false;
                                String bgColor = "#C9E0ED"; //Normal (participantes con una dispersión el mismo día)
                                String bgColor2 = "#C9E0ED"; //Normal (participantes que no cumplen las reglas de los préstamos)
                                String bgColor3 = "#C9E0ED"; //Normal (saldos mayores a lo que puede pedir de préstamo)
                                double prestamoSolicitado = 0.0;
                                double maxPermitido = 0.0;
                                if(tipo.equals("1")) { //Préstamo
                                    prestamoSolicitado = Double.parseDouble(montoPrestamosValidos[j]);
                                    maxPermitido = Double.parseDouble(saldosMax[j]);
                                    tieneDispersion = emr.tienePrestamoEnElMismoDiaDispersion(Integer.parseInt((String)lista[i]));
                                    revision = negPrestamos.validaPrestamo(objParticipante,((String)request.getParameter("plan")),new java.util.Date().getTime());
                                    if(prestamoSolicitado > maxPermitido) { // Si piden más de lo que pueden pedir
                                        tieneProblemas = true;
                                        existenSaldosMayores += "-";
                                        bgColor3 = "#D8D8D8";  // Color para los que ya exceden el monto del préstamo permitido
                                    }
                                } else { // Liquidación
                                    tieneDispersion = emr.tieneLiquidacionDispersion(Integer.parseInt((String)lista[i]));
                                }
                                if(tieneDispersion) {
                                    tieneProblemas = true;
                                    bgColor = "#D8D8D8";  // Color para los que ya tienen dispersión
                                    existenRepetidos += "-";
                                }
                                if(revision.length()>1) { //¿Existe alguna irregularidad con las reglas de los préstamos?
                                    tieneProblemas = true;
                                    bgColor2 = "#D8D8D8"; 
                                    existenIrregulares += "-";
                                }
                                if(tipo.equals("0")){
                                    if(tipoLiq.equals("Si")){
                                        acumulado+=((double)objSaldosMovimientosFA.getSaldo()-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias);
                                        saldoParticipante = (objSaldosMovimientosFA.getSaldo())-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias;
                                    }else{
                                        acumulado+=((double)objSaldosMovimientosFA.getSaldoSinIntereses()-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias);
                                        saldoParticipante = (objSaldosMovimientosFA.getSaldoSinIntereses())-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias;
                                    }
                                }
                                // Mismas validaciones que se hacen después. Pero se hacen primero para saber si tiene problemas este participante.
                                if(tieneDispersion) {
                                    if(!tipo.equals("1")) {
                                        if(Math.floor(saldoParticipante-comision) <= 0){
                                            tieneProblemas = true;
                                        }
                                    }
                                } else {
                                    if(tipo.equals("1")) {
                                        if(revision.length()<=1) {
                                            if(Math.floor(prestamoSolicitado-comisionParticipante) <= 0) {
                                                tieneProblemas = true;
                                            }
                                        }
                                    } else {
                                        if(Math.floor(saldoParticipante-comision) <= 0){
                                                tieneProblemas = true;
                                        }
                                    }
                                }
                                if(tieneProblemas) {
                                    problemas += "<b>"+objParticipante.getNombre()+": <b/>";
                                }
				%>
				<tr>
                                        <td BGCOLOR="<%=bgColor%>" class="lista"><%=i%></td>
					<td BGCOLOR="<%=bgColor%>" class="lista"><%=objParticipante.getClave()%></td>
					<td BGCOLOR="<%=bgColor%>" class="lista"><%=objParticipante.getNombre()%></td>
                    <%if(tipo.equals("0")){%>
                    <%if(saldoParticipante<=0){
                        contadorNegativos++;
                        mostrarBotonAceptacion = false;
                        %>
                    <td BGCOLOR="#FFE0ED" class="lista" align="right"><%=df.format(saldoParticipante)%></td>
                    <%}else{%>
                    <td BGCOLOR="<%=bgColor%>" class="lista" align="right"><%=df.format(saldoParticipante)%></td>
                    <%}}%>
                    <input type="hidden" name="montos" value="<%=saldoParticipante%>">
                    <%if(tipo.equals("1")){%>
                    <input type="hidden" name="montoPrestamo" value="<%=prestamoSolicitado%>">
                    <td BGCOLOR="<%=bgColor%>" class="lista" align="right"><%=df.format(prestamoSolicitado)%></td>
                    
                    <%
                    j++;
                    }%>
                    <td BGCOLOR="<%=bgColor%>" class="lista"><%=objParticipante.getClabe()%></td>
                    <td BGCOLOR="<%=bgColor%>" class="lista"><%=bancos.get(dip.getBanco())%></td>
                    <%
                    if(tieneDispersion) {
                        if(tipo.equals("1")) {%>
                            <%
                              if(revision.length()>1) { //¿Existe alguna irregularidad con las reglas de los préstamos?
                                if(prestamoSolicitado > maxPermitido) { // Excede monto a prestar
                                    problemas += "<br/> - Hoy ya tiene préstamo por dispersión "+revision+". El monto excede los "+df.format(maxPermitido)+" permitidos.";%>
                                    <td BGCOLOR="<%=bgColor%>" class="lista">Hoy ya tiene préstamo por dispersión<br><%=revision%><br>El monto excede los <%=df.format(maxPermitido)%> permitidos</td>
                                <%} else {
                                    
                                    
                                    if(Math.floor(prestamoSolicitado-comisionParticipante) <= 0) { 
                                        problemas += "<br/> - Hoy ya tiene préstamo por dispersión "+revision+". El monto será menor o igual a cero. Comisión: "+comisionParticipante+".";
                                    %>
                                    <td BGCOLOR="<%=bgColor%>" class="lista">Hoy ya tiene préstamo por dispersión<br><%=revision%><br>El monto será menor o igual a cero. Comisión: <%=comisionParticipante%></td>
                                    <%
                                    }else{
                                        problemas += "<br/> - Hoy ya tiene préstamo por dispersión "+revision+".";
                                    %>
                                    
                                    <td BGCOLOR="<%=bgColor%>" class="lista">Hoy ya tiene préstamo por dispersión<br><%=revision%></td>
                                <%}}%>
                            <%} else {
                                if(prestamoSolicitado > maxPermitido) { // Excede monto a prestar
                                    problemas += "<br/> - Hoy ya tiene préstamo por dispersión "+revision+". El monto excede los "+df.format(maxPermitido)+" permitidos.";%>
                                    <td BGCOLOR="<%=bgColor%>" class="lista">Hoy ya tiene préstamo por dispersión <br>El monto excede los <%=df.format(maxPermitido)%> permitidos</td>
                                <%} else {
                                    
                                    
                                    if(Math.floor(prestamoSolicitado-comisionParticipante) <= 0) {
                                        problemas += "<br/> - Hoy ya tiene préstamo por dispersión "+revision+". El monto será menor o igual a cero. Comisión: "+comisionParticipante+".";
                                    %>
                                    <td BGCOLOR="<%=bgColor%>" class="lista">Hoy ya tiene préstamo por dispersión<br><%=revision%><br>El monto será menor o igual a cero. Comisión: <%=comisionParticipante%></td>
                                    <%
                                    }else{
                                        problemas += "<br/> - Hoy ya tiene préstamo por dispersión "+revision+".";
                                    %>
                                    
                                    <td BGCOLOR="<%=bgColor%>" class="lista">Hoy ya tiene préstamo por dispersión<br><%=revision%></td>
                                <%}}%>
                            <%}%>
                        <%} else {
                            if( Math.floor(saldoParticipante-comision) <= 0){
                                existenDispersionesNegativas += "-";
                                problemas += "<br/> - El resultado de la liquidación será menor o igual a cero - Comisión: "+df.format(comision)+".";
                            %>    
                            <td BGCOLOR="<%=bgColor%>" class="lista">El resultado de la liquidaci&oacute;n ser&aacute; menor o igual a cero - Comisi&oacute;n: <%=df.format(comision)%></td>
                            <%
                            }else{
                                problemas += "<br/> - Ya tiene liquidación por dispersión.";
                            %>
                            <td BGCOLOR="<%=bgColor%>" class="lista">Ya tiene liquidación por dispersión</td>
                        <%}}%>
                    <%} else {%>
                            
                            
                            <%
                        if(tipo.equals("1")) {
                        if(revision.length()>1) { //¿Existe alguna irregularidad con las reglas de los préstamos?
                                if(prestamoSolicitado > maxPermitido) { // Excede monto a prestar
                                    problemas += "<br/> - El monto excede los "+df.format(maxPermitido)+" permitidos.";%>
                                    <td BGCOLOR="<%=bgColor2%>" class="lista"><%=revision%><br>El monto excede los <%=df.format(maxPermitido)%> permitidos</td>
                                <%} else {
                                    problemas += "<br/> - "+revision+".";%>
                                    <td BGCOLOR="<%=bgColor2%>" class="lista"><%=revision%></td>
                                <%}%>
                            <%} else {
                                if(Math.floor(prestamoSolicitado-comisionParticipante) <= 0) { // Es menor o igual a cero
                                    existenDispersionesNegativas += "-";
                                    problemas += "<br/> - El monto será menor o igual a cero. Comisión: "+comision+".";
                            %>
                                    <td BGCOLOR="<%=bgColor3%>" class="lista">El monto será menor o igual a cero. Comisión <%=comision%></td>
                                <%}}
                                if(prestamoSolicitado > maxPermitido) { // Excede monto a prestar
                                    problemas += "<br/> - El monto excede los "+df.format(maxPermitido)+" permitidos.";%>
                                    <td BGCOLOR="<%=bgColor3%>" class="lista">El monto excede los <%=df.format(maxPermitido)%> permitidos</td>
                                <%}%>
                    <%      }else {//Es liquidacion
                                if( Math.floor(saldoParticipante-comision) <= 0){
                                    existenDispersionesNegativas += "-";
                                    problemas += "<br/> - El resultado de la liquidación será menor o igual a cero - Comisión: "+df.format(comision)+".";
                            %>    
                              <td BGCOLOR="<%=bgColor%>" class="lista"> El resultado de la liquidaci&oacute;n ser&aacute; menor o igual a cero - Comisi&oacute;n: <%=df.format(comision)%></td>
                            <%
                            }}
                        }%>
				</tr>
				<%problemas += "<br/>";}
				}
                
                                %>
        <%
        session.setAttribute("Acumulado",new Double(acumulado));
        if(tipo.equals("0")){%>
		<tr>
			<td BGCOLOR="#C9E0ED" class="lista" colspan="6" align="right"><b>Total</b>
			<%
			
			out.print(df.format(acumulado));%></td>
		</tr>
        <%}%>
		<tr>
			<td>&nbsp;</td>
		</tr>
			<%
				int j=0,Mostrar=0,i=0;
				String parametroNum95=(String)parametros.get("95");
				StringTokenizer listaDeNombres = new StringTokenizer(parametroNum95, ",");
				String parametroNum97=(String)parametros.get("97");
				StringTokenizer listaDeNombresPromotores = new StringTokenizer(parametroNum97, ",");
			%>

        <%if(tipo.equals("0") | tipo.equals("1")){%>
		<tr>
				<td BGCOLOR="#1369A2" CLASS="Subseccion2" colspan="5"><div align="center"><span class="Subseccion">Personas para autorizar dispersiones</span></div></td>
				<td BGCOLOR="#1369A2" CLASS="Subseccion2" align="center">Selecci&oacute;n</td>
		</tr>

			<%
				while(listaDeNombres.hasMoreElements()){
					String nombre=(String)listaDeNombres.nextToken();
					j++;
					if(!nombre.equals(" ")){

				%>
						<tr>
							<td colspan="5"  BGCOLOR="#C9E0ED" class="lista"><input type="image" src="../imagenes/personal.gif" >
							<%=nombre%></td>
							<td align="center" BGCOLOR="#C9E0ED" class="lista"><input type="checkbox"  name="checks" value="<%=j%>" <%out.print("checked='checked'");%>  ></td>
						</tr>
					<%}
				}%>
				<tr>
					<td colspan="3">&nbsp;</td>
				</tr>
        <%}%>
		</table>
		<br>
	</td>
</tr>
<%if(existenRepetidos.length() > 0 || existenIrregulares.length() > 0 || existenSaldosMayores.length() > 0 || existenDispersionesNegativas.length() > 0 ) {%>
<tr>
    <td align="center" class="textoMensajeRepetidos">
        <B>Autorización Para Dispersiones</B>
    </td>
</tr>
<tr>
    <%if(tipo.equals("1")){
        String mensaje = "";
        if(existenRepetidos.length() > 0) {
            mensaje = "Existen participantes con el proceso de dispersión de préstamos realizado el mismo día. ";
        }
        if(existenIrregulares.length() > 0) {
            mensaje += "Existen participantes que no cumplen las reglas de los préstamos. ";
        }
        if(existenSaldosMayores.length() > 0) {
            mensaje += "Existen participantes que exceden los montos permitidos para el préstamo. ";
        }
        if(existenDispersionesNegativas.length() > 0) {
            mensaje += "Existen participantes que tendrán Dispersiones con saldo Negativo o Cero. ";
        }
        
        %>
        <td align="center" class="textoMensajeRepetidos">
            <div align="justify"><%=mensaje%> Es necesario ingresar la Clave de Aprobación para poder autorizar este proceso.</div>
        </td>
    <%} else {
        String mensaje = "";
        if(existenDispersionesNegativas.length() > 0) {
            mensaje += "Existen participantes que tendrán Dispersiones con saldo Negativo o Cero. ";
        }
    
        %>
        <td align="center" class="textoMensajeRepetidos">
            <div align="justify"><%=mensaje%> Es necesario ingresar la Clave de Aprobación para poder autorizar este proceso.</div>
        </td>
    <%}%>
</tr>
<tr>
    <td align="center" class="textoMensajeRepetidos">
        <input type="password" name="claveA" id="claveA">
    </td>
</tr>
<input type="hidden" name="problemas" value="<%=problemas%>" id="problemas">
<%} else {%>
<input type="hidden" name="sinClaveA" value="claveA" id="claveA">
<%}%>
<%if(contador==0 && contadorNegativos == 0){%>
                <tr>
                    <td align="center" class="textoMensaje">
                        <B>Autorización Proceso de Dispersión</B>
                    </td>
                </tr>
                <tr>
                    <td align="center" class="textoMensaje">
                        <div id="dropmsg0" class="dropcontent" subject="mensajeAnalista" align="justify">He revisado y estoy de acuerdo con los montos correspondientes de cada uno de los participantes que se muestran.<BR>Autorizo que se realicen las transferencias.</div>
                    </td>
                </tr>
                <TR>
					<td colspan="4" align="right"></td>
				</TR>

<%}else if(contadorNegativos > 0 && contador >0 ){%>
    <tr>
        <td align="center" class="textoMensaje">
            <B>Información Incompleta</B>
        </td>
    </tr>
    <tr>
        <td align="center" class="textoMensaje">
            <div id="dropmsg0" class="dropcontent" subject="mensajeAnalista" align="justify">No se puede realizar dispersión a participantes con saldo negativo.<BR>Falta información sobre la cuenta CLABE o Banco de alguno de los participantes, favor de verificarla para poder realizar el proceso.</div>
        </td>
    </tr>
<%}else if(contador >0){%>
    <tr>
        <td align="center" class="textoMensaje">
            <B>Información Incompleta</B>
        </td>
    </tr>
    <tr>
        <td align="center" class="textoMensaje">
            <div id="dropmsg0" class="dropcontent" subject="mensajeAnalista" align="justify">Falta información sobre la cuenta CLABE o Banco de alguno de los participantes, favor de verificarla para poder realizar el proceso.</div>
        </td>
    </tr>
<%}else if(contadorNegativos >0){%>
    <tr>
        <td align="center" class="textoMensaje">
            <B>Información Incompleta</B>
        </td>
    </tr>
    <tr>
        <td align="center" class="textoMensaje">
            <div id="dropmsg0" class="dropcontent" subject="mensajeAnalista" align="justify">No se puede realizar dispersión a participantes con saldo negativo.</div>
        </td>
    </tr>
<%}%>
    <tr>
		<td BGCOLOR="#FFFFFF" align="center">
        <%if(((String)parametros.get("146")).equals("No")){%>
            <input type="hidden" name="comision" value="no">
            <%if(contador==0 && contadorNegativos==0){%>
            <A HREF="javascript:validaEnvio();"><img src="../imagenes/botonContinuar.gif" border="0" alt=""/></A><%}%><a href="javascript:window.history.back();"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>
        <%}else{%>
            <input type="hidden" name="comision" value="si">
           <%
           if(contador==0 && contadorNegativos==0){%>
            <A HREF="javascript:validaEnvio();"><img src="../imagenes/botonContinuar.gif" border="0" alt=""/></A><%}%><a href="javascript:window.history.back();"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>
        <%}%>
		</td>
	</tr>
</table>
</form>
<%@ include file="../operacion/base.jsp" %>