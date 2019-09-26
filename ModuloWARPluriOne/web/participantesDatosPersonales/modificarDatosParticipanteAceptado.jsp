<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%@ include file="../participantes/menu.jsp" %>
<%
ObjParticipante objParticipanteVerPassword = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(objParticipante.getIdParticipante());
String passwordAnterior = objParticipanteVerPassword.getPassword();
	int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
	String idParticipanteString = request.getParameter("idParticipante");
	String mensaje = "";
	ObjParticipante objParticipanteAux = new ObjParticipante();
	//int idUsuarioAux		= Integer.parseInt(request.getParameter("idUsuario"));
	String login 			= request.getParameter("login");
	String password 		= request.getParameter("password");
    String passwordAntRec	= request.getParameter("passwordAnt");
    
    String validaciones = "";
	if((!passwordAnterior.equals(password))){
    if(passwordAnterior.equals(passwordAntRec)){
      validaciones = new NegValidacion().validaCamposDatosParticipante(login,password, idParticipanteString);
      
      if(validaciones.equals("") || validaciones == null){
        objParticipanteAux.setIdParticipante(objParticipante.getIdParticipante());
        objParticipanteAux.setClave(objParticipante.getClave());
        objParticipanteAux.setFechaIngreso(objParticipante.getFechaIngreso());
        objParticipanteAux.setIdGrupo(objParticipante.getIdGrupo());
        objParticipanteAux.setIdStatus(objParticipante.getIdStatus());
        objParticipanteAux.setNombre(objParticipante.getNombre());
        objParticipanteAux.setLogin(login);
        objParticipanteAux.setPassword(password);
        objParticipanteAux.setRfc(objParticipante.getRfc());
              
        mensaje = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaParticipante(objParticipanteAux);
        String descripcion="idParticipante:"+objParticipante.getIdParticipante()+", clave:"+objParticipante.getClave()+", fecha de Ingreso:"+objParticipante.getFechaIngreso()+", idGrupo:"+objParticipante.getIdGrupo()+"idStatus:"+objParticipante.getIdStatus()+", nombre:"+objParticipante.getNombre()+", login:"+login+", password: "+password;
        new sis.neg.NegBitacora().insertaBitacora(objParticipanteAux.getIdParticipante(), 85,2,-999, new Date().getTime(),-999,descripcion,new Date().getTime(),new Date().getTime(),"SP");
      }
    }else{
      mensaje = "El password no coincide con el anterior";
      validaciones = "El password no coincide con el anterior";
    }
	}else{
		mensaje = "El password no puede ser el mismo, favor de cambiarlo.";
		validaciones = "El password no puede ser el mismo, favor de cambiarlo.";
	}
	if(mensaje==null || mensaje.equals("")){%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<BR>
			<CENTER>
				Participante Modificado<BR>
				<!-- <a href="administracionUsuarios1.jsp">Regresar</a> -->
			</CENTER>
		<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>


<%}else{%>

<jsp:forward page="../participantesDatosPersonales/modificarLoginYPaswwordParticipante.jsp">
	<jsp:param name="login" value="<%=login%>"/>
	<jsp:param name="password" value="<%=password%>"/>
	<jsp:param name="mensaje" value="<%=validaciones%>"/>
	<jsp:param name="idParticipante" value="<%=idParticipante%>"/>
	<jsp:param name="bandera" value="1"/>
</jsp:forward>

<%}%>
<%@ include file="../participantes/base.jsp" %>
