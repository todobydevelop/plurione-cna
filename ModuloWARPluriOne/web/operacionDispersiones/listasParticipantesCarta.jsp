<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String numPlan = (String) session.getAttribute("plan");
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String lista[] = null;
String montoPrestamos [] = null;
String montoPrestamosValidos [] = null;

String tipo = request.getParameter("tipo");
String operacion = request.getParameter("operacion");
String tipoLiq = request.getParameter("tipoLiq");

String orden = request.getParameter("orden");
  String buscar = request.getParameter("buscar");
  String criterio = request.getParameter("criterio");
  String formaIngreso = request.getParameter("formaIngreso");

NegPrestamos negPrestamos = new NegPrestamos();
NegPrestamos.VerificaPosibilidadPrestamo verifica = negPrestamos.new VerificaPosibilidadPrestamo();
String revision = "";


if(null != request.getParameterValues("checkbuton")){
    lista = request.getParameterValues("checkbuton");
    montoPrestamos = request.getParameterValues("montoPrestamos");

    if(tipo.equals("1")){
    int j = 0;
    montoPrestamosValidos = new String[lista.length];
    for(int i=0; i<montoPrestamos.length; i++){
        if(montoPrestamos[i].length() >0){
            montoPrestamosValidos[j] = montoPrestamos[i];
            j++;
        }
    }
    }

}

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

sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

double comision = 0;
int contadorNegativos = 0;
if(((String)parametros.get("146")).equals("Si")){
    comision = (Double.parseDouble((String) parametros.get("147")));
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
        var url = "confirmaProcesoDispersion2.jsp?";

	if(enviar){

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
        url+="plan="+<%=numPlan%>;
        url+="&tipo="+<%=tipo%>;
        url+="&operacion="+<%=operacion%>;
        url+="&tipoLiq="+"<%=tipoLiq%>";
        url+="&tipoCarta="+<%=tipoCarta%>;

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
		<%if(lista!=null){
			Hashtable bancos = epr.traerBancos();
            double saldoParticipante = 0;
                        int j=0;
			for(int i=1;i<lista.length;i++){

				ObjSaldosMovimientosFA  objSaldosMovimientosFA=emr.obtenSaldosParticipanteFA(Integer.parseInt((String)lista[i]),objGrupo.getIdGrupo());
				ObjParticipante objParticipante=epr.buscaParticipante(Integer.parseInt((String)lista[i]));
                sis.dat.DatInformacionParticipante dip = (sis.dat.DatInformacionParticipante)epr.traeInformacionParticipante(objParticipante.getIdParticipante());

                if(tipo.equals("0")){
                    if(tipoLiq.equals("Si")){
                        acumulado+=((double)objSaldosMovimientosFA.getSaldo()-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias);
                        saldoParticipante = (objSaldosMovimientosFA.getSaldo())-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias;
                    }else{
                        acumulado+=((double)objSaldosMovimientosFA.getSaldoSinIntereses()-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias);
                        saldoParticipante = (objSaldosMovimientosFA.getSaldoSinIntereses())-objSaldosMovimientosFA.aportacionExtraordinaria-objSaldosMovimientosFA.intAportacionExtraordinaria+objSaldosMovimientosFA.retiroExtraordinarias;
                    }
                }else{

                }

				%>
				<tr>
                                        <td BGCOLOR="#C9E0ED" class="lista"><%=i%></td>
					<td BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getClave()%></td>
					<td BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getNombre()%></td>
                    <%if(tipo.equals("0")){%>
                    <%if(saldoParticipante<=0){
                        contadorNegativos++;
                        mostrarBotonAceptacion = false;
                        %>
                    <td BGCOLOR="#FFE0ED" class="lista" align="right"><%=df.format(saldoParticipante)%></td>
                    <%}else{%>
                    <td BGCOLOR="#C9E0ED" class="lista" align="right"><%=df.format(saldoParticipante)%></td>
                    <%}}%>
                    <input type="hidden" name="montos" value="<%=saldoParticipante%>">
                    <%if(tipo.equals("1")){%>
                    <input type="hidden" name="montoPrestamo" value="<%=montoPrestamosValidos[j]%>">
                    <td BGCOLOR="#C9E0ED" class="lista" align="right"><%=montoPrestamosValidos[j]%></td>

                    <%
                    j++;
}%>
                    <td BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getClabe()%></td>
                    <td BGCOLOR="#C9E0ED" class="lista"><%=bancos.get(dip.getBanco())%></td>
				</tr>
				<%}
				}%>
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
            <A HREF="javascript:validaEnvio();"><img src="../imagenes/botonContinuar.gif" border="0" alt=""/></A><%}%>     <a href="../operacionDispersiones/menuCartasDispersion.jsp?plan=<%=numPlan%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=buscar%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>
        <%}else{%>
            <input type="hidden" name="comision" value="si">
           <%
           if(contador==0 && contadorNegativos==0){%>
            <A HREF="javascript:validaEnvio();"><img src="../imagenes/botonContinuar.gif" border="0" alt=""/></A><%}%>     <a href="../operacionDispersiones/menuCartasDispersion.jsp?plan=<%=numPlan%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=buscar%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>
        <%}%>
		</td>
	</tr>
</table>
</form>
<%@ include file="../operacion/base.jsp" %>