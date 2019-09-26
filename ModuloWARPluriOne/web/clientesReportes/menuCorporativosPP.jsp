<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String requestTituloFondo="Pensiones";
request.setAttribute("swf", "../operacion/centroVacio.swf"); %>
<%@ include file="../clientes/menu.jsp" %>
<%
String parametroFechaFinDia= new sis.neg.HerramientasFecha().convierteLongACadenaCorta(new Date().getTime());
int rowspan1 = 3;
int rowspan2 = 2;


//System.out.println("SON: " + vecPensiones.size());
%>


<BR><BR>
<CENTER>
<TABLE width="65%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <TR>
                                <TD BGCOLOR="#C9E0ED" align="center">
                                    <span class="lista"><b>REPORTES DE EMPRESAS</b></span>
				</TD>
                            </TR>
                            <TR>
				<TD align="left">
                                    <span class="lista"><b>RESUMEN DE ESTADO DE CUENTA</b>
                                        <br>
                                        <%for(int i=0; i<vecPensiones.size(); i++ ){
                                            ObjGrupo objGrupoT = (ObjGrupo)vecPensiones.get(i);
                                        %>
                                        <A HREF="#" onclick="javascript:window.open('../clientesReportes/resumenEstadoDeCuentaEmpresaPP.jsp?plan=2&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /><%=objGrupoT.getNombre()%></A></span><br/>
                                        <%}%>
				</TD>
                            </TR>
                            <TR><TD><span class="lista"><hr></span></TD></TR>
                            <TR>
				<TD align="left">
                                    <span class="lista"><b>ESTADO DE CUENTA</b>
                                        <br>
                                        <%for(int i=0; i<vecPensiones.size(); i++ ){
                                            ObjGrupo objGrupoT = (ObjGrupo)vecPensiones.get(i);
                                        %>
                                        <A HREF="#" onclick="javascript:window.open('../clientesReportes/estadoDeCuentaEmpresaPP2.jsp?plan=2&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /><%=objGrupoT.getNombre()%></A></span><br/>
                                        <%}%>
				</TD>
                            </TR>
                            <TR><TD><span class="lista"><hr></span></TD></TR>
                            <TR>
				<TD align="left">
                                    <span class="lista"><b>ESTADO DE CUENTA - Detalle participantes</b>
                                        <br>
                                        <%for(int i=0; i<vecPensiones.size(); i++ ){
                                            ObjGrupo objGrupoT = (ObjGrupo)vecPensiones.get(i);
                                        %>
                                        <A HREF="#" onclick="javascript:window.open('../clientesReportes/estadoDeCuentaEmpresaPP_2.jsp?plan=2&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /><%=objGrupoT.getNombre()%></A></span><br/>
                                        <%}%>
				</TD>
                            </TR>
                            <TR><TD><span class="lista"><hr></span></TD></TR>
                            <TR>
				<TD align="left">
                                    <span class="lista"><b>Detalle de Movimientos</b>
                                        <br>
                                        <%for(int i=0; i<vecPensiones.size(); i++ ){
                                            ObjGrupo objGrupoT = (ObjGrupo)vecPensiones.get(i);
                                        %>
                                        <A HREF="#" onclick="javascript:window.open('../clientesReportes/pagDetalleMovimientosPP.jsp?plan=2&idGrupo=<%=objGrupoT.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=no, copyhistory=yes, width=800, height=630 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /><%=objGrupoT.getNombre()%></A></span><br/>
                                        <%}%>
				</TD>
                            </TR>
                            <TR><TD><span class="lista"><hr></span></TD></TR>
                            <TR>
				<TD align="left">
                                    <span class="lista"><b>Reportes Individuales</b>
                                        <br>
                                        <%for(int i=0; i<vecPensiones.size(); i++ ){
                                            ObjGrupo objGrupoT = (ObjGrupo)vecPensiones.get(i);
                                        %>
                                        <A HREF="../clientesReportes/menuReportesParticipantesCorpo.jsp?plan=2&idGrupo=<%=objGrupoT.getIdGrupo()%>"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /><%=objGrupoT.getNombre()%></A></span><br/>
                                        <%}%>
				</TD>
                            </TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
