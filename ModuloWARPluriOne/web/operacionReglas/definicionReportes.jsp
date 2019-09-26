<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Hashtable parametros = new Hashtable();
try{
    parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
}catch(Exception e){
    System.out.println("Desde definicionReportes.jsp hay una excepcion >>"+e.getMessage());
}

String[] tipoCalculadora  =	{"Ninguna","De Prestamos","De Universidades","De Prestamos General"};

int PARAMETROSSECCIONLIQUIDADOS=3;

String valoresReporte = (String)parametros.get("11");
String numeroEmpleado = (String)parametros.get("68");
String periodoReporte = (String)parametros.get("70");
String tipoArchivoAportacion = (String)parametros.get("59");
String datoParaDigitoVerificador = (String)parametros.get("75");
String numReferencias = (String)parametros.get("77");

String tipo_porcentaje_intereses = (String)parametros.get("155");

//Etiquetas de comisiones:
String comisionPorAdministracion = (String)parametros.get("206");
String comision2 = (String)parametros.get("207");
String comision3 = (String)parametros.get("208");
String comision4 = (String)parametros.get("209");
String comision5 = (String)parametros.get("210");

String ap1="Empresa";
String ap2="Empleado";
String ap3="Voluntaria";
String ap7="Extraordinaria";

String ap4 = "Retiro Empresa";
String ap5 = "Retiro Participante";
String ap6 = "Retiro Participante Voluntaria";
String ap8 = "Retiro Extraordinaria";

String cap1="Intereses Recibidos por Préstamos";
String cap2="Interes Recibido por Diferencia en Liquidacion";
String cap3="Total recibido";
String cap4="Pago Excedido";
String cap5="Intereses Pago Excedido";

if(plan.equals("3")||plan.equals("4")){
  if(tipoArchivoAportacion.equals("3")||tipoArchivoAportacion.equals("6")){//Monex multiplan 3
    Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

    ap1=ap1.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
    ap2=ap2.replaceAll("Empleado",(String)parametrosEtiquetas.get("1002"));
    ap3=ap3.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
    ap4=ap4.replaceAll("Empresa",(String)parametrosEtiquetas.get("1001"));
    ap5=ap5.replaceAll("Participante",(String)parametrosEtiquetas.get("1002"));
    ap6=ap6.replaceAll("Participante Voluntaria",(String)parametrosEtiquetas.get("1003"));
    ap7=ap7.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
    ap8=ap8.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
 }
}

if(tipoArchivoAportacion.equals("4")){    //infonavit 
    ap1=ap1.replaceAll("Empresa","Quincenal");
    ap2=ap2.replaceAll("Empleado","Sindicato");
    ap3=ap3.replaceAll("Voluntaria","Gobierno");
    cap1="CAPITALIZABLES GOBIERNO FEDERAL: Inicial";
    cap2="CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso";
    cap3="CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)";
    cap4="CAPITALIZABLES GOBIERNO FEDERAL: Reembolso de Dividendos";
    cap5="CAPITALIZABLES GOBIERNO FEDERAL: Total";
  }
//Opciones para los Reportes (Posicion)

/*
EGRESOS

PRESTAMOS
   8 Prestamo
   9 Int.Prestamo
   10 Comision Prestamo
   11 Prepago Capital
   12 Prepago Intereses
   13 Total Prepagos
   25 Total Prestamos

RETIROS
   14 Patrimonial
   15 Ordinaria
   22 Universitaria
   32 Extraordinaria
   16 Total retiros
   43 Retiro de Pago Excedido

PRIMA SEGURO DE VIDA
   34

COMISIONES
   33 Comisión por Depósitos Extraordinarios
   37 Comisión por Administración
   54 Comisión 2
   55 Comisión 3
   56 Comisión 4
   57 Comisión 5
   36 Comisión por Liquidación
   35 Total Comisiones

TRANSITO
   17 Movimientos en Transito
   18 Int Mov. Transitto
*/

Vector arregloFA = new Vector();
	arregloFA.add(new String[] {"0","Aportación " + ap1});
	arregloFA.add(new String[] {"1","Interés Aportación " + ap1});
	arregloFA.add(new String[] {"2","Aportación " + ap2});
	arregloFA.add(new String[] {"3","Interés Aportación " + ap2});
	arregloFA.add(new String[] {"4","Aportación " + ap3});
	arregloFA.add(new String[] {"5","Interés Aportación "+ap3});
	arregloFA.add(new String[] {"6","Total de Aportaciones"});
	arregloFA.add(new String[] {"7","Total de Intereses"});
	arregloFA.add(new String[] {"8","Préstamos"});
	arregloFA.add(new String[] {"9","Interes sobre Préstamos"});
	arregloFA.add(new String[] {"10","Comisiones"});
	arregloFA.add(new String[] {"11","Pago Capital"});
	arregloFA.add(new String[] {"12","Pago Intereses"});
	arregloFA.add(new String[] {"13","Total Pagos"});
	arregloFA.add(new String[] {"14",ap4});
	arregloFA.add(new String[] {"15",ap5});
	arregloFA.add(new String[] {"22",ap6});
        arregloFA.add(new String[] {"43","Retiro de Pago Excedido"});
	arregloFA.add(new String[] {"16","Total Retiros"});
	arregloFA.add(new String[] {"17","Movimientos en Tránsito"});
	arregloFA.add(new String[] {"18","Intereses Movimientos en Tránsito"});
	arregloFA.add(new String[] {"19",cap4});
	arregloFA.add(new String[] {"20",cap5});
	arregloFA.add(new String[] {"21",cap1});
	arregloFA.add(new String[] {"25","Total Préstamos"});
	arregloFA.add(new String[] {"26",cap2});
	arregloFA.add(new String[] {"27",cap3});
	arregloFA.add(new String[] {"28","Ahorro de liquidaciones"});
	arregloFA.add(new String[] {"29","Ahorro de liquidaciones acumulado"});
	arregloFA.add(new String[] {"30","Recuperación de Prestamos por liquidaciones"});
        arregloFA.add(new String[] {"44","Recuperación de Retiros por liquidaciones"});
	arregloFA.add(new String[] {"31","Total de intereses: Participantes Activos y Liquidados"});
	arregloFA.add(new String[] {"36","Comisión por Liquidación"});
	arregloFA.add(new String[] {"37",comisionPorAdministracion});
	arregloFA.add(new String[] {"39","Comisión por Retiro"});
	arregloFA.add(new String[] {"35","Total Comisiones"});
	arregloFA.add(new String[] {"38","Premio al Ahorro"});

	arregloFA.add(new String[] {"40","Saldo"});
	arregloFA.add(new String[] {"41","Saldo total a liquidar"});
	arregloFA.add(new String[] {"42","Fecha de Liquidacion"});
	arregloFA.add(new String[] {"45","Recuperación de Comisión por Administración"});
        arregloFA.add(new String[] {"46","Recuperación de Comision de Retiro"});
        
        arregloFA.add(new String[] {"47","Retiro de interés " + ap1});
        arregloFA.add(new String[] {"48","Retiro de interés " + ap2});
        arregloFA.add(new String[] {"49","Retiro de interés " + ap3});
        arregloFA.add(new String[] {"50","Retiro de interés Pago Excedido"});
        arregloFA.add(new String[] {"51","Retiro de intereses recibidos por préstamos"});
        arregloFA.add(new String[] {"52","Retiro de intereses recibidos por liquidación"});
        arregloFA.add(new String[] {"53","Retiro de Premio al Ahorro"});
        
        
