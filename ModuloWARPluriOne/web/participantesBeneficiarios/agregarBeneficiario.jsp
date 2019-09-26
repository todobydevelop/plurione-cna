<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
  }
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String mensaje = request.getParameter("mensaje")==null?"":request.getParameter("mensaje");
  String nombre = request.getParameter("nombre")==null?"":request.getParameter("nombre");
  String descripcion = request.getParameter("descripcion")==null?"":request.getParameter("descripcion");
  String porcentaje = request.getParameter("porcentaje")==null?"":request.getParameter("porcentaje");
%>

<script language="javascript">
<!--
function validaPagina()
{

	sCamposVacios="";
	if(document.frmAgregarBeneficiarios.nombre.value==''){
			sCamposVacios =  sCamposVacios + " El nombre es obligatorio.\n" ;
			document.frmAgregarBeneficiarios.nombre.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarBeneficiarios.descripcion.value==''){
			sCamposVacios =  sCamposVacios + " La descripcion es obligatoria.\n" ;
			document.frmAgregarBeneficiarios.descripcion.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarBeneficiarios.porcentaje.value==''){
			sCamposVacios =  sCamposVacios + " El porcentaje es obligatorio.\n" ;
			document.frmAgregarBeneficiarios.porcentaje.focus();
			alert("Error:\n"+sCamposVacios);
	}else{
		document.frmAgregarBeneficiarios.method="POST";
		document.frmAgregarBeneficiarios.action="agregaBeneficiarioConfirmado.jsp?idParticipante=<%= idParticipante %>";
		document.frmAgregarBeneficiarios.submit();
	}
}
-->
</script>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR BENEFICIARIO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM NAME = "frmAgregarBeneficiarios" METHOD="POST" ACTION="agregaBeneficiarioConfirmado.jsp?idParticipante=<%= idParticipante %>">
				<CENTER>
				<TABLE>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="<%=nombre%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">descripcion:</TD>
						<TD><input name="descripcion" type="text" size="50" value="<%=descripcion%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">porcentaje:</TD>
						<TD><input name="porcentaje" type="text" size="50" value="<%=porcentaje%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo"> </TD>
						<TD colspan="2" ALIGN="RIGHT"><a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" /></TD>
					</TR>
					<TR>
						<TD CLASS="texto"> </TD>
						<TD ALIGN="RIGHT">
							<A HREF="listaBeneficiarios.jsp?plan=<%= (String) session.getAttribute("plan") %>"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
						</TD>
					</TR>
				</TABLE>
			  </CENTER>
			</FORM>

			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>


<%@include file="../participantes/base.jsp"%>
