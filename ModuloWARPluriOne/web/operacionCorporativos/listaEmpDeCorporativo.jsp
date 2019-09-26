<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
int idCorporativo = Integer.parseInt(request.getParameter("idCorporativo"));
Vector resultados = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().obtenerEmpDeCorporativo(idCorporativo);
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Empresas del Corporativo</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="80%" id="AutoNumber1">
		<%if(!resultados.isEmpty()){%>
                <tr>
                    <td class="texto"><b>Nombre Empresa</b></td>
                    <td class="texto" align="center"><b>Generar accesos por Region/Sucursal</b></td>
                </tr>
                <%for(int i=0; i<resultados.size(); i++){
                ObjGrupo objGrupoT = (ObjGrupo)resultados.get(i);
                %>
                <tr>
                    <td class="texto" ><%=objGrupoT.getNombre()%></td>
                    <td align="center"><a href="accesoRegiones.jsp?idGrupoT=<%=objGrupoT.getIdGrupo()%>">ver</a></td>
                </tr>
                <%}%>
                <%}%>
                <tr><td class="texto" colspan="2" align="center"><a href="../operacionCorporativos/listaCorporativos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></td></tr>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>