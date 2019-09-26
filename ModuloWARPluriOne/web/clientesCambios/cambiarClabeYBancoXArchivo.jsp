<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String numPlan = request.getParameter("plan");
if(numPlan.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(numPlan.equals("3") | numPlan.equals("4")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%

	String mensajeArchivo = request.getParameter("mensajeArchivo");

%>
<BR><BR>
<CENTER>


<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Cambio de CLABE y Banco por Archivo</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%
					if(mensajeArchivo!=null){%>
					<TR>
						<TD CLASS="instruccion" colspan="2" align="center"><font color="#FF0000"><%=mensajeArchivo%></font></TD>
					</TR>
					<%}%>
				<form method="POST" action="subirArchivoClabeYBanco.jsp?plan=<%=numPlan%>" enctype="multipart/form-data" name="apo">
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Cambio</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD align="right"  colspan="2">
					<input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif">
					</TD>
			</TR>
				</form>
			<tr>
                            <td  colspan="4"class="lista"><font color="#0000FF">#Nota:Antes de cargar el archivo revisar reglas del fondo para hacer la actualización por idparticipante o clave del participante<a href="cambiarClabeYBancoXArchivoTest.jsp">.</a></font></td>
			</tr>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<BR>
</CENTER>
<%@ include file="../clientes/base.jsp" %>