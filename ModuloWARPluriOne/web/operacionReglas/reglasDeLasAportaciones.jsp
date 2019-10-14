<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<script type="text/javascript">
function float_data(txt){
    if(event.keyCode > 47 && event.keyCode < 58 || event.keyCode == 46){
        var txtbx=document.getElementById(txt);
        var amount = document.getElementById(txt).value;
        var present=0;
        var count=0;
        do{
            present=amount.indexOf(".",present);
            if(present!=-1){
                count++;
                present++;
            }
        }while(present!=-1);
        if(present==-1 && amount.length==0 && event.keyCode == 46){
                event.keyCode=0;//alert("Wrong position of decimal point not  allowed !!");
                return false;
        }
        if(count>=1 && event.keyCode == 46){
                event.keyCode=0;//alert("Only one decimal point is allowed !!");
                return false;
        }
        if(count==1){
            var lastdigits=amount.substring(amount.indexOf(".")+1,amount.length);
            if(lastdigits.length>=2){//alert("Two decimal places only allowed");
                event.keyCode=0;
                return false;
            }
        }
        return true;
    }else{
        event.keyCode=0;//alert("Only Numbers with dot allowed !!");
        return false;
    }
}
</script>
<%
if(objGrupo!=null){
    Hashtable parametros            =	new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    long fechaProximaAportacion     =	Long.parseLong((String)parametros.get("4"));
    String[] tipoArchivoAportacion  =	{"Sin información de Salario","Con información de Salario","Monex", "Monex Multiplan", "Fonac", "Infonavit","Educacional","-"};

    Hashtable parametrosEtiquetas = null;

    String etiquetaPatrimonial = "Patrimonial";
    String etiquetaOrdinaria = "Ordinaria";
    String etiquetaUniversitaria = "Universitaria";
    String etiquetaExtraordinaria = "Extraordinaria";

    if(((String)parametros.get("59")).equals("3")||((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

        if((parametrosEtiquetas.get("1001"))!=null){
            etiquetaPatrimonial = (String)parametrosEtiquetas.get("1001");
        }
        if((parametrosEtiquetas.get("1002"))!=null){
            etiquetaOrdinaria = (String)parametrosEtiquetas.get("1002");
        }
        if((parametrosEtiquetas.get("1003"))!=null){
            etiquetaUniversitaria = (String)parametrosEtiquetas.get("1003");
        }
        if((parametrosEtiquetas.get("1026"))!=null){
            etiquetaExtraordinaria = (String)parametrosEtiquetas.get("1026");
        }
    }

%>
<script src="../popcalendar.js" type=""></script>
<script src="../resources/general.js" type="text/javascript"></script>
<script src="../resources/validaciones.js" type="text/javascript"></script>
<script>
function validaPlanSeleccionado(){
    if(document.reglasDeAportaciones.tipoArchivoUtilizado.options[document.reglasDeAportaciones.tipoArchivoUtilizado.selectedIndex].value=='Monex Multiplan'){
        document.reglasDeAportaciones.parametrosMultiplan.style.display='none';
	}else{
        document.reglasDeAportaciones.parametrosMultiplan.style.display='block';
    }
}
</script>
<BR><BR>
<CENTER>
<TABLE width="40%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE LAS APORTACIONES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <FORM METHOD="POST" ACTION="reglasDeAportacionesAceptado.jsp" name="reglasDeAportaciones">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%" align="center">
                <input type="hidden" name="fechaProximaAportacion" value="0" />
                <input type="hidden" name="primerDia" value="0" />
                <input type="hidden" name="segundoDia" value="0" />
                
                <!--
                <TR>
                    <TD CLASS="campo" >Fecha de Pr&oacute;xima Aportaci&oacute;n (Amortizaciones):</TD>
                    <TD><input name="fechaProximaAportacion" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaProximaAportacion)%>" readonly="readonly"><SCRIPT type=""> 
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reglasDeAportaciones.fechaProximaAportacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                        }
                        </SCRIPT>
                    </TD>
                </TR>
                -->
		<TR>
                    <TD CLASS="campo">Periodicidad:</TD>
                    <TD width="200" align="left"><SELECT size="1" name="periodicidad"> 
                    <%
                    for(int i=0;i<sis.neg.NegConstantes.TIPO_DE_NOMINA.length;i++){
                        String cad="";
			if(parametros.get("5").equals(sis.neg.NegConstantes.TIPO_DE_NOMINA[i])) cad="selected"; %>
			<OPTION <%=cad%>><%=sis.neg.NegConstantes.TIPO_DE_NOMINA[i]%></OPTION>
                    <%}%>
                    </SELECT>
                    </TD>
		</TR>
		<TR>
                    <TD CLASS="campo" align="left">Tipo de archivo utilizado</TD>
                    <TD width="200" align="left" colspan="2"><SELECT size="1" name="tipoArchivoUtilizado" ID="tipoArchivoUtilizado" ONCHANGE="validaPlanSeleccionado()">
                    <%
                    for(int i=0;i<tipoArchivoAportacion.length;i++){
                        String cad="";
			if(((String) session.getAttribute("plan")).equals("1")){
                            if(i == 0 || i==1 || i==2 || i==4 || i==5 || i==6 || i==7){
                                if(tipoArchivoAportacion[Integer.parseInt((String)parametros.get("59"))].equals(tipoArchivoAportacion[i])) cad="selected"; %>
                                    <OPTION VALUE="<%=tipoArchivoAportacion[i]%>" <%=cad%>><%=tipoArchivoAportacion[i]%></OPTION>
				<%}}else if(((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4") ){
				if(i == 0 || i==1 || i==2 || i==3 || i==5 || i==6){
                                    if(tipoArchivoAportacion[Integer.parseInt((String)parametros.get("59"))].equals(tipoArchivoAportacion[i])) cad="selected"; %>
                                    <OPTION VALUE="<%=tipoArchivoAportacion[i]%>" <%=cad%>><%=tipoArchivoAportacion[i]%></OPTION>
				<%}}%>
                    <%}%>
                    </SELECT>
                    </TD>
		</TR>
                
                <%if(plan.equals("1") || plan.equals("3") ){%>
                <TR>
                    <TD CLASS="campo" width="800">Utilizar Descuento de Aportaciones:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="param248">
                            <OPTION selected value="<%=parametros.get("248")%>"><%=parametros.get("248")%></OPTION>
                            <%if(((String)(parametros.get("248"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                
                <%if(((String)parametros.get("59")).equals("3")){%>
                <TR>
                    <TD CLASS="campo" width="800">Monto mínimo Descuento Aportación <%=etiquetaPatrimonial%>:</TD>
                    <TD><input type="text" name="param249" value="<%=(String)parametros.get("249")%>" size="5" maxlength="5" onkeypress="return float_data(this.id);" ></TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Monto mínimo Descuento Aportación <%=etiquetaOrdinaria%>:</TD>
                    <TD><input type="text" name="param250" value="<%=(String)parametros.get("250")%>" size="5" maxlength="5" onkeypress="return float_data(this.id);"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Monto mínimo Descuento Aportación <%=etiquetaUniversitaria%>:</TD>
                    <TD><input type="text" name="param251" value="<%=(String)parametros.get("251")%>" size="5" maxlength="5" onkeypress="return float_data(this.id);"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Monto mínimo Descuento Aportación <%=etiquetaExtraordinaria%>:</TD>
                    <TD><input type="text" name="param252" value="<%=(String)parametros.get("252")%>" size="5" maxlength="5" onkeypress="return float_data(this.id);"></TD>
		</TR>
                <%}else{%>
                <TR>
                    <TD CLASS="campo" width="800">Monto mínimo Descuento Aportación Empleado:</TD>
                    <TD><input type="text" name="param250" value="<%=(String)parametros.get("250")%>" size="5" maxlength="5" onkeypress="return float_data(this.id);"></TD>
		</TR>
                <input type="hidden" name="param249" value="0" />
                <input type="hidden" name="param251" value="0" />
                <input type="hidden" name="param252" value="0" />
                <%}%>

                <%}else{%>
                <input type="hidden" name="param248" value="No" />
                <input type="hidden" name="param249" value="0" />
                <input type="hidden" name="param250" value="0" />
                <input type="hidden" name="param251" value="0" />
                <input type="hidden" name="param252" value="0" />
                <%}%>
                
                <TR>
                    <TD CLASS="campo" width="800">Empresa tipo Jabil:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="empresaTipoJabil">
                            <OPTION selected value="<%=parametros.get("212")%>"><%=parametros.get("212")%></OPTION>
                            <%if(((String)(parametros.get("212"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Porcentaje Reserva Empresa tipo Jabil:</TD>
                    <TD><input type="text" name="param216" value="<%=(String)parametros.get("216")%>" size="5" maxlength="5" onkeypress="return float_data(this.id);"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Cuenta Depósitos (Jabil):</TD>
                    <TD><input type="text" name="param239" value="<%=(String)parametros.get("239")%>" size="20" maxlength="50" ></TD>
		</TR>
		<TR>
                    <TD CLASS="campo" width="800">Se utilizará la clasificación por códigos:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="clasificacionCodigos">
                            <OPTION selected value="<%=parametros.get("185")%>"><%=parametros.get("185")%></OPTION>
                            <%if(((String)(parametros.get("185"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                <input type="hidden" name="porcentajeMaximo" value="">
                <input type="hidden" name="porcentajeMaximoRespecto" value="">
                <input type="hidden" name="valorPorcentajeMaximo" value="">
                <input type="hidden" name="mecanicaAportacionMax" value="">
                <input type="hidden" name="montoMaximo" value="">
                <input type="hidden" name="porcentajeMinimo" value="">
                <input type="hidden" name="porcentajeMinimoRespecto" value="">
                <input type="hidden" name="valorPorcentajeMinimo" value="">
                <input type="hidden" name="mecanicaAportacionMin" value="">
                <input type="hidden" name="montoMinimo" value="">
                
                <%if(((String)parametros.get("59")).equals("3")||((String)parametros.get("59")).equals("6")){%>
                <TR>
                    <TD CLASS="campo">Patrimonial:</TD>
                    <TD><input type="text" <%if((parametrosEtiquetas.get("1001"))!=null && (!(parametrosEtiquetas.get("1001")).equals("null"))){%>value="<%=parametrosEtiquetas.get("1001")%>"<%}else{%>value="Patrimonial"<%}%>  name="patrimonial" size="15" maxlength="25"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Ordinaria:</TD>
                    <TD><input type="text" <%if((parametrosEtiquetas.get("1002"))!=null && (!(parametrosEtiquetas.get("1002")).equals("null"))){%>value="<%=parametrosEtiquetas.get("1002")%>"<%}else{%>value="Ordinaria"<%}%> name="ordinaria" size="15" maxlength="25"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Universitaria:</TD>
                    <TD><input type="text" <%if((parametrosEtiquetas.get("1003"))!=null && (!(parametrosEtiquetas.get("1003")).equals("null"))){%>value="<%=parametrosEtiquetas.get("1003")%>"<%}else{%>value="Universitaria"<%}%> name="universitaria" size="15" maxlength="25"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Extraordinaria:</TD>
                    <TD><input type="text" <%if((parametrosEtiquetas.get("1026"))!=null && (!(parametrosEtiquetas.get("1026")).equals("null"))){%>value="<%=parametrosEtiquetas.get("1026")%>"<%}else{%>value="Extraordinaria"<%}%> name="extraordinaria" size="15" maxlength="25"></TD>
		</TR>
                <%}%>
                <%if(((String)parametros.get("59")).equals("3")){%>
		<TR ID="parametrosMultiplan" STYLE="display:none">
                    <TD CLASS="campo">Comisión por Depósito <%=etiquetaExtraordinaria%></TD>
                    <TD><input type="text" value="<%=parametros.get("79")%>" name="comDepExtr" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaPatrimonial%>. Máximo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("100")%>" name="ap1" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaPatrimonial%>. Máximo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("101")%>" name="ap2" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaPatrimonial%>. Mínimo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("102")%>" name="ap3" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaPatrimonial%>. Mínimo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("103")%>" name="ap4" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaPatrimonial%>. Incrementos (%):</TD>
                    <TD><input type="text" value="<%=parametros.get("104")%>" name="ap5" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaOrdinaria%>. Máximo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("105")%>" name="ao1" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaOrdinaria%>. Máximo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("106")%>" name="ao2" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaOrdinaria%>. Mínimo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("107")%>" name="ao3" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaOrdinaria%>. Mínimo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("108")%>" name="ao4" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaUniversitaria%>. Máximo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("109")%>" name="au1" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaUniversitaria%>. Máximo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("110")%>" name="au2" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaUniversitaria%>. Mínimo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("111")%>" name="au3" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaUniversitaria%>. Mínimo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("112")%>" name="au4" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaExtraordinaria%>. Mínimo Inicial para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("113")%>" name="ae1" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaExtraordinaria%>. Máximo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("114")%>" name="ae2" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaExtraordinaria%>. Máximo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("115")%>" name="ae3" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Aportación <%=etiquetaExtraordinaria%>. Mínimo para Aportar (% del Salario):</TD>
                    <TD><input type="text" value="<%=parametros.get("116")%>" name="ae4" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Aportación <%=etiquetaExtraordinaria%>. Mínimo para Aportar (Monto):</TD>
                    <TD><input type="text" value="<%=parametros.get("117")%>" name="ae5" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
		</TR>
                
                <TR>
                    <TD colspan="4">&nbsp;</TD>
		</TR>
                
                <TR>
                    <TD CLASS="campo" width="800">Mostrar - Personas designadas:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="mPersonasDesignadas">
                            <OPTION selected value="<%=parametros.get("240")%>"><%=parametros.get("240")%></OPTION>
                            <%if(((String)(parametros.get("240"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Mostrar - Beneficiarios Aportaciones:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="mBeneficiariosAportaciones">
                            <OPTION selected value="<%=parametros.get("241")%>"><%=parametros.get("241")%></OPTION>
                            <%if(((String)(parametros.get("241"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Mostrar - Beneficiarios Seguros:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="mBeneficiariosSeguros">
                            <OPTION selected value="<%=parametros.get("242")%>"><%=parametros.get("242")%></OPTION>
                            <%if(((String)(parametros.get("242"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Mostrar - Seguros/Aseguradora:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="mAseguradora">
                            <OPTION selected value="<%=parametros.get("243")%>"><%=parametros.get("243")%></OPTION>
                            <%if(((String)(parametros.get("243"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" width="800">Mostrar - Resumen Universitarias:</TD>
                    <TD width="400" align="left">
                        <SELECT size="1" name="mResumenUniversitarias">
                            <OPTION selected value="<%=parametros.get("244")%>"><%=parametros.get("244")%></OPTION>
                            <%if(((String)(parametros.get("244"))).equals("Si")){%>
                            <OPTION value="No">No</OPTION>
                            <%}else{%>
                            <OPTION value="Si">Si</OPTION>
                            <%}%>
			</SELECT>
                    </TD>
		</TR>
                
                <%}else{%>
                    <input type="hidden" name="mPersonasDesignadas" value="No">
                    <input type="hidden" name="mBeneficiariosAportaciones" value="No">
                    <input type="hidden" name="mBeneficiariosSeguros" value="No">
                    <input type="hidden" name="mAseguradora" value="No">
                    <input type="hidden" name="mResumenUniversitarias" value="No">
                <%}%>
		<TR>
                    <TD colspan="4">&nbsp;</TD>
		</TR>
		<TR>
                    <TD ALIGN="CENTER" colspan="4">
                        <A HREF="javascript:document.reglasDeAportaciones.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
			<A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </TD>
		</TR>
            </TABLE>
            </CENTER>
            </FORM>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
<%}else{
response.sendRedirect("../operacion/entradaUsuario.jsp");
%>
<%}%>