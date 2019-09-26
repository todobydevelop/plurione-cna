<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
  }
%>
<script language="javascript">
<!--
function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}
-->
</script>
<%@include file="../operacion/menu.jsp"%>
<%
int idParticipante  = Integer.parseInt(request.getParameter("idParticipante"));
int idBeneficiario  = Integer.parseInt(request.getParameter("idBeneficiario"));
int tipo            = Integer.parseInt(request.getParameter("tipo"));
ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
%>

<CENTER>
    <BR>
    <BR>
    <form name="beneficiarios" action="modificarBeneficiarioConfirmado.jsp" method="POST">
        <input type="hidden" name="idParticipante" value="<%=idParticipante%>">
        <input type="hidden" name="idBeneficiario" value="<%=idBeneficiario%>">
        <TABLE width="80%" BGCOLOR="#0089CF">
            <TR>
                <TD CLASS="Subseccion">&nbsp;&nbsp;
                    <B>BENEFICIARIOS SEGURO DE VIDA</B>
                </TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
                    <CENTER>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                        <TR BGCOLOR="#0089CF" CLASS="Subseccion">
                            <TH>NOMBRE</TH>
                            <TH>PARENTESCO</TH>
                            <TH>PORCENTAJE</TH>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#EAF4FF" class="texto"><input type="text" size="30" maxlength="50" name="nombre" value="<%=objBeneficiario.getNombre()%>"/></TD>
                            <TD BGCOLOR="#EAF4FF" class="texto"><input type="text" size="30" maxlength="50" name="descripcion" value="<%=objBeneficiario.getDescripcion()%>"/></TD>
                            <TD BGCOLOR="#EAF4FF" class="texto"><input type="text" size="10" maxlength="50" name="porcentaje" value="<%=objBeneficiario.getPorcentaje()%>" onKeypress="LP_data()"/></TD>
                        </TR>
                        <TR>
                            <TD rowspan="1" align="right">
                                <A HREF="#" onclick="javascript:submit()"><img src="../imagenes/botonModificar.gif" border="0"/></A>
                            </TD>
                            <TD height="40" align="left">
                                <A HREF="listaBeneficiariosSeguros.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                </A>
                            </TD>
                        </TR>
                    </TABLE>
                    </CENTER>
                    <BR>
                </TD>
            </TR>
        </TABLE>
    </form>
</CENTER>
<%@include file="../operacion/base.jsp"%>