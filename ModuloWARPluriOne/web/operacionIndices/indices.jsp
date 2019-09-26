<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String mensaje=request.getParameter("mensajeIndices");
String d="";
if(mensaje!=null) d=mensaje;
if(objGrupo!=null){

	long fecha= new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenMaximaFechaIndices();
	if(fecha < 0) fecha = new Date().getTime();


	double[] valores = new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenUltimosIndices();
	String [] indices = sis.neg.NegConstantes.INDICES;
%>
<script src="../popcalendar.js" type=""></script>
<BR><BR>
<CENTER>
<TABLE width="40%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INDICES <%=d%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
				<FORM METHOD="POST" ACTION="indicesAceptado.jsp" name="indices">
					<CENTER>
						<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
							<TR>
								<TD CLASS="campo" >Fecha de Actualización:</TD>
								<TD><input name="fechaActualizacion" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(fecha)%>" readonly="readonly"><SCRIPT> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, indices.fechaActualizacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT></TD>
							</TR>
							<%for(int i=0;i<indices.length;i++){%>
							<TR>
								<TD CLASS="campo"><%=indices[i]%>:</TD>
								<TD><input name="indice<%=i%>" type="text" size="10" value="<%=(valores!=null&&valores.length!=0)?valores[i]:0%>"></TD>
							</TR>
							<%}%>
							<TR>
								<TD colspan="2">&nbsp;</TD>
							</TR>
							<TR>
								<TD ALIGN="CENTER" colspan="2">
									<A HREF="javascript:document.indices.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
									<A HREF="../operacionIndices/menuIndices.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
								</TD>
							</TR>
						</TABLE>
					</CENTER>
				</FORM>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
<%}else{
response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
