<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%@ include file="../operacion/menu.jsp" %>
<%
	String idCorporativo = request.getParameter("idCorporativo");
	Vector grupos = new sis.ejb.AccesoEJB().inicializaEjbRelacionCorporativos().traerGruposSeleccionables(idCorporativo);
	Hashtable seleccionados = new sis.ejb.AccesoEJB().inicializaEjbRelacionCorporativos().traerIdentificadoresGrupoEnEsteCorporativo(idCorporativo);
        boolean plan1=true, plan2=true, plan3=true;
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CLIENTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">

			<CENTER>
			<FORM METHOD=POST ACTION="modificarMiembrosCorporativoConfirmado.jsp">
			<input type="hidden" name="idCorporativo" value="<%=idCorporativo%>"/>
			<table border="0" cellpadding="0" cellspacing="2" width="90%">
				<tr>
					<td colspan="2">&nbsp;</td>
				</tr>
				<tr>
					<td CLASS="instruccion" colspan="2" style="font-weight: bold"><center>SELECCION DE CLIENTES</center></td>
				</tr>
				<tr>
					<td colspan="2">&nbsp;</td>
				</tr>
				<%
                                int anioTemp1 = 0;
                                for(int i=0;i<grupos.size();i++){
                                    ObjGrupoConPlan objGrupoAux = (ObjGrupoConPlan)grupos.elementAt(i);
                                    String checado = "";
                                    if(seleccionados.get(""+ objGrupoAux.getIdGrupo()) != null){
                                        checado="checked";
                                    }
                                    if (objGrupoAux.getPlan()==1){
                                        if (plan1){
                                            plan1=false;
                                        %>
                                        <tr><td CLASS="instruccion" colspan="2" style="font-weight: bold"><center>FONDOS DE AHORRO</center></td></tr>
                                        <%}
                                        int anio1 = objGrupoAux.getAnioVigencia();
                                        if (anio1 != anioTemp1){
                                            anioTemp1 = anio1;
                                            %>
                                            <tr><td ><A CLASS="instruccion" style="font-weight: bold">AÑO VIGENCIA: <%=anio1%></A></td></tr>
                                        <%}%>
				<tr>
                                        <td><input type="checkbox" name="<%=objGrupoAux.getIdGrupo()%>" <%=checado%>/></td>
                                        <td><a href="seleccionGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><%=objGrupoAux.getNombre()%></a></td>
				</tr>
                                    <%}
                                }%>
                                <tr><td colspan="2">&nbsp;</td></tr>
				<%
                                int anioTemp2 = 0;
                                for(int i=0;i<grupos.size();i++){
                                    ObjGrupoConPlan objGrupoAux = (ObjGrupoConPlan)grupos.elementAt(i);
                                    String checado = "";
                                    if(seleccionados.get(""+ objGrupoAux.getIdGrupo()) != null){
                                        checado="checked";
                                    }
                                    if (objGrupoAux.getPlan()==2){
                                        if (plan2){
                                            plan2=false;
                                        %>
                                            <tr><td CLASS="instruccion" colspan="2" style="font-weight: bold"><center>PLAN DE PENSION</center></td></tr>
                                        <%}
                                        int anio2 = objGrupoAux.getAnioVigencia();
                                        if (anio2 != anioTemp2){
                                            anioTemp2 = anio2;
                                            %>
                                            <tr><td ><A CLASS="instruccion" style="font-weight: bold">AÑO VIGENCIA: <%=anio2%></A></td></tr>
                                        <%}%>
				<tr>
                                        <td><input type="checkbox" name="<%=objGrupoAux.getIdGrupo()%>" <%=checado%>/></td>
                                        <td><a href="seleccionGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><%=objGrupoAux.getNombre()%></a></td>
				</tr>
                                    <%}
                                }%>
                                <tr><td colspan="2">&nbsp;</td></tr>
				<%
                                int anioTemp3 = 0;
                                for(int i=0;i<grupos.size();i++){
                                    ObjGrupoConPlan objGrupoAux = (ObjGrupoConPlan)grupos.elementAt(i);
                                    String checado = "";
                                    if(seleccionados.get(""+ objGrupoAux.getIdGrupo()) != null){
                                        checado="checked";
                                    }
                                    if (objGrupoAux.getPlan()==3){
                                        if (plan3){
                                            plan3=false;
                                        %>
                                            <tr><td CLASS="instruccion" colspan="2" style="font-weight: bold"><center>CAJA DE AHORRO</center></td></tr>
                                        <%}
                                        int anio3 = objGrupoAux.getAnioVigencia();
                                        if (anio3 != anioTemp3){
                                            anioTemp3 = anio3;
                                            %>
                                            <tr><td ><A CLASS="instruccion" style="font-weight: bold">AÑO VIGENCIA: <%=anio3%></A></td></tr>
                                        <%}%>
				<tr>
                                        <td><input type="checkbox" name="<%=objGrupoAux.getIdGrupo()%>" <%=checado%>/></td>
                                        <td><a href="seleccionGrupo.jsp?idGrupo=<%=objGrupoAux.getIdGrupo()%>"><%=objGrupoAux.getNombre()%></a></td>
				</tr>
                                    <%}
                                }%>
                                <tr><td colspan="2">&nbsp;</td></tr>
				<tr>
                                    <td colspan="2"><center><input type="image" src="../imagenes/botonModificar.gif"/></center></td>
				</tr>
			</table>
			</FORM>

			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
