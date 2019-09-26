<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Vector participantes = new Vector();
participantes = (Vector)session.getAttribute("ArchivoPrepagosRetro");
Vector resultado = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().guardarHistoricoAjusteRetroactivosCSV(participantes,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
//System.out.println("Vector resultado: " + resultado.size());
new sis.ejb.AccesoEJB().inicializaEjbIntereses().recalcularInteresesParticipanteCSV(participantes,objGrupo.getIdGrupo(), (String) session.getAttribute("plan"),resultado);
new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);

session.removeAttribute("ArchivoPrepagosRetro");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES RETROACTIVOS - CONFIRMACION</B></TD></TR>
    <TR>
    <TD BGCOLOR="#FFFFFF" align="center">
        <BR>
            <p>Se modificaron correctamente los intereses.</p>
	<BR>
    </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>