<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*, sis.dat.*" session="true" errorPage="error.jsp" %>
<%@page import="org.apache.log4j.Logger"%>
<%
    Logger log = Logger.getLogger("enviaSolicitudPrestamoConf");
    String folio = (String)request.getParameter("folio");
    String mensaje1 = (String)request.getParameter("mensaje1");
    String mensaje2 = (String)request.getParameter("mensaje2");
    
    String mostrarPagare = "";
    String parametrosPagare = "?";
    
    if(null != request.getParameter("mostrarPagare")){
        mostrarPagare = (String)request.getParameter("mostrarPagare");
        parametrosPagare += "folio=" + folio;
        parametrosPagare += "&tuSalarioMensual=" + request.getParameter("tuSalarioMensual");
        parametrosPagare += "&numeroPagos=" + request.getParameter("numeroPagos");
        parametrosPagare += "&monto=" + request.getParameter("monto");
        parametrosPagare += "&idPrestamo=" + request.getParameter("idPrestamo");
        parametrosPagare += "&montoFinal=" + request.getParameter("montoFinal");
    }
    
    
    int nPagos = 0;
    int numeroPagos = 0;
    int formaDeposito = 0;
    
    if(null != request.getParameter("numeroPagos")){
        numeroPagos = Integer.parseInt(request.getParameter("numeroPagos"));
    }
    
    if(null != request.getParameter("formaDeposito")){
      formaDeposito = Integer.parseInt(request.getParameter("formaDeposito"));      
    }
     
    try{
        if (formaDeposito==0){
            nPagos = numeroPagos / 4;
        }else if(formaDeposito==2){
            nPagos = numeroPagos / 2;
        }else{
            nPagos = numeroPagos;
        }
    }catch(Exception e){
        nPagos = 0;
    }
    
    String hoy =HerramientasFecha.convierteFechaEspanol(new Date());
%>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuCajadeAhorroParticipante_DoFSCommand(command, args) {
	var menuCajadeAhorroParticipanteObj = InternetExplorer ? menuCajadeAhorroParticipante : document.menuCajadeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}

function menuFondodeAhorroParticipante_DoFSCommand(command, args) {
	var menuFondodeAhorroParticipanteObj = InternetExplorer ? menuFondodeAhorroParticipante : document.menuFondodeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}

function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuCajadeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuCajadeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');

	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}

