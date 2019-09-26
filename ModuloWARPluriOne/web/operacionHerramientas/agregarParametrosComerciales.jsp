<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%@ include file="../operacion/menu.jsp"%>
<%/*
	String descripcion = request.getParameter("descripcion");
	String id = request.getParameter("idDescripcion");
	if(descripcion == null) descripcion="";
	if(id == null) id="";*/
%>

<script language="javascript" type="">
<!--
function validaPagina(){
	sCamposVacios="";
	if(document.frmAgregarTipoParametroComercial.descripcion.value==''){
			sCamposVacios =  sCamposVacios + " La descripción es obligatoria.\n" ;
			document.frmAgregarTipoParametroComercial.descripcion.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarTipoParametroComercial.idParametro.value==''){
			sCamposVacios =  sCamposVacios + " El idDescripcion es obligatorio.\n" ;
			document.frmAgregarTipoParametroComercial.idParametro.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarTipoParametroComercial.valorDefault.value==''){
			sCamposVacios =  sCamposVacios + " El valorDefault es obligatorio.\n" ;
			document.frmAgregarTipoParametroComercial.valorDefault.focus();
			alert("Error:\n"+sCamposVacios);
	}else{
		document.frmAgregarTipoParametroComercial.method="POST";
		document.frmAgregarTipoParametroComercial.action="agregarParametrosComercialesConfirmado.jsp";
		document.frmAgregarTipoParametroComercial.submit();
	}
}
-->
</script>

<BR><BR>
<CENTER>
<form name="frmAgregarTipoParametroComercial" method="POST" action="agregarParametrosComercialesConfirmado.jsp">
<table>
  <TR>
	<TD CLASS="campo">Descripción del tipo de parámetros:</TD>
	<TD><input name="descripcion" type="text" size="50" value=""></TD>
  </TR>
  <TR>
	<TD CLASS="campo">Id tipo parámetro comercial:</TD>
	<TD><input name="idParametro" type="text" size="10" value=""></TD>
  </TR>
  <TR>
	<TD CLASS="campo">Valor por Default:</TD>
	<TD><input name="valorDefault" type="text" size="10" value=""></TD>
  </TR>
  <TR>
	<TD colspan="2">&nbsp;</TD>
  </TR>
  <TR>
	<TD ALIGN="CENTER" colspan="2">
      <A href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></A>
      <A HREF="../operacionHerramientas/consultaParametrosComerciales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
    </TD>
  </TR>
</table>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
