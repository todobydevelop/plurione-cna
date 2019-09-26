<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>

<%
String com = request.getParameter("com")==null?"":request.getParameter("com");
String comision = "";
if(parametrosA!=null) { //Este Hashtable viene del menu.jsp, son los parámetros del grupo
    if(com.equals("") || com.equals("1")) {
        comision = ((String)parametrosA.get("206"));
    } else if(com.equals("2")) {
        comision = ((String)parametrosA.get("207"));
    } else if(com.equals("3")) {
        comision = ((String)parametrosA.get("208"));
    } else if(com.equals("4")) {
        comision = ((String)parametrosA.get("209"));
    } else if(com.equals("5")) {
        comision = ((String)parametrosA.get("210"));
    }
}

%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FORMA DE COBRO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
                        <%if(!comision.equals("")) { //Sí entró a una opción válida:%>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <TR align="left">
                                <td><a href="cobroComisiones.jsp?com=<%=com%>"><%=comision%></a></td>
                            </TR>
                            <TR align="left">
                                <td><a href="ingresoComisionesCSV.jsp?com=<%=com%>"><%=comision%> por CSV</a></td>
                            </TR>
                            <TR align="left">
                                <td><a href="cobroComisionesAcuerdoSaldo.jsp?com=<%=com%>">Cobrar <%=comision%> de acuerdo al Saldo</a></td>
                            </TR>
			</TABLE>
                        <%} else {%>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <TR align="left">
                                <td>La opción elegida es incorrecta, por favor vuelva a intentarlo.</td>
                            </TR>
			</TABLE>
                        <%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
