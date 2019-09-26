<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
  if((ObjGrupo)session.getAttribute("ObjGrupo")!=null)
  {
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4"))
	 {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2"))
   {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
   }
   else
   request.setAttribute("swf","../operacion/centroVacio.swf");
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String txtEnc="";
if(plan.equals("1")) txtEnc="FONDO DE AHORRO";
else if(plan.equals("3")) txtEnc="CAJA DE AHORRO";
else if(plan.equals("3")) txtEnc="PLAN EDUCACIONAL";
%>
<%if(plan.equals("1")||plan.equals("3")||plan.equals("4")){%>
<%if(objGrupo == null){%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE <%=txtEnc%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<!--
				<TR><TD><a href="definicionValores.jsp">Parámetros de la Empresa</a></TD></TR>
				<TR><TD><a href="reglasDelFondo.jsp">Reglas del fondo</a></TD></TR>
				<TR><TD><a href="reglasDeLosIntereses.jsp">Reglas de los Intereses</a></TD></TR>
				<TR><TD><a href="definicionPrestamos.jsp">Reglas de los Pr&eacute;stamos</a></TD></TR>
				<TR><TD><a href="definicionReportes.jsp">Reglas de los Reportes</a></TD></TR>
				<TR><TD><a href="definicionValoresOtrosParametros.jsp">Par&aacute;metros Adicionales de Operaci&oacute;on</a></TD></TR>
				-->
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%}
if(plan.equals("2")){%>
<%if(objGrupo == null){%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGLAS DE PLANES DE PENSIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<!--
				<TR><TD><a href="definicionValores.jsp">Parámetros de la Empresa</a></TD></TR>
				<TR><TD><a href="reglasDelFondo.jsp">Reglas del fondo</a></TD></TR>
				<TR><TD><a href="reglasDeLosIntereses.jsp">Reglas de los Intereses</a></TD></TR>
                                <TR><TD><a href="definicionValoresOtrosParametros.jsp">Parámetros Adicionales de Operación</a></TD></TR>
			-->	<%//}else{%>

			<!--	<TR><TD><a href="definicionValoresOtrosParametros.jsp">Otros Par&aacute;metros</a></TD></TR>
		-->	<%//}else{%>

			<!--		<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
		-->	<%//}%>

			<!--	<TR><TD><a href="definicionValoresOtrosParametros.jsp">Par&aacute;metros Adicionales de Operaci&oacute;on</a></TD></TR>
-->
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>

				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%}%>
<%@ include file="../operacion/base.jsp" %>
