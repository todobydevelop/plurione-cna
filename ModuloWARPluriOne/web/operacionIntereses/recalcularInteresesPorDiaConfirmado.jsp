<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
    if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long fecha = HerramientasFecha.convierteCadenaCortaALong(request.getParameter("fecha"));
    new sis.ejb.AccesoEJB().inicializaEjbIntereses().recalcularInteresesEmpresaPorDia(objGrupo.getIdGrupo(), fecha, (String) session.getAttribute("plan"));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Recalcular Intereses de Préstamo</B></TD></TR>
    <TR>
    <TD BGCOLOR="#FFFFFF" align="center">
        <BR>
            <p>Se modificaron correctamente los intereses</p>
	<BR>
    </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>