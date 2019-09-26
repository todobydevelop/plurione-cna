<%-- 
    Archivo   : actualizaCajaFlexibleCSV
    Creado el : 17/09/2012, 11:42:08 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>

<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
//    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
//    String tipoArchivo = (String)parametros.get("59");
    String tipo = request.getParameter("tipo") == null ? "" : request.getParameter("tipo");
%>
<BR><BR>
<form method="POST" action="actualizaControlInformacionCSV.jsp?tipo=<%=tipo%>" enctype="multipart/form-data">
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">
                <%if(tipo.equals("1-1")) {%>
                    <B>Personas Designadas - AGREGAR</B>
                <%} else if(tipo.equals("1-2")) {%>
                    <B>Personas Designadas - MODIFICAR</B>
                <%} else if(tipo.equals("1-3")) {%>
                    <B>Personas Designadas - ELIMINAR</B>
                <%} else if(tipo.equals("2-1")) {%>
                    <B>Beneficiarios Seguros - AGREGAR</B>
                <%} else if(tipo.equals("2-2")) {%>
                    <B>Beneficiarios Seguros - MODIFICAR</B>
                <%} else if(tipo.equals("2-3")) {%>
                    <B>Beneficiarios Seguros - ELIMINAR</B>
                <%} else if(tipo.equals("3-1")) {%>
                    <B>Beneficiarios Por Tipo de Aportación - AGREGAR</B>
                <%} else if(tipo.equals("3-2")) {%>
                    <B>Beneficiarios Por Tipo de Aportación - MODIFICAR</B>
                <%} else if(tipo.equals("3-3")) {%>
                    <B>Beneficiarios Por Tipo de Aportación - ELIMINAR</B>
                <%} else if(tipo.equals("4-1")) {%>
                    <B>Seguros - AGREGAR</B>
                <%} else if(tipo.equals("4-2")) {%>
                    <B>Seguros - MODIFICAR</B>
                <%} else if(tipo.equals("4-3")) {%>
                    <B>Seguros - ELIMINAR</B>
                <%} else {%>
                    <B>&nbsp;</B>
                <%}%>
            </TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo CSV: </TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
                                        <%if(tipo.equals("1-1") || tipo.equals("1-2") || tipo.equals("1-3") || tipo.equals("2-1") || tipo.equals("2-2") || tipo.equals("2-3") || tipo.equals("3-1") || tipo.equals("3-2") || tipo.equals("3-3") || tipo.equals("4-1") || tipo.equals("4-2") || tipo.equals("4-3")) { %>
                                            <TD align="right" BGCOLOR="#C9E0ED"><input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"></TD>
                                        <%} else {%>
                                            <TD CLASS="campo"BGCOLOR="#C9E0ED">La opción elegida no es válida</TD>
                                        <%}%>
                                </TR>
                                <TR><TD>&nbsp;</TD></TR>
                                <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="3"><a href="../operacionCajaFlexible/menuCajaFlexibleCSV.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
    </TABLE>
</CENTER>
</form>
<%@include file="../operacion/base.jsp"%>
