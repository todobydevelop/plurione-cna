<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
 DigitoVerificador digitoVerificador = new DigitoVerificador();
	String mensajeArchivo = request.getParameter("mensajeArchivo");
	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
	if(fechaUltimoCalculoLong == 0) fechaUltimoCalculoLong = new Date().getTime();

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String tipoArchivo = (String)parametros.get("59");
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>


<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Cambio de login y password</B></TD>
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
				<form method="POST" action="subirArchivoLoginPassword.jsp" enctype="multipart/form-data" name="apo">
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
			<td  colspan="4"class="lista"><font color="#0000FF">#Nota:Antes de cargar el archivo revisar reglas del fondo para hacer la actualización por idparticipante o clave del participante</font></td>
			</tr>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
