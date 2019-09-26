<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String lista[] = request.getParameterValues("lista");
    if(lista!=null){
        Vector participantesEliminados = (Vector)session.getAttribute("participantesEliminados");
        Vector participantesARecuperar = new Vector();
        for (int i=0; i<lista.length; i++){
            int idParticipante = Integer.parseInt(lista[i].toString());
            ObjParticipante objParticipante = new ObjParticipante();
            for (int j=0; j<participantesEliminados.size(); j++){
                objParticipante = (ObjParticipante) (participantesEliminados.elementAt(i));
                if (objParticipante.getIdParticipante()==idParticipante){
                    participantesARecuperar.add(objParticipante);
                    break;
                }
            }
        }
        
        String mensajeErrorValidacion = new NegVerificadorParticipantes().verificarParticipantesARecuperar(participantesARecuperar,objGrupo.getIdGrupo());
        
        session.removeAttribute("participantesEliminados");
        session.setAttribute("participantesARecuperar", participantesARecuperar);
%>
<BR><BR>
<CENTER>
<form method="POST" action="recuperarParticipantesEliminadosConfirmado.jsp">
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RECUPERACION DE PARTICIPANTES ELIMINADOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
    <%if(mensajeErrorValidacion==null){%>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                        <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
                        <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
                </TR>
                <%
                  for (int i = 0; i < participantesARecuperar.size(); i++) {
                    ObjParticipante objParticipante = new ObjParticipante();
                    objParticipante = (ObjParticipante) (participantesARecuperar.elementAt(i));
                %>
                        <TR>
                                <TD BGCOLOR="#DDDDDD">
                                        <A CLASS="lista"><%=objParticipante.getClave()%></A>
                                </TD>
                                <TD BGCOLOR="#DDDDDD">
                                        <A CLASS="lista"><%=objParticipante.getNombre()%></A>
                                </TD>
                        </TR>
                <%}%>
                <TR>
                    <TD colspan="2" align="center"><input type="image" src="../imagenes/botonAplicar.gif" value="aplicar"><A HREF="recuperarParticipantesEliminados.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                </TR>
            </TABLE>
<%}else{%>
<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
    <TR>
        <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">No es posible recuperar los participantes eliminados</TD>
    </TR>
    <TR>
        <TD BGCOLOR="#DDDDDD">
            <%=mensajeErrorValidacion%>
        </TD>
    </TR>
    <TR>
        <TD colspan="2" align="center"><A HREF="recuperarParticipantesEliminados.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
    </TR>
</TABLE>
<%}%>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionCambios/recuperarParticipantesEliminados.jsp"></jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
