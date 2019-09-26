<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
		<%if(objGrupo != null){
                    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    if(((String)parametros.get("10")).equals("Si")){
		%>
		<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/listaParticipantes.jsp">Herramienta de pr&eacute;stamos</A></TD></TR>
		
                <%if(((String)parametros.get("40")).equals("11")){%>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/solicitarPorCSV2.jsp">Archivo CSV</A></TD></TR>
                <%}else{%>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/solicitarPorCSV.jsp">Archivo CSV</A></TD></TR>
		<%}%>
                
                <%if(((String)parametros.get("40")).equals("10")){%>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/solicitudesParticipantes2.jsp">Verificar solicitudes de participantes</A></TD></TR>
                <%}else{%>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/solicitudesParticipantes.jsp">Verificar solicitudes de participantes</A></TD></TR>
                <%}%>
                
                <%if(((String)parametros.get("40")).equals("10")){%>
                <TR><TD>&nbsp;</TD></TR>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/gestionPrestamos.jsp">Gestión de información de solicitudes</A></TD></TR>
                <%}else{%>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/mostrarParticipantesConPrestamo.jsp">Modificar información de la Solicitud</A></TD></TR>
                <%}%>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/modificarPagos.jsp">Modificar n&uacute;mero de pagos</A></TD></TR>

                <%if(((String)parametros.get("40")).equals("7") || ((String)parametros.get("40")).equals("11") ){%>
                <TR><TD>&nbsp;</TD></TR>
                <TR><TD CLASS="lista" ALIGN="center">Especificación de validaciones</TD></TR>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/menuMaximoAPrestar.jsp">Menú Máximo a prestar por participante</A></TD></TR>
                <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/sobretasaPorCSV.jsp">Sobretasa por CSV</A></TD></TR>

                <%}%>
                <%}else{%>
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Los pr&eacute;stamos no se han habilitado</TD></TR>
                    <%}}else{%>
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
                    <%}%>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>