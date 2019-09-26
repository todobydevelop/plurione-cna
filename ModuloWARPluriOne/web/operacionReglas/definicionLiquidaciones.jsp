<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
if(objGrupo!=null){
	Hashtable parametros 	= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>
<script src="../resources/general.js" type="text/javascript"></script>
<script src="../popcalendar.js" type=""></script>

<BR><BR>
<CENTER>
<TABLE width="40%" BGCOLOR="#0089CF" align="center">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE LIQUIDACIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
				<FORM METHOD="POST" ACTION="definicionLiquidacionesAceptado.jsp" name="reglasLiquidaciones">
					<CENTER>
						<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%" align="center">
                            <%if(!(((String) session.getAttribute("plan")).equals("2"))){%>
                            <TR>
								<TD CLASS="campo">Descontar comisi&oacute;n de monto solicitado:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="descontarComision">
										<OPTION selected><%=parametros.get("33")%></OPTION>
										<%if(((String)(parametros.get("33"))).equals("Si")){%>
										<OPTION>No</OPTION>
										<%}else{%>
										<OPTION>Si</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
							<TR>
								<TD CLASS="campo">Liquidar con Intereses:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="mecanicaLiquidacion">
										<OPTION selected><%=parametros.get("25")%></OPTION>
										<%if(((String)(parametros.get("25"))).equals("No")){%>
										<OPTION>Si</OPTION>
										<%}else{%>
										<OPTION>No</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
                            <%}%>
							<TR>
								<TD CLASS="campo">Cobrar comisión al participante:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="comisionLiquidaciones">
										<OPTION selected><%=parametros.get("35")%></OPTION>
										<%if(((String)(parametros.get("35"))).equals("Si")){%>
										<OPTION>No</OPTION>
										<%}else{%>
										<OPTION>Si</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
							<TR>
                                                            <TD CLASS="campo">Comisión por dispersi&oacute;n:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<input type="text" value="<%=(String)parametros.get("80")%>" name="montoComision" size="10" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
							</TR>
                            <%if((((String) session.getAttribute("plan")).equals("2"))){%>
                            <TR>
								<TD CLASS="campo">El sobrante de la liquidación (debido a beneficios adquiridos) se enviará al Fondo de Contingencia:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="sobranteLiquidacion">
										<OPTION selected><%=parametros.get("138")%></OPTION>
										<%if(((String)(parametros.get("138"))).equals("Si")){%>
										<OPTION>No</OPTION>
										<%}else{%>
										<OPTION>Si</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
                            <%}%>
                            <%if(!(((String) session.getAttribute("plan")).equals("2"))){%>
							<TR>
								<TD CLASS="campo">Se permiten reingresos:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="reingresos">
										<OPTION selected><%=parametros.get("61")%></OPTION>
										<%if(((String)(parametros.get("61"))).equals("Si")){%>
										<OPTION>No</OPTION>
										<%}else{%>
										<OPTION>Si</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
							<TR>
								<TD CLASS="campo">Descontar intereses de pr&eacute;stamo antes de fin de fondo:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="cobrarInteresesAntesFinFondo">
										<OPTION selected><%=parametros.get("66")%></OPTION>
										<%if(((String)(parametros.get("66"))).equals("Si")){%>
										<OPTION>No</OPTION>
										<%}else{%>
										<OPTION>Si</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
							<TR>
								<TD CLASS="campo">Descontar intereses de pr&eacute;stamo al final del fondo:</TD>
								<TD width="200" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									<SELECT size="1" name="cobrarInteresesDespuesFinFondo">
										<OPTION selected><%=parametros.get("67")%></OPTION>
										<%if(((String)(parametros.get("67"))).equals("Si")){%>
										<OPTION>No</OPTION>
										<%}else{%>
										<OPTION>Si</OPTION>
										<%}%>
									</SELECT>
								</TD>
							</TR>
                            <%}%>
							<TR>
								<TD colspan="2">&nbsp;</TD>
							</TR>
							<TR>
								<TD ALIGN="CENTER" colspan="2">
									<A HREF="javascript:document.reglasLiquidaciones.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
									<A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%} %>
