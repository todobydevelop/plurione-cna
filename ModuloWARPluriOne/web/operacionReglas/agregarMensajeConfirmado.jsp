<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
		String descripcion	= request.getParameter("descripcion");
		String mensaje	    = request.getParameter("mensaje");
		String fechaInicio	= request.getParameter("fechaInicio");
		String fechaFin	    = request.getParameter("fechaFin");

		boolean agregarMensaje = new NegMensajes().ingresarMensaje(objGrupo.getIdGrupo(), mensaje, descripcion,fechaInicio, fechaFin,Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<BR>
			<%if(agregarMensaje==true){%>
				<p>El mensaje ha sido ingresado correctamente</p>
				<a href="../operacionReglas/listaMensajes.jsp?plan=<%=plan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>
			<%}else{%>
				<p>Hubo un error al insertar el mensaje...</p>
			<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp"%>