<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
String planPublicar = (String) session.getAttribute("plan");
%>
<%@ include file="../operacion/menu.jsp" %>
<%  EjbParametrosRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParametros();
String tipoArchivoAportacion = ejbP.obtenParametroComercial(objGrupo.getIdGrupo(),59); 
String cuentaEmpresaTipoUno = (String)ejbP.obtenParametroComercial(objGrupo.getIdGrupo(),156); %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SELECCIONE CUENTA A OPERAR</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(tipoArchivoAportacion.equals("4")){%>
				<TR align="left">
					<td><a href="consultaFondoCapitalizable.jsp">Fondo Capitalizable</a></td>
				</TR>
				<%}%>
				<TR align="left">
					<td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=1"><%=cuentaEmpresaTipoUno%> &nbsp;</a><a href="reporteCuentaEmpresa.jsp?idTipoCuenta=1&nombre=<%=cuentaEmpresaTipoUno%>" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
				</TR>
                <%if(!(((String) session.getAttribute("plan")).equals("2"))){%>
				<TR align="left">
					<td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=2">Intereses por repartir al Final de Fondo &nbsp;</a><a href="reporteCuentaEmpresa.jsp?idTipoCuenta=2" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
				</TR>
				<TR align="left">
					<td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=3">Comisiones por Dispersión &nbsp;</a><a href="reporteCuentaEmpresa.jsp?idTipoCuenta=3" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
				</TR>
                <%}%>
				
                <%if(!(((String) session.getAttribute("plan")).equals("2"))){%>
                    <TR align="left">
                    <td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=4"><%if(((String)tipoArchivoAportacion).equals("3")){%>Fondo de Contingencia<%}else{%>Cuenta Reserva<%}%> &nbsp;</a><a href="reporteCuentaEmpresa.jsp?idTipoCuenta=4&tipoArchivo=<%=tipoArchivoAportacion%>" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
				</TR>
                <%}else{%>
                    <TR align="left">
                        <td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=4">Fondo de Contingencia&nbsp;</a><a href="reporteCuentaEmpresa.jsp?plan=<%=planPublicar%>&idTipoCuenta=4&tipoArchivo=<%=tipoArchivoAportacion%>" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
                    </TR>
                    <TR align="left">
                        <td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=7">Inter&eacute;s Fondo de Contingencia&nbsp;</a><a href="reporteCuentaEmpresa.jsp?idTipoCuenta=7&tipoArchivo=<%=tipoArchivoAportacion%>" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
                    </TR>
                <%}%>
                                
                                
				<%if(!(((String) session.getAttribute("plan")).equals("2"))){%>
                <TR align="left">
					<td><a href="consultaCuentaEmpresa.jsp?idTipoCuenta=5">Premio al Ahorro &nbsp;</a><a href="reporteCuentaEmpresa.jsp?idTipoCuenta=5" onclick="window.open(this.href,'window','width=600,height=600,toolbar=yes,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /> - Detalle</a></td>
				</TR>
                <%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