if((plan.equals("3")&tipoArchivoAportacion.equals("3")) || plan.equals("4")){
	arregloFA.add(new String[] {"23","Aportación " + ap7});
	arregloFA.add(new String[] {"24","Interes Aportación " + ap7});
        arregloFA.add(new String[] {"32",ap8});
	arregloFA.add(new String[] {"33","Comisión por Depósito " + ap7});
	arregloFA.add(new String[] {"34","Prima Seguro de vida"});
}
        arregloFA.add(new String[] {"54",comision2});
	arregloFA.add(new String[] {"55",comision3});
	arregloFA.add(new String[] {"56",comision4});
	arregloFA.add(new String[] {"57",comision5});

while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE+PARAMETROSSECCIONLIQUIDADOS) valoresReporte+="0";

Vector arregloPP = new Vector();
String[] encabezadoReporte = ((String)parametros.get("154")).split(",");
if(plan.equals("2")){
/* Publicando textos personalizados en los encabezados del Reporte */
String txtAportacion = encabezadoReporte[0];
String txtInteres = encabezadoReporte[1];
String txtAportaciones = encabezadoReporte[2];
String txtIntereses = encabezadoReporte[3];
String txtEmpresa = encabezadoReporte[4];
String txtEmpleado = encabezadoReporte[5];
String txtBasica = encabezadoReporte[6];
String txtAdicional = encabezadoReporte[7];
String txtComplementaria = encabezadoReporte[8];
String txtComplementariaExcedida = encabezadoReporte[9];
/* Fin de la publicación de textos personalizados en los encabezados del Reporte */

    arregloPP.add(new String[] {"1",txtAportacion+" de la "+txtEmpresa+" "+txtBasica});
	arregloPP.add(new String[] {"2",txtAportacion+" de la "+txtEmpresa+" "+txtAdicional});
	arregloPP.add(new String[] {"3",txtAportacion+" del "+txtEmpleado+" "+txtBasica});
	arregloPP.add(new String[] {"4",txtAportacion+" del "+txtEmpleado+" "+txtAdicional});
	arregloPP.add(new String[] {"5",txtAportacion+" del "+txtEmpleado+" "+txtComplementaria});
	arregloPP.add(new String[] {"6",txtInteres+" de la "+txtAportacion+" de la "+txtEmpresa+" "+txtBasica});
	arregloPP.add(new String[] {"7",txtInteres+" de la "+txtAportacion+" de la "+txtEmpresa+" "+txtAdicional});
	arregloPP.add(new String[] {"8",txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtBasica});
	arregloPP.add(new String[] {"9",txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtAdicional});
	arregloPP.add(new String[] {"10",txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtComplementaria});
	arregloPP.add(new String[] {"13",txtAportacion+" del "+txtEmpleado+" "+txtComplementariaExcedida});
	arregloPP.add(new String[] {"16",txtInteres+" de la "+txtAportacion+" del "+txtEmpleado+" "+txtComplementariaExcedida});
	arregloPP.add(new String[] {"17","Movimientos en Tránsito"});
	arregloPP.add(new String[] {"18","Intereses de Movimientos en Tránsito"});
	arregloPP.add(new String[] {"19","Liquidación"});
        arregloPP.add(new String[] {"20","Total de "+txtAportaciones});
        arregloPP.add(new String[] {"21","Total de "+txtIntereses});
        arregloPP.add(new String[] {"22","Saldo Neto"});
        arregloPP.add(new String[] {"23","Saldo en Tránsito"});
        arregloPP.add(new String[] {"24","Saldo con Cuenta Empresa"});
        arregloPP.add(new String[] {"25","Saldo de " + (String)parametros.get("156")});
        arregloPP.add(new String[] {"26","Comision por Liquidación"});
        arregloPP.add(new String[] {"27","Comision por Administración"});
}
%>
<script src="../resources/general.js" type="text/javascript"></script>
<script type="text/javascript" src="../resources/tiny_mce/tiny_mce.js"></script>
<script type="text/javascript">
<!--
    var mensajes = "";
    num=0;
    numpromotor=0;
    numAnalista=0;

    function crear(obj) {
        num++;
        fi = document.getElementById('fiel');
	contenedor = document.createElement('div');
	contenedor.id = 'div'+num;
	fi.appendChild(contenedor);

	ele = document.createElement('input');
	ele.type = 'image';
	ele.src='../imagenes/personal.gif';
	contenedor.appendChild(ele);

	ele = document.createElement('span');
	ele.innerHTML='&nbsp;';
	contenedor.appendChild(ele);

	ele = document.createElement('input');
	ele.type = 'text';
	ele.size='40';
	ele.name = 'text';
	contenedor.appendChild(ele);
	ele = document.createElement('span');
	ele.innerHTML='&nbsp;';
	contenedor.appendChild(ele);

	ele = document.createElement('input');
	ele.type = 'image';
	ele.value = 'Borrar';
	ele.name = 'div'+num;
	ele.src='../imagenes/button_cancel.gif';
	ele.onclick = function () {borrar(this.name)}
	contenedor.appendChild(ele);
    }

    function crearPromotor(obj) {
        numpromotor++;
	fi2 = document.getElementById('fielPromotor');
	contenedor = document.createElement('div');
        contenedor.id = 'divPromotor'+numpromotor;
	fi2.appendChild(contenedor);

	ele = document.createElement('input');
	ele.type = 'image';
	ele.src='../imagenes/personal.gif';
	contenedor.appendChild(ele);

	ele = document.createElement('span');
	ele.innerHTML='&nbsp;';
	contenedor.appendChild(ele);

	ele = document.createElement('input');
	ele.type = 'text';
	ele.size='40';
	ele.name = 'textPromotor';
	contenedor.appendChild(ele);

	ele = document.createElement('span');
	ele.innerHTML='&nbsp;';
	contenedor.appendChild(ele);

	ele = document.createElement('input');
	ele.type = 'image';
	ele.value = 'Borrar';
	ele.name = 'divPromotor'+numpromotor;
	ele.src='../imagenes/button_cancel.gif';
	ele.onclick = function () {borrarPromotor(this.name)}
	contenedor.appendChild(ele);
    }

    function crearAnalista(obj) {
        numAnalista++;
	fi2 = document.getElementById('fielAnalista');
	contenedor = document.createElement('div');
	contenedor.id = 'divAnalista'+numAnalista;
	fi2.appendChild(contenedor);

	ele = document.createElement('input');
	ele.type = 'image';
	ele.src='../imagenes/personal.gif';
	contenedor.appendChild(ele);

	ele = document.createElement('span');
	ele.innerHTML='&nbsp;';
	contenedor.appendChild(ele);

	ele = document.createElement('input');
	ele.type = 'text';
	ele.size='40';
	ele.name = 'textAnalista';
	contenedor.appendChild(ele);

	ele = document.createElement('span');
	ele.innerHTML='&nbsp;';
	contenedor.appendChild(ele);

	ele = document.createElement('input');
	ele.type = 'image';
	ele.value = 'Borrar';
	ele.name = 'divAnalista'+numAnalista;
	ele.src='../imagenes/button_cancel.gif';
	ele.onclick = function () {borrarAnalista(this.name)}
	contenedor.appendChild(ele);
    }

    function borrar(obj) {
        fi = document.getElementById('fiel');
	fi.removeChild(document.getElementById(obj));
    }

    function borrarPromotor(obj) {
        fi2 = document.getElementById('fielPromotor');
	fi2.removeChild(document.getElementById(obj));
    }

    function borrarAnalista(obj) {
        fi2 = document.getElementById('fielAnalista');
	fi2.removeChild(document.getElementById(obj));
    }

    function borrarComponente(id) {
        var campoBorrar=document.getElementById('borrar'+id);
	var campoNombre=document.getElementById('text'+id);
	campoNombre.disabled="disabled";
	return false;
    }

    function borrarComponentePromotor(id) {
        var campoBorrarPromotor=document.getElementById('borrarPromotor'+id);
	var campoNombrePromotor=document.getElementById('textPromotor'+id);
	campoNombrePromotor.disabled="disabled";
	return false;
    }

    function borrarComponenteAnalista(id) {
        var campoBorrarAnalista=document.getElementById('borrarAnalista'+id);
	var campoNombreAnalista=document.getElementById('textAnalista'+id);
	campoNombreAnalista.disabled="disabled";
	return false;
    }

    function activarComponente(id) {
        var str=id;
	var numtext=str.substring(7,str.length);
	var text="text"+numtext;
	var campoNombre=document.getElementById(text);
	campoNombre.disabled=false;
	return false;
    }

    function activarComponentePromotor(id) {
        var str=id;
	var numtext=str.substring(7,str.length);
	var text="textPromotor"+numtext;
	var campoNombre=document.getElementById(text);
	campoNombre.disabled=false;
	return false;
    }
    
    function activarComponenteAnalista(id) {
        var str=id;
	var numtext=str.substring(7,str.length);
	var text="textAnalista"+numtext;
	var campoNombre=document.getElementById(text);
	campoNombre.disabled=false;
	return false;
    }

    function validaClasificacion(){
        if(document.getElementById("conClasificacion").value=="Si"){
            var algunCheck = document.getElementById("secRegion").checked ||
            document.getElementById("secSucursal").checked ||
            document.getElementById("secNomina").checked ||
            document.getElementById("secContrato").checked ||
            document.getElementById("secParticipante").checked
            if(!algunCheck){
                mensajes += "Debe seleccionar algún parámetro de clasificación si desea habilitarla.\n";
            }
            return algunCheck;
	}
	return true;
    }
    
    function validaForm(){
        var isOk = false;
	mensajes = "";
	isOk = validaClasificacion(); // Aqui se pueden agregar las llamadas a otras funciones de validacion
	if(!isOk){
            alert(mensajes);
	}else{
            document.definicionReportes.submit();
	}
    }

	tinyMCE.init({
		// General options
		mode : "exact",
		theme : "advanced",
                elements : "msgDisp",
		plugins : "safari,pagebreak,style,layer,table,save,advhr,advimage,advlink,emotions,iespell,insertdatetime,preview,media,searchreplace,print,contextmenu,paste,directionality,fullscreen,noneditable,visualchars,nonbreaking,xhtmlxtras,template,inlinepopups",

		// Theme options
		theme_advanced_buttons1 : "bold,italic,underline,strikethrough,|,justifyleft,justifycenter,justifyright,justifyfull,|,formatselect,fontselect,fontsizeselect",
		theme_advanced_buttons2 : "bullist,numlist,|,outdent,indent,blockquote,|,undo,redo,|,preview,|,forecolor,backcolor",
		theme_advanced_buttons3 : "tablecontrols,|,sub,sup,|,charmap,emotions",
		theme_advanced_toolbar_location : "top",
		theme_advanced_toolbar_align : "left",
		theme_advanced_resizing : true,

		// Example word content CSS (should be your site CSS) this one removes paragraph margins
		content_css : "../resources/css/word.css",

		// Replace values for the template plugin
		template_replace_values : {
			username : "Some User",
			staffid : "991234"
		}
	});
