<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  String mensaje = null;
  ObjParticipante objParticipante = new ObjParticipante();
  String idParticipante = request.getParameter("idParticipante");
  String nombre = request.getParameter("nombre");
  String clave = request.getParameter("clave");
  String rfc = request.getParameter("rfc");
  String fechaIngreso = request.getParameter("fechaIngreso");
  String login = request.getParameter("login");
  String password = request.getParameter("password");
  String idGrupo = request.getParameter("idGrupo");
  
  String fechaNacimiento = request.getParameter("fechaNacimiento");
  
  Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(Integer.parseInt(idGrupo));
  
  mensaje = NegValidacion.validaCamposDatosParticipante(nombre, clave, rfc, fechaIngreso, login, password, idParticipante);
  if (mensaje.equals("")) {
%>
<BR>
<BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;
            <B>MODIFICAR SUPERUSUARIOS</B>
	</TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <FORM METHOD=POST ACTION="modificarDatosParticipanteConfirmado.jsp" name="modificar">
            <input type="hidden" name="idParticipante" value="<%=idParticipante%>"/>
            <input type="hidden" name="nombre" value="<%=nombre%>"/>
            <input type="hidden" name="clave" value="<%=clave%>"/>
            <input type="hidden" name="rfc" value="<%=rfc%>"/>
            <input type="hidden" name="fechaIngreso" value="<%=fechaIngreso%>"/>
            <input type="hidden" name="fechaNacimiento" value="<%=fechaNacimiento%>"/>
            <input type="hidden" name="login" value="<%=login%>"/>
            <input type="hidden" name="password" value="<%=password%>"/>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">Nombre:</TD>
                    <TD><%=nombre%></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Login:</TD>
                    <TD><%=login%></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Password:</TD>
                    <TD><%=password%></TD>
		</TR>
                <TR>
                    <TD CLASS="campo">Clave:</TD>
                    <TD><%=clave%></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">RFC:</TD>
                    <TD><%=rfc%></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Fecha de ingreso:</TD>
                    <TD><%=fechaIngreso%></TD>
                </TR>
                <%if(((String)parametros.get("212")).equals("Si")){%>
                <TR>
                    <TD CLASS="campo">Fecha de nacimiento:</TD>
                    <TD><%=fechaNacimiento%></TD>
                </TR>
                <%}%>
                <TR>
                    <TD colspan="2" ALIGN="CENTER">
                        <A HREF="javascript:document.modificar.submit();">
			<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
			</A>
			&nbsp;&nbsp;&nbsp;&nbsp;
			<A HREF="listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </TD>
		</TR>
            </TABLE>
            </CENTER>
            </FORM>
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