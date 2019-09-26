<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/menu.jsp"%>
<%
    int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
    ObjGrupo objGrupoAux = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(idGrupo);
    session.setAttribute("idGrupo", request.getParameter("idGrupo"));
%>
<form name="duplicarGrupo" method="post" action="duplicarGrupoConfirmado.jsp" enctype="multipart/form-data">
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>DUPLICAR EMPRESA</B>
	</TD>
    </TR>
    <TR>
    <TD BGCOLOR="#FFFFFF">
    <BR>
	<CENTER>
	<TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
            <TR>
                <TD CLASS="campo" align="center">EMPRESA A DUPLICAR: <%=objGrupoAux.getNombre()%></TD>
            </TR>
            <TR><TD>&nbsp;</TD></TR>
            <TR>
                <TD align="center"><input type="image" src="../imagenes/botonAceptar.gif" VALUE="Aceptar">
		<a href="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
            </TR>
	</TABLE>
	</CENTER>
    <BR>
    </TD>
    </TR>
</TABLE>
</CENTER>
</form>
<%@ include file="../operacion/base.jsp" %>