<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,sis.dat.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

    String lista[] = request.getParameterValues("lista");
%>

<script src="../popcalendar.js" ></script>
<script>
    function validaFecha(fecha,id){
	try{
            var r = fecha.value;

            if(!validarFormatoFecha(r)){
                showElemento(id); 
                fecha.focus();
            }else{
                hideElemento(id);
            }
	}catch(err){
            alert(err.description);
	}
    }
    
    function validarFormatoFecha(fecha){
        var dtCh= "/";
	var minYear=1900;
	var maxYear=2100;
	
        function isInteger(s){
		var i;
		for (i = 0; i < s.length; i++){
			var c = s.charAt(i);
			if (((c < "0") || (c > "9"))) return false;
		}
		return true;
	}
	function stripCharsInBag(s, bag){
		var i;
		var returnString = "";
		for (i = 0; i < s.length; i++){
			var c = s.charAt(i);
			if (bag.indexOf(c) == -1) returnString += c;
		}
		return returnString;
	}
	function daysInFebruary (year){
		return (((year % 4 == 0) && ( (!(year % 100 == 0)) || (year % 400 == 0))) ? 29 : 28 );
	}
	function DaysArray(n) {
		for (var i = 1; i <= n; i++) {
			this[i] = 31
			if (i==4 || i==6 || i==9 || i==11) {this[i] = 30}
			if (i==2) {this[i] = 29}
		}
		return this
	}
	function isDate(dtStr){
		var daysInMonth = DaysArray(12)
		var pos1=dtStr.indexOf(dtCh)
		var pos2=dtStr.indexOf(dtCh,pos1+1)
		var strDay=dtStr.substring(0,pos1)
		var strMonth=dtStr.substring(pos1+1,pos2)
		var strYear=dtStr.substring(pos2+1)
		strYr=strYear
		if (strDay.charAt(0)=="0" && strDay.length>1) strDay=strDay.substring(1)
		if (strMonth.charAt(0)=="0" && strMonth.length>1) strMonth=strMonth.substring(1)
		for (var i = 1; i <= 3; i++) {
			if (strYr.charAt(0)=="0" && strYr.length>1) strYr=strYr.substring(1)
		}
		month=parseInt(strMonth)
		day=parseInt(strDay)
		year=parseInt(strYr)
		if (pos1==-1 || pos2==-1){
			return false
		}
		if (strMonth.length<1 || month<1 || month>12){
			return false
		}
		if (strDay.length<1 || day<1 || day>31 || (month==2 && day>daysInFebruary(year)) || day > daysInMonth[month]){
			return false
		}
		if (strYear.length != 4 || year==0 || year<minYear || year>maxYear){
			return false
		}
		if (dtStr.indexOf(dtCh,pos2+1)!=-1 || isInteger(stripCharsInBag(dtStr, dtCh))==false){
			return false
		}
		return true
	}
	if(isDate(fecha)){
		return true;
	}else{
		return false;
	}
    }
    
    function showElemento(s){
        document.getElementById(s).style.display='block'
    }

    function hideElemento(h){
        document.getElementById(h).style.display='none'
}    
</script>
<BR><BR>
<CENTER>
<form name="listaParticipantesActualizacion" method="post" action="../operacionPlanEducacional/solicitaActualizacion.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Información Adicional</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="5">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Contrato</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Unidades</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Contratado</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Año de Maduración</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiario</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de plan</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de nacimiento</TD>
                </TR>
                <input type="hidden" name="numeroParticipantes" value="<%=lista.length%>">
                <%
                sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
		
                for(int i=0; i<lista.length; i++){
                    ObjParticipante objParticipante = new ObjParticipante();
                    objParticipante = epr.buscaParticipante(Integer.parseInt(lista[i]));
                    DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante)epr.traeInformacionParticipante(objParticipante.getIdParticipante());
                %>
            <TR>
                <TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
		<input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="contrato<%=i%>"             <%if(null==datInformacionParticipante.getContrato()){%>             value=""<%}else{%>value="<%=datInformacionParticipante.getContrato()%>"<%}%>           size="8"  maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>" /></TD>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="unidades<%=i%>"             <%if(null==datInformacionParticipante.getUnidades()){%>             value=""<%}else{%>value="<%=datInformacionParticipante.getUnidades()%>"<%}%>           size="8"  maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>" /></TD>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="montoContratado<%=i%>"      <%if(null==datInformacionParticipante.getMontoContratado()){%>      value=""<%}else{%>value="<%=datInformacionParticipante.getMontoContratado()%>"<%}%>    size="8"  maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>" /></TD>
        	<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="anioMaduracion<%=i%>"       <%if(null==datInformacionParticipante.getAnioDeMaduracion()){%>     value=""<%}else{%>value="<%=datInformacionParticipante.getAnioDeMaduracion()%>"<%}%>   size="8"  maxlength="10" onkeyup="validaFecha(this,'validacion<%=i%>')" onblur="validaFecha(this,'validacion<%=i%>')" /><div id="validacion<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">Fecha incorrecta.</font></div></TD>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="beneficiario<%=i%>"         <%if(null==datInformacionParticipante.getBeneficiario()){%>         value=""<%}else{%>value="<%=datInformacionParticipante.getBeneficiario()%>"<%}%>       size="25" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>" /></TD>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="tipoDePlan<%=i%>"           <%if(null==datInformacionParticipante.getTipoDePlan()){%>           value=""<%}else{%>value="<%=datInformacionParticipante.getTipoDePlan()%>"<%}%>         size="8"  maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>" /></TD>
		<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><input type="text" name="fechaDeNacimiento<%=i%>"    <%if(null==datInformacionParticipante.getFechaDeNacimiento()){%>    value=""<%}else{%>value="<%=datInformacionParticipante.getFechaDeNacimiento()%>"<%}%>  size="8"  maxlength="10" onkeyup="validaFecha(this,'validacion2<%=i%>')" onblur="validaFecha(this,'validacion2<%=i%>')" /><div id="validacion2<%=i%>" style="display: none"><br /><font color="#FF0000" size="1">Fecha incorrecta.</font></div></TD>
                <%}%>
            </TABLE>
            <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif" name="enviar" onclick="submit();"> 
            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>