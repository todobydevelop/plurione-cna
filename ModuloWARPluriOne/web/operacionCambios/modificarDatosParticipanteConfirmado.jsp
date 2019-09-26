<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
  
  String mensaje = null;
  ObjParticipante objParticipante = new ObjParticipante();
  String idParticipante = request.getParameter("idParticipante");
  String nombre = request.getParameter("nombre");
  String clave = request.getParameter("clave");
  String rfc = request.getParameter("rfc");
  String fechaIngreso = request.getParameter("fechaIngreso");
  String fechaNacimiento = request.getParameter("fechaNacimiento");
  String login = request.getParameter("login");
  String password = request.getParameter("password");
  mensaje = NegValidacion.validaCamposDatosParticipante(nombre, clave, rfc, fechaIngreso, login, password, idParticipante);
  
  if (mensaje.equals("")) {
    objParticipante = ejbParticipantes.buscaParticipante(Integer.parseInt(idParticipante));
    objParticipante.setNombre(nombre);
    objParticipante.setIdParticipante(Integer.parseInt(idParticipante));
    objParticipante.setClave(clave);
    objParticipante.setRfc(rfc);
    objParticipante.setFechaIngreso(HerramientasFecha.convierteCadenaALong(fechaIngreso));
    objParticipante.setLogin(login);
    objParticipante.setPassword(password);
    mensaje = ejbParticipantes.actualizaParticipante(objParticipante);
    
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
    if(((String)parametros.get("212")).equals("Si")){
        ejbParticipantes.actualizaInfoAdicionalEdpecifica(objParticipante.getIdParticipante(),46,fechaNacimiento);
    }
    
    String descripcion = "id:" + idParticipante + ", nombre:" + nombre + ", clave:" + clave + ", rfc:" + rfc + ", fechaIngreso:" + HerramientasFecha.convierteCadenaALong(fechaIngreso) + ", login:" + login + ", password:***";
    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 35, 1, objParticipante.getIdGrupo(), new Date().getTime(), -999, descripcion, new Date().getTime(), new Date().getTime(), plan);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR USUARIOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionCambios/listaParticipantesDatosPersonales.jsp"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%} else {%>
<jsp:forward page="../operacionCambios/modificarDatosParticipante.jsp">
	<jsp:param name="idParticipante" value="<%=idParticipante%>"/>
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="clave" value="<%=clave%>"/>
	<jsp:param name="rfc" value="<%=rfc%>"/>
	<jsp:param name="fechaIngreso" value="<%=fechaIngreso%>"/>
        <jsp:param name="fechaNacimiento" value="<%=fechaNacimiento%>"/>
	<jsp:param name="login" value="<%=login%>"/>
	<jsp:param name="password" value="<%=password%>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
</jsp:forward>
<%}%>
<%@include file="../operacion/base.jsp"%>
