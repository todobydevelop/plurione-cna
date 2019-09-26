<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Date fecha = new Date();

	HerramientasFecha herramientasFecha = new HerramientasFecha();
	String listaTemp[] = request.getParameterValues("lista");
        String segmentarPrestamos = request.getParameter("segmentarPrestamos");

        String listaClave[]         = new String[listaTemp.length];
        String listaIdPrestamo[]    = new String[listaTemp.length];
        String listaMonto[]         = new String[listaTemp.length];
        String listaTasa[]          = new String[listaTemp.length];

        if(segmentarPrestamos.equals("Si")){
            for (int i=0; i<listaTemp.length; i++){
                for(StringTokenizer stringtokenizer = new StringTokenizer(listaTemp[i],","); stringtokenizer.hasMoreTokens();){
                    String s2 = stringtokenizer.nextToken();
                    listaClave[i] = s2;
                    s2 = stringtokenizer.nextToken();
                    listaIdPrestamo[i] = s2;
                    s2 = stringtokenizer.nextToken();
                    listaMonto[i] = s2;
                    s2 = stringtokenizer.nextToken();
                    listaTasa[i] = s2;
                }
            }
        }else{
            listaClave = listaTemp;
        }

	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
	if(listaTemp==null){

%>
<jsp:forward page="../operacionPrestamos/listaParticipantes.jsp"></jsp:forward>
<%}else{%>

<script src="../popcalendar.js" ></script>
<script language="javascript">

function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}

</script>

<BR><BR>

<CENTER>
<form name="listaPrepago" method="post" action="../operacionPrepagos/listaParticipantesPrepagoConfirmado.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PAGOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			 <TR>
				<TD CLASS="campo" >Fecha Pago:</TD>
				<TD>
					<INPUT size="8" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fecha">
					<SCRIPT> <!--
					if (!document.layers) {
					  document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaPrepago.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
				</TD>
			</TR>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                                <%if(segmentarPrestamos.equals("Si")){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
                                <%}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Capital</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Intereses</TD>
				<input type="hidden" name="numeroParticipantes" value="<%=listaClave.length%>">
                                <input type="hidden" name="segmentarPrestamos" value="<%=segmentarPrestamos%>">
			</TR>
			<%	for (int i=0; i<listaClave.length; i++){
				    ObjParticipante objParticipante = new ObjParticipante();
					objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt(listaClave[i]));
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
					<input type="hidden" name="clave<%=i%>" value="<%=objParticipante.getClave()%>">

                                        <%if(segmentarPrestamos.equals("Si")){%>
                                        <input type="hidden" name="idReferencia<%=i%>" value="<%=listaIdPrestamo[i]%>">
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=listaIdPrestamo[i]%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(listaMonto[i]))%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=listaTasa[i]%></TD>
                                        <%}%>

                                        <TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoCapital<%=i%>" value="0" size="8" onKeypress="LP_data()" ></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoIntereses<%=i%>" value="0" size="8" onKeypress="LP_data()" ></TD>
				</TR>
			<%}%>

			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%}%>
<%@ include file="../operacion/base.jsp" %>
