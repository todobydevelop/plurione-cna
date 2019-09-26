<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String lista[] = request.getParameterValues("lista");

    if(lista!=null){

	//NegPrestamos negPrestamos = new NegPrestamos();
	//Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	//String tasa = (String) parametros.get("8");
	//String comision = (String) parametros.get("9");
	//boolean resultado = false;
	//Hashtable validaPrestamo = new Hashtable();
        Vector idPartcicipantes = new Vector();
	Vector partcicipantes = new Vector();
	//Vector validos = new Vector();
	//Vector noValidos = new Vector();

	for (int i=0; i<lista.length; i++){
            idPartcicipantes.addElement(lista[i]);
	}
	partcicipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesSeleccionadaPorId(idPartcicipantes,objGrupo.getIdGrupo());

        int idParticipante = 0;
	//validaPrestamo = negPrestamos.validaParticipantes(partcicipantes,objGrupo.getIdGrupo(),plan,fecha);
	//validos = (Vector)validaPrestamo.get("validos");
	//noValidos = (Vector)validaPrestamo.get("noValidos");

    if(lista==null){
%>
<jsp:forward page="../operacionIntereses/interesesRetroactivos.jsp"></jsp:forward>
<%}else{%>
<script language="javascript">
<!--
var error=0;

function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

function validaEnvio(){
    documet.listaParticipantes.submit();
}
-->
</script>
<BR><BR>
<CENTER>
<form name="listaParticipantes" method="post" action="../operacionIntereses/ajusteInteresesRetro.jsp">
<TABLE width="502" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES RETROACTIVOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="450">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" colspan="4">Detalle Movimientos</TD>
                </TR>
		<%	
                for(int i=0; i<partcicipantes.size(); i++){
                    ObjParticipante objParticipante = (ObjParticipante)partcicipantes.get(i);
                    idParticipante = objParticipante.getIdParticipante();
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" align="center" CLASS="lista" colspan="4"><%=objParticipante.getNombre()%></TD>
                    <input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                    <input type="hidden" name="nombre<%=i%>" value="<%=objParticipante.getNombre()%>">
		</TR>
                <TR>
                    <TD colspan="3">Seleccione el movimiento de Prepago que desee cambiar de fecha para recalcular los intereses</TD>
		</TR>
                <TR>
                    <TD colspan="3">&nbsp;</TD>
		</TR>
                <TR>
                    <TD CLASS="lista" align="center"><b>Fecha</b></TD>
                    <TD CLASS="lista" align="center"><b>Movimiento</b></TD>
                    <TD CLASS="lista" align="center"><b>Monto</b></TD>
		</TR>
                <%}
                //Obtener los pagos de un participante:
                //System.out.println("idParticipante: " + idParticipante);
                //System.out.println("grupo: " + objGrupo.getIdGrupo());
                ArrayList movs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().detalleMovomientosParticipante(idParticipante, objGrupo.getIdGrupo(), "1007,1008,1018,1019");

                for(int h=0; h<movs.size(); h++){
                    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)movs.get(h);
                    
                %>
                <TR>
                    <%if(osmfa.intPrestamo != 0){%>
                    <TD CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(osmfa.fechaLiqidacion))%></TD>
                    <TD CLASS="lista">Interes de Préstamo</TD>
                    <TD CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></TD>
                    <%}else if(osmfa.prepagoCapital != 0){%>
                    <TD CLASS="lista" BGCOLOR="#C9E0ED"><a href="ajusteInteresesRetro.jsp?fecha=<%=osmfa.fechaLiqidacion%>&idParticipante=<%=idParticipante%>&tipo=1018&monto=<%=osmfa.prepagoCapital%>"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(osmfa.fechaLiqidacion))%></a></TD>
                    <TD CLASS="lista" BGCOLOR="#C9E0ED"><a href="ajusteInteresesRetro.jsp?fecha=<%=osmfa.fechaLiqidacion%>&idParticipante=<%=idParticipante%>&tipo=1018&monto=<%=osmfa.prepagoCapital%>">Pago Capital</a></TD>
                    <TD CLASS="lista" align="right" BGCOLOR="#C9E0ED"><a href="ajusteInteresesRetro.jsp?fecha=<%=osmfa.fechaLiqidacion%>&idParticipante=<%=idParticipante%>&tipo=1018&monto=<%=osmfa.prepagoCapital%>"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></a></TD>
                    <%}else if(osmfa.prepagoIntereses != 0){%>
                    <TD CLASS="lista" BGCOLOR="#C9E0ED"><a href="ajusteInteresesRetro.jsp?fecha=<%=osmfa.fechaLiqidacion%>&idParticipante=<%=idParticipante%>&tipo=1019&monto=<%=osmfa.prepagoIntereses%>"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(osmfa.fechaLiqidacion))%></a></TD>
                    <TD CLASS="lista" BGCOLOR="#C9E0ED"><a href="ajusteInteresesRetro.jsp?fecha=<%=osmfa.fechaLiqidacion%>&idParticipante=<%=idParticipante%>&tipo=1019&monto=<%=osmfa.prepagoIntereses%>">Pago Interes</a></TD>
                    <TD CLASS="lista" align="right" BGCOLOR="#C9E0ED"><a href="ajusteInteresesRetro.jsp?fecha=<%=osmfa.fechaLiqidacion%>&idParticipante=<%=idParticipante%>&tipo=1019&monto=<%=osmfa.prepagoIntereses%>"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></a></TD>
                    <%}else if(osmfa.prestamo != 0){%>
                    <TD CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(osmfa.fechaLiqidacion))%></TD>
                    <TD CLASS="lista">Préstamo</TD>
                    <TD CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.prestamo)%></TD>
                    <%}%>
		</TR>
                <%}%>
                <TR>
                    <TD colspan="3">&nbsp;</TD>
		</TR>
            </TABLE>
            <A HREF="../operacionIntereses/interesesRetroactivos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}}%>
<%@ include file="../operacion/base.jsp" %>