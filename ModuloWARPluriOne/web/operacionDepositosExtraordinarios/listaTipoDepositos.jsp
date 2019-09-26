<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
<TR>
  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>TIPOS DE DEPOSITOS REFERENCIADOS</B></TD>
</TR>
  <TD BGCOLOR="#FFFFFF">
  <BR>
  <CENTER>
  <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
    <tr align="left">
      <td>
        <A HREF="listaDepositosIdentificados.jsp?idTipoCuenta=1" CLASS="lista">Depositos Referenciados Identificados</A>
      </td>
    </tr>
    <tr align="left">
      <td>
     	<A HREF="listaDepositosNoIdentificados.jsp?idTipoCuenta=2" CLASS="lista">Depositos Referenciados no Identificados</A>
      </td>
    </tr>
    <tr align="left">
      <td>
     	<A HREF="listaParticipantesVirtuales.jsp" CLASS="lista">Participantes Virtuales</A>
      </td>
    </tr>
  </TABLE>
  <br />
</TABLE>
</CENTER>
<%long hf=new Date().getTime();%>
<%@ include file="../operacion/base.jsp" %>
