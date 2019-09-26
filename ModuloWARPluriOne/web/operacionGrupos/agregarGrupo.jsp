<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/menu.jsp"%>
<%
    Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);

    String nombreEmpresaEncontrada = "";
    String contrato = null;

    if( request.getParameter("elContrato") != null){
        contrato = request.getParameter("elContrato");
    }

    if(contrato != null){
        nombreEmpresaEncontrada = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaEmpresaEnSistemaCliente(contrato);
    }
%>
<script src="../utilerias.js"></script>
<script language = "javascript">
function createRequestObject(){
    var peticion;
    var browser = navigator.appName;
        if(browser == "Microsoft Internet Explorer"){
            peticion = new ActiveXObject("Microsoft.XMLHTTP");
         }else{
            peticion = new XMLHttpRequest();
         }
    return peticion;
}

var http = new Array();
function ObtDatos(url){
      var act = new Date();
      http[act] = createRequestObject();
      http[act].open('get', url);
      http[act].onreadystatechange = function() {
        if (http[act].readyState == 4) {
            if (http[act].status == 200 || http[act].status == 304) {
                var texto
                texto = http[act].responseText
                var boton = document.getElementById("elBoton");
                if(texto.length>29){
                  boton.disabled = true;
                }else{
                  boton.disabled = false;
                }
                var DivDestino = document.getElementById("DivDestino");
                 DivDestino.innerHTML = "<div id='error'>"+texto+"</div>";
            }
        }
      }
http[act].send(null);
}

function compUsuario(Tecla) {
     Tecla = (Tecla) ? Tecla: window.event;
     input = (Tecla.target) ? Tecla.target :
     Tecla.srcElement;
     if (Tecla.type == "keyup") {
          var DivDestino = document.getElementById("DivDestino");
          DivDestino.innerHTML = "<div></div>";
          if (input.value) {
               ObtDatos("compGrupo.jsp?q=" + input.value);
          }
     }
}

function verificaInformacion() {
    document.agregaGrupo.method="GET";
    document.agregaGrupo.action="agregarGrupo.jsp";
    document.agregaGrupo.submit();
}

function validaCombo(Objeto){
    var id = Objeto.value;
    if(id == "Si"){
        datosFormulario.style.display="none";
        mostrarValidacionContrato.style.display="block";
        buscar.style.visibility="visible";
    }else if(id == "No"){
        datosFormulario.style.display="block";
        mostrarValidacionContrato.style.display="block";
        buscar.style.visibility="hidden";
        document.getElementById('nombre').readOnly = false;
        document.getElementById('elContrato').value = "";
        document.getElementById('nombre').value = "";
        mensajeSinContrato.style.display="none";
    }else{
        datosFormulario.style.display="none";
        mostrarValidacionContrato.style.display="none";
    }
}

function enviaInformacion(){
    document.agregaGrupo.method="POST";
    document.agregaGrupo.enctype="multipart/form-data"
    document.agregaGrupo.action="agregarGrupoPideConfirmacion.jsp";
    document.agregaGrupo.submit();
}

function inicializa() {
  var cadGET = location.search.substr(1,location.search.length);
  var arrGET = cadGET.split("&");
  var asocGET = new Array();
  var variable = "";
  var valor = "";
  var valorEsperado = "";
  var validaConfirmacion = "";

  for(i=0;i<arrGET.length;i++){
    var aux = arrGET[i].split("=");
    variable = aux[0];
    valor = aux[1];

    if(i==0){
        validaConfirmacion = variable;
    }

    if(i==1){
        valorEsperado = variable;
    }

    asocGET[variable] = valor;
  }

    if(arrGET.length>=1){

        if(asocGET[validaConfirmacion] != ""){
            document.agregaGrupo.seValidaraContrato.value = asocGET[validaConfirmacion].value ;
        }

        if(asocGET[valorEsperado] != ""){
            datosFormulario.style.display="none";
            document.getElementById('seValidaraContrato').value = "Si";

            datosFormulario.style.display="block";
            mostrarValidacionContrato.style.display="block";
            document.getElementById('elContrato').value = asocGET[valorEsperado];
            document.getElementById('nombre').readOnly = true;

            if(document.getElementById('nombre').value.length == 0 ){
                datosFormulario.style.display="none";
                mostrarValidacionContrato.style.display="block";
                buscar.style.visibility="visible";
                mensajeSinContrato.style.display="block";
            }

        }else{
            mostrarValidacionContrato.style.display="none";
        }
    }
}

