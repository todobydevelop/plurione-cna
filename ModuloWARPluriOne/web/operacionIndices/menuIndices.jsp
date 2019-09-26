<%@page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>

<%
  if((ObjGrupo)session.getAttribute("ObjGrupo")!=null)
  {
  	if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4"))
		{request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
  	if (((String) session.getAttribute("plan")).equals("2"))
   		{request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
   }else
   request.setAttribute("swf","../operacion/centroVacio.swf");
%>
<%String txtEnc="";
if(((String) session.getAttribute("plan")).equals("1")) txtEnc="FONDO DE AHORRO";
else if(((String) session.getAttribute("plan")).equals("3")) txtEnc="CAJA DE AHORRO";
%>
<%@include file="../operacion/menu.jsp"%>
<%
 if (objGrupo == null) {%>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>INDICES <%=txtEnc%></B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<!--
						  <TR><TD><a href="../operacionReglas/reglasDelPlan.jsp">Salario Mínimo y Valores Relacionados</a></TD></TR>
						-->
						<TR>
							<TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD>
						</TR>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%}%>

<%@include file="../operacion/base.jsp"%>
