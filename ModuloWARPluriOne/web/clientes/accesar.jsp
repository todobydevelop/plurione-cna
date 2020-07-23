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
    Hashtable permisosPlan = (Hashtable)(session.getAttribute("permisosPlan"));
    if(permisosPlan!=null && permisosPlan.get("1") != null){%>
<jsp:forward page="../clientes/menuFA.jsp?ran=<%=Math.random()%>"></jsp:forward>
<%}
    else if(permisosPlan!=null && permisosPlan.get("2") != null){%>
<jsp:forward page="../clientes/menuPP.jsp?ran=<%=Math.random()%>"></jsp:forward>
<%}
    else if(permisosPlan!=null && permisosPlan.get("3") != null){%>
<jsp:forward page="../clientes/menuCA.jsp?ran=<%=Math.random()%>"></jsp:forward>
<%}
    else{%>
<jsp:forward page="entrada.jsp"></jsp:forward>
<%}
} else {%>
<jsp:forward page="entradaUsuario.jsp">
    <jsp:param name="mensaje" value="error" />
</jsp:forward>
<%}%>
