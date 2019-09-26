<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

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
  String mensaje = request.getParameter("mensaje")==null?"":request.getParameter("mensaje");
  String documento = request.getParameter("documento")==null?"":request.getParameter("documento");
  String entregado = request.getParameter("entregado")==null?"":request.getParameter("entregado");
%>

<script language="javascript">
<!--
function validaPagina()
{

	sCamposVacios="";
	if(document.frmAgregarDocumento.documento.value==''){
			sCamposVacios =  sCamposVacios + " El nombre del documento es obligatorio.\n" ;
			document.frmAgregarDocumento.documento.focus();
			alert("Error:\n"+sCamposVacios);
	}else{
		document.frmAgregarDocumento.method="POST";
		document.frmAgregarDocumento.action="agregaDocumentoConfirmado.jsp?idParticipante=<%= idParticipante %>";
		document.frmAgregarDocumento.submit();
	}
}
-->
</script>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR DOCUMENTO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM NAME = "frmAgregarDocumento" METHOD="POST" ACTION="agregaDocumentoConfirmado.jsp?idParticipante=<%= idParticipante %>">
				<CENTER>
				<TABLE>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Documento:</TD>
						<TD><input name="documento" type="text" size="50" value="<%=documento%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Entregado:</TD>
						<TD><input name="entregado" type="checkbox" size="50" <%= entregado.equals("true")?"checked=\"cheked\"":"" %> value="true"></TD>
					</TR>
					<TR>
						<TABLE>
							<TR>
								<TD ALIGN="center"><a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></TD>
									<TD ALIGN="center">
										<A HREF="listaDocumentos.jsp?idParticipante=<%= idParticipante %>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
									</TD>
							</TR>
						</TABLE>
					</TR>
				</TABLE>
			  </CENTER>
			</FORM>

			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>


<%@include file="../operacion/base.jsp"%>
