<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
	Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisosReporte();
    %>
<BR><BR>
<CENTER>
<FORM name="definicionReportes" method="post" action="definicionPermisosReporteAceptado.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PERMISOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE WIDTH="90%" BORDER="0" align="center" CELLPADDING="1" CELLSPACING="2">
			<TR>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="4">Definici&oacute;n de movimientos que se publicar&aacute;n en la estad&iacute;stica</TD>
			</TR>
<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="texto">&nbsp;</TD>
				<TD BGCOLOR="#C9E0ED" CLASS="texto" align="center">SuperUsuario</TD>
				<TD BGCOLOR="#C9E0ED" CLASS="texto" align="center">Ejecutivo de Cuenta </TD>
				<TD BGCOLOR="#C9E0ED" CLASS="texto" align="center">CallCenter</TD>
</TR>
              <%
              Map tipos = new sis.neg.NegBitacora().obtenerTiposMovimiento();
              Set llavesTipo = tipos.keySet();
              java.util.Iterator i = llavesTipo.iterator();
              while (i.hasNext()){
              Integer id = (Integer) i.next();
              String nombreTipo= ((String)tipos.get(id));

              %>
              <TR>
                <TD BGCOLOR="#C9E0ED" CLASS="texto"><%=nombreTipo%></TD>
                <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="1<%= id.intValue() %>" value="1" <%if(permisosAux.get("1"+id.intValue()) != null){%>checked="checked"<%}%>></TD>
                  <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="2<%= id.intValue() %>" value="1" <%if(permisosAux.get("2"+id.intValue()) != null){%>checked="checked"<%}%>></TD>
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="5<%= id.intValue() %>" value="1" <%if(permisosAux.get("5"+id.intValue()) != null){%>checked="checked"<%}%>></TD>
              </TR>
                <%}%>
			<TR>
				<TD height="21" colspan="4" ALIGN="CENTER">
					<A HREF="javascript:document.definicionReportes.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt="" /></A>&nbsp;&nbsp;
					<A HREF="administracionUsuarios5.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>				</TD>
			</TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
