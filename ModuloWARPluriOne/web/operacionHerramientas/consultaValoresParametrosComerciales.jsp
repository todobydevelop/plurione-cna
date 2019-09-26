<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.mbd.*,sis.ejb.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
	ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(objUsuario.getIdUsuario());
    
    Vector vec = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenTiposParametrosComerciales();
    int idGrupo = objGrupo.getIdGrupo();//Integer.parseInt(request.getParameter("idGrupo"));
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#507286">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR PARAMETROS COMERCIALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarDatosPersonalesAceptado.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD colspan="2">Lista de elementos actuales </TD>
					</TR>
                    <%for(int i=0; i<vec.size(); i++){
                      String arreglo[] = (String[]) vec.elementAt(i);
                      if(arreglo[0]!=null){
                      %>
				<TR>
					<TD><%=arreglo[0] %></TD>					
                                        <TD><%=parametros.get(arreglo[0]) %></TD>
				</TR>
                <%}}%>
				<TR>
					<TD colspan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD ALIGN="CENTER" colspan="2">
						<A HREF="../operacionHerramientas/agregarParametrosComerciales.jsp"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></A>
						<A HREF="../operacion/entrada.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>					</TD>
				</TR>
			</TABLE>
                <!--
                <%for (int i = 0; i < vec.size(); i++) {
                        String arreglo[] = (String[]) vec.elementAt(i);
                        if(arreglo[0]!=null){
                %>valor='<%=parametros.get(arreglo[0])%>' idTipo<%=arreglo[0]%> idGrupo=<%=idGrupo%>
                <%}}%>
                -->                                
			</CENTER>
			</FORM>
		</TD>
	</TR>
</TABLE>
</CENTER>
<BR><BR>
<CENTER>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
