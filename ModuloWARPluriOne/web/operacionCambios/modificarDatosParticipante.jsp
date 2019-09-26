<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
  ObjParticipante objParticipante = ejbParticipantes.buscaParticipante(idParticipante);
  String mensaje = request.getParameter("mensaje");
  Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>
<script src="../popcalendar.js" ></script>
<BR>
<BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">&nbsp;&nbsp;
                <B>MODIFICAR USUARIOS</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
		<FORM METHOD=POST ACTION="modificarDatosParticipantePideConfirmacion.jsp?idParticipante=<%=idParticipante%>" name="modificar">
                <input type="hidden" name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
                <CENTER>
		<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <%if(mensaje != null){%>
                    <TR>
                        <TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo">Nombre:</TD>
			<TD>
                            <input name="nombre" type="text" size="50" value="<%=objParticipante.getNombre()%>">
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">Login:</TD>
			<TD>
                            <input name="login" type="text" size="10" value="<%=objParticipante.getLogin()%>">
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">Password:</TD>
			<TD>
                            <input name="password" type="password" size="10" value="<%=objParticipante.getPassword()%>">
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">Clave:</TD>
			<TD>
                            <input name="clave" type="text" size="25" value="<%=objParticipante.getClave()%>">
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">RFC:</TD>
			<TD>
                            <input name="rfc" type="text" size="25" value="<%=objParticipante.getRfc()%>">
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">Fecha de ingreso:</TD>
			<TD>
                            <input name="fechaIngreso" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())%>" readonly="readonly">
                            <SCRIPT> <!--
                                if (!document.layers) {
                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, modificar.fechaIngreso,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </SCRIPT>
			</TD>
                    </TR>
                    <%if(((String)parametros.get("212")).equals("Si")){
                        DatInformacionParticipante datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(idParticipante);
                    
                    %>
                    <TR>
                        <TD CLASS="campo">Fecha de nacimiento:</TD>
			<TD>
                            <input name="fechaNacimiento" type="text" size="10" value="<%=datInformacionParticipante.getFechaDeNacimiento()%>" readonly="readonly">
                            <SCRIPT> <!--
                                if (!document.layers) {
                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, modificar.fechaNacimiento,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </SCRIPT>
			</TD>
                    </TR>
                    <%}%>
                    <%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
                    <TR>
                        <TD CLASS="campo">
                            <A href="listaBeneficiarios.jsp?idParticipante=<%=idParticipante%>">Personas designadas</A>
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">
                            <A href="listaBeneficiariosSeguros.jsp?idParticipante=<%=idParticipante%>">Beneficiarios Seguros</A>
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">
                            <A href="listaBeneficiariosAportaciones.jsp?idParticipante=<%=idParticipante%>">Beneficiarios por tipo de aportación</A>
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">
                            <A href="listaDocumentos.jsp?idParticipante=<%=idParticipante%>">Documentos</A>
			</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">
                            <A href="listaSeguros.jsp?idParticipante=<%=idParticipante%>">Seguros</A>
			</TD>
                    </TR>
                    <%}%>
                    <%
                    //Calculadora EY Mancera
                    if(((String)parametros.get("40")).equals("10")){%>
                    <TR>
                        <TD CLASS="campo">
                            <A href="listaPensionadas.jsp?idParticipante=<%=idParticipante%>">Administración de Pensionadas</A>
			</TD>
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
<%@include file="../operacion/base.jsp"%>