</script>
<body onload="inicializa()">
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF"  >
    <TR><TD CLASS="Subseccion">  <B>AGREGAR EMPRESA</B></TD></TR>
    <TR>
    <TD BGCOLOR="#FFFFFF">
            <BR>
            <form name="agregaGrupo" id="agregaGrupo" enctype="multipart/form-data" method="POST">
            <CENTER>
                <TABLE cellpadding="0" cellspacing="0" WIDTH="90%">
                <TR>
                    <TD CLASS="campo">¿Se validará contrato?</TD>
                    <TD align="left"><SELECT size="1" name="seValidaraContrato" id="seValidaraContrato" onchange="validaCombo(this)">
                                                    <OPTION selected value="0">--Seleccione--</OPTION>
                                                    <OPTION value='No' onkeypress="agregarGrupo.jsp">No</OPTION>
                                                    <OPTION value='Si'>Si</OPTION>
                                                 </SELECT></TD>
		</TR>
                <TR style="display:none;" id="mostrarValidacionContrato">
                    <TD CLASS="campo">Contrato</TD>
                    <TD><input type="text" name="elContrato" id="elContrato" size="<%=sis.neg.NegConstantes.LongitudesCampos.NUM_CONTRATO%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NUM_CONTRATO%>">&nbsp;&nbsp;<div id="buscar"><input type="image"  src="../imagenes/botonBuscar.gif" name="actualizar" onclick="verificaInformacion()"></div></TD>
		</TR>
                <div id="mensajeSinContrato" style="display:none;" class="textoError">No hay información para ese contrato.</div>
                </TABLE>
                <TABLE cellpadding="0" cellspacing="0" WIDTH="90%" id="datosFormulario" style="display:none;">
                <TR>
                    <TD CLASS="campo">Nombre</TD>
                    <TD><input type="text" name="nombre" id="nombre" onkeyup="compUsuario(event)" value="<%=nombreEmpresaEncontrada%>" size="40" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"><div class="texto" id = "DivDestino"></TD>
		</TR>
                
		<TR>
                    <TD CLASS="campo">Instituci&oacute;n Financiera para recibir dep&oacute;sitos</TD>
                    <TD><input type="text" name="banco" size="40" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
                </TR>
                <TR>
                    <TD CLASS="campo">Año de Vigencia</TD>
                    <TD><input type="text" name="anioVigencia" onKeypress="validaNumeros(this)" size="4" maxlength="4" value="<%= HerramientasFecha.obtenAnio(new Date().getTime()) %>"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Imagen:</TD>
                    <TD><input type="file" name="nombreImagen"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo">Ejecutivo de Cuenta</TD>
                    <TD><%if(plan.equals("1")||plan.equals("3")||plan.equals("4")){%>
                            <select size="1" name="idUsuarioFA">
                            <%} else {%>
                            <select size="1" name="idUsuarioPP">
                            <%}%>
                            <option value="0">No se ha asignado Ejecutivo</option>
                            <%for(int i=0;i<ejecutivosCuenta.size();i++){
                                ObjUsuario objUsuarioAux = (ObjUsuario)ejecutivosCuenta.elementAt(i);
                            %>
                            <option value="<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getNombre()%></option>
                            <%}%>
                            </select>
                    </TD>
		</TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD align="center"><input type="image" src="../imagenes/botonEnviar.gif" id="elBoton" name="elBoton" onclick="enviaInformacion()" ></TD>
                    <td align="center"><a href="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></a></td>
                </TR>
            </TABLE>
            </CENTER>
    </form>
    <BR>
    </TD>
</TR>
</TABLE>
</CENTER>
</body>
<%@ include file="../operacion/base.jsp" %>
