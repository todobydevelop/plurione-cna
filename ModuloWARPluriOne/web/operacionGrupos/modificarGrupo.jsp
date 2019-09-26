<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/menu.jsp"%>
<%
    ResourceBundle texto	= ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno			= texto.getString("dirInterno");
    int idGrupo = Integer.parseInt(request.getParameter("idGrupo") );

    ObjGrupo objGrupoAux = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(idGrupo);
    Hashtable parametrosGrupo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
    Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios("2,"+sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP);
    int idEjecutivoFA = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().buscaPermisoParaUsuarioDeGrupo(objGrupoAux.getIdGrupo(),Integer.parseInt(plan),NegConstantes.TiposDeUsuarios.ANALISTA);
    int idEjecutivoPP = new sis.ejb.AccesoEJB().inicializaEjbPermisosGrupo().buscaPermisoParaUsuarioDeGrupo(objGrupoAux.getIdGrupo(),2,NegConstantes.TiposDeUsuarios.ANALISTA);

    String nombreEmpresaEncontrada = "";
    String contrato = null;

    if( request.getParameter("cuenta") != null){
        contrato = request.getParameter("cuenta");
    }

    if(contrato != null){
        nombreEmpresaEncontrada = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaEmpresaEnSistemaCliente(contrato);
    }

    String nuevoContrato = contrato != null ? contrato : (String)parametrosGrupo.get("7");
    String nombreAPublicar = !nombreEmpresaEncontrada.equals("") ? nombreEmpresaEncontrada : objGrupoAux.getNombre();

    String siSeValidaraContrato = ((String)request.getParameter("validarContrato") != null) ? (String)request.getParameter("validarContrato") : (String)parametrosGrupo.get("161");
%>

<script language = "javascript">

function validaCombo(Objeto){
    var id = Objeto.value;
    if(id == "Si"){
        buscar.style.display="block";
        document.getElementById('nombre').readOnly = true;
        //document.getElementById('nombre').value = "";
    }else{
        buscar.style.display="none";
        document.getElementById('nombre').readOnly = false;
    }
}

function verificaInformacion() {
    document.agregaGrupo.method="GET";
    document.agregaGrupo.action="modificaGrupo.jsp";
    document.agregaGrupo.submit();
}

function inicializa() {

    if(document.getElementById('validarContrato').value == 'Si'){
        document.getElementById('nombre').readOnly = true;
    }else{
        buscar.style.display="none";
    }

}

function enviaInformacion(){

    if(document.getElementById('nombre').value == ""){
        window.alert("Debe especificar un nombre a la empresa.")
    }else{
        document.modificarGrupo.method="POST";
        document.modificarGrupo.enctype="multipart/form-data"
        document.modificarGrupo.action="modificarGrupoConfirmado.jsp";
        document.modificarGrupo.submit();
    }
}

</script>
<body onload="inicializa()">
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR EMPRESA</B>
	</TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
        <form name="modificarGrupo" method="GET" enctype="multipart/form-data">
	<input type="hidden" name="idGrupo" value="<%=idGrupo%>"/>
	<CENTER>
	<TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
            <TR>
                <TD CLASS="campo">ID EMPRESA:</TD>
		<TD align="left"><%=idGrupo%></TD>
            </TR>
            <TR>
                <TD CLASS="campo">¿Se validará contrato?:</TD>
		<TD align="left">
                    <SELECT size="1" name="validarContrato" id="validarContrato" onchange="validaCombo(this)">
                        <OPTION selected value = "<%=siSeValidaraContrato%>"><%=siSeValidaraContrato%></OPTION>
			<%=siSeValidaraContrato.equals("Si")?"<OPTION value='No'>No</OPTION>":"<OPTION value = 'Si'>Si</OPTION>"%>
                    </SELECT>
		</TD>
            </TR>
            <TR>
                <TD CLASS="campo">Contrato para recibir dep&oacute;sitos:</TD>
                <TD><input type="text" value="<%=nuevoContrato%>" name="cuenta" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NUM_CONTRATO%>" size="<%=sis.neg.NegConstantes.LongitudesCampos.NUM_CONTRATO%>"><div id="buscar" ><input type="image"  src="../imagenes/botonBuscar.gif" name="actualizar" onclick="verificaInformacion()"></div></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Empresa:</TD>
                <TD><input type="text" name="nombre" id="nombre" size="40" value="<%=nombreAPublicar%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>" ></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Instituci&oacute;n Financiera para recibir dep&oacute;sitos:</TD>
		<TD><input type="text" value="<%=parametrosGrupo.get("6")%>" name="banco" size="40"></TD>
            </TR>
            <tr>
                <td class="campo">Año de Vigencia: </td>
                <td>
                    <input type="text" value="<%= objGrupoAux.getAnioVigencia() %>" name="anioVigencia" size="40" />
                </td>
            </tr>
            <TR>
                <TD CLASS="campo">imagen: </TD>
		<TD><input type="file" name="nombreImagen"></TD>
            </TR>
            <TR>
                <TD CLASS="campo"><input type="hidden" name="nombreImagenAnt" value="<%=parametrosGrupo.get("1")%>"></TD>
		<TD><img WIDTH="120" HEIGHT="60" src="<%=dirInterno + parametrosGrupo.get("1")%>"/></TD>
            </TR>
            <TR>
                <TD CLASS="campo">Ejecutivo de Cuenta</TD>
		<TD>
                    <%int idu=0;
                    if(plan.equals("1")||plan.equals("3")||plan.equals("4")){
                        idu=idEjecutivoFA;%>
                        <select size="1" name="idUsuarioFA">
                    <%} else {
                        idu=idEjecutivoPP;%>
			<select size="1" name="idUsuarioPP">
                    <%}%>
                        <option value="0">No se ha asignado Ejecutivo</option>
                    <%for(int i=0;i<ejecutivosCuenta.size();i++){
                        ObjUsuario objUsuarioAux = (ObjUsuario)ejecutivosCuenta.elementAt(i);
			String selected = "";
			if(objUsuarioAux.getIdUsuario() == idu){ selected="SELECTED"; }
                    %>
                    <option value="<%=objUsuarioAux.getIdUsuario()%>" <%=selected%>><%=objUsuarioAux.getNombre()%></option>
                    <%}%>
                    </select>
		</TD>
            </TR>
            <TR>
                <TD CLASS="campo"><a href="../operacionGrupos/duplicarGrupo.jsp?idGrupo=<%=idGrupo%>">Duplicar Empresa</a></TD>
            </TR>
            <TR>
                <TD>&nbsp;</TD>
                <TD><input type="image" src="../imagenes/botonEnviar.gif" VALUE="Enviar" onclick="enviaInformacion()" ></TD>
		<td colspan="4"><center><a href="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></center></td>
            </TR>
	</TABLE>
	</CENTER>
	<BR>
    </form>
    </TD>
</TR>
</TABLE>
</CENTER>
</body>
<%@ include file="../operacion/base.jsp" %>