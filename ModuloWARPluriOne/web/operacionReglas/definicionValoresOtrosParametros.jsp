<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			= texto.getString("dirWeb");
	Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>
<script src="../resources/general.js" type="text/javascript"></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETROS ADICIONALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
				<FORM METHOD="POST" ACTION="definicionValoresOtrosParamAceptado.jsp" name="definicionOtrosParametros" >
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
			<TR>
				<TD CLASS="campo">Promotor titular:</TD>
				<TD><input type="text" value="<%=parametros.get("12")%>" name="promotor" size="43" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
			</TR>
			<TR>
				<TD CLASS="campo">Nombre de Sucursal:</TD>
				<TD><input type="text" value="<%=parametros.get("13")%>" name="sucursal" size="43" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
			</TR>
			<TR>
				<TD CLASS="campo">Observaciones:</TD>
				<TD><textarea cols="30" rows="5" name="observaciones"><%=parametros.get("14")%></textarea></TD>
			</TR>
                        <input type="hidden" name="contratoMonex" value=" "/>
                        <TR>
                            <TD CLASS="campo">Promotor operativo:</TD>
                            <TD><input type="text" value="<%=parametros.get("202")%>" name="parametro202" size="43" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
			</TR>
                        <TR>
                            <TD CLASS="campo">Empleado referenciador:</TD>
                            <TD><input type="text" value="<%=parametros.get("203")%>" name="parametro203" size="43" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
			</TR>
			<TR>
				<TD CLASS="campo">Porcentaje de Aportaci&oacute;n:</TD>
				<TD><input type="text" name="porcentajeAportacion" value="<%=parametros.get("24")%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" size="<%=sis.neg.NegConstantes.LongitudesCampos.PORCENTAJE_NORMAL%>" onKeypress="LP_data()"></TD>
			</TR>
			<TR>
				<TD CLASS="campo">Carta Compromiso:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="cartaCompromiso">
						<OPTION selected><%=parametros.get("15")%></OPTION>
						<%if(((String)(parametros.get("15"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Carta Recursos:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="cartaRecursos">
						<OPTION selected><%=parametros.get("16")%></OPTION>
						<%if(((String)(parametros.get("16"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Carta ISR:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="cartaISR">
						<OPTION selected><%=parametros.get("17")%></OPTION>
						<%if(((String)(parametros.get("17"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Estatutos:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="estatutos">
						<OPTION selected><%=parametros.get("18")%></OPTION>
						<%if(((String)(parametros.get("18"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Layout Inicial:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="layout">
						<OPTION selected><%=parametros.get("19")%></OPTION>
						<%if(((String)(parametros.get("19"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Logo:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="logo">
						<OPTION selected><%=parametros.get("20")%></OPTION>
						<%if(((String)(parametros.get("20"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Liquidado:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="liquidado">
						<OPTION selected><%=parametros.get("21")%></OPTION>
						<%if(((String)(parametros.get("21"))).equals("Si")){%>
						<OPTION>No</OPTION>
						<%}else{%>
						<OPTION>Si</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD CLASS="campo">Renovado o Nuevo:</TD>
				<TD width="200" align="left">
					<SELECT size="1" name="renovado">
						<OPTION selected><%=parametros.get("22")%></OPTION>
						<%if(((String)(parametros.get("22"))).equals("Renovado")){%>
						<OPTION>Renovado</OPTION>
						<%}else{%>
						<OPTION>Nuevo</OPTION>
						<%}%>
					</SELECT>
				</TD>
			</TR>
			<TR>
				<TD colspan="2">&nbsp;</TD>
			</TR>
			<TR>
				<TD ALIGN="CENTER" colspan="2">
					<A HREF="javascript:document.definicionOtrosParametros.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt="" /></A>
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
