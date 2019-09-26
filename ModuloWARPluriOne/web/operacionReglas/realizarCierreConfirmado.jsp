<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    boolean resultadoCierre = false;
    String formaSaldos = request.getParameter("formaSaldos");
    NegGrupos negGrupos = new NegGrupos();

    if (formaSaldos.equals("0")){
        %><jsp:forward page="realizarCierre.jsp"/><%
    }else{
        resultadoCierre = negGrupos.cierreDeGrupo(objGrupo,plan,formaSaldos);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CIERRE DE EMPRESA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <%if (resultadoCierre) {%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#DDDDDD" ALIGN="center">CIERRE DE EMPRESA CONFIRMADO</TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#DDDDDD" ALIGN="center">Forma como se pasaron los Saldos de los empleados al Cierre:
                            <%if(formaSaldos.equals("1")){%>'Ingresados como Aportaci&oacute;n'<%}else if(formaSaldos.equals("2")){%>'Traspasos Integros'<%}%>
                        </TD>
                    </TR>
                <%}else{%>
                    <TR>
                        <TD CLASS="campo" ALIGN="center" BGCOLOR="#DDDDDD" style="color: red">¡¡ERROR EN EL PROCESO 'CIERRE DE EMPRESA'. NOTIFICARLO AL AREA DE SISTEMAS!!</TD>
                    </TR>
                <%}%>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
		</TR>
            </TABLE>
	</CENTER>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>