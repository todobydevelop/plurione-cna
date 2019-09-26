<%@page contentType="text/html" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp" %>
<%
boolean resultado=false;
ArrayList participantes =(ArrayList)session.getAttribute("listaParticipantes");
if(participantes!=null){
 //resultado=new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaClabeYBanco(participantes,objGrupo.getIdGrupo());
    try{
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        boolean esClave = ((String) parametros.get("82")).equals("claveParticipante");
        resultado=new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaClabeYBancoSeparado(participantes,objGrupo.getIdGrupo(),esClave);
    }catch(Exception e){%>
<!--
Error: <%=e.getMessage()%>

Cause: <%=e.getCause()%>

URI: <%=request.getRequestURI()%>

<% e.printStackTrace(response.getWriter()); %>
-->
    <%}
    session.removeAttribute("listaParticipantes");
}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarArchivoClabeYBancoConfirmado.jsp" name="actualizacionInformacionParticipante">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Confirmaci&oacute;n</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" align="center">
			<TABLE BORDER="0" WIDTH="80%">
				<%if(resultado){%>
				<tr>
					<td class="lista" align="center">La informaci&oacute;n se actualiz&oacute; correctamente.</td>
				</tr>
				<%}else{%>
				<tr>
					<td class="lista" align="center"><font color="#FF0000">Error al actualizar favor de intentar de nuevo</font></td>
				</tr>
				<%}%>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%@include file="../operacion/base.jsp" %>