//-->
</script>
<BR><BR>
<CENTER>
<FORM name="definicionReportes" method="post" action="../operacionReglas/definicionReportesAceptado.jsp" >
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE LOS REPORTES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
	<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Secciones a Mostrar en Reporte De Estado de Cuenta y Liquidaci&oacute;n</TD>
		</TR>
		<%//REPORTES DE FONDO DE AHORRO
			if(plan.equals("1")){
				for(int i=0;i<arregloFA.size();i++){
					String datos[] = (String [])arregloFA.elementAt(i);
					String id = "lista" + datos[0];
					String texto = "" + datos[1];
					int cont = Integer.parseInt(datos[0]);
		%>
		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="texto"><%=texto%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="<%=id%>" value="1" <%if(valoresReporte.charAt(cont)=='1'){%>checked="checked"<%}%>></TD>
		</TR>
		<%              }
                        }
		//REPORTES DE PLAN DE PENSIONES
			else if(plan.equals("2")){
				for(int i=0;i<arregloPP.size();i++){
					String datos[] = (String [])arregloPP.elementAt(i);
					String id = "lista" + datos[0];
					String texto = "" + datos[1];
                    int cont = Integer.parseInt(datos[0]);
                    if(i==12 || i==13 || i==18 || i==19 || i==20){%>
                <input type="hidden" name="<%=id%>" value="1">
                <%  }else{%>
		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="texto"><%=texto%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="<%=id%>" value="1" <%if(valoresReporte.charAt(cont)=='1'){%>checked="checked"<%}%>></TD>
		</TR>
		<%  }
                                }
			}%>
		<%//REPORTES DE CAJA DE AHORRO
			if(plan.equals("3") & ((String)parametros.get("59")).equals("2")){
				for(int i=0;i<arregloFA.size();i++){

					String datos[] = (String [])arregloFA.elementAt(i);
					String id = "lista" + datos[0];
					String texto = "" + datos[1];
					int cont = Integer.parseInt(datos[0]);

					if(i==0 || i==1 || i==14 || i==42 ){%>
					<input type="hidden" name="<%=id%>" value="0">
					<%}else{
		%>
                <TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="texto"><%=texto%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="<%=id%>" value="1" <%if(valoresReporte.charAt(cont)=='1'){%>checked="checked"<%}%>></TD>
		</TR>
		<%                      }
                                }
			}%>
		<%//REPORTES DE CAJA DE AHORRO MONEX MULTIPLAN
			if((plan.equals("3") & ((String)parametros.get("59")).equals("3"))  ||  plan.equals("4") ){
				for(int i=0;i<arregloFA.size();i++){

					String datos[] = (String [])arregloFA.elementAt(i);
					String id = "lista" + datos[0];
					String texto = "" + datos[1];
					int cont = Integer.parseInt(datos[0]);


		%>
                <TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="texto"><%=texto%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="<%=id%>" value="1" <%if(valoresReporte.charAt(cont)=='1'){%>checked="checked"<%}%>></TD>
		</TR>
		<%              }
			}
                if (plan.equals("2")) {
                String[] textoEncabezado = {"Aportación","Interés","Aportaciones","Intereses","Empresa","Empleado","Básica","Adicional","Complementaria","Complementaria Excedida"};
                %>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Textos del Encabezado de los Reportes.</TD>
		</TR>
                <%//REPORTES DE PLAN DE PENSIONES
                    for (int i = 0; i < encabezadoReporte.length; i++) {
                        String id = "enc" + i;
                        String texto = textoEncabezado[i];
                        String valor = encabezadoReporte[i];
                %>
		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="texto"><%=texto%></TD>
                    <TD BGCOLOR="#C9E0ED" align="left"><input type="text" name="<%=id%>" value="<%=valor%>" size="35"></TD>
		</TR>
                <%  }
                }%>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%if( !plan.equals("2") ){%>
                <TR>
                    <TD CLASS="campo">Se mostrará el Cronograma de Prestamos - Tipo Seguimiento de Pagos</TD>
                    <TD><select name="mostrarElCronograma">
                            <option value="Si" <%if(("Si").equalsIgnoreCase((String)parametros.get("176"))){%>selected<%}%>>Si</option>
                            <option value="No" <%if(("No").equalsIgnoreCase((String)parametros.get("176"))){%>selected<%}%>>No</option>
                        </select>
                    </TD>
                </TR>
                <%}else{%>
                <input type="hidden" name="mostrarElCronograma" value="No" />
                <%}%>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%if(((String) session.getAttribute("plan")).equals("1") | ((String) session.getAttribute("plan")).equals("3") | ((String) session.getAttribute("plan")).equals("4")){%>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Proceso de dispersi&oacute;n</TD>
		</TR>
                <TR><TD colspan="2" class="campo">Personas designadas para la dispersión</TD></TR>
		<TR>
                    <TD class="2">
                    <%
                    int j=0;
                    String parametroNum95=(String)parametros.get("95");
                    StringTokenizer listaDeNombres = new StringTokenizer(parametroNum95, ",");
                    %>
                    </TD>
                    <TD>&nbsp;</TD>
		</TR>
		<TR>
                    <TD class="2" colspan="2" >
                    <fieldset id="fiel" style="background:#C9E0ED" >
                    <%while(listaDeNombres.hasMoreElements()){
                        String nombre=(String)listaDeNombres.nextToken();
			j++;
                    %>
                    <div>
                        <input type="image" src="../imagenes/personal.gif" >
			<input type="text" value="<%=nombre.trim()%>" name="text" id="text<%=j%>" size="40" />
			<input  type="image" value="Borrar" name="borrar" id="<%=j%>" onclick='return borrarComponente(this.id)' src="../imagenes/button_cancel.gif">
			<input  type="image" value="Activar" name="activar<%=j%>" id="activar<%=j%>" onclick='return activarComponente(this.name)' src="../imagenes/button_ok.gif">
                    </div>
                    <%}%>
                    </fieldset>
                    </TD>
		</TR>
		<TR>
                    <TD class="2"><input type="button" value="Agregar" onClick="crear(this)" ></TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR><TD colspan="2" class="campo">Personas designadas para promotor</TD></TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD class="2" colspan="2" >
                    <%
                    int x=0;
                    String parametroNum97=(String)parametros.get("97");
                    StringTokenizer listaDeNombresPromotores = new StringTokenizer(parametroNum97, ",");
                    %>
                    <fieldset id="fielPromotor" style="background:#C9E0ED" >
                    <%while(listaDeNombresPromotores.hasMoreElements()){
                        String nombre=(String)listaDeNombresPromotores.nextToken();
			x++;
                    %>
                    <div>
                        <input type="image" src="../imagenes/personal.gif" >
			<input type="text" value="<%=nombre.trim()%>" name="textPromotor" id="textPromotor<%=x%>" size="40" />
			<input  type="image" value="Borrar" name="borrarPromotor" id="<%=x%>" onclick='return borrarComponentePromotor(this.id)' src="../imagenes/button_cancel.gif">
			<input  type="image" value="Activar" name="activar<%=x%>" id="activar<%=x%>" onclick='return activarComponentePromotor(this.name)' src="../imagenes/button_ok.gif">
                    </div>
                    <%}%>
                    </fieldset>
                    </TD>
		</TR>
		<TR>
                    <TD class="2"><input type="button" value="Agregar" onClick="crearPromotor(this)" ></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR><TD colspan="2" class="campo">Persona designada para enviar Correo Electrónico de la Dispersión</TD></TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD class="2" colspan="2" >
                    <%
                    int p=0;
                    String parametroNum150=(String)parametros.get("150");
                    StringTokenizer listaDeCorreos = new StringTokenizer(parametroNum150, ",");
                    %>
                    <fieldset id="fielAnalista" style="background:#C9E0ED" >
                    <%while(listaDeCorreos.hasMoreElements()){
                        String nombre=(String)listaDeCorreos.nextToken();
			p++;
                    %>
                    <div>
                        <input type="image" src="../imagenes/personal.gif" >
			<input type="text" value="<%=nombre.trim()%>" name="textAnalista" id="textAnalista<%=p%>" size="40" />
			<input  type="image" value="Borrar" name="borrarAnalista" id="<%=p%>" onclick='return borrarComponenteAnalista(this.id)' src="../imagenes/button_cancel.gif">
			<input  type="image" value="Activar" name="activar<%=p%>" id="activar<%=p%>" onclick='return activarComponenteAnalista(this.name)' src="../imagenes/button_ok.gif">
                    </div>
                    <%}%>
                    </fieldset>
                    </TD>
		</TR>
		<TR>
                    <TD class="2"><input type="button" value="Agregar" onClick="crearAnalista(this)" ></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Se cobrar&aacute; comisión</TD>
                    <TD><select name="layoutConComision">
                            <option value="Si" <%if(("Si").equalsIgnoreCase((String)parametros.get("146"))){%>selected<%}%>>Si</option>
                            <option value="No" <%if(("No").equalsIgnoreCase((String)parametros.get("146"))){%>selected<%}%>>No</option>
                        </select>
                    </TD>
                </TR>
                <TR>
                    <TD CLASS="campo">Comisión por dispersión:</TD>
                    <TD><input type="text" value="<%=parametros.get("147")%>" name="cargoDispersion" size="20" onKeypress="LP_data()"></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">La comisión se cobrará del monto del préstamo:</TD>
                    <TD><select name="montoMenosComision">
                            <option value="Si" <%if(("Si").equalsIgnoreCase((String)parametros.get("160"))){%>selected<%}%>>Si</option>
                            <option value="No" <%if(("No").equalsIgnoreCase((String)parametros.get("160"))){%>selected<%}%>>No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Se mostrará leyenda de firma en Cartas de Dispersión:</TD>
                    <TD><select name="montrarFirmaCartaDispersion">
                            <option value="Si" <%if(("Si").equalsIgnoreCase((String)parametros.get("189"))){%>selected<%}%>>Si</option>
                            <option value="No" <%if(("No").equalsIgnoreCase((String)parametros.get("189"))){%>selected<%}%>>No</option>
                        </select>
                    </TD>
		</TR>
                <%
                String valorCartaActual = (String)parametros.get("201");
                %>
                <TR>
                    <TD CLASS="campo">Carta seleccionada</TD>
                    <TD CLASS="campo">
                        <input type="radio" name="param201" value="0" <%if(valorCartaActual.equals("0")){%>checked="checked"<%}%>>General<br>
                        <input type="radio" name="param201" value="1" <%if(valorCartaActual.equals("1")){%>checked="checked"<%}%>>Administradora de Fondos y Cajas Monex<br>
                   </TD>
                </TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Reportes en General</TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%
                //CesarORG 060110: Nombre del reporte
                String nombreReporteFiniquito = (String)parametros.get("149");
                if(nombreReporteFiniquito==null) nombreReporteFiniquito = "Reporte de Finiquito";
                %>
                <TR>
                    <TD CLASS="campo">Nombre usado para los reportes de finiquito</TD>
                    <TD><input type="text" name="nombreReporteFiniquito" value="<%=nombreReporteFiniquito%>"/></TD>
		</TR>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Tama&ntilde;o de letra para los reportes de finiquito</TD>
                    <TD class="2" align="left"><%
                        out.print("<select name='tamReporte'>");
			out.print("<option value='"+parametros.get("96")+"'>"+parametros.get("96")+"</option>");
			for(int i=4;i<=30;i++){
                            out.print("<option value='"+i+"'>"+i+"</option>");
			}
			out.print("</select>");
			%>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar nota de aceptación</TD>
                    <TD><select name="mostrarAceptacion">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("139"))){%>selected<%}%>>Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("139"))){%>selected<%}%>>No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar Saldo Disponible considerando Comisión</TD>
                    <TD><select name="mostrarSaldoComision">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("186"))){%>selected<%}%>>Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("186"))){%>selected<%}%>>No</option>
                        </select>
                    </TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Texto de la nota de aceptación</TD>
                    <TD><textarea id="elm1" name="elm1" COLS=40 ROWS=6 ><%=parametros.get("140")%></textarea></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Se mostrarán los meses acumulados (Caso Movs. Informativos) </TD>
                    <TD><select name="mesesAcumulados">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("170"))){%>selected<%}%>>Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("170"))){%>selected<%}%>>No</option>
                        </select></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Se mostrará la leyenda de Saldos Iniciales</TD>
                    <TD width="200" align="left">
                        <SELECT size="1" name="saldosIniciales">
                            <OPTION selected><%=parametros.get("187")%></OPTION>
                            <%if(((String)(parametros.get("187"))).equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Se mostrará la leyenda de Saldos Finales</TD>
                    <TD width="200" align="left">
                        <SELECT size="1" name="saldosFinales">
                            <OPTION selected><%=parametros.get("188")%></OPTION>
                            <%if(((String)(parametros.get("188"))).equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                
                <TR>
                    <TD CLASS="campo">Se mostrará saldo disponible a prestar</TD>
                    <TD width="200" align="left">
                        <SELECT size="1" name="saldoDisponibleAPrestar">
                            <OPTION selected ><%=parametros.get("253") %></OPTION>
                            <%if(((String)(parametros.get("253"))).equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </SELECT>
                    </TD>
		</TR>               
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Reporte de Calculadora de Pagos universal</TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Etiqueta forma de pago 1</TD>
                    <TD><input type="text" name="formaPago1" value="<%=(String)parametros.get("192")%>" size="35" maxlength="35"/></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Etiqueta forma de pago 2</TD>
                    <TD><input type="text" name="formaPago2" value="<%=(String)parametros.get("193")%>" size="35" maxlength="35"/></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Etiqueta forma de pago 3</TD>
                    <TD><input type="text" name="formaPago3" value="<%=(String)parametros.get("194")%>" size="35" maxlength="35"/></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Texto carta de aceptación</TD>
                    <TD><textarea id="elm1" name="param195" COLS=40 ROWS=6 ><%=parametros.get("195")%></textarea></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Texto firma enterado carta de aceptación</TD>
                    <TD><input type="text" name="param196" value="<%=(String)parametros.get("196")%>" size="35" maxlength="100"/></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Mensaje a mostrar cuando hay un acceso fuera del horario establecido.</TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mensaje:</TD>
                    <TD ><textarea id="msgDisp" name="msgDisp" rows="20" cols="150" style="width: 80%"><%=parametros.get("157")%></textarea></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Horario en el que podrá verse el proceso de dispersión:</TD>
                    <TD width="200" align="left">
                    De: <SELECT size="1" name="hrInicioDisp">
                        <%for(int i=0; i<23;i++){%>
                            <OPTION <%if(parametros.get("158").equals(""+i)){%>selected<%}%> value="<%=i%>"><%=i%>:00 hrs.</OPTION>
			<%}%>
			</SELECT>
                    A:  <SELECT size="1" name="hrFinDisp">
                        <%for(int i=1; i<24;i++){%>
                            <OPTION <%if(parametros.get("159").equals(""+i)){%>selected<%}%> value="<%=i%>"><%=i%>:00 hrs.</OPTION>
			<%}%>
                        </SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Se validarán cifras para el proceso de Dispersión:</TD>
                    <TD><select name="mostrarValidacion">
                            <OPTION selected ><%=parametros.get("262") %></OPTION>
                            <%if(((String)(parametros.get("262"))).equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%}%>
                
                <%if(!plan.equals("2")){%>
                
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Etiquetas para Cuentas Empresa</TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Cuenta Virtual</TD>
                    <TD><input type="text" name="etiquetaCuentaVirtual" value="<%=(String)parametros.get("156")%>"></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Dar de alta Formatos</TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">El cliente podrá dar de alta formatos</TD>
                    <TD width="200" align="left">
                        <SELECT size="1" name="formatosCliente">
                            <OPTION selected><%=parametros.get("213")%></OPTION>
                            <%if(((String)(parametros.get("213"))).equals("Si")){%>
                            <OPTION>No</OPTION>
                            <%}else{%>
                            <OPTION>Si</OPTION>
                            <%}%>
                        </SELECT>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Etiquetas para Comisiones</TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Comisión por Administración</TD>
                    <TD><input type="text" name="comisionPorAdministracion" value="<%=comisionPorAdministracion.trim()%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Comisión 2</TD>
                    <TD><input type="text" name="comision2" value="<%=comision2.trim()%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Comisión 3</TD>
                    <TD><input type="text" name="comision3" value="<%=comision3.trim()%>"></TD> 
		</TR>
		<TR>
                    <TD CLASS="campo">Comisión 4</TD>
                    <TD><input type="text" name="comision4" value="<%=comision4.trim()%>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Comisión 5</TD>
                    <TD><input type="text" name="comision5" value="<%=comision5.trim()%>"></TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%}else{%>
                <input type="hidden" name="formatosCliente" value="No" />
                <input type="hidden" name="etiquetaCuentaVirtual" value="<%=(String)parametros.get("156")%>" />
                <input type="hidden" name="formatosCliente" value="No" />
                <input type="hidden" name="comisionPorAdministracion" value="<%=comisionPorAdministracion.trim()%>" />
                <input type="hidden" name="comision2" value="<%=comision2.trim()%>" />
                <input type="hidden" name="comision3" value="<%=comision3.trim()%>" />
                <input type="hidden" name="comision4" value="<%=comision4.trim()%>" />
                <input type="hidden" name="comision5" value="<%=comision5.trim()%>" />
                <%}%>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Fecha de Publicación -Reportes individuales</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD class="2"><script src="../popcalendar.js" type="text/javascript"></script></TD>
		</TR>
		<TR>
                    <TD class="lista" align="center" colspan="2">Fecha de publicación <input type="text" name="fechaFinDia" value="<%=parametros.get("92")%>" size="11" readonly="readonly"/>
                        <script type="text/javascript"> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, definicionReportes.fechaFinDia,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                        }//-->
                        </script>
                    </TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%if(((String) session.getAttribute("plan")).equals("1") | ((String) session.getAttribute("plan")).equals("3") | ((String) session.getAttribute("plan")).equals("4")){%>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Leyendas de los reportes</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Resumen de Estado de cuenta individual</TD>
                    <TD ><textarea name="comentariosResumenEsatdoCuenta" COLS=40 ROWS=6  ><%=parametros.get("91")%></textarea></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Estado de cuenta individual</TD>
                    <TD ><textarea name="comentariosEstadoDeCuenta" COLS=40 ROWS=6  ><%=parametros.get("167")%></textarea></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar leyenda de Disponibilidad Aportación NO Permanente en Resumen y Estado de Cuenta Individual</TD>
                    <TD><select name="leyendaAportacionNoPermanente">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("151"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("151"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar el nombre de la empresa en todos los Reportes</TD>
                    <TD><select name="mostrarNombreEmpresa">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("173"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("173"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <%
                if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("6")){
                %>
                <TR>
                    <TD CLASS="campo">Mostrar en Resumen Edo. Cta. Participante los Saldos Disponibles</TD>
                    <TD><select name="mostrarSaldoDisponible">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("183"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("183"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <%}else{%>
                <input type="hidden" name="mostrarSaldoDisponible" value="No">
                <%}%>
                
                <%
                if(((String)parametros.get("212")).equals("Si")){//Si es empresa tipo jabil
                %>
                <TR>
                    <TD CLASS="campo">Mostrar Cuenta Reserva en Reporte</TD>
                    <TD><select name="param215">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("215"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("215"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%}else{%>
                <input type="hidden" name="param215" value="No">
                <%}%>
                
                
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Firma en reportes</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Agregar el campo firma en reportes individuales</TD>
                    <TD><select name="firma">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("122"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("122"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Reporte de Finiquito participantes</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar Reporte de Finiquito por periodos</TD>
                    <TD><select name="periodos">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("123"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("123"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar contador de empleados en Reporte de Finiquito</TD>
                    <TD><select name="mostrarContadorEmpleados">
                            <option value="Si" <% if(("Si").equalsIgnoreCase((String)parametros.get("143"))) { %> selected<%}%> >Si</option>
                            <option value="No" <% if(("No").equalsIgnoreCase((String)parametros.get("143"))) { %> selected<%}%> >No</option>
                        </select>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%}%>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Reportes de todos los participantes</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Mostrarlos por bloques de: </TD>
                    <TD ><input type="text" name="paginadoRep" value="<%=parametros.get("94")%>" maxlength="4" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.REPORTES_POR_BLOQUES%>"/></TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Texto a mostrar por reporte</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Estado de Cuenta:</TD>
                    <TD><input type="text" value="<%=parametros.get("62")%>" name="textoReporteF1" size="40" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%if (!plan.equals("2")){%>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Número de empleado : </TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Mostrar número del empleado de acuerdo a :</TD>
                    <TD>
                        <select name="numeroEmpleado">
                            <option value="claveParticipante" selected> Clave de Empleado </option>
                            <option value="idParticipante" <%if(numeroEmpleado.equals("idParticipante")) {%>selected<%}%>> Identificador de Empleado </option>
			</select>				</TD>
		</TR>
                <%}else{%>
                <input type="hidden" name="numeroEmpleado" value="claveParticipante" />
                <%}%>
                
		<%if(tipoArchivoAportacion.equals("3") | tipoArchivoAportacion.equals("6")){ /*Monex Multiplan*/%>
		<TR>
                    <TD CLASS="campo">Dato para dígito verficador:</TD>
                    <TD>
                        <select name="datoParaDigitoVerificador">
                            <option value="claveParticipante" <%if(datoParaDigitoVerificador.equals("claveParticipante")) {%>selected<%}%>>Clave de Empleado</option>
                            <option value="idParticipante" <%if(datoParaDigitoVerificador.equals("idParticipante")) {%>selected<%}%>> Identificador de Empleado </option>
			</select>
                    </TD>
		</TR>
		<%}%>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <%if(((String) session.getAttribute("plan")).equals("1") | ((String) session.getAttribute("plan")).equals("3") | ((String) session.getAttribute("plan")).equals("4")){%>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Reporte de Finiquito : </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar Reporte Estado de Cuenta Real:</TD>
                    <TD width="200" align="left" colspan="2"><select name="estadoCtaReal" id="estadoCtaReal">
                                                                <option value="No" <%= parametros.get("180").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("180").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar en el Estado de Cuenta con Porcentaje de intereses de inversión ganados :</TD>
                    <TD width="200" align="left" colspan="2">
                        <SELECT size="1" name="mostrarPorcentajeInversion" id="mostrarPorcentajeInversion">
                            <OPTION selected value = "<%=tipo_porcentaje_intereses%>"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[Integer.parseInt(tipo_porcentaje_intereses)]%></OPTION>
                            <%if(tipo_porcentaje_intereses.equals("0")){%>
                            <OPTION value="1"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[1]%></OPTION>
                            <OPTION value="2"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[2]%></OPTION>
                            <%}else if(tipo_porcentaje_intereses.equals("1")){%>
                            <OPTION value="0"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[0]%></OPTION>
                            <OPTION value="2"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[2]%></OPTION>
                            <%}else if(tipo_porcentaje_intereses.equals("2")){%>
                            <OPTION value="0"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[0]%></OPTION>
                            <OPTION value="1"><%=sis.neg.NegConstantes.TIPO_PORCENTAJE_INTERESES[1]%></OPTION>
                            <%}%>
                        </SELECT>
                    </TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Para el caso Dietz, mostrar simple:</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarDietzSimple" id="mostrarDietzSimple">
                                                                <option value="No" <%= parametros.get("179").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("179").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar el Porcentaje de Intereses para Participantes:</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarPorcentajeInversionPart" id="mostrarPorcentajeInversionPart">
                                                                <option value="No" <%= parametros.get("178").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("178").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <input type="hidden" name="mostrarPorcentajePrestamo" value="No">
                <!--
                <TR>
                    <TD CLASS="campo" align="left">Mostrar Estado de Cuenta con Porcentaje de intereses de préstamo ganados :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarPorcentajePrestamo" id="mostrarPorcentajePrestamo">
                                                                <option value="No" <%//= parametros.get("171").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%//= !parametros.get("171").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                -->
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Mostrar el reporte en periodos :</TD>
                    <TD>
                        <select name="periodoReporte">
                            <option value="Mensual" selected> Mensuales </option>
                            <option value="Quincenal" <%if(periodoReporte.equals("Quincenal")) {%>selected<%}%>> Quincenales </option>
			</select>
                    </TD>
		</TR>
		<TR><TD class="2">&nbsp;</TD></TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Seleccion de Calculadora : </TD>
		</TR>
		<TR><TD class="2">&nbsp;</TD></TR>
    		<TR>
                    <TD CLASS="campo" align="left">Calculadora Seleccionada :</TD>
                    <TD width="200" align="left" colspan="2"><SELECT size="1" name="tipoCalculadora">
                    <%
                    for(int i=0;i<tipoCalculadora.length;i++){
                        String cad="";
			if(tipoCalculadora[Integer.parseInt((String)parametros.get("78"))].equals(tipoCalculadora[i])) cad="selected"; %>
                            <OPTION <%=cad%>><%=tipoCalculadora[i]%></OPTION>
			<%}%>
			</SELECT>
                    </TD>
		</TR>
                <TR><TD class="2">&nbsp;</TD></TR>
            <%if(((String) session.getAttribute("plan")).equals("1") | ((String) session.getAttribute("plan")).equals("3") | ((String) session.getAttribute("plan")).equals("4")){%>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Secciones a mostrar para el perfil Clientes : </TD>
		</TR>
		<TR><TD class="2">&nbsp;</TD></TR>
              <TR>
                    <TD CLASS="campo" align="left">Mostrar Descarga de Reportes :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarDescargaReportes" id="mostrarDescargaReportes">
                                                                <option value="No" <%= parametros.get("263").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("263").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Reporte de Acumulados :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarReporteAcumulados" id="mostrarReporteAcumulados">
                                                                <option value="No" <%= parametros.get("129").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("129").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Reporte de Préstamos Solicitados :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarReportePrestamosSolicitados" id="mostrarReportePrestamosSolicitados">
                                                                <option value="No" <%= parametros.get("135").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("135").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Reporte de Prepagos :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarReportePrepagos" id="mostrarReportePrepagos">
                                                                <option value="No" <%= parametros.get("137").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("137").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Reporte total de Préstamos :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarReportePrestamos" id="mostrarReportePrestamos">
                                                                <option value="No" <%= parametros.get("142").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("142").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Reporte Cifras Control :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarCifrasControl" id="mostrarCifrasControl">
                                                                <option value="No" <%= parametros.get("144").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("144").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Reporte de Pr&eacute;stamos :</TD>
                    <TD width="200" align="left" colspan="2"><select name="param197" id="param197">
                                                                <option value="No" <%= parametros.get("197").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("197").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar solicitudes de Pr&eacute;stamos :</TD>
                    <TD width="200" align="left" colspan="2"><select name="param198" id="param198">
                                                                <option value="No" <%= parametros.get("198").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("198").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar cronogramas de pr&eacute;stamos solicitados :</TD>
                    <TD width="200" align="left" colspan="2"><select name="param200" id="param200">
                                                                <option value="No" <%= parametros.get("200").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("200").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar descarga de Reporte de Préstamos (formato CSV) :</TD>
                    <TD width="200" align="left" colspan="2"><select name="param214" id="param200">
                                                                <option value="No" <%= parametros.get("214").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("214").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
                <TR>
                    <TD CLASS="campo" align="left">Confidencialidad :</TD>
                    <TD width="200" align="left" colspan="2"><select name="confidencialidad" id="confidencialidad">
                                                                <option value="No" <%= parametros.get("164").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("164").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <%}%>
                <%}%>
                <%if(!(tipoArchivoAportacion.equals("3"))){ /*Si no es Monex Multiplan*/%>
                <TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Visualizaci&oacute;n de Cuentas Empresa en Reportes :</TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Cuenta de reserva :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarFondoDeContingencia" id="mostrarFondoDeContingencia">
                                                		<option value="No" <%= parametros.get("153").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("153").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <%}%>
		<%if(tipoArchivoAportacion.equals("3")||tipoArchivoAportacion.equals("6")){ /*Monex Multiplan*/%>
		<TR><TD class="2">&nbsp;</TD></TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2"> Opciones de publicación de Depósitos Extraordinarios : </TD>
		</TR>
		<TR><TD class="2">&nbsp;</TD></TR>
		<TR>
                    <TD CLASS="campo">Número de referencias que se publicarán:</TD>
                    <TD>
                        <select name="numReferencias">
                            <option value="1" <%if(!numReferencias.equals("2")) {%>selected<%}%>>Una de 22 dígitos</option>
                            <option value="2" <%if(numReferencias.equals("2")) {%>selected<%}%>>Dos de 11 dígitos</option>
			</select>
                    </TD>
		</TR>
		<%}%>
		<TR><TD class="2">&nbsp;</TD></TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2"> Clasificaci&oacute;n : </TD>
		</TR>
		<TR><TD class="2">&nbsp;</TD></TR>
		<TR>
                    <TD CLASS="campo">La empresa utiliza clasificaci&oacute;n:</TD>
                    <TD>
                        <script type="text/javascript">
			<!--
                            function decisionClasificacion(){
                                var elemento = document.getElementById("conClasificacion").value;
				if(elemento=="No"){
                                    document.getElementById("clasificaciones").style.display='none';
                                    /*
                                    document.getElementById("secRegion").checked = false;
                                    document.getElementById("secSucursal").checked = false;
                                    document.getElementById("secNomina").checked = false;
                                    document.getElementById("secContrato").checked = false;
                                    document.getElementById("secParticipante").checked = false;
                                    */
				}else{
                                    document.getElementById("clasificaciones").style.display='block';
				}
                            }
			//-->
			</script>
                        <select name="conClasificacion" id="conClasificacion" onChange="decisionClasificacion()">
                            <option value="No" <%= parametros.get("93").equals("No")?"selected":"" %>>No</option>
                            <option value="Si" <%= !parametros.get("93").equals("No")?"selected":"" %>>Si</option>
			</select><br>
                    </TD>
		</TR>
		<%
    		String segmentos = "00000000";
		if(!parametros.get("93").equals("No")){
                    segmentos=((String)parametros.get("93")).substring(2, 7);
		}
		%>
		<TR>
                    <TD colspan="2" align="center">
                        <div id="clasificaciones" style="display: block">
			<table>
                            <tr>
                                <td align="right" class="lista">Segmento 1 - (Región)</td>
                                <td><input type="checkbox" name="secRegion" id="secRegion" <%= segmentos.charAt(0)=='1'?"checked":""%> /></td>
                            </tr>
                            <tr>
                                <td align="right" class="lista">Segmento 2 - (Sucursal)</td>
                                <td><input type="checkbox" name="secSucursal" id="secSucursal" <%= segmentos.charAt(1)=='1'?"checked":""%> /></td>
                            </tr>
                            <tr>
                                <td align="right" class="lista">Segmento 3</td>
                                <td><input type="checkbox" name="secNomina" id="secNomina" <%= segmentos.charAt(2)=='1'?"checked":""%> /></td>
                            </tr>
                            <tr>
                                <td align="right" class="lista">Segmento 4</td>
                                <td><input type="checkbox" name="secContrato" id="secContrato" <%= segmentos.charAt(3)=='1'?"checked":""%> /></td>
                            </tr>
                            <tr>
                                <td align="right" class="lista">Segmento 5</td>
                                <td><input type="checkbox" name="secParticipante" id="secParticipante" <%= segmentos.charAt(4)=='1'?"checked":""%> /></td>
                            </tr>
                            <!--
                            <tr>
                                <td align="right" class="lista">Segmento 6</td>
                                <td><input type="checkbox" name="seccion6" id="seccion6" <%//= segmentos.charAt(5)=='1'?"checked":""%> /></td>
                            </tr>
                            -->
			</table>
			</div>
			<script type="text/javascript">
			<!--
                            decisionClasificacion();
			//-->
			</script>
                    </TD>
		</TR>
                <TR>
                    <TD CLASS="campo" align="left">Mostrar Estado de Cuenta con Sub-Totales :</TD>
                    <TD width="200" align="left" colspan="2"><select name="mostrarSubtotales" id="mostrarSubtotales">
                                                                <option value="No" <%= parametros.get("141").equals("No")?"selected":"" %>>No</option>
                                                                <option value="Si" <%= !parametros.get("141").equals("No")?"selected":"" %>>Si</option>
                                                             </select>
                    </TD>
		</TR>
                <%}%>
		<TR><TD class="2">&nbsp;</TD></TR>
                <%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Carta de bienvenida (Cuerpo) </TD>
                </TR>
                <TR><TD class="2">&nbsp;</TD></TR>
                <TR>
                    <TD CLASS="campo">Carta de bienvenida</TD>
                    <TD><textarea name="cartaDeBienvenidaCuerpo" COLS=40 ROWS=6><%= parametros.get("121") %></textarea></TD>
                </TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Carta de bienvenida (Texto 1) </TD>
                </TR>
                <TR><TD class="2">&nbsp;</TD></TR>
                <TR>
                    <TD CLASS="campo">Carta de bienvenida</TD>
                    <TD><textarea name="cartaDeBienvenidaTexto1" COLS=40 ROWS=6><%= parametros.get("119") %></textarea></TD>
                </TR>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Carta de bienvenida (Texto 2) </TD>
                </TR>
                <TR><TD class="2">&nbsp;</TD></TR>
                <TR>
                    <TD CLASS="campo">Carta de bienvenida</TD>
                    <TD><textarea name="cartaDeBienvenidaTexto2" COLS=40 ROWS=6><%=parametros.get("120") %></textarea></TD>
                </TR>
                <%}%>
                
                <%if(plan.equals("4")){%>
                <TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Información Plan Educacional</TD>
		</TR>
		<TR>
                    <TD class="2">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Programa de Inversión:</TD>
                    <TD><input type="text" value="<%=parametros.get("211")%>" name="programaInversion" size="40" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
		</TR>
                <%}else{%>
                
                <%}%>
                
		<TR>
                    <TD ALIGN="CENTER" colspan="2">
                    <%if(plan.equals("2")){%>
			<A HREF="javascript: document.definicionReportes.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt="" /></A>&nbsp;&nbsp;
                    <%}else {%>
                        <A HREF="javascript: validaForm();"><img src="../imagenes/botonModificar.gif" border="0" alt="" /></A>&nbsp;&nbsp;
                    <%}%>
			<A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </TD>
		</TR>
            </TABLE>
	</CENTER>
	<BR>
        </TD>
    </TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>