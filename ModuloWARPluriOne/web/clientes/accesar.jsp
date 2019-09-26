<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  String usr = request.getParameter("usr");
  String psw = request.getParameter("psw");

  ObjUsuario objUsuario = new NegEntrar().verificar(usr, psw, session);
  if (objUsuario != null && (objUsuario.getTipo() == 3 || objUsuario.getTipo() == 4 || objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO || objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION )) {

    usr = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(usr);
    psw = sis.neg.HerramientasStrings.eliminaCaracteresInseguros(psw);
    //Hashtable permisosPlan = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerPlanesDeParticipante(objParticipante.getIdParticipante());
    session.setAttribute("ObjUsuario", objUsuario);
%>
<jsp:forward page="entrada.jsp"></jsp:forward>
<%} else {%>
<jsp:forward page="entradaUsuario.jsp">
    <jsp:param name="mensaje" value="error" />
</jsp:forward>
<%}%>
