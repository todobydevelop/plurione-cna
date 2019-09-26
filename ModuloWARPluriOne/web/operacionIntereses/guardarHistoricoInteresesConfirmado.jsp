<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long fecha1 = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha1"));
    long fecha2 = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha2"));
    Vector resultado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().guardarHistoricoRetroactivos(1008,fecha1,fecha2,objGrupo.getIdGrupo());

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>GUARDAR HISTORICOS</B></TD></TR>
    <TR>
    <TD BGCOLOR="#FFFFFF" align="center">
        <BR>
            <p>Se respaldaron correctamente los Intereses de préstamo</p>
	<BR>
    </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>