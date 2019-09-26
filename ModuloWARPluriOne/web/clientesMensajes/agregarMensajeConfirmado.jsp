<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,java.io.*,com.oreilly.servlet.MultipartRequest" session="true"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp" %>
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
				<a href="../clientesMensajes/listaMensajes.jsp?plan=<%=plan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a>

			<%}else{%>
				<p>Hubo un error al insertar el mensaje...</p>
			<%}%>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
