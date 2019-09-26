<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,java.awt.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 	        = texto.getString("dirInterno");
    Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>

<script language="javascript">
<!--
function realizaCierre(){
    location.href = "../operacionReglas/realizarCierre.jsp";
}
-->
</script>
<script src="../popcalendar.js" type=""></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETROS DE LA EMPRESA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
	<BR>
	<FORM METHOD="POST" ACTION="definicionValoresAceptado.jsp" name="definicionValores" enctype="multipart/form-data">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="campo">ID EMPRESA:</TD>
                    <TD><%=objGrupo.getIdGrupo()%></TD>
                </TR>
                <TR>
                    <TD CLASS="campo">Instituci&oacute;n Financiera para recibir dep&oacute;sitos:</TD>
                    <TD><input type="text" value="<%=parametros.get("6")%>" name="banco" size="40" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
                </TR>
        	<TR>
                    <TD CLASS="campo">Imagen:</TD>
                    <TD>
                    	<input type="file" name="imagen">
                        <input type="hidden" value="<%=parametros.get("1")%>" name="imagenAnt">
                    </TD>
                </TR>
                <TR>
                    <TD> </TD>
                    <TD><img WIDTH="120" HEIGHT="60" BORDER="1" src="<%=dirInterno + parametros.get("1")%>" alt=""></TD>
                </TR>
                <%if(objUsuario.getTipo()==NegConstantes.TiposDeUsuarios.SUPERUSUARIO || objUsuario.getTipo()==NegConstantes.TiposDeUsuarios.ANALISTA){
                  if ((plan.equals("1")) || (plan.equals("3")) || (plan.equals("4"))){
                %>
                <TR>
                    <TD><input type="button" id="cierre" name="cierre" value="Realizar Cierre" onclick="realizaCierre()"/></TD>
                </TR>
                <%}}%>
                <TR>
                    <TD colspan="2">&nbsp;</TD>
		</TR>
        	<TR>
                    <TD ALIGN="CENTER" colspan="2">
                        <A HREF="javascript:document.definicionValores.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>
                	<A HREF="menuReglas.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </TD>
                </TR>
            </TABLE>
	</CENTER>
	</FORM>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>