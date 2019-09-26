<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,java.math.*,java.io.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
long fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));
boolean resultado = new sis.ejb.AccesoEJB().inicializaEjbIntereses().recalcularInteresesEmpresaDiarios(objGrupo.getIdGrupo(), fecha, (String) session.getAttribute("plan"));
%>
<link href="../general.css" rel="stylesheet" type="text/css" />
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF" align="center">
            <BR>
                <%
                if(resultado){
                %>
                <p>Intereses Calculados Adecuadamente</p>
                <%}else{%>
                <p>No se calcularon. Intentar nuevamente.</p>
                <%}%>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp"%>