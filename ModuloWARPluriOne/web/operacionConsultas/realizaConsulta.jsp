<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
	String consulta = request.getParameter("consulta");
	String a = "";
	if(consulta ==null){
		consulta = "";
	}

	if(!(consulta.equals(""))){
		a = new sis.ejb.AccesoEJB().inicializaEjbConsultas().realizaConsulta(consulta);
	}
%>


<form name="RealizaConsulta" action="realizaConsulta.jsp">
Escribe la consulta a realizar:
<textarea cols="50" rows="10"  name="consulta"><%=consulta%></textarea>
<textarea cols="50" rows="10"  name="resultado"><%=a%></textarea>
<input type="button" name="aceptar" value="Enviar" onclick="submit();"/>
</form>



