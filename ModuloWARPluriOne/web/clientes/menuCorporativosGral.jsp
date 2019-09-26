<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
request.setAttribute("swf", "../operacion/centroVacio.swf"); 

%>
<%@ include file="../clientes/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="55%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PROCESO DE DISPERSION</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
			<span class="lista">Empresas de Fondos de Ahorro<br>
                        </TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left">
                        <%for(int i=0; i<vecFondos.size(); i++ ){
                            ObjGrupo objGrupoT = (ObjGrupo)vecFondos.get(i);
                        %>
                        <A HREF="entrada.jsp?plan=1&procesoDisp=true&idGrupo=<%=objGrupoT.getIdGrupo()%>"><%=objGrupoT.getNombre()%></A></span><br>
                        <%}%>
                        </TD>
                    </TR>
                    <TR><TD BGCOLOR="#FFFFFF" align="left">&nbsp;</TD></TR>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
			<span class="lista">Empresas de Cajas de Ahorro<br>
                        </TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="left">
                        <%for(int i=0; i<vecCajas.size(); i++ ){
                            ObjGrupo objGrupoT = (ObjGrupo)vecCajas.get(i);
                        %>
                        <A HREF="entrada.jsp?plan=3&procesoDisp=true&idGrupo=<%=objGrupoT.getIdGrupo()%>"><%=objGrupoT.getNombre()%></A></span><br>
                        <%}%>
                        </TD>
                    </TR>
                </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
