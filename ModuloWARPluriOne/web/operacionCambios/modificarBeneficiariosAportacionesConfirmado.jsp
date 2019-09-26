<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%

String nombreAnterior = request.getParameter("nombreAnterior");

ObjAportacionesBeneficiario oab = new ObjAportacionesBeneficiario();
oab.nombre = request.getParameter("nombre");
oab.patrimonial = Double.parseDouble((String)request.getParameter("patrimonial"));
oab.ordinaria = Double.parseDouble((String)request.getParameter("ordinaria"));
oab.universitaria = Double.parseDouble((String)request.getParameter("universitaria"));
oab.extraordinaria = Double.parseDouble((String)request.getParameter("extraordinaria"));
oab.descripcion = request.getParameter("parentesco");

int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, (String)session.getAttribute("plan"));
  String mensaje = "";

new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().actualizaBeneficiarioAportaciones(idCuenta,idParticipante,oab,nombreAnterior);

%>
<jsp:forward page="../operacionCambios/listaBeneficiariosAportaciones.jsp">
	<jsp:param name="idParticipante" value="<%= idParticipante %>"/>
	<jsp:param name="mensaje" value="<%= mensaje %>"/>
</jsp:forward>
