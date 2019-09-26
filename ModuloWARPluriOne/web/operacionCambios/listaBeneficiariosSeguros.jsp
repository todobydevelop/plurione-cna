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
<%@include file="../operacion/menu.jsp"%>
<%
int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Seguro");
Vector listaBeneficiarios = new Vector();
for (int i = 0; i < listaObjPC.size(); i++) {
	int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
	ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
	listaBeneficiarios.add(objBeneficiario);
}

double total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
String mensaje = request.getParameter("mensaje");
%>
<CENTER>
    <BR>
    <BR>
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
                    <%if(listaBeneficiarios.size() > 0){%>
                    <%if(mensaje != null){%>
                    <TR>
                        <TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
                    </TR>
                    <%}%>
                    <TR BGCOLOR="#0089CF" CLASS="Subseccion">
                        <TH>NOMBRE</TH>
			<TH>PARENTESCO</TH>
			<TH>PORCENTAJE</TH>
                        <TH>MODIFICAR</TH>
			<TH>ELIMINAR</TH>
                    </TR>
                    <%
                    for(int i = 0; i < listaBeneficiarios.size(); i++){
                        ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
			total += objBeneficiario.getPorcentaje();
                    %>
                    <TR>
                        <TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getNombre()%></TD>
			<TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getDescripcion()%></TD>
			<TD align="center" BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getPorcentaje()%>%</TD>
                        <TD BGCOLOR="#EAF4FF" class="lista" align="center" ><A HREF = "modificarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=3">Modificar</A></TD>
			<TD BGCOLOR="#EAF4FF" class="lista" align="center" ><A HREF = "eliminarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=3">Eliminar</A></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD height="30" colspan="2" align="right" CLASS="campo">Total:</TD>
			<TD align="center" CLASS="texto"><%=total%>%</TD>
                    </TR>
                    <tr>
                        <table>
                            <TR>
                                <TD height="40" align="center" colspan="4">
                                    <A HREF="agregarBeneficiarioSeguro.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonAgregar.gif" border="0"/>
                                    </A>
				</TD>
				<TD ALIGN="RIGHT">
                                    <A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
				</TD>
                            </TR>
			</table>
                    </tr>
                    <%}else{%>
                    Este participante no tiene beneficiarios de seguro de vida.
                    <TR>
                        <table>
                            <TR>
                                <TD>
                                    <A HREF="agregarBeneficiarioSeguro.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonAgregar.gif" border="0"/>
                                    </A>
				</TD>
				<TD height="40" align="left">
                                    <A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                    </A>
				</TD>
                            </TR>
			</table>
                    </TR>
                    <%}%>
		</TABLE>
		</CENTER>
                <BR>
            </TD>
	</TR>
    </TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>