<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    Vector participantes = new Vector();
    String orden = "idParticipante ASC";

    if((request.getParameter("orden") != null)){
        orden = request.getParameter("orden");
        if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
    }

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

    if(((String)parametros.get("168")).equals("Si")){
        participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesConPrestamoConOrdenYRef(2,objGrupo.getIdGrupo(),plan, orden);
    }else{
        participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesConPrestamoConOrden(2,objGrupo.getIdGrupo(),plan, orden);
    }
%>
<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionPrepagos/listaParticipantesPrepago.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PAGOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <input type="hidden" name="segmentarPrestamos" value="<%=(String)parametros.get("168")%>">
                <TR>
                    <TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantes.jsp?orden=<%=orden.equals("idParticipante ASC")?"idParticipante DESC":"idParticipante ASC" %>">Id<img border="0" src="../imagenes/flecha<%= orden.equals("idParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                    <TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantes.jsp?orden=<%=orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC" %>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                    <TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantes.jsp?orden=<%=orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC" %>">NombreParticipante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                    <%if(((String)parametros.get("168")).equals("Si")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Realizar Pago</TD>
                </TR>
                <%	
                    for(int i=0; i<participantes.size(); i++){
                        ObjParticipanteConPrestamo op = (ObjParticipanteConPrestamo)participantes.elementAt(i);
                        ObjParticipante objParticipante = (ObjParticipante)op.getObjParticipante();
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getIdParticipante()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getClave()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getNombre()%></A></TD>
                    <%if(((String)parametros.get("168")).equals("Si")){%>
                    <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#"><%=op.getIdPrestamo()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" align="right"><A CLASS="lista" HREF="#"><%=sis.neg.HerramientasFormato.formatoNumero(op.getMonto())%></A></TD>
                    <TD BGCOLOR="#C9E0ED" align="right"><A CLASS="lista" HREF="#"><%=op.getTasa()%></A></TD>
                    <%}%>
                    <%if(((String)parametros.get("168")).equals("Si")){%>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="lista" value="<%=objParticipante.getIdParticipante()%>,<%=op.getIdPrestamo()%>,<%=op.getMonto()%>,<%=op.getTasa()%>"></TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="lista" value="<%=objParticipante.getIdParticipante()%>"></TD>
                    <%}%>
                </TR>
                <%}%>
            </TABLE>
            <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
            &nbsp;
            &nbsp;
            &nbsp;
            <A HREF="menuPrepagos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>