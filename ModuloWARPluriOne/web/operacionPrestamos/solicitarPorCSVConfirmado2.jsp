<%@ page contentType="text/html" language="java" import="java.io.*,java.text.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

    double montoTotalPrestamos = 0.0;
    double montoSoliciado = 0.0;

    Vector validos = new Vector();
    Vector noValidos = new Vector();

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String encabezado="Tasa %";
    if("Interés Diferente por Préstamo".equals((String) parametros.get("49"))) encabezado="Interés";

    Hashtable participantes = (Hashtable)session.getAttribute("ArchivoPrestamos");
    validos = (Vector)participantes.get("validos");    
    noValidos = (Vector)participantes.get("noValidos");
 
    session.removeAttribute("ArchivoPrestamos");
    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);

    String nombreArchivo = request.getParameter("nombreArchivo");
    Hashtable constantesPrestamoHash = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamosHash();
%>
<script src="../popcalendar.js" ></script>
<script language="javascript">
<!--
function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}
function enviaCronograma(id,nombre, monto, tasa, comision, numeroDePagos, formaDeDeposito){
  cad="cronogramas.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&monto="+monto.value+"&tasa="+tasa.value+"&comision="+comision.value+"&numeroDePagos="+numeroDePagos.value+"&formaDeDeposito="+formaDeDeposito.value;
  window.open(cad,'_blank','width=800,height=800,toolbars=yes,menubar=yes,resizable=yes,scrollbars=yes');
}
-->
</script>
<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/verificaListaParticipantesPrestamo.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD>
	<input type="hidden" name="nombreArchivo" class="campo" value="<%=nombreArchivo%>">
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="0" BORDER="0" WIDTH="90%">
                <TR>
                    <TD CLASS="campo" >Fecha Pr&eacute;stamos:</TD>
                    <input type="hidden" name="encabezado" value="<%=encabezado%>">
                    <TD>
                        <INPUT size="8" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaPrestamo">
                            <SCRIPT> <!--
                                if (!document.layers) {
                                    document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaPrestamos.fechaPrestamo,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </SCRIPT>
                    </TD>
		</TR>
		<%if(validos.size()>0){%>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="9">Participantes v&aacute;lidos</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">M&aacute;ximo a prestar</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa %</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Comisi&oacute;n %</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&uacute;mero de pagos</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Forma de dep&oacute;sito</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tabla Amortización</TD>
		</TR>
		<input type="hidden" name="numeroParticipantes" value="<%=validos.size()%>">
		<%for(int i=0; i<validos.size(); i++){
                    ObjParticipantePrestamo objParticipantePrestamo = (ObjParticipantePrestamo)validos.elementAt(i);
                    ObjParticipante objParticipante = objParticipantePrestamo.getObjParticipante();
                    ObjPrestamo objPrestamo = (ObjPrestamo)objParticipantePrestamo.getObjPrestamo();
                    montoTotalPrestamos += objParticipantePrestamo.getMonto();
                    montoSoliciado += objPrestamo.getMonto();
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=df.format(objParticipantePrestamo.getMonto()) %></TD>
                    <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                    <input type="hidden" name="idCuenta<%=i%>" value="<%=objParticipante.getIdCuenta()%>">
                    <input type="hidden" name="monto<%=i%>" value="<%=objPrestamo.getMonto()%>">
                    <input type="hidden" name="montoMaximo<%=i%>" value="<%=objParticipantePrestamo.getMonto()%>">
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=objPrestamo.getMonto()%></TD>
                    <input type="hidden" name="tasa<%=i%>" value="<%=objPrestamo.getTasa()%>">
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=objPrestamo.getTasa()%></TD>
                    <input type="hidden" name="comision<%=i%>" value="<%=objPrestamo.getComision()%>">
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=objPrestamo.getComision()%></TD>
                    <input type="hidden" name="numeroDePagos<%=i%>" value="<%=objPrestamo.getNumeroDePagos()%>">
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=objPrestamo.getNumeroDePagos()%></TD>
                    <input type="hidden" name="formaDeDeposito<%=i%>" value="<%=objPrestamo.getFormaDeposito()%>">
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=objPrestamo.getFormaDeposito()%></TD>
                    
                    <input type="hidden" name="tipoPrestamo<%=i%>" value="<%=objPrestamo.getIdDescripcion()%>">
                    <%
                    String valorConstante = ((ObjTipoPrestamo)constantesPrestamoHash.get(""+objPrestamo.getIdDescripcion())).getDescripcion();
                    %>
                    <TD BGCOLOR="#C9E0ED" align="center" class="lista"><%=valorConstante%></TD>
                    
                    <TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="enviaCronograma('<%=objParticipante.getIdParticipante()%>','<%=objParticipante.getNombre()%>',document.listaPrestamos.monto<%=i%>,document.listaPrestamos.tasa<%=i%>,document.listaPrestamos.comision<%=i%>,document.listaPrestamos.numeroDePagos<%=i%>,document.listaPrestamos.formaDeDeposito<%=i%>)">...</a></TD>
                </TR>
		<%}%>
		<TR>
                    <TD CLASS="lista" align="center"><b>Monto Total Pr&eacute;stamo</b></TD>
                    <TD CLASS="lista" align="center"><b><%=df.format(montoTotalPrestamos)%></b></TD>
                    <TD CLASS="lista" align="center"><b><%=df.format(montoSoliciado)%></b></TD>
                    <TD align="center"></TD>
                    <TD align="center"></TD>
                    <TD align="center"></TD>
                    <TD align="center"></TD>
                    <TD align="center"></TD>
                    <TD align="center"></TD>
		</TR>
                <%}
		if(noValidos.size()>0){
		%>
		<TR>
                    <TD align="center" colspan="8">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="9">Participantes que no pueden solicitar pr&eacute;stamo.</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Nombre Participante</TD>
                    <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="7">Causa</TD>
		</TR>
		<%for(int i=0; i<noValidos.size(); i++){
                    ObjParticipantePrestamo objParticipantePrestamo = (ObjParticipantePrestamo)noValidos.elementAt(i);
                    ObjParticipante objParticipante = objParticipantePrestamo.getObjParticipante();
		%>
		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" colspan="2"><%=objParticipante.getNombre()%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center" colspan="7" class="lista"><%=objParticipantePrestamo.getDescripcion()%></TD>
		</TR>
		<%}}%>
            </TABLE>
            <%if(validos.size()>0){
                session.setAttribute("validos",validos);
            %>
            <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
            <%}%>
            <A HREF="../operacionPrestamos/solicitarPorCSV2.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>