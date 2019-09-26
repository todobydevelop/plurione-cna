<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<script language="javascript">
function ChequearTodos(chkbox){
    for (var i=0;i < document.forms["recuperarParticipantesEliminados"].elements.length;i++){
    var elemento = document.forms[0].elements[i];
    if (elemento.type == "checkbox"){
        elemento.checked = chkbox.checked
        }
    }
}
</script>

<%@ include file="../operacion/menu.jsp" %>
<%
Vector participantesEliminados = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesEliminadosDeUnGrupo(objGrupo.getIdGrupo(), plan);
session.setAttribute("participantesEliminados", participantesEliminados);
%>
<BR><BR>
<CENTER>
<form name="recuperarParticipantesEliminados" method="POST" action="recuperarParticipantesEliminadosValidar.jsp">
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RECUPERACION DE PARTICIPANTES ELIMINADOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <%if (participantesEliminados.size()>0){%>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD BGCOLOR="#FFFFFF" COLSPAN="3"><input type="checkbox" name="todos" value="checkbox" onclick="javascript:ChequearTodos(this)">Seleccionar Todos los Participantes</TD></TR>
                    <TR>
                            <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
                            <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Nombre Participante</TD>
                            <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Recuperar</TD>
                    </TR>
                    <%
                      for (int i = 0; i < participantesEliminados.size(); i++) {
                        ObjParticipante objParticipante = new ObjParticipante();
                        objParticipante = (ObjParticipante) (participantesEliminados.elementAt(i));
                    %>
                            <TR>
                                    <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objParticipante.getClave()%></A></TD>
                                    <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objParticipante.getNombre()%></A></TD>
                                    <TD BGCOLOR="#DDDDDD" align="center"><input type="checkbox" name="lista" value="<%=objParticipante.getIdParticipante()%>"></TD>
                            </TR>
                    <%}%>
                    <TR>
                        <TD colspan="3" align="center"><input type="image" src="../imagenes/botonAplicar.gif" value="aplicar"><A HREF="eliminarParticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                    </TR>
                </TABLE>
            <%}else{%>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD CLASS="instruccion" BGCOLOR="#DDDDDD">No hay Participantes Eliminados.</TD>
                    </TR>
                    <TR>
                        <TD align="center"><A HREF="eliminarParticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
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
<%@ include file="../operacion/base.jsp" %>