if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuFondodeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuFondodeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
function generarReporte(hoy, cantidad, montoLetra, centavos, type, nomParticipante, idParticipante) {
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesPrestamo/pagarePrestamoOrd.jsp?fechaPago='+ hoy+'&cantidad='+cantidad+'&montoLetra='+montoLetra+'&centavos='+centavos+'&descarga='+type+'&nomParticipante='+nomParticipante+'&idParticipante='+idParticipante, "_blank","toolbars=yes,location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}
</SCRIPT>

<%
String plan = request.getParameter("plan");

Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
int botMulti = 0;
int botPres  = 0;
int botRetiro  = 0;
int botDescuento  = 0;
int botDescuentoCuota  = 0;
int reportePrestamos = 0;

int bflex1 = 0;
int bflex2 = 0;
int bflex3 = 0;
int bflex4 = 0;

if(((String)parametrosB.get("59")).equals("3")){ //Si es la Caja de Ahorro Multiplan
botMulti = 1;
}
if(((String)parametrosB.get("10")).equals("Si") & ((String)parametrosB.get("190")).equals("Si")){ //Se admiten préstamos
botPres = 1;
}
if(((String)parametrosB.get("217")).equals("Si")){
    botRetiro = 1;
}
if(((String)parametrosB.get("212")).equals("Si")){//Empresa tipo Jabil
    botDescuento = 1;
}
if(((String)parametrosB.get("248")).equals("Si") | ((String)parametrosB.get("212")).equals("Si")){//Empresa admite descuentos
    botDescuentoCuota = 1;
}
if(((String)parametrosB.get("168")).equals("Si")){
    reportePrestamos = 4;
}

if(((String)parametrosB.get("240")).equals("Si")){
    bflex1 = 1;
}
if(((String)parametrosB.get("241")).equals("Si")){
    bflex2 = 1;
}
if(((String)parametrosB.get("242")).equals("Si")){
    bflex3 = 1;
}
if(((String)parametrosB.get("243")).equals("Si")){
    bflex4 = 1;
}

    log.info("La solicitud de prestamo se completo de forma correcta - Participante: " + ((ObjParticipante)session.getAttribute("ObjParticipante")).getNombre() + " - idParticipante: " + ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante() + " -idCuenta:" + ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdCuenta() + " - idGrupo: " + ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo() + " - folio : " + folio) ;


    String requestTituloFondo=(String)parametrosB.get("99");
	if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&plan="+plan+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&plan="+plan+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
%>
<%@ include file="../participantes/menu.jsp" %>
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
    <%
        if(((String)parametrosB.get("40")).equals("11") & ((String)(parametrosB.get("41"))).equals("Si")){
            
            NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
            DecimalFormat df = (DecimalFormat) nf;
            df.applyPattern("$###,###,###,##0.00");
            String cantidad = (String)request.getParameter("cantidad");
            double monto= Double.parseDouble(cantidad);
    
            String parteEntera =  String.valueOf((int)monto);
            String parteDecimal = df.format(monto);
            int punto = parteDecimal.indexOf(".") + 1;
            String centavos = parteDecimal.substring(punto, punto + 2);
            String montoLetra = sis.neg.HerramientasFormato.Convierte(parteEntera, HerramientasFormato.Pronombre);
        %>
        <TR>                     
            <td width="10px"></td>
            <td width="200px" class="TextGral" align="center">
                <p style="text-align:justify">
                <font size="2"><center> 
                    <B>Su transacción fu&eacute; registrada con el n&uacute;mero de Folio : <u><%=folio%></u></B><BR>
                </font></center>
		<%=mensaje1%><BR>
                <% if(mostrarPagare.equals("Si")){ %>
                <BR>
                <A CLASS="texto" HREF="#" onClick="javascript:window.open('../operacionReportes/pagare.jsp<%=parametrosPagare%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=850, height=900 , left=10,top=10');return false">Imprimir Pagaré <DIV id="panel" STYLE ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV> </A>
                <BR><BR><BR>
                <% } %>
                </p>
            </td>
            <td width="100px"></td>
	</TR>
        <TR>
            <td width="10px"></td>
            <td class="TextGral" width="200px"><p style="text-align:justify"><font size="2">
            Yo <B><%=objParticipante.getNombre()%></B> con número de empleado <B><%=objParticipante.getClave() %></B>, solicito un préstamo por la cantidad 
            de<B> <%= sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(cantidad))%> (<%=montoLetra %> pesos <%=centavos%>/100 MN).</B> Así mismo autorizo a la empresa en la que presto mis servicios que descuente 
            de mi salario por un periodo de   <B><%=nPagos%>      <% if (nPagos==1)  {%> mes <%} else {%> meses<%}%></B>,
            la cantidad de este préstamo más los intereses correspondientes, hasta su total 
            liquidación.<BR><BR>

            Saltillo, Coahuila a <B><%=hoy%>.</B><BR><BR><BR><BR>
            <center><img src="../imagenes/botonImprimir.jpg" border="0" alt="" onclick="generarReporte('<%=hoy%>', '<%=cantidad%>','<%=montoLetra%>', '<%=centavos%>', 'pdf', '<%=objParticipante.getNombre()%>', '<%=objParticipante.getIdParticipante()%>');" /><BR>Imprimir pagaré</center>
            </font></p>
            </td>
            <td width="100px"></td>
	</TR>
	<TR>
            <td class="TextGral" align="center"><%=mensaje2%></td><BR><BR>
	</TR>
    <%} else { %>
                        
                        
                        <TR>
				<td class="TextGral" align="center"><B>Su transacción fu&eacute; registrada con el n&uacute;mero de Folio : <u><%=folio%></u></B><BR><BR>
					<%=mensaje1%><BR><BR>
					<B>!!!Gracias por trabajar con nosotros!!!</B><BR><BR>
                                        <%
                                        if(mostrarPagare.equals("Si")){
                                        %>
                                        <BR>
                                        <A CLASS="texto" HREF="#" onClick="javascript:window.open('../operacionReportes/pagare.jsp<%=parametrosPagare%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=850, height=900 , left=10,top=10');return false">Imprimir Pagaré <DIV id="panel" STYLE ="display: block" align="center"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onclick="imprSelec();"></DIV> </A>
                                        <BR><BR><BR>
                                        <%
                                        }
                                        String redireciona="";
                                        if(plan.equals("3")){
                                            redireciona="../participantes/menuCA.jsp";
                                        }else if(plan.equals("1")){
                                            redireciona="../participantes/menuFA.jsp";
                                        }else if(plan.equals("2")){
                                            redireciona="../participantes/menuPP.jsp";
                                        }
                                        %>
					Presione el botón de "Regresar" si desea continuar</td>
			</TR>
			<TR>
				<td class="TextGral" align="center"><BR><%=mensaje2%><BR></td>
			</TR>
                        <TR>
                            <td class="TextGral" align="center">
                                <A CLASS="texto" HREF="<%=redireciona%>">
                                    <input type="submit" id="btsubmit" value="Regresar" />
                                </A>
                            </td>
			</TR>
    <% } %>
</TABLE>
<%@ include file="../participantes/base.jsp" %>